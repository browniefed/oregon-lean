"""Read the nominal inlet and overflow pipe sizes of one IFC4 gray water tank.

The manifest entry carries the review context plus exactly ``inlet``,
``overflow``, ``sizesConfirmed`` and ``errorUm``. ``inlet`` and ``overflow`` are
the GlobalIds of the pipe segments joined to the tank by its ``GrayWaterInlet``
and ``GrayWaterOverflow`` connections. ``sizesConfirmed`` attests that each
segment's ``Pset_PipeSegmentTypeCommon.NominalDiameter`` is its nominal size
designation, and ``errorUm`` is the uncertainty of any one designation.

A nominal size is a designation, not a measurement. A confirmed value that is
exactly a whole number of millimetres is therefore read as that designation with
no added uncertainty. Any other value, including a metre decimal such as 0.05
that binary floating point cannot hold exactly, is rounded to the micrometre and
its bound widened by the rounding and by STEP decimal parsing. Nothing here
applies a size threshold or compares the two readings.
"""

import re
from collections import Counter
from fractions import Fraction
from math import ceil, isfinite, ulp

if __package__:
    from .building_ifc import require, review_context
    from .exhaust_fan_ifc import _properties
else:
    from building_ifc import require, review_context
    from exhaust_fan_ifc import _properties


TANK = "GrayWaterHoldingTank"
PSET = "Pset_PipeSegmentTypeCommon"
SIZE = "NominalDiameter"
ROLES = {"GrayWaterInlet": "inlet", "GrayWaterOverflow": "overflow"}
REVIEW_KEYS = {"inlet", "overflow", "sizesConfirmed", "errorUm"}
MEASURES = {"IfcPositiveLengthMeasure", "IfcLengthMeasure"}
UM_PER_UNIT = {None: 10**6, "MILLI": 1000}
# Words marking a connection as a possible inlet or overflow, or a property as a
# possible nominal size, compared without case, spaces or separators.
ROLE_WORDS = ("inlet", "overflow")
SIZE_WORDS = ("nominaldiameter", "nominalsize")


def _key(name):
    return re.sub(r"[\W_]+", "", name or "").casefold()


def _links(tank):
    """The one inlet and one overflow link, with no rival under a similar name."""
    found = {}
    for link in (*tank.ConnectedTo, *tank.ConnectedFrom):
        if link.Name in ROLES and link.RelatingElement == tank:
            require(link.Name not in found, "resolve repeated tank connections")
            found[link.Name] = link
        else:
            require(
                not any(word in _key(link.Name) for word in ROLE_WORDS),
                "resolve competing inlet or overflow connections",
            )
    require(set(found) == set(ROLES), "connect one inlet and one overflow pipe")
    return found


def _pipe(link, tank, guid):
    pipe = link.RelatedElement
    require(
        link.is_a() == "IfcRelConnectsElements"
        and pipe.is_a() == "IfcPipeSegment"
        and pipe.GlobalId == guid
        and not pipe.IsTypedBy
        and not pipe.IsDeclaredBy
        and all(
            other == link
            or (
                tank not in (other.RelatingElement, other.RelatedElement)
                and not any(word in _key(other.Name) for word in ROLE_WORDS)
            )
            for other in (*pipe.ConnectedFrom, *pipe.ConnectedTo)
        ),
        "reconcile each connected pipe segment with its manifest GlobalId",
    )
    return pipe


