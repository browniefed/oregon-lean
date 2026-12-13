import UsLaw.Kernel.Norm
import States.OR.Const.TXI_K.S0

namespace States.OR.Rules.Const.TXI_K.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_K.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_K.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_K.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_K.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_K.«s5»
noncomputable abbrev x5 : Sec := States.OR.Const.TXI_K.«s6»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "State of Oregon", "guarantee general obligation debt of education districts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "State of Oregon", "loan credit and incur debt to satisfy guaranty", [], [], "", "max 0.5% true cash value", "", [], ""⟩,
        ⟨.power, "State of Oregon", "guarantee general obligation debt and refunding debt", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Legislative Assembly", "provide state reimbursement from district education funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "State of Oregon", "issue bonds to satisfy guaranty obligations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "borrow available moneys from Common School Fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "issue bonds to repay Common School Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bonds", "payable from reimbursements, recoveries, and ad valorem taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "bonds issued under Article", "direct obligations of the state", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "provide form, duration, and interest rates by law", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state", "refund bonds with bonds of like obligation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Legislative Assembly", "enact legislation to carry out Article", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Article XI-K", "supersedes conflicting constitutional, statutory, and local provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_K.N0
