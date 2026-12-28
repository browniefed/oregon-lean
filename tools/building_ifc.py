"""Read the restricted IFC4 profile in Oregon/Building/README.md, then invoke Lean once."""

import argparse
import hashlib
import json
from fractions import Fraction
from pathlib import Path

if __package__:
    from .law import query
else:
    from law import query

RULES = {
    "IfcElectricDistributionBoard": "panelDepth",
    "IfcUnitaryEquipment": "applianceDepth",
}
DISCIPLINES = {
    "architecture",
    "structure",
    "electrical",
    "mechanical",
    "plumbing",
    "fire",
}


def require(test, message):
    if not test:
        raise ValueError(message)


def rotate(x, y, turns):
    return ((x, y), (-y, x), (-x, -y), (y, -x))[turns % 4]


def position(p, scale):
    """Cardinal, upright placements only. Distances are rational micrometres."""
    if p is None:
        return 0, 0, 0, 0
    require(p.is_a("IfcAxis2Placement3D"), "unsupported placement")
    require(p.Axis is None or p.Axis.DirectionRatios == (0, 0, 1), "tilted placement")
    axes = [(1, 0, 0), (0, 1, 0), (-1, 0, 0), (0, -1, 0)]
    turns = axes.index(p.RefDirection.DirectionRatios) if p.RefDirection else 0
    x, y, z = (Fraction(str(n)) * scale for n in p.Location.Coordinates)
    return x, y, z, turns


def box(product, scale, context):
    """One upright rectangular extrusion, no mapped items, cuts or approximation."""
    placement = product.ObjectPlacement
    require(placement and product.Representation, "missing placement or geometry")
    (rep,) = product.Representation.Representations
    (solid,) = rep.Items
    require(
        rep.ContextOfItems == context
        and rep.RepresentationIdentifier == "Body"
        and rep.RepresentationType == "SweptSolid"
        and solid.is_a() == "IfcExtrudedAreaSolid"
        and solid.ExtrudedDirection.DirectionRatios == (0, 0, 1),
        "unsupported body or coordinate context",
    )
    profile = solid.SweptArea
    require(
        profile.is_a() == "IfcRectangleProfileDef" and profile.Position is None,
        "expected centered rectangle",
    )
    width, depth, height = (
        Fraction(str(n)) * scale for n in (profile.XDim, profile.YDim, solid.Depth)
    )
    require(min(width, depth, height) > 0, "nonpositive dimension")
    x, y, z, turns = position(solid.Position, scale)
    seen = set()
    while placement is not None:
        require(
            placement.is_a("IfcLocalPlacement") and placement.id() not in seen,
            "unsupported or circular placement",
        )
        seen.add(placement.id())
        dx, dy, dz, angle = position(placement.RelativePlacement, scale)
        x, y = rotate(x, y, angle)
        x, y, z, turns = x + dx, y + dy, z + dz, (turns + angle) % 4
        placement = placement.PlacementRelTo
    return x, y, z, turns, width, depth, height


def measure(boxes, guid, face, probe):
    """Minimum forward gap over the equipment face. Tangential contact has no overlap."""
    x, y, z, angle, width, depth, height = boxes[guid]
    require(face in ("+Y", "-Y"), "confirm the service face in the solid frame")
    require(type(probe) is int and probe > 0, "provide a positive probeUm")
    angle = (angle + (2 if face == "-Y" else 0)) % 4
    nearest, blocker = probe, None
    for other, (ox, oy, oz, turns, w, d, h) in boxes.items():
        if other == guid or oz >= z + height or oz + h <= z:
            continue
        lateral, forward = rotate(ox - x, oy - y, -angle)
        if (turns - angle) % 2:
            w, d = d, w
        if abs(lateral) * 2 >= width + w or forward * 2 + d <= depth:
            continue
        gap = max(0, forward - (depth + d) / 2)
        if gap < nearest:
            nearest, blocker = gap, other
    return int(nearest), int(nearest != int(nearest)), blocker


