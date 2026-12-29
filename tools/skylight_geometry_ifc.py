"""IFC4 net glazing inventory for 2026 ORSC N1114.2 item 4.

Each reviewed window solid represents one net glazed rectangle. The manifest
identifies all such rectangles and all opaque doors in one building. Lean
compares the skylight subtotal to the total, which includes the skylights.
"""

from fractions import Fraction
from math import ceil

if __package__:
    from .building_ifc import base_fact, local_box, require
else:
    from building_ifc import base_fact, local_box, require

GROUPS = {"WINDOW": "windows", "SKYLIGHT": "skylights"}
CONFIRMATIONS = (
    "scopeConfirmed",
    "exceptionsCleared",
    "recordConfirmed",
    "inventoryConfirmed",
    "newOrAddition",
    "netGlazingConfirmed",
    "noOtherGlazingConfirmed",
)
TEXT = ("source", "edition", "recordRef")
ALLOWED = frozenset(
    (*TEXT, *CONFIRMATIONS, *GROUPS.values(), "opaqueDoors", "spanErrorUm")
)
OTHER_GLAZING = (
    "IfcCurtainWall",
    "IfcPlate",
    "IfcBuildingElementProxy",
    "IfcProxy",
    "IfcBuildingElementPart",
    "IfcElementAssembly",
)


def _area(spans, error):
    """Bound products in µm², then round the sum outward once in mm²."""
    low = nominal = high = Fraction(0)
    for a, b in spans:
        low += (a - error) * (b - error)
        nominal += a * b
        high += (a + error) * (b + error)
    value = round(nominal / 10**6)
    radius = ceil(max(value - low / 10**6, high / 10**6 - value))
    require(value > radius, "verify a positive glazing area interval")
    return {"value": value, "error": radius}


def _in_building(obj, building):
    """Require a unique containment path, including any storey or space."""
    if len(obj.ContainedInStructure) != 1:
        return False
    parent = obj.ContainedInStructure[0].RelatingStructure
    seen = set()
    while parent != building:
        if (
            parent in seen
            or not (parent.is_a("IfcBuildingStorey") or parent.is_a("IfcSpace"))
            or len(parent.Decomposes) != 1
        ):
            return False
        seen.add(parent)
        parent = parent.Decomposes[0].RelatingObject
    return True


def _overlap(frame, other):
    x, y, z, w, d, h = local_box(frame, other)
    return (
        abs(x) * 2 < frame[4] + w
        and abs(y) * 2 < frame[5] + d
        and z < frame[6]
        and z + h > 0
    )


def _check_opaque_door(door):
    """A reviewed opaque-door list cannot override conflicting IFC records."""
    for relation in door.IsDefinedBy:
        definition = relation.RelatingPropertyDefinition
        definitions = (
            definition.wrappedValue
            if definition.is_a("IfcPropertySetDefinitionSet")
            else (definition,)
        )
        for item in definitions:
            require(
                item.Name not in ("OregonThermalProduct", "OregonFenestration"),
                "reconcile the opaque door with the fenestration survey",
            )
            # IFC4 Pset_DoorCommon uses a positive ratio for this field.
            require(
                not item.is_a("IfcPropertySet")
                or all(p.Name != "GlazingAreaFraction" for p in item.HasProperties),
                "reconcile the opaque door with its glazing fraction",
            )


def _survey(guid, a, products, boxes, trace):
    require(set(a) <= ALLOWED, "remove unsupported manifest fields and supplied areas")
    require(
        all(isinstance(a.get(k), str) and a[k].strip() for k in TEXT)
        and a["edition"] == "2026 ORSC",
        "identify the 2026 ORSC survey, source and record",
    )
    for name in CONFIRMATIONS:
        require(a.get(name) is True, "verify " + name)
    error = a.get("spanErrorUm")
    require(type(error) is int and error >= 0, "verify absolute span error in µm")
    building = products[guid]
    require(
        [k for k, obj in products.items() if obj.is_a("IfcBuilding")] == [guid],
        "identify the single surveyed IfcBuilding",
    )
    groups = {"windows": [], "skylights": [], "opaqueDoors": []}
    for key, obj in products.items():
        if obj.is_a("IfcWindow"):
            require(obj.PredefinedType in GROUPS, "classify every window or skylight")
            role = GROUPS[obj.PredefinedType]
        elif obj.is_a("IfcDoor"):
            _check_opaque_door(obj)
            role = "opaqueDoors"
        else:
            require(
                not any(obj.is_a(t) for t in OTHER_GLAZING),
                "review other possible glazing separately",
            )
            continue
        require(
            key in boxes and _in_building(obj, building),
            "verify each opening solid and its building containment",
        )
        profile = obj.Representation.Representations[0].Items[0].SweptArea
        require(
            not obj.HasOpenings
            and not obj.IsDecomposedBy
            and not obj.IsNestedBy
            and not obj.Decomposes
            and not obj.Nests
            and not obj.IsTypedBy
            and profile.ProfileType == "AREA",
            "verify uncut, unassembled occurrence solids without type overrides",
        )
        groups[role].append(key)

    for role, ids in groups.items():
        supplied = a.get(role)
        require(
            isinstance(supplied, list)
            and all(isinstance(k, str) for k in supplied)
            and sorted(supplied) == sorted(ids),
            "reconcile the complete inventory for " + role,
        )
    require(groups["skylights"], "identify at least one skylight")
    panes = trace["panes"] = {}
    trace.update(spanErrorUm=error, opaqueDoors=sorted(groups["opaqueDoors"]))
    all_spans, sky_spans = [], []
    for role in GROUPS.values():
        for key in sorted(groups[role]):
            solid = boxes[key]
            _, _, _, turns, width, depth, height = solid
            require(type(turns) is int, "verify cardinal placement")
            sky = role == "skylights"
            x, y, thickness = (width, depth, height) if sky else (width, height, depth)
            require(
                0 < thickness < min(x, y) and error < min(x, y),
                "verify vertical window and horizontal skylight faces and positive spans",
            )
            require(
                not any(_overlap(solid, boxes[other]) for other in panes),
                "resolve overlapping glazing solids",
            )
            panes[key] = {
                "type": products[key].PredefinedType,
                "spansUm": [str(x), str(y)],
                "areaMm2": str(Fraction(x * y) / 10**6),
            }
            all_spans.append((x, y))
            if sky:
                sky_spans.append((x, y))
    return {
        "product": "skylight",
        "areaBasis": "allSkylights",
        "recordRef": a["recordRef"],
        "recordConfirmed": True,
        "inventoryConfirmed": True,
        "newOrAddition": True,
        "glazingMm2": _area(sky_spans, error),
        "allGlazingMm2": _area(all_spans, error),
    }


def measure(entries, products, boxes, surveyed):
    """Return one determination and private measurement trace per building."""
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown glazing survey subject",
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        require(isinstance(a, dict), "supply a skylight geometry record")
        trace = details[guid] = {}
        try:
            require(surveyed is True, "verify the complete model and all disciplines")
            record = _survey(guid, a, products, boxes, trace)
        except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        # Keep malformed assertions out of the strictly typed Lean batch.
        context = {k: a[k] for k in TEXT if isinstance(a.get(k), str)}
        context.update({k: a[k] for k in CONFIRMATIONS if type(a.get(k)) is bool})
        fact = base_fact(context, guid, "thermalSkyShare26", "determination", bool(record))
        fact["thermalProductReview"] = record
        facts.append(fact)
    return facts, details
