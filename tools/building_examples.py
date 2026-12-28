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
            kind = "IfcBoolean" if isinstance(value, bool) else "IfcLabel"
            props[key] = model.createIfcPropertySingleValue(
                key, None, model.create_entity(kind, value), None
            )
    group.HasProperties = list(props.values())


def _cases():
    import ifcopenshell
    from ifcopenshell.util.element import remove_deep2

    def load(name):
        return ifcopenshell.open(str(FIXTURES / (name + ".ifc"))), json.loads(
            (FIXTURES / (name + ".json")).read_text()
        )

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
    for name, model, manifest in _cases():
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
