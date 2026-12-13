import UsLaw.Kernel.Norm
import States.OR.Code.T649.S0

namespace States.OR.Rules.Code.T649.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T649.«s649.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T649.«s649.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T649.«s649.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T649.«s649.050»
noncomputable abbrev x4 : Sec := States.OR.Code.T649.«s649.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T649.«s649.080»
noncomputable abbrev x6 : Sec := States.OR.Code.T649.«s649.990»

noncomputable def c_s649_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "organization", "lawful incorporated or unincorporated entity or association", [], [], "", "", "ORS 649.010 to 649.080", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "insignia", "badge, mark, motto, button, decoration, charm, emblem, rosette", [], [], "", "", "ORS 649.010 to 649.080", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s649_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.permission, "organization using name or insignia", "apply to register name or insignia", [], [], "", "", "Office of Secretary of State", [], ""⟩,
        ⟨.power, "Secretary of State", "evaluate application, determine use, and issue certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.effect, "certificate of registration", "effective for term in ORS 647.055", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.effect, "certificate of registration", "subject to renewal under ORS 647.055", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.effect, "certificate of registration", "subject to cancellation under ORS 647.075", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.duty, "Secretary of State", "collect fees under ORS 647.009", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 6⟩, [⟨.effect, "certificate of registration", "same evidentiary effect as mark certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 7⟩, [⟨.procedure, "person", "bring action to compel or cancel under 647.077", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s649_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "person", "wear, exhibit, display, print or use registered name or insignia", [], ["entitled under organization's rules"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s649_050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "Secretary of State", "keep indexed record of organization registrations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s649_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.right, "organization existing on June 8, 1933", "exclusive right to register adopted name and insignia", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s649_080 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "person", "display motor vehicle club insignia on motor vehicle", [], ["permitted by club rules or regulations"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s649_990 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.penalty, "violator of ORS 649.030", "Class D violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.penalty, "violator of ORS 649.080", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s649_010, c_s649_020, c_s649_030, c_s649_050, c_s649_060, c_s649_080, c_s649_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s649_010, c_s649_020, c_s649_030, c_s649_050, c_s649_060, c_s649_080, c_s649_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T649.N0
