"""Synthetic electrical room, door and working space variations with opposite verdicts."""


def _value(model, step, value):
    model[step].NominalValue.wrappedValue = value


def cases(load):
    """Yield distinct (name, model, manifest) electrical variations."""
    # A dual-listed fire exit device with a 400 mm push pad on a balanced 900 mm leaf
    # opening a full 90 degrees. The pad stays within the latch half of the leaf, which
    # leaves its active span short of half the leaf width. The room lighting is all on
    # the occupancy sensor and averages 100 lx (about 9.3 fc) at the floor.
    m, a = load("electrical")
    _value(m, 71, 90000)
    _value(m, 105, True)
    _value(m, 108, 400000)
    _value(m, 111, 14000)
    _value(m, 113, True)
    pad, reach, error = (
        m.createIfcPropertySingleValue(name, None, m.create_entity(kind, value), None)
        for name, kind, value in (
            ("PushPad", "IfcBoolean", True),
            ("ReachUm", "IfcInteger", 400000),
            ("ReachErrorUm", "IfcInteger", 0),
        )
    )
    m[100].HasProperties = [*m[100].HasProperties, pad, reach, error]
    a["openings"][m[50].GlobalId]["panicRequired"] = True
    _value(m, 134, False)
    _value(m, 142, 100.0)
    yield "short-push-pad", m, a

    # High voltage enclosure entered through a door with an ordinary lever set that is
    # left unlocked. Both lighting groups follow the automatic control and the floor
    # averages 100 lx, although the luminaires can be serviced clear of live parts.
    m, a = load("electrical", "electrical.high-voltage")
    _value(m, 103, "other")
    _value(m, 115, False)
    _value(m, 134, False)
    _value(m, 135, True)
    _value(m, 142, 100.0)
    yield "unlocked-vault", m, a

    # Unrelated duct D-104 rerouted 100 mm higher, above the 72 in zone over the panel.
    m, a = load("dedicated")
    m[37].Coordinates = [0.0, 0.0, 3700.0]
    yield "high-duct", m, a

    # The duct over the east end route is lifted to 2000 mm, restoring both end routes.
    # Wider enclosure doors project 1100 mm, leaving 509.6 mm in front of the open leaves.
    m, a = load("passages")
    m[87].Coordinates = [1500.0, 550.0, 2000.0]
    for profile, point, x in ((24, 27, -990.0), (34, 37, 990.0)):
        m[profile].YDim = 1100.0
        m[point].Coordinates = [x, 750.0, 0.0]
    yield "deep-leaves", m, a

    # The right enclosure door stops at 85 degrees, and duct D-104 crosses the working
    # space in front of the panel 900 mm above the floor.
    m, a = load("openings")
    _value(m, 62, 85000)
    m[37].Coordinates = [-400.0, 1100.0, 900.0]
    yield "blocked-panel-front", m, a

    # The rear duct sits 800 mm behind the dead-front assembly. The crawl hatch serving
    # EP-04 is framed at 700 mm by 500 mm.
    m, a = load("special")
    m[37].Coordinates = [0.0, -1100.0, 900.0]
    m[64].XDim = 700.0
    m[64].YDim = 500.0
    yield "tight-crawl-hatch", m, a

    # A duct 600 mm in front of the retained pre-1978 service leaves less than 30 in.
    m, a = load("service", "service.replacement")
    m[37].Coordinates = [0.0, 900.0, 900.0]
    yield "shallow-replacement", m, a
