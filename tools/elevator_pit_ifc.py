"""Restricted IFC4 survey for adjacent elevator pit guards (Oregon Table 2-L 2.2.3.1)."""

from fractions import Fraction
from math import isfinite

if __package__:
    from .building_ifc import base_fact, box, require
else:
    from building_ifc import base_fact, box, require


def _exact(value):
    if isinstance(value, bool):
        raise TypeError("expected numeric coordinate")
    if isinstance(value, (int, Fraction)):
        return Fraction(value)
    if isinstance(value, float) and isfinite(value):
        return Fraction(str(value))
    raise ValueError("expected finite numeric coordinate")


def _bounds(solid):
    """Convert a building_ifc.box() tuple to exact world AABB (x0, x1, y0, y1, z0, z1)."""
    require(
        isinstance(solid, (tuple, list)) and len(solid) == 7,
        "expected a 7-tuple box from building_ifc.box()",
    )
    x, y, z, turns, width, depth, height = solid
    require(type(turns) is int, "expected integer quarter-turns")
    x, y, z = _exact(x), _exact(y), _exact(z)
    width, depth, height = _exact(width), _exact(depth), _exact(height)
    require(min(width, depth, height) > 0, "nonpositive box dimension")
    if turns % 2:
        width, depth = depth, width
    half_x, half_y = width / 2, depth / 2
    return (x - half_x, x + half_x, y - half_y, y + half_y, z, z + height)


def _overlaps_xy(a, b):
    return a[0] < b[1] and a[1] > b[0] and a[2] < b[3] and a[3] > b[2]


def _overlaps_3d(a, b):
    return _overlaps_xy(a, b) and a[4] < b[5] and a[5] > b[4]


def _measure_exact(pair, guard, boxes):
    """Validate two adjacent pit boxes, one full-edge guard, and all other boxes.

    Returns exact Fraction values (height_um, higher_floor_um, lower_floor_um,
    guard_bottom_um, guard_top_um).
    """
    require(
        isinstance(pair, (list, tuple)) and len(pair) == 2,
        "expected a list of two pit box tuples",
    )
    require(isinstance(boxes, dict), "expected a dict of other boxes")

    p1, p2 = _bounds(pair[0]), _bounds(pair[1])
    g = _bounds(guard)

    ox_lo, ox_hi = max(p1[0], p2[0]), min(p1[1], p2[1])
    oy_lo, oy_hi = max(p1[2], p2[2]), min(p1[3], p2[3])
    require(not (ox_hi > ox_lo and oy_hi > oy_lo), "pit volumes overlap in plan")

    if oy_hi > oy_lo and ox_hi <= ox_lo:
        n_idx, t_idx = 0, 2
        edge_lo, edge_hi = oy_lo, oy_hi
    elif ox_hi > ox_lo and oy_hi <= oy_lo:
        n_idx, t_idx = 2, 0
        edge_lo, edge_hi = ox_lo, ox_hi
    else:
        raise ValueError("pits do not share a common edge")

    lo_pit, hi_pit = (p1, p2) if p1[n_idx + 1] <= p2[n_idx] else (p2, p1)
    lo_n0, lo_n1 = lo_pit[n_idx], lo_pit[n_idx + 1]
    hi_n0, hi_n1 = hi_pit[n_idx], hi_pit[n_idx + 1]
    gap = hi_n0 - lo_n1

    lower_floor = min(p1[4], p2[4])
    higher_floor = max(p1[4], p2[4])
    common_top = min(p1[5], p2[5])
    require(common_top > higher_floor, "pit volumes do not overlap vertically")

    gn0, gn1 = g[n_idx], g[n_idx + 1]
    gt0, gt1 = g[t_idx], g[t_idx + 1]
    gz0, gz1 = g[4], g[5]

    if gap == 0:
        seam = lo_n1
        require(
            gn0 <= seam <= gn1 and lo_n0 < gn0 and gn1 < hi_n1,
            "guard must sit along the common pit edge within the two pits",
        )
    else:
        require(
            gn0 == lo_n1 and gn1 == hi_n0,
            "separated pits must be flush against opposite faces of the guard",
        )

    require(gn1 - gn0 <= gt1 - gt0, "guard thickness exceeds its length along the edge")
    require(
        gt0 <= edge_lo and gt1 >= edge_hi,
        "guard does not span the full common edge",
    )
    require(
        gz0 <= higher_floor,
        "guard starts above the higher pit floor",
    )
    height = gz1 - higher_floor
    require(height > 0, "guard does not extend above the higher pit floor")

    pit_max_top = max(p1[5], p2[5])
    for other_raw in boxes.values():
        other = _bounds(other_raw)
        require(not _overlaps_3d(other, g), "other solid overlaps guard")
        require(
            not _overlaps_3d(other, p1) and not _overlaps_3d(other, p2),
            "other solid intrudes into pit volume",
        )
        if _overlaps_xy(other, g) and other[5] > higher_floor:
            require(
                other[4] != gz1 and other[4] >= pit_max_top,
                "other solid interferes along or above guard",
            )

    return height, higher_floor, lower_floor, gz0, gz1


