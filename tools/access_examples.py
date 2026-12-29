"""Synthetic appliance access, guard, pit and shield variations with opposite verdicts."""


def _value(model, step, value):
    model[step].NominalValue.wrappedValue = value


def cases(load):
    """Yield distinct (name, model, manifest) mechanical access variations."""
    from ifcopenshell.util.element import remove_deep2

    # A 500 mm wide, 1500 mm tall attic passage over a 500 mm deck, reached through
    # a 700 mm by 500 mm hatch. The low profile keeps the ordinary 6096 mm length cap.
    m, a = load("attic")
    m[43].Depth = 1500.0
    m[44].XDim = 500.0
    m[54].YDim = 500.0
    m[64].XDim = 700.0
    m[64].YDim = 500.0
    m[67].Coordinates = [-4650.0, 0.0, -100.0]
    yield "cramped-attic-passage", m, a

    # A duct crosses the full-width attic passage 700 mm above the deck.
    m, a = load("attic")
    m[34].XDim = 200.0
    m[34].YDim = 1000.0
    m[37].Coordinates = [0.0, 0.0, 700.0]
    yield "duct-across-attic-passage", m, a

    # Underfloor passage linings stop 80 mm above the adjoining grade, behind a
    # 500 mm by 700 mm access door.
    m, a = load("underfloor")
    m[63].Depth = 700.0
    m[64].YDim = 500.0
    m[73].Depth = 480.0
    m[83].Depth = 480.0
    yield "short-underfloor-lining", m, a

    # The duct is rerouted clear of the control-side working space.
    m, a = load("service-area")
    m[37].Coordinates = [2900.0, 2000.0, 900.0]
    yield "clear-service-area", m, a

    # The duct is moved beyond the control-side survey.
    m, a = load("service-width")
    m[37].Coordinates = [3300.0, 3000.0, 900.0]
    yield "clear-control-side", m, a

    # Replacement no longer removes an unrelated duct and the opening switch now
    # controls the light at the appliance, but the hatch is 100 mm narrower than
    # the unit.
    m, a = load("access")
    _value(m, 20310, False)
    m[902].RelatedElement = m[80]
    m[64].YDim = 700.0
    yield "narrow-attic-hatch", m, a

    # The dwelling compartment door is 50 mm narrower than the unit.
    m, a = load("dwelling-access")
    m[64].YDim = 550.0
    yield "narrow-compartment-door", m, a

    # No guard at the roof edge beside the unit and hatch.
    m, a = load("guard")
    for step in (50, 60):
        remove_deep2(m, m[step])
    for survey in a["guardSurveys"]:
        survey["rails"] = []
    yield "unguarded-roof-edge", m, a

    # A 967 mm guard whose bottom strip leaves a 600 mm opening above the roof.
    m, a = load("guard")
    m[57].Coordinates = [0.0, 2950.0, 4600.0]
    m[67].Coordinates = [0.0, 2950.0, 4900.0]
    yield "low-open-guard", m, a

    # The unit sits 50 mm above the pit floor and 250 mm from one side, the west
    # lining rises 80 mm above grade and the soil separation is unverified.
    m, a = load("pit")
    m[27].Coordinates = [4000.0, 150.0, 50.0]
    m[53].Depth = 480.0
    a["appliancePits"][m[40].GlobalId]["soilSeparated"] = False
    yield "tight-pit", m, a

    # The unit is shifted 40 mm to leave 800 mm at its control side.
    m, a = load("pit")
    m[27].Coordinates = [4040.0, 0.0, 76.0]
    yield "shifted-pit-unit", m, a

    # A 1.0 mm shield plate ending 42 mm above the sole plate.
    m, a = load("shield")
    m[33].Depth = 80.0
    m[34].YDim = 1.0
    m[37].Coordinates = [0.0, 70.5, 0.0]
    yield "thin-short-shield", m, a
