"""Experimental IFC4 washer standpipe survey for 2026 OPSC §804.1.

The reviewed fitting proxy spans from the trap weir (bottom) to the rough-in
datum (top). The standpipe starts on that top face. The slab ends at finished
floor. These conventions describe survey markers, not physical fitting bounds.
Each error covers the entire indicated difference in micrometres. Lean applies
the published limits for the reviewed unit basis.
"""

from collections import Counter
from fractions import Fraction

if __package__:
    from .building_ifc import base_fact, local_box, require
else:
    from building_ifc import base_fact, local_box, require

RULES = ("standpipeHeight", "standpipeTrap")
READINGS = ("standpipeHeightUm", "trapHeightUm")
TEXT = ("source", "edition", "recordRef", "service", "unitBasis")
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "recordConfirmed",
    "inventoryConfirmed",
    "standpipeTopConfirmed",
    "trapWeirAtBottomConfirmed",
    "trapRoughInAtTopConfirmed",
    "finishedFloorTopConfirmed",
    "trapAboveFloor",
)
ALLOWED = frozenset((*TEXT, *CONFIRMATIONS, "trap", "finishedFloor", "errors"))


def _solid(key, products, boxes, kind, predefined):
    require(key in products and key in boxes, "identify measurable " + kind)
    obj = products[key]
    require(
        obj.is_a(kind) and obj.PredefinedType == predefined,
        "verify survey role for " + kind,
    )
    require(
        not obj.HasOpenings
        and not obj.IsDecomposedBy
        and not obj.IsNestedBy
        and not obj.Decomposes
        and not obj.Nests
        and not obj.IsTypedBy
        and obj.Representation.Representations[0].Items[0].SweptArea.ProfileType
        == "AREA",
        "verify uncut, unassembled survey solids without type overrides",
    )
    solid = boxes[key]
    x, y, z, turns, w, d, h = solid
    require(
        type(turns) is int
        and all(type(v) in (int, Fraction) for v in (x, y, z, w, d, h))
        and min(w, d, h) > 0,
        "verify exact upright survey boxes",
    )
    return solid


def _survey(guid, a, products, boxes, trap_counts, trace):
    require(
        set(a) <= ALLOWED, "remove unsupported manifest fields and supplied heights"
    )
    require(
        all(isinstance(a.get(k), str) and a[k].strip() for k in TEXT)
        and a["edition"] == "2026 OPSC"
        and a["service"] == "washerStandpipe"
        and a["unitBasis"] in ("US", "SI"),
        "identify the 2026 OPSC washer survey, source, record and unit basis",
    )
    for name in CONFIRMATIONS:
        require(a.get(name) is True, "verify " + name)
    errors = a.get("errors")
    require(
        isinstance(errors, dict)
        and set(errors) == set(READINGS)
        and all(type(e) is int and e >= 0 for e in errors.values()),
        "verify both combined absolute errors in micrometres",
    )
    trap_id, floor_id = a.get("trap"), a.get("finishedFloor")
    require(
        isinstance(trap_id, str)
        and isinstance(floor_id, str)
        and len({guid, trap_id, floor_id}) == 3,
        "identify distinct standpipe, trap and finished floor solids",
    )
    require(trap_counts[trap_id] == 1, "assign each trap to one standpipe")
    pipe = _solid(guid, products, boxes, "IfcPipeSegment", "RIGIDSEGMENT")
    trap = _solid(trap_id, products, boxes, "IfcPipeFitting", "USERDEFINED")
    floor = _solid(floor_id, products, boxes, "IfcSlab", "FLOOR")
    require(
        products[trap_id].ObjectType == "WasherTrapDatum",
        "verify the fitting is a washer trap datum proxy",
    )

    x, y, z, w, d, h = local_box(trap, pipe)
    require(h > max(w, d), "verify a vertical standpipe")
    require(
        x == y == 0 and z == trap[6] and w <= trap[4] and d <= trap[5],
        "verify the standpipe centered on the trap rough-in face",
    )
    fx, fy, fz, fw, fd, fh = local_box(trap, floor)
    require(
        2 * abs(fx) + trap[4] <= fw
        and 2 * abs(fy) + trap[5] <= fd
        and fz + fh < 0
        and fh < min(fw, fd),
        "verify a finished floor below the weir marker",
    )
    # A second datum, overlapping proxy or continuation can contradict the
    # nominated faces. Check the column over the full trap footprint.
    for key, other in boxes.items():
        if key in (guid, trap_id, floor_id):
            continue
        ox, oy, oz, ow, od, oh = local_box(trap, other)
        require(
            2 * abs(ox) >= trap[4] + ow
            or 2 * abs(oy) >= trap[5] + od
            or oz + oh < fz + fh
            or oz > z + h,
            "resolve competing geometry between floor and standpipe top",
        )

    top = pipe[2] + pipe[6]
    weir = trap[2]
    rough_in = weir + trap[6]
    finish = floor[2] + floor[6]
    trace.update(
        references={"trap": trap_id, "finishedFloor": floor_id},
        standpipeTopUm=str(top),
        trapWeirUm=str(weir),
        trapRoughInUm=str(rough_in),
        finishedFloorUm=str(finish),
    )
    record = {
        k: a[k]
        for k in (
            "recordRef",
            "recordConfirmed",
            "inventoryConfirmed",
            "service",
            "unitBasis",
            "trapAboveFloor",
        )
    }
    for name, value in zip(READINGS, (top - weir, rough_in - finish), strict=True):
        whole = int(value)
        record[name] = {"value": whole, "error": errors[name] + int(value != whole)}
        trace[name] = str(value)
    return record


def measure(entries, products, boxes, surveyed):
    """Return two determination facts and a private trace per nominated pipe."""
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown standpipe",
    )
    require(
        all(isinstance(a, dict) for a in entries.values()), "supply standpipe records"
    )
    trap_counts = Counter(
        a["trap"] for a in entries.values() if isinstance(a.get("trap"), str)
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        trace = details[guid] = {}
        try:
            require(surveyed is True, "verify the complete model and all disciplines")
            record = _survey(guid, a, products, boxes, trap_counts, trace)
        except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        # Keep mistyped assertions out of the strictly decoded fact batch.
        context = {k: a[k] for k in TEXT if isinstance(a.get(k), str)}
        context.update({k: a[k] for k in CONFIRMATIONS if type(a.get(k)) is bool})
        for rule in RULES:
            fact = base_fact(context, guid, rule, "determination", bool(record))
            fact["plumbingSafetyReview"] = record
            facts.append(fact)
    return facts, details
