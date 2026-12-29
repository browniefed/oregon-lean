"""Reproducible synthetic IFC variations for manufactured dwelling duct checks."""


def cases(load, properties):
    """Yield distinct (name, model, manifest) synthetic manufactured-duct examples."""
    # Boundary measurement uncertainty and alternative support on Run 100 (requiresReview),
    # plus a masonry-block-supported run with an unsealed penetration on Run 200.
    m, a = load("md-ducts")
    properties(m, 110, SupportMethod="hangerBracket")
    run100 = a["manufacturedDuctReviews"][m[100].GlobalId]
    run100["geometryErrorUm"] = 500
    run100["errors"] = {
        "milliR": 100,
        "milliPerm": 50,
        "largestCollarUm": 500,
    }
    m[203].InnerRadius = 105.0
    m[205].Coordinates = [-2000.0, 700.0, 290.0]
    m[206].Coordinates = [2000.0, 700.0, 290.0]
    properties(
        m,
        210,
        ListedUL181=True,
        MilliR=8500,
        MilliPerm=800,
        SupportMethod="masonryBlock",
        Undamaged=True,
        PenetrationsSealed=False,
    )
    yield "md-duct-review", m, a

    # Overhead HVAC duct runs outside the under-floor scope of OMDISC §8-5 (inapplicable).
    m, a = load("md-ducts")
    m[105].Coordinates = [-2000.0, 0.0, 2800.0]
    m[106].Coordinates = [2000.0, 0.0, 2800.0]
    m[205].Coordinates = [-2000.0, 700.0, 2800.0]
    m[206].Coordinates = [2000.0, 700.0, 2800.0]
    for guid in (m[100].GlobalId, m[200].GlobalId):
        a["manufacturedDuctReviews"][guid]["underfloorHVAC"] = False
    yield "md-duct-overhead", m, a
