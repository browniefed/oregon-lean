"""Read one air admittance valve and its independently classified host volume."""

import re

if __package__:
    from .building_ifc import require, review_context
else:
    from building_ifc import require, review_context


def commercial_aav(valve, entry, trace):
    """Only direct containment in a positively classified volume establishes location."""
    require(
        set(entry) - review_context(entry).keys() == {"host", "hostConfirmed"}
        and entry["hostConfirmed"] is True,
        "identify and confirm the valve's actual host volume",
    )
    require(
        valve.is_a("IfcValve")
        and valve.PredefinedType == "USERDEFINED"
        and valve.ObjectType == "AirAdmittanceValve"
        and not valve.IsTypedBy
        and not valve.ReferencedInStructures
        and not valve.Decomposes
        and not valve.Nests
        and not valve.IsDecomposedBy
        and not valve.IsNestedBy,
        "identify one directly contained air admittance valve",
    )
    (containment,) = valve.ContainedInStructure
    space = containment.RelatingStructure
    ids = [root.GlobalId for root in valve.file.by_type("IfcRoot")]
    require(
        all(
            isinstance(obj.GlobalId, str)
            and re.fullmatch(r"[0-3][0-9A-Za-z_$]{21}", obj.GlobalId)
            and ids.count(obj.GlobalId) == 1
            for obj in (valve, space, containment)
        )
        and containment.RelatedElements.count(valve) == 1
        and space.GlobalId == entry["host"]
        and space.is_a("IfcSpace")
        and space.PredefinedType == "USERDEFINED"
        and space.CompositionType == "ELEMENT"
        and space.ObjectType in {"SupplyAirPlenum", "ReturnAirPlenum", "ReviewedNonPlenum"}
        and not space.IsTypedBy
        and not space.IsDecomposedBy
        and not space.IsNestedBy
        and not space.Nests,
        "resolve the host, supply or return plenum designation and any competing space assignments",
    )
    trace.update(host=space.GlobalId, containment=containment.GlobalId)
    return {"inAirPlenum": space.ObjectType != "ReviewedNonPlenum"}
