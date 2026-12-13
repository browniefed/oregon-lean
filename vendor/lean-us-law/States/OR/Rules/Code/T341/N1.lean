import UsLaw.Kernel.Norm
import States.OR.Code.T341.S0

namespace States.OR.Rules.Code.T341.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T341.«s341.937»

noncomputable def c_s341_937 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Higher Education Coordinating Commission", "include capital improvement amounts to reduce access barriers", [], [], "biennial request budget", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s341_937]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s341_937].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T341.N1
