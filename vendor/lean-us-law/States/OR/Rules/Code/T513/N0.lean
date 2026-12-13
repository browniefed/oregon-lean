import UsLaw.Kernel.Norm
import States.OR.Code.T513.S0

namespace States.OR.Rules.Code.T513.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T513.«s513.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T513.«s513.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T513.«s513.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T513.«s513.040»

noncomputable def c_s513_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "reduction plant", "plant engaged in reducing fish into fish products", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s513_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "control and regulate handling of fish and products", [], ["salmon"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s513_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "commission member, employee, or state officer", "enter and inspect fish handling facilities and vessels", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s513_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "regulate proportion and species of fish used for reduction", [], ["salmon"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "exercise jurisdiction over processing sardines and specify processes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s513_010, c_s513_020, c_s513_030, c_s513_040]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s513_010, c_s513_020, c_s513_030, c_s513_040].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T513.N0
