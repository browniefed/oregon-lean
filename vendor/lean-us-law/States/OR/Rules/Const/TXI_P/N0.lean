import UsLaw.Kernel.Norm
import States.OR.Const.TXI_P.S0

namespace States.OR.Rules.Const.TXI_P.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_P.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_P.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_P.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_P.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_P.«s5»
noncomputable abbrev x5 : Sec := States.OR.Const.TXI_P.«s6»
noncomputable abbrev x6 : Sec := States.OR.Const.TXI_P.«s7»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.permission, "State of Oregon", "loan credit and incur indebtedness", [], [], "", "max 1/2 of 1 percent", "grants or loans for school capital", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pay bonds from ad valorem taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "indebtedness under section", "be general obligation bonds of State", [], [], "", "max subsection (1) limit", "", [], ""⟩,
        ⟨.effect, "bonds", "direct obligation of State of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "provide bond form, terms, and interest", [], [], "", "", "by statute", [], ""⟩,
        ⟨.duty, "State of Oregon", "pledge full faith, credit, and taxing power", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pledge ad valorem taxing power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.duty, "bond proceeds", "used only for matching funds and costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.prohibition, "bond proceeds", "finance operating costs of school districts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Legislative Assembly", "repay bonds from specified sources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.appropriation, "Legislative Assembly", "appropriations from General Fund excluding property taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.appropriation, "Legislative Assembly", "appropriations or allocations from other revenue sources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.appropriation, "Legislative Assembly", "any other available moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "State of Oregon", "refund bonds with like obligation bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "State of Oregon", "school capital matching fund", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State of Oregon", "invest moneys and retain or expend earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Legislative Assembly", "appropriate, allocate or transfer moneys to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.appropriation, "Legislative Assembly", "state matching funds for school capital costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.appropriation, "Legislative Assembly", "payment of debt service for bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.definition, "capital costs", "costs of land and long-lived assets", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Legislative Assembly", "enact legislation to carry out Article", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "Article XI-P", "supersedes conflicting provision of Constitution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_P.N0
