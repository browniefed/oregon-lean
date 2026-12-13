"""Opt-in live public GIS queries. Never fetch ownership, valuation or contact fields."""

import json
import math
import re
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone

import requests

BASE = "https://www.portlandmaps.com/arcgis/rest/services/Public/"
TAX = BASE + "Taxlots/MapServer/0"
ZONES = BASE + "Zoning/MapServer/"
FLOOD = BASE + "PPD_Flood_and_Natural_Resources/MapServer/"
REGIONAL = {
    "stateZoning": (
        "https://services8.arcgis.com/8PAo5HGmvRMlF2eU/arcgis/rest/services/Zoning/FeatureServer/0",
        "ownerType,ownerName,orZCode,orZDesc,localZCode,localZDesc,codeRef",
    ),
    "metroZoning": (
        "https://services2.arcgis.com/McQ0OlIABe29rJJy/arcgis/rest/services/Zoning/FeatureServer/1",
        "CITY,ZONE,ZONE_CLASS,ZONEGEN_CL",
    ),
}
LAYERS = {
    **REGIONAL,
    "zoning": (
        ZONES + "0",
        "OBJECTID,ZONE,ZONE_DESC,OVRLY,OVRLY_DESC,PLDIST,PLDIST_DESC,HIST_DESC,CONSV_DESC,NRMP_DESC,UNINC,CMP_DESC,UPDATE_",
    ),
    "historicDistricts": (ZONES + "9", "NAME,TYPE"),
    "landmarks": (ZONES + "14", "OBJECTID"),
    "fema100": (FLOOD + "30", "OBJECTID"),
    "fema500": (FLOOD + "31", "OBJECTID"),
    "wetlands": (FLOOD + "189", "OBJECTID"),
    "landslide": (FLOOD + "63", "OBJECTID"),
    "metroGrowthBoundary": (
        "https://services2.arcgis.com/McQ0OlIABe29rJJy/arcgis/rest/services/Urban_Growth_Boundary_UGB/FeatureServer/0",
        "FID,UGB",
    ),
}
# These spatial predicates use the entire tax lot as the input geometry.
PARCEL_RELATIONS = {
    "portlandWithin": (BASE + "Boundaries/MapServer/13", "OBJECTID,CITYNAME", "Within"),
    "zoneWithin": (ZONES + "0", "OBJECTID", "Within"),
    "zoneTouches": (ZONES + "0", "OBJECTID", "Touches"),
}
BASE_ZONES = {
    zone: chapter
    for chapter, labels in [
        ("100", "OS"),
        ("110", "RF R20 R10 R7 R5 R2.5"),
        ("120", "RM1 RM2 RM3 RM4 RX RMP"),
        ("130", "CR CM1 CM2 CM3 CE CX"),
        ("140", "EG1 EG2 EX IG1 IG2 IH"),
        ("150", "CI1 CI2 IR"),
    ]
    for zone in labels.split()
}
COUNTY_ZONES = {"CL": "Clackamas", "MC": "Multnomah", "WC": "Washington"}
# Title 33 map symbols. The river codes with asterisks have their own chapter.
OVERLAYS = {
    "h": "400",
    "b": "410",
    "m": "415",
    "z": "418",
    "d": "420",
    "p": "430",
    "c": "430",
    "f": "435",
    "n": "440",
    "r": "440",
    "g": "440",
    "i": "440",
    "q": "440",
    "v": "465",
    "x": "470",
    "k": "471",
    "g*": "475",
    "r*": "475",
    "e": "475",
    "s": "480",
}
# PortlandMaps PLDIST and PLDIST_DESC matched to the Title 33 plan district chapters.
# Eastmoreland and Laurelhurst share a chapter. CCSA names two districts.
PLAN_DISTRICTS = {
    "AC": "505",
    "CP": "508",
    "CC": "510",
    "CCSA": "510 580",
    "SS": "515",
    "DV": "520",
    "EC": "521",
    "GA": "526",
    "GL": "530",
    "GS": "531",
    "HI": "532",
    "HH": "533",
    "HD": "534",
    "HW": "536",
    "JC": "537",
    "KN": "538",
    "LH": "540",
    "EM": "540",
    "LB": "545",
    "MA": "550",
    "MH": "555",
    "CY": "560",
    "NI": "561",
    "NP": "562",
    "NH": "563",
    "PV": "564",
    "PA": "565",
    "PR": "566",
    "PB": "567",
    "RB": "570",
    "SD": "575",
    "SA": "580",
    "SJ": "583",
    "SI": "585",
    "WP": "595",
    "YO": "597",
}
FIELDS = "SITEADDR,SITECITY,STATE_ID,TLID,PROPERTYID,COUNTY,A_T_SQFT,LANDUSE"


def query(url, **args):
    r = requests.get(url + "/query", params={"f": "json", **args}, timeout=25)
    if not r.ok:
        raise ValueError("GIS service returned " + str(r.status_code))
    data = r.json()
    if "features" not in data or data.get("exceededTransferLimit"):
        raise ValueError("GIS answer unavailable or incomplete")
    return data["features"]