def extract(path, assertions):
    import ifcopenshell

    raw = Path(path).read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    require(
        assertions["schema"] == 1 and assertions["sha256"] == digest,
        "wrong manifest or IFC hash",
    )
    ifcopenshell.get_log()  # discard messages from previous files in this process
    model = ifcopenshell.file.from_string(raw.decode("utf-8-sig"))
    require(not ifcopenshell.get_log(), "IFC parsing reported errors")
    require(model.schema == "IFC4", "expected IFC4")
    (project,) = model.by_type("IfcProject")
    (unit,) = [u for u in project.UnitsInContext.Units if u.UnitType == "LENGTHUNIT"]
    require(
        unit.is_a("IfcSIUnit")
        and unit.Name == "METRE"
        and unit.Prefix in (None, "MILLI"),
        "expected metres or millimetres",
    )
    scale = 1000 if unit.Prefix else 1000000
    (context,) = project.RepresentationContexts
    require(
        position(context.WorldCoordinateSystem, scale) == (0, 0, 0, 0),
        "nonidentity context",
    )
    products = model.by_type("IfcProduct")
    ids = [p.GlobalId for p in products]
    require(
        all(ids) and len(set(ids)) == len(ids), "missing or duplicate product GlobalId"
    )
    subjects = {p.GlobalId: RULES[p.is_a()] for p in products if p.is_a() in RULES}
    require(subjects, "no supported equipment")
    items = assertions.get("equipment", {})
    require(set(items) <= subjects.keys(), "unknown equipment ID")
    boxes, problems = {}, {}
    for product in products:
        if product.is_a("IfcSpatialStructureElement") and not product.Representation:
            continue
        try:
            require(
                product.is_a("IfcElement")
                and not product.is_a("IfcFeatureElement")
                and not product.is_a("IfcVirtualElement"),
                "unsupported product or opening",
            )
            boxes[product.GlobalId] = box(product, scale, context)
        except (ValueError, TypeError, AttributeError, IndexError) as exc:
            problems[product.GlobalId] = str(exc)
    covered = (
        assertions.get("coverageConfirmed") is True
        and DISCIPLINES <= set(assertions.get("disciplines", []))
        and len(boxes) > 1
        and not problems
    )
    facts, evidence = [], {}
    for guid, rule in sorted(subjects.items()):
        a = items.get(guid, {})
        fact = {
            key: a.get(key)
            for key in (
                "edition",
                "scopeConfirmed",
                "exceptionsCleared",
                "voltsToGround",
                "probeUm",
                "uncertainty",
            )
        }
        fact.update(
            rule=rule,
            subject=guid,
            evidenceRef=a.get("source"),
            unit="um",
            coverageConfirmed=covered and a.get("stripConfirmed") is True,
        )
        detail = {}
        if guid in boxes and not problems:
            try:
                value, rounding, blocker = measure(
                    boxes, guid, a.get("face"), fact["probeUm"]
                )
                fact["measured"] = value
                if type(fact["uncertainty"]) is int and fact["uncertainty"] >= 0:
                    fact["uncertainty"] += rounding
                detail.update(
                    obstruction=blocker,
                    roundingUm=rounding,
                    solidFrameUmAndQuarterTurns=[str(v) for v in boxes[guid][:4]],
                )
            except ValueError as exc:
                detail["problem"] = str(exc)
        evidence[guid] = detail
        facts.append(fact)
    require(not ifcopenshell.get_log(), "IFC entity decoding reported errors")
    return facts, {
        "sha256": digest,
        "micrometresPerUnit": scale,
        "assertions": assertions,
        "products": {p.GlobalId: p.is_a() for p in products},
        "problems": problems,
        "equipment": evidence,
    }


def review(path, assertions):
    facts, evidence = extract(path, assertions)
    return dict(query({"action": "building", "facts": facts}), ifc=evidence)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("model", type=Path)
    parser.add_argument("manifest", type=Path)
    args = parser.parse_args()
    try:
        print(
            json.dumps(
                review(args.model, json.loads(args.manifest.read_text())), indent=2
            )
        )
    except ImportError:
        parser.error("Install tools/requirements-ifc.txt in a separate environment")
    except (
        ValueError,
        RuntimeError,
        KeyError,
        TypeError,
        AttributeError,
        OSError,
    ) as error:
        parser.error(str(error))