def _size_set(pipe):
    """Reject competing sizes even in grouped sets or nested properties."""
    sets = []
    for link in pipe.IsDefinedBy:
        source = link.RelatingPropertyDefinition
        definitions = (
            source.wrappedValue
            if source.is_a("IfcPropertySetDefinitionSet")
            else (source,)
        )
        for definition in definitions:
            if _key(definition.Name) == _key(PSET):
                require(
                    link.is_a() == "IfcRelDefinesByProperties"
                    and link.RelatedObjects == (pipe,),
                    "assign Pset_PipeSegmentTypeCommon to this pipe alone",
                )
                sets.append(definition)
                continue
            for prop in _properties(definition):
                require(
                    not any(word in _key(prop.Name) for word in SIZE_WORDS),
                    "resolve nominal sizes outside Pset_PipeSegmentTypeCommon",
                )
    require(
        len(sets) == 1
        and sets[0].is_a() == "IfcPropertySet"
        and sets[0].Name == PSET
        and not sets[0].DefinesType
        and len(sets[0].DefinesOccurrence) == 1,
        "supply one occurrence Pset_PipeSegmentTypeCommon property set",
    )
    sizes = [
        prop
        for prop in _properties(sets[0])
        if any(word in _key(prop.Name) for word in SIZE_WORDS)
    ]
    require(
        len(sizes) == 1 and sizes[0].Name == SIZE and sizes[0] in sets[0].HasProperties,
        "state one direct NominalDiameter for each pipe",
    )
    return sets[0], sizes[0]


def _micrometres(prop, model):
    """Whole micrometres and the bound added by reading the stored value."""
    unit = prop.Unit
    require(
        prop.is_a() == "IfcPropertySingleValue"
        and model.get_total_inverses(prop) == 1
        and prop.NominalValue.is_a() in MEASURES
        and unit is not None
        and unit.is_a() == "IfcSIUnit"
        and unit.UnitType == "LENGTHUNIT"
        and unit.Name == "METRE"
        and unit.Prefix in UM_PER_UNIT,
        "state each nominal size as a length in explicit mm or m",
    )
    raw = prop.NominalValue.wrappedValue
    require(
        type(raw) is float and isfinite(raw) and raw > 0,
        "verify a finite positive nominal size",
    )
    scale = UM_PER_UNIT[unit.Prefix]
    exact = Fraction(raw) * scale
    if exact % 1000 == 0:
        return int(exact), 0, exact
    value = round(exact)
    return value, ceil(abs(exact - value) + Fraction(ulp(raw)) * scale), exact


def gray_water(obj, entry, trace):
    """Report the nominal inlet and overflow sizes in micrometres."""
    try:
        require(
            isinstance(entry, dict)
            and isinstance(trace, dict)
            and set(entry) - review_context(entry).keys() == REVIEW_KEYS
            and entry["sizesConfirmed"] is True
            and type(entry["errorUm"]) is int
            and entry["errorUm"] >= 0
            and isinstance(entry["inlet"], str)
            and isinstance(entry["overflow"], str)
            and entry["inlet"] != entry["overflow"],
            "confirm the pipe identities, sizes and uncertainty without overrides",
        )
        model = obj.file
        require(
            model.schema == "IFC4"
            and obj.is_a() == "IfcTank"
            and obj.PredefinedType == "USERDEFINED"
            and obj.ObjectType == TANK
            and not obj.IsTypedBy
            and not obj.IsDeclaredBy,
            "identify one untyped IFC4 GrayWaterHoldingTank occurrence",
        )
        links = _links(obj)
        counts = Counter(root.GlobalId for root in model.by_type("IfcRoot"))
        result, pipes, checked = {}, {}, [obj]
        for name, role in ROLES.items():
            link = links[name]
            pipe = _pipe(link, obj, entry[role])
            definition, prop = _size_set(pipe)
            value, rounding, exact = _micrometres(prop, model)
            checked += [link, pipe, definition]
            pipes[role] = {
                "id": pipe.GlobalId,
                "connection": link.GlobalId,
                "sizeDefinition": definition.GlobalId,
                "stepId": prop.id(),
                "unitStepId": prop.Unit.id(),
                "micrometres": str(exact),
                "roundingUm": rounding,
            }
            result[role + "Um"] = {
                "value": value,
                "error": entry["errorUm"] + rounding,
            }
        require(
            all(
                isinstance(item.GlobalId, str)
                and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", item.GlobalId)
                and counts[item.GlobalId] == 1
                for item in checked
            ),
            "identify the tank, connections, pipes and size sets by unique GlobalIds",
        )
        trace.update(pipes=pipes, errorUm=entry["errorUm"])
        return result
    except (
        AttributeError,
        IndexError,
        KeyError,
        TypeError,
        RuntimeError,
        OverflowError,
    ) as exc:
        raise ValueError("invalid IFC gray water tank evidence") from exc
