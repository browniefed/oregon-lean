import UsLaw.Kernel.Norm
import States.OR.Const.TPreamble.S0

namespace States.OR.Rules.Const.TPreamble.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TPreamble.«sPreamble»

noncomputable def c_sPreamble : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "people of State of Oregon", "ordain Constitution to establish justice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_sPreamble]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_sPreamble].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TPreamble.N0
