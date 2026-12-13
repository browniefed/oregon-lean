"""Offline checks for parcel predicates and Portland infill screening."""

import csv
import unittest
from unittest.mock import patch

from law import query
from map_codes import FIELDS, INVENTORY, MAPPINGS, REVIEW, resolve, saved_codes
from parcel import lookup, portland_chapters, siting

PROPOSAL = dict(
    zone="R5",
    lotSqFt=5000,
    units=3,
    footprintSqFt=2250,
    heightIn=360,
    frontIn=120,
    sideIn=60,
    rearIn=60,
    garageIn=None,
    qualifyingFrontage=True,
)
UNIT = dict(
    stepFreeFromStreetOrParking=True,
    riseIn=1,
    runIn=8,
    accessibleSinkAndToilet=True,
    clearCircleIn=60,
    qualifyingRectangles=False,
    accessibleLivingSqFt=200,
    narrowestDoorIn=34,
)
NO_EXEMPTION = dict(averageSlopeBps=1999, frontRiseIn=36, residentialConversion=False)


def layers():
    return dict(
        portlandWithin=dict(status="matched", features=[dict(CITYNAME="Portland")]),
        zoning=dict(
            status="intersects",
            features=[
                dict(OBJECTID=1, UNINC="N", ZONE="R5", OVRLY="c,d,z", PLDIST="EM"),
                dict(OBJECTID=2, UNINC="N", ZONE="CX", OVRLY="g*", PLDIST="CC"),
            ],
        ),
        zoneWithin=dict(status="matched", features=[dict(OBJECTID=1)]),
        zoneTouches=dict(status="matched", features=[dict(OBJECTID=2)]),
    )


class ParcelTests(unittest.TestCase):
    def test_boundary_only_neighbor(self):
        data = layers()
        site = siting(data)
        self.assertEqual(site["status"], "contained")
        self.assertEqual(site["zone"], "R5")
        self.assertEqual(site["overlays"], ["c", "d", "z"])
        self.assertEqual(site["touchOnlyIds"], [2])
        self.assertEqual(
            [r["citation"] for r in portland_chapters(data, site["touchOnlyIds"])],
            ["PCC 33." + n for n in ["110", "418", "420", "430", "540"]],
        )

    def test_unreliable_geometry(self):
        for key in layers():
            data = layers()
            data[key] = dict(status="unavailable")
            self.assertEqual(siting(data)["status"], "unavailable")
        for key, rows, expected in [
            ("portlandWithin", [], "portland_containment_unconfirmed"),
            ("portlandWithin", [dict(CITYNAME="Beaverton")], "portland_containment_unconfirmed"),
            ("zoneWithin", [], "split_or_unresolved"),
            ("zoneTouches", [], "split_or_unresolved"),
            ("zoneTouches", [dict(OBJECTID=1)], "inconsistent_features"),
            ("zoneTouches", [dict(OBJECTID=99)], "inconsistent_features"),
            ("zoneTouches", [dict()], "inconsistent_features"),
        ]:
            data = layers()
            data[key]["features"] = rows
            self.assertEqual(siting(data)["status"], expected)
        data = layers()
        data["zoning"]["features"][0]["UNINC"] = "Y"
        self.assertEqual(siting(data)["status"], "incomplete_designation")

    def test_point_to_polygon(self):
        rings = [[[-122, 45], [-122, 45.01], [-121.99, 45], [-122, 45]]]
        lot = dict(attributes=dict(SITECITY="PORTLAND"), geometry=dict(rings=rings))
        with patch("parcel.query", return_value=[lot]) as find, patch(
            "parcel.intersections", return_value=layers()
        ) as joins:
            answer = query(dict(action="parcel", live=True, longitude=-122, latitude=45))
            self.assertEqual(find.call_args.kwargs["geometryType"], "esriGeometryPoint")
            self.assertEqual(joins.call_args.args[1], "esriGeometryPolygon")
            self.assertEqual(answer["geometry"]["rings"], rings)
            self.assertEqual(answer["siting"]["zone"], "R5")
            find.return_value = [lot, lot]
            self.assertEqual(lookup(longitude=-122, latitude=45)["status"], "ambiguous")
            joins.assert_called_once()
            with self.assertRaises(ValueError):
                lookup(longitude=-122)
            with self.assertRaises(ValueError):
                lookup(parcel="R123", longitude=-122, latitude=45)

    def test_chapter_links(self):
        for key, mapping in MAPPINGS.items():
            for symbol, expected in mapping.items():
                leads = portland_chapters(dict(zoning=dict(features=[{"UNINC": "N", key: symbol}])))
                self.assertEqual(
                    [r["citation"] for r in leads], ["PCC 33." + n for n in expected.split()]
                )
                for lead in leads:
                    items = query(dict(action="lookup", **lead))["items"]
                    self.assertTrue(
                        any(
                            "removed" not in item["heading"].lower()
                            and "renumbered" not in item["heading"].lower()
                            for item in items
                        ),
                        lead,
                    )

    def test_map_audit(self):
        codes = saved_codes()
        self.assertTrue(codes)
        rows = list(resolve(codes))
        with INVENTORY.open() as f:
            self.assertEqual(list(csv.reader(f)), [FIELDS] + rows)
        with REVIEW.open() as f:
            self.assertEqual(list(csv.reader(f)), [FIELDS] + [r for r in rows if r[3] != "matched"])
        self.assertEqual(list(resolve([("ZONE", "NEW")]))[0][3], "unknown_code")

    def test_other_authorities(self):
        for field, symbol, status in [
            ("ZONE", "WC", "county_zoning"),
            ("ZONE", "NEW", "unrecognized_designation"),
            ("OVRLY", "d,new", "unrecognized_designation"),
            ("PLDIST", "NEW", "unrecognized_designation"),
        ]:
            data = layers()
            data["zoning"]["features"][0][field] = symbol
            self.assertEqual(siting(data)["status"], status)

    def test_housing_site(self):
        q = dict(
            action="site",
            live=True,
            location=dict(parcel="X"),
            confirmedPortlandZone="R5",
            category="household",
            proposal=PROPOSAL,
            facts=dict(constrained=False),
        )
        with patch("parcel.lookup", return_value=dict(status="review", siting=siting(layers()))):
            self.assertEqual(query(dict(q, confirmedPortlandZone="R7"))["checks"], [])
            answer = query(q)
            self.assertEqual(answer["status"], "requiresLegalReview")
            self.assertEqual(answer["infill"]["checks"][0]["result"], "requiresLegalReview")
            self.assertTrue(answer["infill"]["assumptions"]["mappedConstraint"])