def norm(s):
    return " ".join((s or "").upper().split())


def lookup(address=None, parcel=None, city=None, longitude=None, latitude=None):
    coordinates = longitude is not None or latitude is not None
    if sum([bool(address), bool(parcel), coordinates]) != 1:
        raise ValueError("Specify one street address, tax lot identifier or WGS84 point")
    if coordinates:
        selector = dict(
            geometry=point_geometry(longitude, latitude),
            geometryType="esriGeometryPoint",
            spatialRel="esriSpatialRelIntersects",
            inSR=4326,
        )
    else:
        term = norm(address or parcel)
        if not re.fullmatch(r"[A-Z0-9 .#'/-]{2,100}", term):
            raise ValueError("Unsupported address or parcel format")
        escaped = term.replace("'", "''")
        keys = ["SITEADDR"] if address else ["STATE_ID", "PROPERTYID", "TLID"]
        selector = dict(where=" OR ".join(f"{k} LIKE '{escaped.replace(' ','%')}%'" for k in keys))
    try:
        candidates = query(TAX, **selector, outFields=FIELDS, returnGeometry="true", outSR=4326)
    except (requests.RequestException, ValueError):
        return dict(status="unavailable", source=TAX)
    found = [
        c
        for c in candidates
        if (coordinates or any(norm(c["attributes"][k]) == term for k in keys))
        and (not city or norm(c["attributes"]["SITECITY"]) == norm(city))
    ]
    if len(found) != 1:
        return dict(
            status="ambiguous" if found else "no_exact_match",
            source=TAX,
            candidates=[c["attributes"] for c in found],
        )
    lot = found[0]
    if not (lot.get("geometry") or {}).get("rings"):
        return dict(status="unavailable", source=TAX)
    geom = dict(rings=lot["geometry"]["rings"], spatialReference={"wkid": 4326})
    polygon = json.dumps(geom, separators=(",", ":"))
    layers = intersections(polygon, "esriGeometryPolygon", {**LAYERS, **PARCEL_RELATIONS})
    evidence = siting(layers)
    leads = portland_chapters(layers, evidence["touchOnlyIds"])
    return dict(
        status="review",
        scope="Portland regional services, layer extents vary",
        observedAt=datetime.now(timezone.utc).isoformat(),
        chapterLeads=leads,
        source=TAX,
        lot=lot["attributes"],
        siting=evidence,
        geometry=geom,
        layers=layers,
        warning="Boundary touches can return adjacent zones. Missing intersections do not establish clearance. Verify jurisdiction, effective maps, overlays and other rules.",
    )


def intersections(geometry, shape, layers):
    def intersect(item):
        name, (url, fields, *predicate) = item
        relation = "esriSpatialRel" + (predicate[0] if predicate else "Intersects")
        try:
            rows = query(
                url,
                geometry=geometry,
                geometryType=shape,
                inSR=4326,
                spatialRel=relation,
                outFields=fields,
                returnGeometry="false",
            )
            return name, dict(
                status=(
                    ("matched" if rows else "no_match")
                    if predicate
                    else ("intersects" if rows else "no_intersection_reported")
                ),
                spatialRel=relation,
                source=url,
                features=[r["attributes"] for r in rows],
            )
        except (requests.RequestException, ValueError, KeyError):
            return name, dict(status="unavailable", source=url, spatialRel=relation)

    with ThreadPoolExecutor(3) as pool:
        return dict(pool.map(intersect, layers.items()))


def overlays(row):
    return {code.strip() for code in (row.get("OVRLY") or "").split(",") if code.strip()}


def siting(layers):
    """Only one enclosing feature and demonstrably touch-only neighbors are unambiguous."""
    city = layers["portlandWithin"]
    within = layers["zoneWithin"]
    touches = layers["zoneTouches"]
    zoning = layers["zoning"]
    result = dict(status="unavailable", zone=None, overlays=[], touchOnlyIds=[])
    if any(layer.get("status") == "unavailable" for layer in (city, within, touches, zoning)):
        return result
    if [r.get("CITYNAME") for r in city["features"]] != ["Portland"]:
        return dict(result, status="portland_containment_unconfirmed")
    for layer in (within, touches, zoning):
        ids = [r.get("OBJECTID") for r in layer["features"]]
        if any(type(i) is not int for i in ids) or len(ids) != len(set(ids)):
            return dict(result, status="inconsistent_features")
    rows = {r["OBJECTID"]: r for r in zoning["features"]}
    inside = {r["OBJECTID"] for r in within["features"]}
    adjacent = {r["OBJECTID"] for r in touches["features"]}
    if not (inside | adjacent) <= rows.keys() or inside & adjacent:
        return dict(result, status="inconsistent_features")
    result["touchOnlyIds"] = sorted(adjacent)
    if len(inside) != 1 or rows.keys() - adjacent != inside:
        return dict(result, status="split_or_unresolved")
    row = rows[next(iter(inside))]
    if row.get("UNINC") != "N" or not row.get("ZONE") or "OVRLY" not in row:
        return dict(result, status="incomplete_designation")
    if row["ZONE"] in COUNTY_ZONES:
        return dict(result, status="county_zoning", county=COUNTY_ZONES[row["ZONE"]])
    if (
        row["ZONE"] not in BASE_ZONES
        or overlays(row) - OVERLAYS.keys()
        or (row.get("PLDIST") and row["PLDIST"] not in PLAN_DISTRICTS)
    ):
        return dict(result, status="unrecognized_designation")
    return dict(
        result,
        status="contained",
        zone=row["ZONE"],
        overlays=sorted(overlays(row)),
        featureId=row["OBJECTID"],
        planDistrict=row.get("PLDIST"),
    )


