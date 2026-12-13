import UsLaw.Kernel.Norm
import States.OR.Const.TXVI.S0

namespace States.OR.Rules.Const.TXVI.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXVI.«s1»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "State of Oregon", "bounded as provided by 1859 Act", [], ["modified under subsections (1) or (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "boundaries", "modified by approved interstate compact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "Legislative Assembly", "extend seaward boundaries pursuant to federal law", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s1]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXVI.N0
