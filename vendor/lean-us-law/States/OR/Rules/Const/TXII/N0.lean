import UsLaw.Kernel.Norm
import States.OR.Const.TXII.S0

namespace States.OR.Rules.Const.TXII.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXII.«s1»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "Legislative Assembly", "enact laws for state printing and printer", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "state printer", "have at least ten years' printing experience", [], [], "", "", "", [], ""⟩,
        ⟨.right, "state printer", "receive compensation provided by law", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "state printer", "elected until laws are enacted", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXII.N0
