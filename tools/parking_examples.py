"""Synthetic accessible-parking IFC variations with verdicts opposite to the fixtures."""


def cases(load):
    """Yield distinct (name, model, manifest) federal and Oregon parking examples."""
    from ifcopenshell.util.element import remove_deep2

    # Restriped lot: five ordinary stalls, with the aisle, signs and van route removed.
    # Neither the federal nor the Oregon minimum number of designated stalls is met.
    m, a = load("ada")
    for key in ("spaces", "parkingAisles", "adaAisles"):
        del a[key]
    for step in (10, 20):
        m[step].ObjectType = "Standard"
    m[900].RelatedObjects = [m[i] for i in (10, 20, 70, 80, 90)]
    for step in (30, 40, 60, 100, 110, 120):
        remove_deep2(m, m[step])
    yield "undesignated-lot", m, a

    # Count-only Oregon inventory of a lot whose five stalls are all designated:
    # two van stalls, but only one of them reserved for wheelchair users.
    m, a = load("ada")
    for key in ("spaces", "parkingAisles", "adaFacilities", "adaAisles"):
        del a[key]
    m[70].ObjectType = "VanAccessible"
    m[80].ObjectType = m[90].ObjectType = "Accessible"
    yield "all-accessible-lot", m, a

    # The shared aisle is striped 5 ft (1524 mm) wide beside an 8 ft van stall.
    m, a = load("ada")
    m[44].XDim = 1524.0
    m[17].Coordinates = [-2133.6, 0.0, 0.0]
    m[27].Coordinates = [1981.2, 0.0, 0.0]
    yield "five-foot-van-aisle", m, a

    # Federal-only review: the aisle stops 600 mm short of the stalls it serves.
    m, a = load("ada")
    for key in ("parkingLots", "spaces", "parkingAisles"):
        del a[key]
    m[44].YDim = 5400.0
    yield "short-aisle", m, a

    # Angled van stall whose aisle lies on the driver side.
    m, a = load("ada")
    a["adaAisles"][m[40].GlobalId]["stalls"][m[20].GlobalId].update(
        angled=True, passengerSide="+X"
    )
    yield "driver-side-van", m, a

    # Beam over the van route raised to 2500 mm, above the 98 in (2489.2 mm) minimum.
    m, a = load("ada")
    m[37].Coordinates = [2400.0, 6000.0, 2500.0]
    yield "clear-van-route", m, a

    # Van stall sign shows the symbol but lacks the "van accessible" legend.
    m, a = load("ada")
    a["adaAisles"][m[40].GlobalId]["stalls"][m[20].GlobalId]["vanLegend"] = False
    yield "missing-van-legend", m, a

    # Survey records that the marked aisle overlaps the vehicular way.
    m, a = load("ada")
    a["adaAisles"][m[40].GlobalId]["roadwayOverlap"] = True
    yield "aisle-in-roadway", m, a

    # Lone wheelchair-user-only stall with its aisle on the driver side.
    m, a = load("parking")
    del a["parkingLots"], a["spaces"]
    stalls = a["parkingAisles"][m[40].GlobalId]["stalls"]
    del stalls[m[10].GlobalId]
    stalls[m[20].GlobalId]["passengerSide"] = "+X"
    m[51].RelatedObjects = [m[20]]
    m[900].RelatedObjects = [m[20], m[40]]
    remove_deep2(m, m[10])
    yield "driver-side-aisle", m, a

    # Inspection finds loose gravel in the access aisle.
    m, a = load("surface")
    a["adaAisles"][m[20].GlobalId]["surface"].update(stable=False, firm=False)
    yield "gravel-aisle", m, a

    # Aisle paving sits 13 mm below the stall edge along the whole seam.
    m, a = load("surface")
    for step, z in ((75, 35.0), (76, 35.0), (77, 135.0), (78, 135.0)):
        m[step].Coordinates = [*m[step].Coordinates[:2], z]
    yield "aisle-lip", m, a

    # Drain slot in the aisle is 19 mm wide in the direction of travel.
    m, a = load("surface")
    m[54].YDim = 19.0
    yield "wide-drain-slot", m, a

    # Regraded 1:120 each way, with the parked vehicle 300 mm clear of the route.
    m, a = load("surface")
    for step, z in (
        (66, 24.0),
        (67, 50.0),
        (68, 74.0),
        (75, 24.0),
        (76, 24.0),
        (77, 74.0),
        (78, 74.0),
    ):
        m[step].Coordinates = [*m[step].Coordinates[:2], z]
    m[47].Coordinates = [-1440.0, 0.0, 0.0]
    yield "regraded-stall", m, a
