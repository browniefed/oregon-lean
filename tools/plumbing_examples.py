"""Synthetic plumbing IFC variations with verdicts opposite to the checked-in fixtures."""


def _value(model, step, value):
    model[step].NominalValue.wrappedValue = value


def cases(load, properties):
    """Yield distinct (name, model, manifest) plumbing variations."""
    # Straight two-way cleanout extension extended to 1000 mm (> 36 in limit).
    m, a = load("extension")
    m[16].Coordinates = [0.0, 0.0, 1000.0]
    yield "long-cleanout-extension", m, a

    # A 3 in cleanout needs 24 in (609.6 mm) front clearance while the surveyed front
    # space is 500 mm, and duct D-104 drops to 400 mm (< 18 in) over the access route.
    m, a = load("cleanout")
    _value(m, 52, 3000)
    m[37].Coordinates = [0.0, 1600.0, 400.0]
    yield "cramped-cleanout", m, a

    # Duct D-104 drops to 400 mm (< 18 in) above the underfloor cleanout access path.
    m, a = load("cleanout-height")
    m[37].Coordinates = [0.0, 1100.0, 400.0]
    yield "low-cleanout-height", m, a

    # Cleanout access corridor narrows to 2200 mm around the 1000 mm duct, leaving
    # 600 mm (< 30 in) clear width on each side.
    m, a = load("cleanout-width")
    m[44].XDim = 2200.0
    yield "narrow-cleanout-width", m, a

    # Steel nail plate widened to 110 mm (40 mm margin past each pipe edge >= 38 mm SI)
    # but thinned to 1.0 mm (< 1.2 mm SI), mounted flush to the +Y framing face.
    m, a = load("shield", "shield.plumbing")
    m[34].XDim = 110.0
    m[34].YDim = 1.0
    m[37].Coordinates = [0.0, 70.5, 0.0]
    yield "thin-nail-plate", m, a

    # Curbed shower retest: 1.75 gpm body spray at 80 psi, uncertified flow reducer
    # paired with a separate shower valve, 40 mm curb, 540 mm door opening, and a
    # 16 min flood test at 45 mm depth that leaked and did not test both clamp faces.
    m, a = load("showers")
    _value(m, 23, 1750)
    properties(
        m,
        40,
        Asse1062=False,
        SeparateValve=True,
        DurationSeconds=960,
        BothFaces=False,
        Watertight=False,
    )
    m[42].LengthValue = 40.0
    m[43].LengthValue = 540.0
    m[44].LengthValue = 45.0
    yield "curbed-shower-retest", m, a

    # Curbless shower receptor tested without a verified temporary dam or barrier.
    m, a = load("showers")
    properties(m, 40, HasCurb=False, TemporaryBarrierVerified=False)
    m[45].Quantities = [m[43], m[44]]
    m.remove(m[42])
    m[44].LengthValue = 52.0
    del a["showerReviews"][m[16].GlobalId]["errors"]["CurbDepthUm"]
    yield "unverified-curbless-barrier", m, a
