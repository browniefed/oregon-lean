"""Fixed adult basin height survey for DOJ 2010 ADA §606.3.

The reviewed terminal top marks the front rim. A separate front strip marks
the counter surface. Both rise from the same finished floor datum. The survey
error bounds each complete height difference, so it also bounds their maximum.
Lean applies the dimensional limits in Oregon/Building/AccessibleBasin.lean.
"""

from collections import Counter
from fractions import Fraction

if __package__:
    from .building_ifc import base_fact, local_box, require, review_context
else:
    from building_ifc import base_fact, local_box, require, review_context

RULES = ("adaBasinHeight",)
KINDS = {"WASHHANDBASIN": ("lavatory",), "SINK": ("sink", "kitchenSink", "wetBar")}
RECORD = (
    "recordRef",
    "recordConfirmed",
    "inventoryConfirmed",
    "accessibleRequired",
    "newConstruction",
    "userGroup",
    "unitBasis",
    "fixtureKind",
    "privateOfficeOnly",
    "adjustable",
)
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "recordConfirmed",
    "inventoryConfirmed",
    "accessibleRequired",
    "newConstruction",
    "rimConfirmed",
    "counterConfirmed",
    "finishedFloorConfirmed",
)
ALLOWED = frozenset(
    (
        *RECORD,
        *CONFIRMATIONS,
        "source",
        "edition",
        "face",
        "counter",
        "finishedFloor",
        "errorUm",
    )
)


def _is_counter(obj):
    return (
        obj.is_a("IfcBuildingElementProxy")
        and obj.PredefinedType == "USERDEFINED"
        and obj.ObjectType == "BasinCounter"
    )


def _solid(key, role, products, boxes, kind):
    require(key in products and key in boxes, "identify measurable " + role)
    obj = products[key]
    if role == "fixture":
        match = obj.is_a("IfcSanitaryTerminal") and kind in KINDS.get(
            obj.PredefinedType, ()
        )
    elif role == "counter":
        match = _is_counter(obj)
    else:
        match = (obj.is_a("IfcSlab") and obj.PredefinedType == "FLOOR") or (
            obj.is_a("IfcCovering") and obj.PredefinedType == "FLOORING"
        )
    require(obj.GlobalId == key and match, "verify IFC identity and role for " + role)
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
    x, y, z, turns, w, d, h = boxes[key]
    require(
        type(turns) is int
        and all(type(v) in (int, Fraction) for v in (x, y, z, w, d, h))
        and min(w, d, h) > 0,
        "verify exact upright survey boxes",
    )
    return boxes[key]


def _survey(guid, a, products, boxes, counts, trace):
    require(
        set(a) <= ALLOWED, "remove unsupported manifest fields and supplied heights"
    )
    require(
        all(
            isinstance(a.get(k), str) and a[k].strip()
            for k in ("source", "recordRef", "fixtureKind")
        )
        and a.get("edition") == "2010 ADA"
        and a.get("userGroup") == "adult"
        and a.get("unitBasis") in ("US", "SI"),
        "identify the adult basin survey, source, record, edition and unit basis",
    )
    for name in CONFIRMATIONS:
        require(a.get(name) is True, "verify " + name)
    require(a.get("adjustable") is False, "verify a fixed basin")
    kind = a["fixtureKind"]
    if kind == "lavatory" or "privateOfficeOnly" in a:
        require(a.get("privateOfficeOnly") is False, "verify privateOfficeOnly")
    require(
        a.get("face") in ("+Y", "-Y"), "confirm the fixture front in its solid frame"
    )
    error = a.get("errorUm")
    require(type(error) is int and error >= 0, "verify combined absolute error in µm")

    counter_id, floor_id = a.get("counter"), a.get("finishedFloor")
    require(
        isinstance(counter_id, str)
        and isinstance(floor_id, str)
        and len({guid, counter_id, floor_id}) == 3,
        "identify distinct basin, counter and finished floor solids",
    )
    require(counts[counter_id] == 1, "assign the counter strip to one basin")
    basin = _solid(guid, "fixture", products, boxes, kind)
    counter = _solid(counter_id, "counter", products, boxes, kind)
    floor = _solid(floor_id, "finishedFloor", products, boxes, kind)

    # In this frame the basin bottom is zero and the front is always +Y.
    turns = basin[3] + (2 if a["face"] == "-Y" else 0)
    frame = (*basin[:3], turns % 4, *basin[4:])
    width, depth, rim = basin[4:]
    x, y, z, w, d, h = local_box(frame, counter)
    top = z + h
    require(
        2 * y - d == depth
        and 2 * abs(x) + width <= w
        and z < rim
        and top > 0
        and h < w,
        "verify the counter strip against the entire front rim face",
    )
    fx, fy, fz, fw, fd, fh = local_box(frame, floor)
    level = fz + fh
    require(
        level < min(0, z)
        and fh < min(fw, fd)
        and 2 * abs(fx - x) + w <= fw
        and 2 * fy - fd <= -depth
        and 2 * fy + fd > 2 * y + d,
        "verify finished floor below both solids and beyond the counter front",
    )

    # Check the full width of the strip, including its wings. Stacked finishes
    # and a continuation at the leading edge can change the controlling face.
    higher = max(rim, top)
    for key, other in boxes.items():
        if key in (guid, counter_id, floor_id):
            continue
        ox, oy, oz, ow, od, oh = local_box(frame, other)
        obj = products[key]
        # An extra counter touching either side or stacked above the strip
        # would leave the selection of the front surface ambiguous.
        require(
            not _is_counter(obj)
            or 2 * abs(ox - x) > w + ow
            or 2 * oy + od < -depth
            or 2 * oy - od > 2 * y + d
            or oz + oh <= level,
            "resolve competing counter surfaces",
        )
        if 2 * abs(ox - x) >= w + ow or oz + oh <= level or oz > higher:
            continue
        # A second floor layer in the approach also moves the datum.
        if obj.is_a("IfcSlab") or obj.is_a("IfcCovering"):
            require(
                2 * oy + od <= -depth or 2 * oy - od >= 2 * fy + fd,
                "resolve competing floor layers at the basin",
            )
        require(
            2 * oy + od <= -depth or 2 * oy - od > 2 * y + d,
            "resolve competing geometry from the finished floor to the front surfaces",
        )

    height = higher - level
    whole = int(height)
    record = {k: a[k] for k in RECORD if k in a}
    record["rimHeightUm"] = {"value": whole, "error": error + int(whole != height)}
    trace.update(
        serviceFace=a["face"],
        references={"counter": counter_id, "finishedFloor": floor_id},
        frontRimUm=str(basin[2] + rim),
        counterTopUm=str(basin[2] + top),
        finishedFloorUm=str(basin[2] + level),
        rimHeightUm=str(height),
    )
    return record


def measure(entries, products, boxes, surveyed):
    """Return one determination fact and private trace per nominated basin."""
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(), "unknown basin"
    )
    counts = Counter(
        a["counter"]
        for a in entries.values()
        if isinstance(a, dict) and isinstance(a.get("counter"), str)
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        trace = details[guid] = {}
        try:
            require(isinstance(a, dict), "supply a basin geometry record")
            require(surveyed is True, "verify the complete survey and all disciplines")
            record = _survey(guid, a, products, boxes, counts, trace)
        except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        context = review_context(a) if isinstance(a, dict) else {}
        fact = base_fact(context, guid, RULES[0], "determination", bool(record))
        fact["accessibleBasinReview"] = record
        facts.append(fact)
    return facts, details
