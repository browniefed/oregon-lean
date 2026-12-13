import UsLaw.Kernel.Norm
import States.OR.Const.TXI_F1.S0

namespace States.OR.Rules.Const.TXI_F1.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_F1.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_F1.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_F1.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_F1.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_F1.«s5»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "State of Oregon", "lend credit for higher education projects", [], [], "", "up to 0.75 percent value", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "constructing authority", "incur debt without sufficient estimated revenues", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "revenues", "all available funds excluding General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "State of Oregon", "levy annual ad valorem property tax", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide supplementary or replacement revenues", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "bonds", "direct general obligations of state", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "refund bonds with like obligations", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "issue construction bonds prior to redemption", [], ["provided by statute"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Legislative Assembly", "enact implementing legislation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Article XI-F(1)", "supersedes conflicting constitutional provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_F1.N0
