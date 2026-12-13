import UsLaw.Kernel.Norm
import States.OR.Const.TXI_I2.S0

namespace States.OR.Rules.Const.TXI_I2.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_I2.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_I2.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_I2.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_I2.«s4»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "State of Oregon", "loan credit and incur debt for multifamily housing", [], [], "", "max 0.5% true cash value", "", [], ""⟩,
        ⟨.definition, "multifamily housing", "structure designed to contain multiple living units", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state", "provide additional financing to elderly for ownership interest", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "bonds", "payable from loan proceeds, reserves, and ad valorem taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "bonds under section 1", "direct obligations of the state", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "provide form, duration, and interest rates by law", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state", "refund bonds with bonds of like obligation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "Legislative Assembly", "enact legislation carrying out Article", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Article XI-I(2)", "supersedes all conflicting constitutional provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_I2.N0