def portland_chapters(layers, touch_only=()):
    chapters = set()
    for z in layers.get("zoning", {}).get("features", []):
        if z.get("UNINC") != "N" or z.get("OBJECTID") in touch_only:
            continue
        if z.get("ZONE") in BASE_ZONES:
            chapters.add(BASE_ZONES[z["ZONE"]])
        chapters.update(OVERLAYS[c] for c in overlays(z) if c in OVERLAYS)
        if z.get("HIST_DESC") or z.get("CONSV_DESC"):
            chapters.add("445")
        chapters.update(PLAN_DISTRICTS.get(z.get("PLDIST"), "").split())
    if layers.get("landmarks", {}).get("features") or layers.get("historicDistricts", {}).get(
        "features"
    ):
        chapters.add("445")
    return [
        dict(book="Zoning", citation="PCC 33." + k, place="city/portland") for k in sorted(chapters)
    ]


def point_geometry(longitude, latitude):
    if not all(type(n) in (int, float) and math.isfinite(n) for n in (longitude, latitude)) or not (
        -125 <= longitude <= -116 and 41.9 <= latitude <= 46.4
    ):
        raise ValueError("Supply WGS84 coordinates in the Oregon bounding box")
    return f"{longitude},{latitude}"


def point(longitude, latitude):
    layers = intersections(point_geometry(longitude, latitude), "esriGeometryPoint", LAYERS)
    return dict(
        status="review",
        observedAt=datetime.now(timezone.utc).isoformat(),
        longitude=longitude,
        latitude=latitude,
        layers=layers,
        chapterLeads=portland_chapters(layers),
        warning="Point sample only. Check jurisdiction, map dates and local boundaries. Each service has different coverage.",
    )


# Oregon Water Resources Department public view. Participating counties only.
OWRD = "https://gis.wrd.state.or.us/server/rest/services/tax/Tax_Lots_Public_View_WGS84/FeatureServer/2"
LOT_FIELDS = ("county_name", "maptaxlot", "taxlot", "effective_date", "last_update_date")


def public_counties():
    rows = query(
        OWRD,
        where="1=1",
        outFields="county_name",
        returnDistinctValues="true",
        returnGeometry="false",
    )
    return sorted(
        {r["attributes"]["county_name"] for r in rows if r["attributes"].get("county_name")}
    )


def oregon_parcel(longitude, latitude):
    """Query a public county polygon, then regional and statewide zones. Never resolve by centroid."""
    geometry = point_geometry(longitude, latitude)
    result = dict(
        source=OWRD,
        observedAt=datetime.now(timezone.utc).isoformat(),
        warning="Participating counties only. Intersections may include neighboring designations. Verify legal lot, authority and map date.",
    )
    try:
        lots = query(
            OWRD,
            geometry=geometry,
            geometryType="esriGeometryPoint",
            inSR=4326,
            spatialRel="esriSpatialRelIntersects",
            outFields=",".join(LOT_FIELDS),
            returnGeometry="true",
            outSR=4326,
        )
        candidates = [{k: row["attributes"].get(k) for k in LOT_FIELDS} for row in lots]
        if len(lots) != 1:
            return dict(
                result, status="ambiguous" if lots else "no_lot_reported", candidates=candidates
            )
        rings = (lots[0].get("geometry") or {}).get("rings")
        if not rings or not candidates[0]["county_name"] or not candidates[0]["maptaxlot"]:
            return dict(result, status="incomplete_lot")
    except (requests.RequestException, ValueError, KeyError, TypeError):
        return dict(result, status="unavailable")
    polygon = dict(rings=rings, spatialReference={"wkid": 4326})
    layers = intersections(
        json.dumps(polygon, separators=(",", ":")), "esriGeometryPolygon", REGIONAL
    )
    return dict(result, status="review", lot=candidates[0], geometry=polygon, layers=layers)


if __name__ == "__main__":
    print(json.dumps(lookup(address="1120 SW 5th Ave", city="Portland"), indent=2))
