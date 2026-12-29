"""Synthetic residential duct and heating appliance access variations with opposite verdicts."""


def _value(model, step, value):
    model[step].NominalValue.wrappedValue = value


def _ducts(m):
    # Short route: the second segment grows until both total 3100 mm.
    m[144].XDim = 1600.0
    m[146].Coordinates = [2300.0, 1000.0, 0.0]
    # Attic route: a 6096 mm duct with the existing three markers at 3048 mm centers.
    m[224].XDim = 6096.0
    m[226].Coordinates = [3048.0, 2000.0, 0.0]
    m[273].Coordinates = [6096.0, 2000.0, 100.0]
    # Unvented crawlspace route: a 300 mm lap with unsealed seams.
    _value(m, 411, 300000)
    _value(m, 412, False)


def cases(load):
    m, a = load("ducts")
    _ducts(m)
    yield "duct-routes", m, a

    m, a = load("ducts26")
    _ducts(m)
    _value(m, 1306, False)  # The wrapped attic test measured the supply side only.
    yield "duct-routes26", m, a

    m, a = load("attic", "attic.residential")
    m[44].XDim = 550.0  # Without the full-width exception the 8 m passage is too long.
    m[54].YDim = 600.0
    m[64].XDim = 700.0
    m[64].YDim = 500.0
    yield "cramped-attic", m, a

    m, a = load("underfloor", "underfloor.residential")
    m[43].Depth = 750.0
    m[63].Depth = 700.0
    m[64].YDim = 500.0
    m[73].Depth = 480.0  # The north lining stops 80 mm above adjoining grade.
    yield "cramped-crawlspace", m, a

    m, a = load("access", "access.residential")
    m[902].RelatedElement = m[80]
    yield "attic-light", m, a

    m, a = load("home-access")
    m[902].RelatedElement = m[100]
    yield "remote-crawlspace-light", m, a

    m, a = load("service-area", "service-area.residential")
    m[37].Coordinates = [2700.0, 340.0, 900.0]
    yield "clear-attic-service", m, a
