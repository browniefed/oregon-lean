import UsLaw.Kernel.Norm
import States.OR.Const.TXI_L.S0

namespace States.OR.Rules.Const.TXI_L.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_L.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_L.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_L.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_L.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_L.«s5»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "State of Oregon", "loan credit and incur debt for OHSU", [], [], "", "max 0.5% real market value", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pay section 1 bonds from property taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "indebtedness", "general obligation bonds pledging full faith and credit", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pledge ad valorem taxing power for bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.purpose, "bond proceeds", "finance OHSU capital costs and bond issuance costs", [], [], "", "net proceeds max $200 million", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.prohibition, "State of Oregon", "use bond proceeds for OHSU operating costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "bonds", "obligations of State of Oregon under section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.appropriation, "Legislative Assembly", "repay bonds from General Fund appropriations", [], ["ad valorem property taxes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.appropriation, "Legislative Assembly", "repay bonds from lottery or Master Settlement proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.appropriation, "Legislative Assembly", "repay bonds from other revenue sources", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "State of Oregon", "refund bonds with bonds of like obligation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Legislative Assembly", "enact legislation carrying out Article", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "Article XI-L", "supersedes all conflicting constitutional provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_L.N0