class InfillTests(unittest.TestCase):
    def test_constraint(self):
        for fact, outcome in [
            (None, "insufficientInformation"),
            (False, "conditionallyPermitted"),
            (True, "prohibited"),
        ]:
            result = query(dict(action="infill", proposal=PROPOSAL, facts=dict(constrained=fact)))
            self.assertEqual(result["checks"][0]["result"], outcome)
            self.assertEqual(result["status"], "requiresLegalReview")

    def test_floor_area(self):
        for zone, units, lot, area, ratio, outcome in [
            ("R5", 3, 5001, 3500, 7, "conditionallyPermitted"),
            ("R5", 3, 5001, 3501, 7, "requiresLegalReview"),
            ("R2.5", 4, 3000, 3000, 10, "conditionallyPermitted"),
            ("R7", 4, 5000, None, 7, "insufficientInformation"),
            ("R10", 3, 9999, 6000, 6, "requiresLegalReview"),
            ("R10", 3, 10000, 6001, None, "requiresLegalReview"),
            ("R20", 4, 12000, 9500, None, "requiresLegalReview"),
        ]:
            result = query(
                dict(
                    action="infill",
                    proposal=dict(PROPOSAL, zone=zone, units=units, lotSqFt=lot),
                    facts=dict(floorAreaSqFt=area),
                )
            )
            self.assertEqual(result["baseFarTenths"], ratio)
            self.assertEqual(result["maxFloorAreaTenthsSqFt"], ratio * lot if ratio else None)
            self.assertEqual(result["checks"][1]["result"], outcome)

    def test_same_dwelling(self):
        def check(ds, **changes):
            facts = dict(NO_EXEMPTION, dwellings=ds)
            facts.update(changes)
            return query(dict(action="infill", proposal=PROPOSAL, facts=facts))["checks"][2][
                "result"
            ]

        good = "conditionallyPermitted"
        self.assertEqual(check([UNIT]), good)
        self.assertEqual(check([dict(UNIT, clearCircleIn=0, qualifyingRectangles=True)]), good)
        partial = [
            dict(UNIT, runIn=7),
            dict(UNIT, narrowestDoorIn=33),
            dict(UNIT, accessibleLivingSqFt=199),
        ]
        self.assertEqual(check(partial), "requiresLegalReview")
        self.assertEqual(check(partial[:2]), "insufficientInformation")
        self.assertEqual(check(partial, frontRiseIn=None), "insufficientInformation")
        self.assertEqual(check([], frontRiseIn=37), good)
        self.assertEqual(check([], averageSlopeBps=2000), good)
        self.assertEqual(check([], residentialConversion=True), good)


if __name__ == "__main__":
    unittest.main()
