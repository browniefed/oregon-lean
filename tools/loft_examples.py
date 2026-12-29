"""Synthetic sleeping loft, loft ladder and escape opening variations with opposite verdicts."""


def cases(load):
    m, a = load("escape")
    # The garden window opens, so the bedroom has one qualifying opening.
    a["escapeRooms"][m[10].GlobalId]["schedule"][m[20].GlobalId]["operable"] = True
    yield "egress-window", m, a

    m, a = load("ladder")
    m[37].Coordinates = [1000.0, 1200.0, 2100.0]  # Duct rerouted beside the loft.
    m[189].NominalValue.wrappedValue = 136000  # Fifth rung replaced with a rated one.
    yield "clear-loft", m, a

    m, a = load("loft")
    # A 3300 mm wide, 6.6 m2 deck in a 3300 by 2900 mm room.
    for step in (14, 24, 64):
        m[step].XDim = 3300.0
    m[64].YDim = 2900.0
    m[67].Coordinates = [0.0, 450.0, 0.0]
    # The low ceiling drops to 900 mm and the high zone covers more than half the deck.
    m[47].Coordinates = [-900.0, 0.0, 3300.0]
    m[54].XDim = 1800.0
    yield "oversized-loft", m, a

    m, a = load("ladder")
    # A site-built ladder at 68 degrees with uneven rungs and a narrow first rung.
    m[104].XDim = 300.0
    m[127].Coordinates = [0.0, 1756.0, 500.0]
    for step, y in zip(
        (107, 147, 167, 187, 207, 227), (1844.0, 1620.0, 1508.0, 1396.0, 1284.0, 1172.0)
    ):
        m[step].Coordinates = [0.0, y, m[step].Coordinates[2]]
    yield "uneven-ladder", m, a
