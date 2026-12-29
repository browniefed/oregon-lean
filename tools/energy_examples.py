"""Synthetic energy IFC variations with verdicts opposite to the checked-in fixtures."""


def _value(model, step, value):
    model[step].NominalValue.wrappedValue = value


def cases(load, properties):
    """Yield distinct (name, model, manifest) synthetic energy examples."""
    # The envelope retest stays in the follow-up band and the owner now has the
    # sealing report. The deferred credit measures appear neither on the plans
    # nor in an approved attachment, and the COMcheck report keeps the roof
    # exception at "none" although no on-site renewables are elected.
    m, a = load("energy-forms")
    properties(m, 41, SubmittedOwner=True)
    properties(
        m,
        66,
        ApprovedAttachment=False,
        Comcheck=True,
        OnSite=False,
        ExceptionSetting="none",
        R01Selected=False,
    )
    yield "sealed-envelope-retest", m, a

    # A blower door test at 0.50 cfm/ft2 run by the contractor's own staff, with
    # an unsigned report.
    m, a = load("energy-forms")
    properties(m, 41, Independent=False, SignedDated=False)
    properties(m, 47, **{"Test.FlowMilliCfm": 5000000, "Test.RateMicroCfmFt2": 500000})
    yield "leaky-envelope-test", m, a

    # A 10,000 ft2 building on the air barrier verification route with the
    # periodic inspections completed.
    m, a = load("energy-forms")
    properties(m, 41, Path="barrier", Inspections=True)
    yield "inspected-air-barrier", m, a

    # A submittal citing the Oregon electrical code but an unapproved alternate
    # ventilation standard and three provisions Oregon omits. The workshop is
    # entered as semiheated without official approval, the envelope test reads
    # 0.35 cfm/ft2 with its report on file, and a 25-credit renewable claim is
    # supported by the 11 kW array but exceeds three fifths of a 40-credit
    # requirement.
    m, a = load("energy-project")
    properties(
        m,
        308,
        AlternateApproved=False,
        ElectricalBasis="OESC",
        ReliesCompressed=True,
        ReliesRenewables=True,
        ReliesOnSite=False,
        UsesAdjustmentE=True,
    )
    properties(m, 314, Classification="semiheated", OfficialApproved=False)
    properties(m, 321, LeakageMicroCfmFt2=350000, ReportSubmitted=True)
    properties(m, 328, ClaimedMilliCredits=25000, RequiredMilliCredits=40000)
    yield "omitted-energy-references", m, a

    # Two small arrays totalling 2.2 kW on a 25,000 ft2 project that needs 2.5 kW.
    m, a = load("energy-project")
    _value(m, 330, 1000.0)
    _value(m, 333, 1.2)
    yield "undersized-solar-array", m, a

    # Room 50 moves to a house panel, leaving the electrical system dedicated to
    # the two computer rooms with an affirmative power review. The design drops
    # the voltage drop provision, and 48 earned credits support the receptacle
    # control exception.
    m, a = load("energy-systems")
    m[112].RelatedBuildings = [m[30], m[40]]
    a["energySystemReviews"]["power"][m[110].GlobalId]["sections"] = [
        m[30].GlobalId,
        m[40].GlobalId,
    ]
    _value(m, 214, False)
    _value(m, 235, 8)
    _value(m, 284, True)
    yield "dedicated-data-power", m, a

    # The service entry lock is not approved, the design relies on the computer
    # room and power alternatives Oregon excludes, the cooling review records a
    # deficiency, the receptacle controller does not switch automatically, and
    # 41 earned credits leave no surplus for the monitoring exceptions.
    m, a = load("energy-systems")
    properties(m, 200, Approved=False)
    properties(m, 210, UsesComputerPath=True, UsesPowerAlternative=True)
    _value(m, 235, 1)
    properties(m, 240, Automatic=False)
    _value(m, 274, False)
    yield "manual-receptacle-control", m, a

    # A heat pump first stage with 6.5 kW of supplemental heat. Both test zone
    # outlets read zero flow, the apartment recovery unit does not treat outdoor
    # air, and one radiant spot is enlarged to 96 m2 with its control path
    # failing review.
    m, a = load("energy-hvac")
    properties(m, 200, SupplementalW=6500, PumpFirst=True)
    _value(m, 243, 0)
    a["energyHVACReviews"]["zone"][m[30].GlobalId]["outletErrorsMlps"][
        m[50].GlobalId
    ] = 0
    properties(m, 250, OutdoorRecovery=False)
    properties(m, 270, ControlVerified=False)
    m[104].XDim = 12000.0
    m[104].YDim = 8000.0
    yield "oversized-supplemental-heat", m, a

    # Equipment selected from Table 6.8.1-2, and a ventilation system shared by
    # two apartments that failed its separate review.
    m, a = load("energy-hvac")
    properties(m, 200, SelectionTable="6.8.1-2")
    m[142].RelatedBuildings = [m[60], m[70]]
    a["energyHVACReviews"]["dwelling"][m[60].GlobalId]["air"]["sections"].append(
        m[70].GlobalId
    )
    properties(m, 250, SharedVerified=False)
    yield "rejected-shared-ventilation", m, a

    # A like-for-like 40 W interior relamp whose control review found a
    # deficiency, with every fixture at 50 lm/W and the dwelling area left out
    # of the building area calculation. The 12 W exterior replacement keeps both
    # earlier control functions but exceeds the 9 W original and 10 W allowance.
    m, a = load("energy-lighting")
    properties(m, 118, ControlsVerified=False)
    _value(m, 120, 40.0)
    _value(m, 168, 500.0)
    _value(m, 173, "PRIVATE-clock,PRIVATE-dim")
    _value(m, 176, 12.0)
    properties(m, 187, Included=False)
    yield "relamped-suite", m, a

    # The interior work creates a new space with an affirmative review, and the
    # exterior calculation counts the general site allowance.
    m, a = load("energy-lighting")
    properties(m, 118, CreatesSpace=True, SpaceVerified=True)
    properties(m, 129, UsesBaseSite=True)
    yield "verified-new-space", m, a

    # Automatic response restored and the second fan trimmed to 450 W at half
    # flow, but the controller is programmed to 1.2 m3/s against a 5 m3/s design
    # and the mechanical ventilation review found a deficiency.
    m, a = load("garage")
    properties(m, 200, AutomaticControl=True, MechanicalVerified=False)
    _value(m, 304, 1.2)
    _value(m, 613, 450.0)
    yield "high-garage-setback", m, a

    # One control system serves both the north and south garage sections.
    m, a = load("garage")
    m[112].RelatedBuildings = [m[10], m[11]]
    a["garageReviews"][m[10].GlobalId]["controls"]["sections"].append(m[11].GlobalId)
    yield "shared-garage-controls", m, a

    # One more credit brings the office schedule to the 43 required in zone 4C,
    # reviewed under the general table and under the office check.
    m, a = load("credits")
    _value(m, 16, 19)
    yield "full-credit-schedule", m, a

    m, a = load("credits", "credits.office")
    _value(m, 16, 19)
    yield "full-office-credits", m, a
