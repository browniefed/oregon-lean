"""Synthetic mechanical IFC variations with verdicts opposite to the checked-in fixtures."""


def _value(model, step, value):
    model[step].NominalValue.wrappedValue = value


def cases(load, properties):
    """Yield distinct (name, model, manifest) synthetic mechanical examples."""
    for segment in ("upstream", "downstream", "mixed"):
        m, a = load("records")
        # Isolate one reviewed LP-gas record and keep its test readings unchanged.
        del a["mechanicalRecords"][m[100].GlobalId]
        properties(m, 203, LpGas=True, FirstStageConfirmed=True, LpSegment=segment)
        yield "lp-gas-" + segment, m, a

    # A boiler with electric backup heat whose paperwork is deficient but whose
    # site corrections are complete: calibrated lab, serial number, input within
    # range, seismic anchorage, bottom raised to the utility level, no breakaway
    # wall penetration.
    m, a = load("equipment")
    m[27].Coordinates = [0.0, 0.0, -200.0]
    properties(
        m,
        200,
        **{
            "Program.ListedForUse": False,
            "Program.TestsArchived": False,
            "Program.PlantInspected": False,
            "Program.ConflictsDisclosed": False,
            "Program.CalibrationCurrent": True,
            "Program.TrainedSupervision": False,
            "Plate.Serial": True,
            "Plate.ElectricHeat": True,
            "Plate.CombustibleClearances": True,
            "Plate.HourlyRating": False,
            "Component.Blower.Amps": False,
            "Component.Blower.Watts": False,
            "Fuel.AltitudeSuitable": False,
            "Fuel.ConversionApproved": False,
            "Fuel.InputW": 38000,
            "Site.ApprovedRestraint": False,
            "Site.Corrected": False,
            "Site.WindInstalled": False,
            "Site.SeismicInstalled": True,
            "Site.ThroughBreakaway": False,
        },
    )
    yield "relabeled-boiler", m, a

    # A welded gas main tested at the low-pressure values with a visible gauge
    # drop, and a hood system that is not approved.
    m, a = load("records")
    _value(m, 107, False)
    _value(m, 205, True)
    _value(m, 212, 1900)
    _value(m, 214, True)
    yield "welded-gas-test", m, a

    # A hydrogen appliance room opening to a parking garage through two doors
    # without a vestibule. The manual is on site, served areas are marked and
    # the sliding drawer now keeps the listed clearance.
    m, a = load("installation")
    m[37].Coordinates = [1400.0, 0.0, 400.0]
    properties(
        m,
        70,
        ManualOnSite=True,
        IdentifiesAreas=True,
        Doorways=2,
        BuildingProtection=False,
        RestrictedArea=True,
        OpenHazard=True,
        Hydrogen=True,
        GarageScope=True,
        VentilationPath="absent",
    )
    yield "garage-plant-room", m, a

    # A boiler in a hazardous care-occupancy storage closet: hazard listing and
    # barrier are in order, the enclosure listing and care review are not.
    m, a = load("location")
    properties(m, 1000, RoomUse="storageCloset", Hazardous=True, CareCondition=True)
    properties(
        m,
        5000,
        OtherLocationRules=False,
        HazardListed=True,
        HazardApproved=True,
        ApprovedBarrier=True,
        EnclosureListed=False,
        CareVerified=False,
    )
    yield "storage-closet-boiler", m, a

    # A listed and labeled outdoor boiler drawing all combustion air outdoors.
    m, a = load("location")
    m[67].Coordinates = [10000.0, -600.0, 2000.0]
    properties(m, 1000, RoomUse="outdoor")
    properties(m, 5000, OutdoorListed=True, OutdoorLabeled=True)
    yield "outdoor-air-boiler", m, a

    # A wood truss cut without framing review but with written concurrence and
    # verified reserve; a steel-framed floor with both penetrations protected.
    m, a = load("structure")
    properties(
        m,
        100,
        NoWeakening=False,
        FinalConditionSafe=True,
        WoodFramingVerified=False,
        ManufacturerPermits=False,
        DesignerConsidered=False,
        WrittenConcurrence=True,
        CapacityVerified=True,
        AvailableN=1200,
    )
    properties(m, 400, Framing="steel", DesignerPrescribed=True)
    _value(m, 604, True)
    yield "truss-concurrence", m, a

    # Nonstructural cold-formed framing cut without the AISI S220 review.
    m, a = load("structure")
    properties(m, 400, Framing="coldNonstructural", S220Verified=False)
    yield "cold-formed-partition", m, a

    # Electrical, plumbing and wall reviews accepted; energy and gas
    # installation reviews record deficiencies.
    m, a = load("interfaces")
    _value(m, 308, False)
    _value(m, 323, False)
    _value(m, 353, True)
    _value(m, 416, True)
    _value(m, 436, True)
    yield "accepted-connections", m, a

    # The overhead unit is raised above the vehicle openings, the floor unit's
    # pilot sits 400 mm above the floor and the outdoor pad is 60 mm thick.
    m, a = load("mounting")
    m[27].Coordinates = [4000.0, 0.0, 3200.0]
    m[87].Coordinates = [-4000.0, 0.0, 400.0]
    m[97].Coordinates = [15000.0, 0.0, 60.0]
    m[103].Depth = 60.0
    yield "raised-overhead-unit", m, a

    # Lead pipe on a continuous cradle, with one unapproved attachment and one
    # seismic brace that was designed but not installed.
    m, a = load("supports")
    properties(m, 100, Material="lead", Continuous=True)
    _value(m, 414, False)
    _value(m, 516, False)
    yield "lead-cradle", m, a

    # A vertical PEX riser with a mid-story guide in its only story.
    m, a = load("supports")
    for step in (16, 25, 26, 43, 53):
        point = m[step]
        point.Coordinates = [0.0, 0.0, point.Coordinates[0]]
    properties(m, 100, **{"MidStory.Main": True})
    a["pipeRuns"][m[80].GlobalId].update(stories=["Main"], storyInventoryConfirmed=True)
    yield "guided-riser", m, a

    # An 80 m2 hydrogen room: low louver operable and only 60 mm tall, high
    # opening 400 mm below the ceiling, ignition source in the ceiling band and
    # generation above the rate allowed for the floor area.
    m, a = load("hydrogen")
    m[24].YDim = 16000.0
    m[34].XDim = 16000.0
    m[47].Coordinates = [0.0, 2600.0, 2600.0]
    m[53].Depth = 60.0
    m[67].Coordinates = [2000.0, 0.0, 2650.0]
    room = a["hydrogenRooms"][m[20].GlobalId]
    room["low"]["fixedOpen"] = False
    room["generatorRatings"][m[70].GlobalId] = 7000000
    yield "oversized-hydrogen-room", m, a

    # The low louver is widened until its net free area matches the room volume.
    m, a = load("hydrogen")
    m[54].XDim = 3200.0
    yield "wide-low-louver", m, a

    # The engineered hydrogen ventilation alternative was reviewed but not approved.
    m, a = load("hydrogen", "hydrogen.engineered")
    m[20].Description = "Engineered ventilation alternative"
    a["hydrogenRooms"][m[20].GlobalId]["approved"] = False
    yield "unapproved-hydrogen-design", m, a

    # Five refrigerant risers with each selected shaft route's verdict reversed.
    m, a = load("refrigerant")
    _value(m, 115, True)
    _value(m, 214, False)
    _value(m, 315, 2400000)
    _value(m, 415, True)
    _value(m, 516, False)
    _value(m, 520, False)
    yield "revised-refrigerant-risers", m, a
