import UsLaw.Kernel.Norm
import States.OR.Admin.T170.S0

namespace States.OR.Rules.Admin.T170.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T170.«s170-150-0020»
noncomputable abbrev x1 : Sec := States.OR.Admin.T170.«s170-150-0025»

noncomputable def c_s170_150_0020 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s170_150_0025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def all : List Coverage := [c_s170_150_0020, c_s170_150_0025]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s170_150_0020, c_s170_150_0025].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T170.N1