def elevator_pits(entries, products, boxes, scale, context, surveyed):
    """Extract guard height measurements for nominated adjacent elevator pit surveys."""
    require(
        isinstance(entries, dict) and set(entries) <= products.keys(),
        "unknown pit guard",
    )
    results, details = [], {}
    for guard_id, entry in sorted(entries.items()):
        require(isinstance(entry, dict), "expected manifest object per guard")
        detail = {"pits": entry.get("pits")}
        details[guard_id] = detail
        record = {
            key: entry.get(key)
            for key in (
                "unitBasis",
                "installationConfirmed",
                "recordConfirmed",
                "guardMaterial",
                "openingSurveyComplete",
                "perforated",
                "largestOpeningUm",
                "accessDoor",
                "doorSelfClosing",
                "higherFloorConfirmed",
                "lowestTopConfirmed",
            )
        }
        record["recordRef"] = entry.get("source")
        try:
            require(
                guard_id in products
                and guard_id in boxes
                and products[guard_id].is_a("IfcRailing")
                and products[guard_id].PredefinedType == "GUARDRAIL",
                "identify the guard as an IfcRailing with PredefinedType GUARDRAIL",
            )
            pits = entry.get("pits")
            require(
                isinstance(pits, list) and len(pits) == 2 and len(set(pits)) == 2,
                "identify two distinct elevator pit IfcSpace GlobalIds",
            )
            pair = []
            for pit_id in pits:
                require(
                    pit_id in products and products[pit_id].is_a("IfcSpace"),
                    "unknown elevator pit IfcSpace GlobalId",
                )
                space = products[pit_id]
                require(
                    space.PredefinedType == "USERDEFINED"
                    and space.ObjectType == "ElevatorPit",
                    "pit space must be USERDEFINED with ObjectType ElevatorPit",
                )
                pair.append(box(space, scale, context))
            other_boxes = {k: v for k, v in boxes.items() if k != guard_id}
            height, higher_floor, lower_floor, g_bot, g_top = _measure_exact(
                pair, boxes[guard_id], other_boxes
            )
            measured = int(height)
            rounding = int(height != measured)
            error = entry.get("uncertainty")
            uncertainty = (
                error + rounding if type(error) is int and error >= 0 else None
            )
            detail.update(
                higherFloorUm=str(higher_floor),
                lowerFloorUm=str(lower_floor),
                guardBottomUm=str(g_bot),
                guardTopUm=str(g_top),
                roundingUm=rounding,
            )
            record.update(guardPresent=True, adjacentPit=True)
            if uncertainty is not None:
                record["topAboveHigherFloorUm"] = {
                    "value": measured,
                    "error": uncertainty,
                }
        except (ValueError, TypeError, KeyError, AttributeError, IndexError) as exc:
            detail["problem"] = str(exc)
        confirmed = (
            surveyed
            and entry.get("footprintConfirmed") is True
            and "problem" not in detail
        )
        for rule in ("elevatorPitMaterial", "elevatorPitOpenings", "elevatorPitHeight"):
            fact = base_fact(entry, guard_id, rule, "determination", confirmed)
            fact["elevatorPitReview"] = record
            results.append(fact)
    return results, details
