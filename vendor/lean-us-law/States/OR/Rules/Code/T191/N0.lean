import UsLaw.Kernel.Norm
import States.OR.Code.T191.S0

namespace States.OR.Rules.Code.T191.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T191.«s191.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T191.«s191.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T191.«s191.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T191.«s191.040»

noncomputable def c_s191_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.permission, "federal survey employee", "enter lands in Oregon for surveys", ["tendered compensation or damages"], [], "", "", "", [], ""⟩,
        ⟨.power, "federal survey employee", "establish station marks and observatories", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "federal survey employee", "do unnecessary injury to land", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s191_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.permission, "person entering land", "tender damages to injured party", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s191_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.right, "interested party", "petition county court for damages determination", ["parties cannot agree on damages"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "schedule hearing; give 14 days notice", [], [], "at least 14 days notice", "", "", [], ""⟩,
        ⟨.duty, "county court", "hear parties and assess damages", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s191_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "person entering land", "recover costs", ["appealed", "damages <= tendered amount"], [], "", "", "", [], ""⟩,
        ⟨.right, "prevailing party", "recover costs", [], ["damages <= tendered amount"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "allowable costs", "same as under court rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s191_010, c_s191_020, c_s191_030, c_s191_040]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s191_010, c_s191_020, c_s191_030, c_s191_040].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T191.N0
