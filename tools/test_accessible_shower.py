"""Exercise shower rules through the public API without geometry dependencies."""

import json
import unittest

from law import query

MET, FAIL = "conditionMet", "conditionFailed"
REVIEW, MISSING, OUT = "requiresReview", "missingEvidence", "inapplicable"
TRANSFER, ROLL, ALT = "transfer", "standardRollIn", "alternateRollIn"


def read(value, error=0):
    return {"value": value, "error": error}


def fact(rule, kind=TRANSFER, basis="SI", **fields):
    return {
        "rule": "ada" + rule,
        "subject": "PRIVATE-OBJECT",
        "unit": "determination",
        "evidenceRef": "PRIVATE-SURVEY",
        "edition": "2010 ADA",
        "scopeConfirmed": True,
        "exceptionsCleared": True,
        "coverageConfirmed": True,
        "accessibleShowerReview": {
            "recordRef": "PRIVATE-RECORD",
            "recordConfirmed": True,
            "inventoryConfirmed": True,
            "accessibleRequired": True,
            "exceptionOrAlternate": False,
            "unitBasis": basis,
            "showerType": kind,
            **fields,
        },
    }


class AccessibleShower(unittest.TestCase):
    def check_cases(self, cases):
        rows = query({"action": "building", "facts": [f for f, _ in cases]})["findings"]
        self.assertEqual(len(rows), len(cases))
        for row, (request, expected) in zip(rows, cases):
            with self.subTest(request=request):
                self.assertEqual(row["status"], expected)

    def test_published_dimensions(self):
        cases = []
        for basis, short, side, apron, long in [
            ("US", 762000, 914400, 1219200, 1524000),
            ("SI", 760000, 915000, 1220000, 1525000),
        ]:
            for layout, kind, span, depth, entry in [
                ("Transfer", TRANSFER, side, side, side),
                ("RollIn", ROLL, long, short, long),
                ("Alternate", ALT, long, side, side),
            ]:
                sizes = {
                    "centerpointsConfirmed": True,
                    "acrossUm": read(span),
                    "inwardUm": read(depth),
                }
                opening = {"entryOnFace": True, "entryUm": read(entry)}
                if kind == ALT:
                    opening["entryAtEnd"] = True
                tests = [
                    ("Size", sizes, "acrossUm", kind == TRANSFER),
                    ("Size", sizes, "inwardUm", kind != ROLL),
                    ("Entry", opening, "entryUm", False),
                ]
                if kind != ALT:
                    floor = {
                        "clearanceAdjacent": True,
                        "clearanceAcrossUm": read(apron if kind == TRANSFER else long),
                        "clearanceInwardUm": read(depth),
                    }
                    if kind == TRANSFER:
                        floor["fromControlWall"] = True
                    else:
                        floor["lavatoryOverlap"] = False
                    for key in ("clearanceAcrossUm", "clearanceInwardUm"):
                        tests.append(("Clearance", floor, key, False))
                for suffix, data, key, fixed in tests:
                    edge = data[key]["value"]
                    for delta, error, expected in [
                        (0, 0, MET),
                        (-1, 0, FAIL),
                        (0, 1, REVIEW),
                        (1, 0, FAIL if fixed else MET),
                        (1, 1, REVIEW if fixed else MET),
                    ]:
                        fields = {**data, key: read(edge + delta, error)}
                        cases.append(
                            (fact(layout + suffix, kind, basis, **fields), expected)
                        )
        self.check_cases(cases)

    def test_scope_and_inspections(self):
        cases = []
        for fields, expected in [
            ({"recordRef": " "}, MISSING),
            ({"inventoryConfirmed": False}, MISSING),
            ({"recordConfirmed": None}, MISSING),
            ({"accessibleRequired": False}, OUT),
            ({"exceptionOrAlternate": True}, REVIEW),
            ({"unitBasis": "PRIVATE-UNITS"}, REVIEW),
            ({"showerType": "PRIVATE-LAYOUT"}, REVIEW),
            ({"controls3094": False}, FAIL),
        ]:
            cases.append((fact("ShowerOperation", **fields), expected))
        cases.extend(
            [
                (fact("RollInSize"), OUT),
                (fact("RollInClearance", ROLL, lavatoryOverlap=True), REVIEW),
                (fact("TransferClearance", fromControlWall=False), MISSING),
                (
                    fact("AlternateEntry", ALT, entryUm=read(915000), entryOnFace=True),
                    MISSING,
                ),
                (fact("ShowerSeat", seatType="fixed", seat610=True), MET),
                (fact("ShowerSeat", seatType="none"), FAIL),
                (fact("ShowerSeat", ROLL, seatType="none"), MISSING),
                (
                    fact("ShowerSeat", ROLL, seatType="none", mobilityGuestRoom=False),
                    OUT,
                ),
                (
                    fact(
                        "ShowerSeat",
                        ALT,
                        seatType="fixed",
                        seat610=True,
                        mobilityGuestRoom=True,
                    ),
                    FAIL,
                ),
                (
                    fact(
                        "ShowerSeat",
                        ALT,
                        seatType="folding",
                        seat610=True,
                        mobilityGuestRoom=True,
                    ),
                    MET,
                ),
                (fact("ShowerBars", bars609=True), MISSING),
                (
                    fact(
                        "ShowerEnclosure",
                        controlsUnobstructed=True,
                        transferUnobstructed=False,
                    ),
                    FAIL,
                ),
                (fact("ShowerThreshold", thresholdUm=read(0)), MET),
                (fact("ShowerThreshold", thresholdUm=read(1)), MISSING),
                (
                    fact("ShowerThreshold", ROLL, thresholdUm=read(1), rollIn303=False),
                    FAIL,
                ),
            ]
        )
        self.check_cases(cases)

    def test_optional_seat_is_still_folding(self):
        cases = []
        for kind in (ROLL, ALT):
            for mobility in (True, False, None):
                for seat, expected in (("fixed", FAIL), ("folding", MET)):
                    cases.append(
                        (
                            fact(
                                "ShowerSeat",
                                kind,
                                seatType=seat,
                                mobilityGuestRoom=mobility,
                                seat610=True,
                            ),
                            expected,
                        )
                    )
            cases.extend(
                [
                    (fact("ShowerSeat", kind, seatType="fixed"), FAIL),
                    (fact("ShowerSeat", kind, seatType="folding"), MISSING),
                    (
                        fact(
                            "ShowerEnclosure",
                            kind,
                            seatType="none",
                            mobilityGuestRoom=False,
                            controlsUnobstructed=True,
                        ),
                        MET,
                    ),
                    (
                        fact(
                            "ShowerEnclosure",
                            kind,
                            seatType="folding",
                            mobilityGuestRoom=False,
                            controlsUnobstructed=True,
                        ),
                        MISSING,
                    ),
                ]
            )
        self.check_cases(cases)

    def test_hose_threshold_temperature(self):
        cases = []
        for basis, hose, step, water in [
            ("US", 1498600, 12700, 120000),
            ("SI", 1500000, 13000, 49000),
        ]:
            for error, delta, outcome in [
                (0, 0, MET),
                (1, 0, REVIEW),
                (0, 1, FAIL),
                (1, -1, MET),
            ]:
                cases.extend(
                    [
                        (
                            fact(
                                "ShowerWater",
                                basis=basis,
                                waterMilliDegrees=read(water + delta, error),
                            ),
                            outcome,
                        ),
                        (
                            fact(
                                "ShowerThreshold",
                                basis=basis,
                                thresholdUm=read(step + delta, error),
                                thresholdProfile="vertical",
                            ),
                            outcome,
                        ),
                        (
                            fact(
                                "ShowerSpray",
                                basis=basis,
                                hoseUm=read(hose - delta, error),
                                fixedAndHandheld=True,
                                nonPositiveShutoff=True,
                                adjustableVerticalBar=False,
                            ),
                            outcome,
                        ),
                    ]
                )
        self.check_cases(cases)

    def test_public_adjustments(self):
        facts = [
            fact(
                "TransferSize",
                centerpointsConfirmed=True,
                acrossUm=read(915001),
                inwardUm=read(914998, 1),
            ),
            fact("ShowerWater", basis="US", waterMilliDegrees=read(121000, 50)),
            fact("ShowerWater", waterMilliDegrees=read(49001)),
            fact("RollInEntry", ROLL, entryOnFace=True, entryUm=read(1510000, 2000)),
            fact("ShowerOperation", controls3094=False),
            fact("ShowerSeat", seatType="PRIVATE-TYPE"),
        ]
        report = query({"action": "buildingReport", "facts": facts})["findings"]
        notices = query({"action": "buildingNotice", "facts": facts})["findings"]
        self.assertNotIn("PRIVATE", json.dumps([report, notices]))
        self.assertNotIn("adjustments", json.dumps(notices))
        self.assertNotIn("comparisons", json.dumps(notices))
        self.assertNotIn("adjustments", report[4])
        first = report[0]["adjustments"]
        self.assertEqual(first["acrossUm"]["change"], "Decrease by 0.001 mm")
        self.assertNotIn("target", first["inwardUm"])
        for row, expected in zip(report[1:4], ("119.95 °F", "49 °C", "1527 mm")):
            self.assertEqual(
                next(iter(row["adjustments"].values()))["target"], expected
            )

    def test_control_locations(self):
        cases = []
        for basis, bottom, top, center, seat in (
            ("SI", 965000, 1220000, 380000, 685000),
            ("US", 965200, 1219200, 381000, 685800),
        ):
            for rule, kind, wall, offset in (
                ("TransferControls", TRANSFER, "oppositeSide", center),
                ("RollInControls", ROLL, "adjacentBack", seat),
                ("AlternateControls", ALT, "adjacentSide", seat),
                ("AlternateControls", ALT, "oppositeBack", center),
                ("RollInControls", ROLL, "anyWall", None),
                ("AlternateControls", ALT, "farSide", None),
            ):
                packet = {
                    "controlsSurveyed": True,
                    "seatType": "folding" if offset is not None else "none",
                    "controlHighestUm": read(top),
                    "controlWall": wall,
                }
                limits = [("controlHighestUm", top, 1)]
                if kind == TRANSFER:
                    packet.update(
                        controlsTowardEntry=True, controlLowestUm=read(bottom)
                    )
                    limits.append(("controlLowestUm", bottom, -1))
                    placement = "controlsTowardEntry"
                else:
                    placement = "controlsAboveBar"
                    packet[placement] = True
                if offset is not None:
                    limits.append(("controlOffsetUm", offset, 1))
                    packet["controlOffsetUm"] = read(offset)
                for edits, outcome in [
                    ({}, MET),
                    ({"controlsSurveyed": False}, MISSING),
                    ({"controlWall": "other"}, FAIL),
                    ({"controlWall": "unknown"}, MISSING),
                    ({placement: False}, FAIL),
                    ({placement: None}, MISSING),
                    ({"exceptionOrAlternate": True}, REVIEW),
                ]:
                    cases.append(
                        (fact(rule, kind, basis, **{**packet, **edits}), outcome)
                    )
                for key, value, direction in limits:
                    for change, outcome in (
                        (None, MISSING),
                        (read(value, 1), REVIEW),
                        (read(value + direction), FAIL),
                        (read(value - direction, 1), MET),
                    ):
                        cases.append(
                            (
                                fact(rule, kind, basis, **{**packet, key: change}),
                                outcome,
                            )
                        )
        self.check_cases(cases)
