import UsLaw.Kernel.Norm
import States.OR.Const.TXIV.S0

namespace States.OR.Rules.Const.TXIV.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXIV.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXIV.«s2»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "permanent seat of government", "Marion County", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "State of Oregon", "tax, spend, or contract for State House", [], [], "prior to 1865", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXIV.N0
