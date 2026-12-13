import UsLaw.Kernel.Norm
import States.OR.Code.T196.S0

namespace States.OR.Rules.Code.T196.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T196.«s196.931»
noncomputable abbrev x1 : Sec := States.OR.Code.T196.«s196.990»
noncomputable abbrev x2 : Sec := States.OR.Code.T196.«s196.993»

noncomputable def c_s196_931 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "Department of State Lands", "monitor activities and compile annual report", [], [], "", "", "designated essential indigenous salmonid habitat", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "Department of State Lands", "develop and distribute educational materials", [], [], "", "", "prospecting and placer mining", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.duty, "Department of State Lands", "report periodically to legislative committee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s196_990 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.penalty, "violator of ORS 196.810", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s196_993 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.penalty, "unauthorized Willamette Falls Locks user", "Class D violation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Locks executive director and employees", "issue citations for unauthorized use", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s196_931, c_s196_990, c_s196_993]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s196_931, c_s196_990, c_s196_993].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T196.N1
