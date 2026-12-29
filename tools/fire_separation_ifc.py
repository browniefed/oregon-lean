"""Measure a surveyed rectangular served area and two boundary access points in plan."""

from math import isqrt

if __package__:
    from .building_ifc import base_fact, box, local_box, require, review_context
else:
    from building_ifc import base_fact, box, local_box, require, review_context


def distance(x, y, error):
    """Enclose an exact rational squared length in integer micrometres."""
    square = x * x + y * y
    root = isqrt(int(square))
    return root, error + int(root * root != square)


def measure(entries, products, boxes, scale, context, surveyed):
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "key each fire separation survey by the served area",
    )
    facts, traces = [], {}
    for guid, entry in sorted(entries.items()):
        require(isinstance(entry, dict), "supply a reviewed served-area record")
        trace = traces[guid] = {}
        access = {}
        fact = base_fact(
            review_context(entry), guid, "pdxAccessSeparation", "um", False
        )
        fact.update(fireAccess=access)
        facts.append(fact)
        try:
            require(
                surveyed, "confirm all disciplines and resolve unsupported geometry"
            )
            for key in (
                "commercialIndustrial",
                "twoRoadsRequired",
                "exceptionClaimed",
                "adoptionConfirmed",
                "accessPointsConfirmed",
            ):
                if key in entry:
                    require(
                        type(entry[key]) is bool, "verify the access classifications"
                    )
                    access[key] = entry[key]
            for key in ("city", "modification", "unitBasis"):
                if key in entry:
                    require(isinstance(entry[key], str), "check jurisdiction and units")
                    (fact if key == "unitBasis" else access)[key] = entry[key]
            require(
                entry.get("footprintConfirmed") is True
                and access.get("accessPointsConfirmed") is True,
                "verify the entire rectangular area and both access locations",
            )
            require(
                not ({"separationUm", "diagonalUm", "measured"} & entry.keys()),
                "measure the diagonal and separation from the IFC",
            )
            errors = [
                entry.get(key) for key in ("diagonalErrorUm", "separationErrorUm")
            ]
            require(
                all(type(e) is int and e >= 0 for e in errors),
                "verify absolute distance errors",
            )
            area = products[guid]
            require(
                area.is_a("IfcSpace")
                and area.PredefinedType == "USERDEFINED"
                and area.ObjectType == "FireServedArea",
                "identify the served-area survey",
            )
            points = entry.get("accessPoints")
            require(
                isinstance(points, list)
                and len(points) == 2
                and all(isinstance(key, str) for key in points)
                and len(set(points)) == 2,
                "identify two distinct access markers",
            )
            region = box(area, scale, context)
            width, depth = region[4:6]
            positions = []
            for key in [guid, *points]:
                obj = products[key]
                require(
                    not any(
                        getattr(obj, link, ())
                        for link in (
                            "HasOpenings",
                            "IsDecomposedBy",
                            "IsNestedBy",
                            "IsTypedBy",
                        )
                    ),
                    "resolve openings, components and inherited definitions",
                )
                if key == guid:
                    continue
                require(
                    obj.is_a("IfcBuildingElementProxy")
                    and obj.PredefinedType == "USERDEFINED"
                    and obj.ObjectType == "FireAccessPoint",
                    "identify the access marker",
                )
                x, y, z = local_box(region, boxes[key])[:3]
                require(
                    z == 0
                    and 2 * abs(x) <= width
                    and 2 * abs(y) <= depth
                    and (2 * abs(x) == width or 2 * abs(y) == depth),
                    "locate each access point on the served-area boundary in the survey plane",
                )
                positions.append((x, y))
            (x, y), (u, v) = positions
            require((x, y) != (u, v), "resolve coincident access locations")
            diagonal, de = distance(width, depth, errors[0])
            separation, se = distance(x - u, y - v, errors[1])
            access.update(
                diagonalUm=diagonal,
                diagonalErrorUm=de,
                separationUm=separation,
                separationErrorUm=se,
            )
            fact.update(footprintConfirmed=True, coverageConfirmed=True)
            trace.update(
                accessPoints=points, diagonalUm=diagonal, separationUm=separation
            )
        except (AttributeError, ValueError, KeyError, IndexError, TypeError) as exc:
            trace["problem"] = str(exc)
    return facts, traces
