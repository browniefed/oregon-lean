"""Experimental rectangular survey profile for 2026 OPSC §507.2.

A vertical storage heater's bottom and top define the tank datum and height.
In its local +Y face, each reviewed horizontal strap proxy spans the full
width and includes both vertical edges. The controls proxy covers the entire
control assembly below the lower strap. Their common footprint supports a
vertical minimum from controls top to lower strap bottom. No other solid may
be placed from the tank or come within the parts' projection of any side
face, so an unreviewed controls or strap proxy cannot hide on another face.
Each stated error covers the combined survey error of that reading in
micrometres. We add strap half-width and rounding here. Lean decides the
three checks. This survey does not establish anchorage or resistance.
"""

from collections import Counter
from fractions import Fraction
from math import ceil

if __package__:
    from .building_ifc import base_fact, local_box, require
else:
    from building_ifc import base_fact, local_box, require

RULES = ("tankUpperStrap", "tankLowerStrap", "tankControlGap")
READINGS = ("tankHeightUm", "upperUm", "lowerUm", "controlsGapUm")
ROLES = {
    "tank": ("IfcTank", "STORAGE", "VerticalStorageHeater"),
    "upperStrap": ("IfcDiscreteAccessory", "USERDEFINED", "UpperHeaterStrap"),
    "lowerStrap": ("IfcDiscreteAccessory", "USERDEFINED", "LowerHeaterStrap"),
    "controls": ("IfcController", "USERDEFINED", "HeaterControls"),
}
REFERENCES = ("upperStrap", "lowerStrap", "controls")
CONTEXT = ("service", "restraint", "dwelling", "seismicCategory", "unitBasis")
TEXT = ("source", "edition", "recordRef", *CONTEXT)
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "recordConfirmed",
    "inventoryConfirmed",
    "verticalStorageHeaterConfirmed",
    "tankBaseAndTopConfirmed",
    "fullStrapExtentsConfirmed",
    "controlsEnvelopeConfirmed",
    "verticalGapProtocolConfirmed",
)
ALLOWED = frozenset((*TEXT, *REFERENCES, *CONFIRMATIONS, "errors"))


