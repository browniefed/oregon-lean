"""Measure paired IFC4 rooftop units for the OSSC weight and dimension checks."""

from collections import Counter
from fractions import Fraction
from math import ceil

GRAMS_PER_DECILB = Fraction("45.359237")
UM_PER_CENTIIN = 254


def _reading(raw, error, step):
    """Enclose both endpoints, including displacement of the rounded midpoint."""
    raw = Fraction(raw)
    value = round(raw / step)
    radius = ceil((abs(raw - value * step) + error) / step)
    if value <= radius:
        raise ValueError("verify a strictly positive measurement interval")
    return {"value": value, "error": radius}


def measure(entries, products, boxes, project, confirmed):
    """Compare complete envelopes along existing solid X (length), Y and Z.

    The reviewed errors bound each span and each gross mass independently.
    Placement offsets say nothing about location or reuse of a curb.
    """
    if __package__:
        from . import building_ifc as ifc
    else:
        import building_ifc as ifc

    def read_unit(guid, status, frame, detail):
        unit = products[guid]
        solid = boxes[guid]
        profile = unit.Representation.Representations[0].Items[0].SweptArea
        ifc.require(
            unit.is_a("IfcUnitaryEquipment")
            and unit.PredefinedType == "ROOFTOPUNIT"
            and not unit.HasOpenings
            and not unit.IsDecomposedBy
            and not unit.IsNestedBy
            and profile.ProfileType == "AREA",
            "identify a complete rooftop unit without cuts or components",
        )
        pset = ifc.occurrence_set(
            unit, "Pset_UnitaryEquipmentTypeCommon", "IfcPropertySet"
        )
        qto = ifc.occurrence_set(
            unit, "Qto_UnitaryEquipmentBaseQuantities", "IfcElementQuantity"
        )
        # This restricted profile accepts only the two reviewed occurrence
        # definitions. Do not choose between competing schedules or type defaults.
        ifc.require(
            pset.GlobalId
            and qto.GlobalId
            and not unit.IsTypedBy
            and len(unit.IsDefinedBy) == 2
            and len(pset.DefinesOccurrence) == len(qto.DefinesOccurrence) == 1
            and all(
                rel.RelatedObjects == (unit,)
                and rel.RelatingPropertyDefinition in (pset, qto)
                for rel in unit.IsDefinedBy
            ),
            "isolate one status and gross weight per occurrence",
        )
        props = ifc.named_values(pset.HasProperties)
        role = props["Status"]
        ifc.require(
            props.keys() <= {"Status", "Reference"}
            and role.is_a("IfcPropertyEnumeratedValue")
            and len(role.EnumerationValues) == 1
            and role.EnumerationValues[0].is_a("IfcLabel")
            and role.EnumerationValues[0].wrappedValue == status,
            "verify EXISTING and NEW status on the paired occurrences",
        )
        ifc.require(len(qto.Quantities) == 1, "verify one gross mass per occurrence")
        (weight,) = qto.Quantities
        ifc.require(
            weight.is_a("IfcQuantityWeight")
            and weight.Name == "GrossWeight"
            and qto.MethodOfMeasurement in (None, "BaseQuantities")
            and weight.file.get_total_inverses(weight) == 1,
            "verify a single GrossWeight mass quantity",
        )
        grams = ifc.si_quantity(
            weight, project, "MASSUNIT", "GRAM", {None: 1, "KILO": 1000}
        )
        spans = ifc.local_box(frame, solid)[3:]
        detail.update(
            product=guid,
            statusDefinition=pset.GlobalId,
            definition=qto.GlobalId,
            weightStepId=weight.id(),
            grams=str(grams),
            quarterTurns=solid[3],
            dimensionsUm=[str(span) for span in spans],
        )
        return spans, grams

    ifc.require(
        isinstance(entries, dict)
        and set(entries) <= products.keys()
        and all(isinstance(a, dict) for a in entries.values()),
        "identify rooftop replacements by GlobalId",
    )
    uses = Counter(entries.keys())
    uses.update(
        a.get("existing")
        for a in entries.values()
        if isinstance(a.get("existing"), str)
    )
    facts, details = [], {}
    for guid, a in sorted(entries.items()):
        context = ifc.review_context(a)
        trace = details[guid] = {}
        record = {}
        try:
            ifc.require(
                "recordConfirmed" not in a or a["recordConfirmed"] is True,
                "resolve conflicting review confirmation",
            )
            old = a["existing"]
            ifc.require(
                isinstance(old, str) and uses[guid] == uses[old] == 1,
                "identify distinct one-to-one existing and replacement units",
            )
            ifc.require(
                a.get("rolesConfirmed") is True
                and a.get("axesConfirmed") is True
                and a.get("comparableSpecsConfirmed") is True
                and a.get("inventoryConfirmed") is True,
                "confirm pair roles, axes, comparable specifications and inventory",
            )
            dim_error, mass_error = a["dimensionErrorUm"], a["weightErrorGrams"]
            ifc.require(
                all(type(e) is int and e >= 0 for e in (dim_error, mass_error)),
                "supply absolute errors in micrometres and grams",
            )
            ifc.require(
                old in boxes and guid in boxes, "verify both rectangular unit bodies"
            )
            frame = boxes[old]
            for key, product, status in (
                ("existing", old, "EXISTING"),
                ("replacement", guid, "NEW"),
            ):
                detail = trace[key] = {}
                spans, grams = read_unit(product, status, frame, detail)
                for axis, span in zip(("Length", "Width", "Height"), spans):
                    record[key + axis + "CentiIn"] = _reading(
                        span, dim_error, UM_PER_CENTIIN
                    )
                record[key + "WeightDeciLb"] = _reading(
                    grams, mass_error, GRAMS_PER_DECILB
                )
            record.update(
                recordRef=context.get("source"),
                recordConfirmed=True,
                inventoryConfirmed=True,
                rooftopReplacement=True,
            )
        except (KeyError, ValueError, TypeError, AttributeError, IndexError) as exc:
            trace["problem"] = str(exc)
            record = {}
        for rule in ("rtuDimensions", "rtuWeight"):
            fact = ifc.base_fact(
                context,
                guid,
                rule,
                "determination",
                confirmed and "problem" not in trace,
            )
            fact["rooftopReplacementReview"] = record
            facts.append(fact)
    return facts, details
