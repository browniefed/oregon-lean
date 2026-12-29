"""Synthetic fire-access and structural IFC variations with opposite verdicts."""


def _value(model, step, value):
    model[step].NominalValue.wrappedValue = value


def _flatten_grade(model):
    """Keep every longitudinal grade segment at or below 9% (clearing 10% and 15%)."""
    model[17].Coordinates = [3000.0, 4000.0, 450.0]
    model[18].Coordinates = [3000.0, 5000.0, 360.0]
    model[19].Coordinates = [3000.0, 15000.0, 0.0]


def cases(load):
    """Yield distinct (name, model, manifest) fire and structural variations."""
    from ifcopenshell.util.element import remove_deep2

    # Overhead duct drops below the 13 ft 6 in (4114.8 mm) fire road clearance.
    m, a = load("fire-height")
    m[37].Coordinates = [0.0, 1100.0, 3900.0]
    yield "low-fire-clearance", m, a

    # Roadway narrows so clear lane beside the obstruction is 5.5 m (< 20 ft).
    m, a = load("fire-width")
    m[44].XDim = 12000.0
    yield "narrow-fire-road", m, a

    # 600 ft dead end at 25 ft width, one-sided signing, and a narrow rolling gate.
    m, a = load("fire")
    m[14].YDim = 182880.0
    a["fireAccess"][m[10].GlobalId]["signs"] = [m[30].GlobalId]
    remove_deep2(m, m[40])
    m[54].XDim = 5500.0
    m[57].Coordinates = [0.0, 100000.0, 0.0]
    m[60].OperationType = "ROLLINGUP"
    m[64].XDim = 5500.0
    m[67].Coordinates = [5500.0, 100000.0, 0.0]
    yield "long-dead-end-fire", m, a

    # Roadway widens to 8.2 m (~26.9 ft) to clear the 26 ft hydrant width minimum.
    m, a = load("fire")
    m[14].XDim = 8200.0
    yield "wide-hydrant-road", m, a

    # Gentle access profiles (<= 9% grade) for Portland and Yamhill County limits.
    for name, manifest_name in (
        ("gentle-pdx-grade", None),
        ("gentle-yamhill-grade", "grade.yamhill"),
    ):
        m, a = load("grade", manifest_name)
        _flatten_grade(m)
        yield name, m, a

    # Opposite repair outcomes: failed snow review, verified critical repair,
    # sufficient footing receiver capacity, and demand within reduced capacity.
    m, a = load("repair")
    _value(m, 108, False)
    _value(m, 109, True)
    _value(m, 324, 9500.0)
    _value(m, 522, 21.0)
    yield "repaired-members", m, a

    # Second roofing layer weighs 4.0 lb/ft2 (> 3.0 lb/ft2 exception limit).
    m, a = load("roofing")
    m[13].WeightValue = 1.81436948
    yield "heavy-roof-layer", m, a