def _solid(key, role, products, boxes):
    kind, predefined, label = ROLES[role]
    require(key in products and key in boxes, "identify measurable " + role)
    obj = products[key]
    require(
        obj.GlobalId == key
        and obj.is_a(kind)
        and obj.PredefinedType == predefined
        and obj.ObjectType == label,
        "verify IFC identity and role for " + role,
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
    # building_ifc.box already checked the single extrusion and placement chain.
    x, y, z, turns, w, d, h = boxes[key]
    require(
        type(turns) is int
        and all(type(v) in (int, Fraction) for v in (x, y, z, w, d, h))
        and min(w, d, h) > 0,
        "verify exact upright survey boxes",
    )
    return boxes[key]


def _reading(low, high, error):
    """Enclose both edges with an integer centre and outward-rounded radius."""
    center = int(Fraction(low + high, 2))
    return {"value": center, "error": error + ceil(high - center)}


def _survey(guid, a, products, boxes, counts, trace):
    require(set(a) <= ALLOWED, "remove unsupported fields and supplied measurements")
    require(
        all(isinstance(a.get(k), str) and a[k].strip() for k in TEXT)
        and a["edition"] == "2026 OPSC"
        and a["service"] == "storageHeater"
        and a["restraint"] == "straps"
        and a["dwelling"] in ("oneOrTwoFamily", "townhouse", "other")
        and a["seismicCategory"] in ("A", "B", "C", "D", "D0", "D1", "D2", "E", "F")
        and a["unitBasis"] in ("US", "SI"),
        "verify 2026 OPSC tank survey source, record, service, restraint and context",
    )
    for name in CONFIRMATIONS:
        require(a.get(name) is True, "verify " + name)
    errors = a.get("errors")
    require(
        isinstance(errors, dict)
        and set(errors) == set(READINGS)
        and all(type(e) is int and e >= 0 for e in errors.values()),
        "verify all four combined absolute errors in micrometres",
    )
    refs = {role: a.get(role) for role in REFERENCES}
    require(
        all(isinstance(key, str) and key.strip() for key in refs.values())
        and len({guid, *refs.values()}) == 4,
        "identify distinct tank, straps and controls",
    )
    require(
        all(counts[key] == 1 for key in refs.values()),
        "assign each strap and controls assembly to one tank",
    )
    tank = _solid(guid, "tank", products, boxes)
    width, depth, height = tank[4:]
    require(height > max(width, depth), "verify a vertical tank")
    edges = {}
    projection = 0
    for role, key in refs.items():
        part = _solid(key, role, products, boxes)
        require(
            products[key].ObjectPlacement.PlacementRelTo
            == products[guid].ObjectPlacement,
            "place each survey part relative to its tank",
        )
        x, y, z, w, d, h = local_box(tank, part)
        require(
            2 * y == depth + d and 2 * abs(x) + w <= width and 0 <= z < z + h <= height,
            "verify full contact within the tank +Y face for " + role,
        )
        if role != "controls":
            require(
                w == width and w > max(d, h),
                "verify a horizontal full-width strap",
            )
        edges[role] = (z, z + h)
        projection = max(projection, d)

    upper, lower, controls = (edges[role] for role in REFERENCES)
    require(
        controls[1] <= lower[0] and lower[1] < upper[0],
        "verify separate ordered straps above the controls",
    )
    # Straps and controls may sit on any side face, so the reviewed parts
    # must be the only geometry within the surveyed projection of all four
    # faces over the tank height, and the only solids placed from the tank.
    # Contact with the base or top alone (floor, flue) is left to inventory.
    origin = products[guid].ObjectPlacement
    for key, other in boxes.items():
        if key == guid or key in refs.values():
            continue
        placement = products[key].ObjectPlacement
        while placement is not None:
            require(
                placement != origin,
                "resolve unreviewed geometry placed relative to the tank",
            )
            placement = placement.PlacementRelTo
        x, y, z, w, d, h = local_box(tank, other)
        require(
            2 * abs(x) >= width + w + 2 * projection
            or 2 * abs(y) >= depth + d + 2 * projection
            or z + h <= 0
            or z >= height,
            "resolve competing geometry at the tank or its side faces",
        )

    gap = lower[0] - controls[1]
    trace.update(
        references=refs,
        tankBaseUm=str(tank[2]),
        tankTopUm=str(tank[2] + height),
        edgesAboveBaseUm={role: [str(lo), str(hi)] for role, (lo, hi) in edges.items()},
    )
    record = {
        k: a[k]
        for k in ("recordRef", "recordConfirmed", "inventoryConfirmed", *CONTEXT)
    }
    for name, (lo, hi) in (
        ("tankHeightUm", (height, height)),
        ("upperUm", upper),
        ("lowerUm", lower),
        ("controlsGapUm", (gap, gap)),
    ):
        trace[name] = str(Fraction(lo + hi, 2))
        record[name] = _reading(lo, hi, errors[name])
    return record


def measure(entries, products, boxes, surveyed):
    """Return three determination facts and a private trace per nominated tank."""
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(), "unknown tank"
    )
    require(all(isinstance(a, dict) for a in entries.values()), "supply tank records")
    counts = Counter(
        a[role]
        for a in entries.values()
        for role in REFERENCES
        if isinstance(a.get(role), str)
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        trace = details[guid] = {}
        try:
            require(surveyed is True, "verify the complete model and all disciplines")
            record = _survey(guid, a, products, boxes, counts, trace)
        except (TypeError, ValueError, KeyError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        context = {k: a[k] for k in ("source", "edition") if isinstance(a.get(k), str)}
        context.update(
            {
                k: a[k]
                for k in ("scopeConfirmed", "exceptionsCleared")
                if type(a.get(k)) is bool
            }
        )
        for rule in RULES:
            fact = base_fact(context, guid, rule, "determination", bool(record))
            fact["plumbingSafetyReview"] = record
            facts.append(fact)
    return facts, details
