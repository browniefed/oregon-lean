import UsLaw.Kernel.Norm
import States.OR.Const.TXI_E.S0

namespace States.OR.Rules.Const.TXI_E.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_E.«s1»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "State of Oregon", "lend credit for forest rehabilitation", [], [], "", "up to 3/16 of 1 percent", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "apply land proceeds to liquidate debt", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "renew or refund obligations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "levy annual ad valorem property tax", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide supplementary or replacement revenues", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "enact implementing legislation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "amendment", "supersedes conflicting constitutional provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_E.N0
