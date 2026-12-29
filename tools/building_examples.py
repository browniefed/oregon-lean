"""Reproducible synthetic IFC variations for otherwise inactive building checks."""

import hashlib
import json
from pathlib import Path

FIXTURES = Path(__file__).resolve().parent / "fixtures" / "building"


def _properties(model, step, **values):
    """Edit one occurrence set in a synthetic fixture. Preserve existing IFC types."""
    group = model[step]
    props = {p.Name: p for p in group.HasProperties}
    for key, value in values.items():
        if key in props:
            props[key].NominalValue.wrappedValue = value
        else:
            kind = {bool: "IfcBoolean", int: "IfcInteger", str: "IfcLabel"}[type(value)]
            props[key] = model.createIfcPropertySingleValue(
                key, None, model.create_entity(kind, value), None
            )
    group.HasProperties = list(props.values())


def _cases():
    import ifcopenshell
    from ifcopenshell.util.element import remove_deep2

    if __package__:
        from . import (
            access_examples,
            electrical_examples,
            energy_examples,
            loft_examples,
            manufactured_examples,
            mechanical_examples,
            parking_examples,
            plumbing_examples,
            residential_examples,
            site_examples,
        )
    else:
        import access_examples
        import electrical_examples
        import energy_examples
        import loft_examples
        import manufactured_examples
        import mechanical_examples
        import parking_examples
        import plumbing_examples
        import residential_examples
        import site_examples

    def load(name, manifest=None):
        return ifcopenshell.open(str(FIXTURES / (name + ".ifc"))), json.loads(
            (FIXTURES / ((manifest or name) + ".json")).read_text()
        )

    yield from loft_examples.cases(load)
    yield from parking_examples.cases(load)
    yield from energy_examples.cases(load, _properties)
    yield from access_examples.cases(load)
    yield from plumbing_examples.cases(load, _properties)
    yield from site_examples.cases(load)
    yield from mechanical_examples.cases(load, _properties)
    yield from electrical_examples.cases(load)
    yield from residential_examples.cases(load)
    yield from manufactured_examples.cases(load, _properties)

    m, a = load("door-tested")
    _properties(m, 100, HardwareHeightUm=1230000, ClosingMs=4800, OpeningForce=22500)
    yield "heavy-fast-door", m, a
    for name, ms in (("spring-door", 1700), ("fast-spring", 1300)):
        m, a = load("door-tested")
        _properties(
            m,
            100,
            CloserType="spring",
            TestStartDegrees=70,
            TestEndDegrees=0,
            ClosingMs=ms,
        )
        yield name, m, a

    m, a = load("lift-power")
    _properties(
        m,
        100,
        RemoteProvision=True,
        OpensBeforeWater=False,
        AutoCloseProvision=True,
        ManualRestoreOnly=False,
    )
    _properties(m, 200, ClassA=False)
    yield "lift-control-conflict", m, a

    m, a = load("lift-disconnect")
    m[27].Coordinates = [1350.0, 150.0, 1200.0]
    m[47].Coordinates = [2400.0, 4050.0, 1000.0]
    door, controller = (a["liftDisconnects"][m[i].GlobalId] for i in (20, 30))
    door.update(groupAdjacent=False, arcEncroaches=True)
    controller.update(
        inControlArea=False,
        controllerSpan="nearest",
        sightOfLift=False,
        sightOfController=False,
        inRunwayEnclosure=True,
    )
    yield "remote-disconnects", m, a

    m, a = load("fixture-setting")
    m[27].Coordinates = [740.0, 0.0, 0.0]
    m[67].Coordinates = [400.0, 1030.0, 0.0]
    yield "tight-stalls", m, a

    m, a = load("boiler")
    m[27].Coordinates = [1700.0, 0.0, 0.0]
    m[37].Coordinates = [0.0, 0.0, 2600.0]
    yield "lower-beam", m, a

    m, a = load("elevator")
    m[14].XDim = 590.0
    m[24].YDim = 650.0
    m[27].Coordinates = [0.0, 675.0, 0.0]
    m[57].Coordinates = [2200.0, 0.0, -100.0]
    yield "narrow-approach", m, a

    m, a = load("door-ada")
    m[14].YDim = 85.0
    m[17].Coordinates = [-407.5, 550.0, 20.0]
    m[33].Depth = 6.0
    yield "thick-leaf", m, a

    m, a = load("elevator-pits")
    m[33].Depth = 1900.0
    a["elevatorPits"][m[30].GlobalId].update(
        guardMaterial="plastic",
        perforated=True,
        largestOpeningUm={"value": 60000, "error": 1000},
    )
    yield "short-guard", m, a

    m, a = load("ada")
    a["adaAisles"][m[40].GlobalId]["stalls"][m[20].GlobalId].update(
        angled=True, passengerSide="-X"
    )
    yield "angled-van", m, a

    m, a = load("parking")
    del a["parkingLots"], a["spaces"]
    stalls = a["parkingAisles"][m[40].GlobalId]["stalls"]
    del stalls[m[20].GlobalId]
    stalls[m[10].GlobalId]["passengerSide"] = "+X"
    m[51].RelatedObjects = [m[10]]
    m[900].RelatedObjects = [m[10], m[40]]
    remove_deep2(m, m[20])
    yield "single-aisle", m, a

    m, a = load("electrical")
    _properties(m, 100, Balanced=True, PushPad=False)
    a["openings"][m[50].GlobalId]["panicRequired"] = True
    yield "balanced-door", m, a

    m, a = load("energy-forms")
    _properties(m, 41, Path="barrier")
    _properties(
        m, 66, Comcheck=True, OnSite=True, ExceptionSetting="none", R01Selected=True
    )
    yield "barrier-and-renewables", m, a

    m, a = load("energy-forms")
    _properties(m, 41, Path="barrier", NewBuilding=True)
    m[69].AreaValue = 900.0
    _properties(m, 66, ExtraMilliCredits=7000, TotalMilliCredits=48750)
    _properties(m, 90, LocationsVerified=True)
    m[89].NominalValue.wrappedValue = 45000
    m[79].Name = "Current.E01"
    a["energyFormReviews"]["credits"][m[10].GlobalId]["portions"][m[15].GlobalId][
        "current"
    ] = ["E01"]
    yield "small-new-building", m, a

    m, a = load("energy-forms")
    _properties(m, 41, Path="barrier", NewBuilding=False)
    m[69].AreaValue = 900.0
    _properties(m, 66, BaseMilliCredits=41000, TotalMilliCredits=51000)
    m[89].NominalValue.wrappedValue = 45000
    m[79].Name = "Current.R01"
    a["energyFormReviews"]["credits"][m[10].GlobalId]["portions"][m[15].GlobalId][
        "current"
    ] = ["R01"]
    yield "renewable-review", m, a

    m, a = load("energy-forms")
    _properties(m, 47, **{"Test.FlowMilliCfm": 3500000, "Test.RateMicroCfmFt2": 350000})
    yield "leakage-boundary", m, a

    m, a = load("energy-lighting")
    _properties(m, 118, CreatesSpace=True, SpaceVerified=False)
    yield "new-space", m, a

    m, a = load("energy-hvac")
    m[142].RelatedBuildings = [m[60], m[70]]
    a["energyHVACReviews"]["dwelling"][m[60].GlobalId]["air"]["sections"].append(
        m[70].GlobalId
    )
    _properties(m, 250, SharedVerified=True)
    yield "shared-ventilation", m, a

    m, a = load("installation")
    _properties(
        m,
        70,
        RestrictedArea=True,
        Hydrogen=True,
        GarageScope=True,
        VentilationPath="mechanical",
    )
    yield "hydrogen-garage", m, a

    m, a = load("location")
    _properties(m, 1000, Hazardous=True, CareCondition=True)
    _properties(m, 5000, HazardApproved=True, HazardListed=False, CareVerified=True)
    yield "care-location", m, a

    m, a = load("location")
    _properties(m, 1000, RoomUse="outdoor")
    _properties(m, 5000, OutdoorListed=True, OutdoorLabeled=False)
    yield "outdoor-appliance", m, a

    m, a = load("structure")
    _properties(m, 100, Framing="steel", DesignerPrescribed=False)
    _properties(m, 400, Framing="coldStructural", S240Verified=True)
    yield "steel-members", m, a

    m, a = load("supports")
    _properties(m, 100, Material="lead", Continuous=False)
    yield "continuous-support", m, a

    m, a = load("supports")
    for step in (16, 25, 26, 43, 53):
        point = m[step]
        point.Coordinates = [0.0, 0.0, point.Coordinates[0]]
    _properties(m, 100, **{"MidStory.Main": False})
    a["pipeRuns"][m[80].GlobalId].update(stories=["Main"], storyInventoryConfirmed=True)
    yield "vertical-guides", m, a

    m, a = load("showers")
    _properties(m, 40, HasCurb=False, TemporaryBarrierVerified=True)
    m[45].Quantities = [m[43], m[44]]
    m[44].LengthValue = 52.0
    del a["showerReviews"][m[16].GlobalId]["errors"]["CurbDepthUm"]
    yield "curbless-test", m, a

    m, a = load("gravity")
    m[45].NominalValue.wrappedValue = 21000.0
    yield "load-boundary", m, a


def examples(folder):
    names = set()
    for name, model, manifest in _cases():
        if name in names:
            raise ValueError(f"Duplicate synthetic model name {name}")
        names.add(name)
        path = folder / (name + ".ifc")
        model.write(str(path))
        manifest["sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
        path.with_suffix(".json").write_text(json.dumps(manifest, indent=2) + "\n")
        yield path


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "directory",
        type=Path,
        help="new directory for additional model and manifest pairs",
    )
    dest = parser.parse_args().directory
    dest.mkdir(parents=True, exist_ok=False)
    for path in examples(dest):
        print(path)
