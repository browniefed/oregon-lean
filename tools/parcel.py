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
        "ZONE,ZONE_DESC,OVRLY,OVRLY_DESC,PLDIST,PLDIST_DESC,HIST_DESC,CONSV_DESC,NRMP_DESC,UNINC,CMP_DESC,UPDATE_",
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


def lookup(address=None, parcel=None, city=None):
    if bool(address) == bool(parcel):
        raise ValueError("Specify one street address or tax lot identifier")
    term = norm(address or parcel)
    if not re.fullmatch(r"[A-Z0-9 .#'/-]{2,100}", term):
        raise ValueError("Unsupported address or parcel format")
    escaped = term.replace("'", "''")
    keys = ["SITEADDR"] if address else ["STATE_ID", "PROPERTYID", "TLID"]
    where = " OR ".join(f"{k} LIKE '{escaped.replace(' ','%')}%'" for k in keys)
    try:
        candidates = query(TAX, where=where, outFields=FIELDS, returnGeometry="true", outSR=4326)
    except (requests.RequestException, ValueError):
        return dict(status="unavailable", source=TAX)
    found = [
        c
        for c in candidates
        if any(norm(c["attributes"][k]) == term for k in keys)
        and (not city or norm(c["attributes"]["SITECITY"]) == norm(city))
    ]
    if len(found) != 1:
        return dict(
            status="ambiguous" if found else "no_exact_match",
            source=TAX,
            candidates=[c["attributes"] for c in found],
        )
    lot = found[0]
    geom = dict(rings=lot["geometry"]["rings"], spatialReference={"wkid": 4326})
    polygon = json.dumps(geom, separators=(",", ":"))
    layers = intersections(polygon, "esriGeometryPolygon", LAYERS)
    leads = portland_chapters(layers)
    return dict(
        status="review",
        scope="Portland regional services, layer extents vary",
        observedAt=datetime.now(timezone.utc).isoformat(),
        chapterLeads=leads,
        source=TAX,
        lot=lot["attributes"],
        geometry=geom,
        layers=layers,
        warning="Boundary touches can return adjacent zones. Missing intersections do not establish clearance. Verify jurisdiction, effective maps, overlays and other rules.",
    )


def intersections(geometry, shape, layers):
    def intersect(item):
        name, (url, fields) = item
        try:
            rows = query(
                url,
                geometry=geometry,
                geometryType=shape,
                inSR=4326,
                spatialRel="esriSpatialRelIntersects",
                outFields=fields,
                returnGeometry="false",
            )
            return name, dict(
                status="intersects" if rows else "no_intersection_reported",
                source=url,
                features=[r["attributes"] for r in rows],
            )
        except (requests.RequestException, ValueError, KeyError):
            return name, dict(status="unavailable", source=url)

    with ThreadPoolExecutor(3) as pool:
        return dict(pool.map(intersect, layers.items()))


def portland_chapters(layers):
    chapters = set()
    for z in layers.get("zoning", {}).get("features", []):
        if z.get("UNINC") != "N":
            continue
        for num, labels in [
            ("100", "OS"),
            ("110", "RF R20 R10 R7 R5 R2.5"),
            ("120", "RM1 RM2 RM3 RM4 RX RMP"),
            ("130", "CR CM1 CM2 CM3 CE CX"),
            ("140", "EG1 EG2 EX IG1 IG2 IH"),
        ]:
            if z.get("ZONE") in labels.split():
                chapters.add(num)
        if z.get("OVRLY") == "d":
            chapters.add("420")
        if z.get("PLDIST") == "CC":
            chapters.add("510")
    if layers.get("landmarks", {}).get("features") or layers.get("historicDistricts", {}).get(
        "features"
    ):
        chapters.add("445")
    return [
        dict(book="Zoning", citation="PCC 33." + k, place="city/portland") for k in sorted(chapters)
    ]


def point(longitude, latitude):
    if not all(type(n) in (int, float) and math.isfinite(n) for n in (longitude, latitude)) or not (
        -125 <= longitude <= -116 and 41.9 <= latitude <= 46.4
    ):
        raise ValueError("Supply WGS84 coordinates in the Oregon bounding box")
    layers = intersections(f"{longitude},{latitude}", "esriGeometryPoint", LAYERS)
    return dict(
        status="review",
        observedAt=datetime.now(timezone.utc).isoformat(),
        longitude=longitude,
        latitude=latitude,
        layers=layers,
        chapterLeads=portland_chapters(layers),
        warning="Point sample only. Check jurisdiction, map dates and local boundaries. Each service has different coverage.",
    )


if __name__ == "__main__":
    print(json.dumps(lookup(address="1120 SW 5th Ave", city="Portland"), indent=2))
