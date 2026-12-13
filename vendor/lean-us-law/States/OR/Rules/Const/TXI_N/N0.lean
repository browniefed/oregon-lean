import UsLaw.Kernel.Norm
import States.OR.Const.TXI_N.S0

namespace States.OR.Rules.Const.TXI_N.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_N.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_N.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_N.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_N.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_N.«s5»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.permission, "State of Oregon", "loan credit and incur indebtedness", [], [], "", "max 1/5 of 1 percent", "seismic rehabilitation of emergency buildings", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "indebtedness under section", "be general obligation bonds of State", [], [], "", "max subsection (1) limit", "", [], ""⟩,
        ⟨.effect, "bonds", "direct obligation of State of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "provide bond form, term, and rates", [], [], "", "", "by statute", [], ""⟩,
        ⟨.duty, "State of Oregon", "pledge full faith and credit", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pledge ad valorem taxing power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "Acute inpatient care facility", "licensed hospital with organized staff and beds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "Emergency services building", "public building for fire, hospital, police, sheriff", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Legislative Assembly", "repay general obligation bonds from specified sources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.appropriation, "Legislative Assembly", "appropriations from General Fund excluding property taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.appropriation, "Legislative Assembly", "allocations from State Lottery or Master Settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.appropriation, "Legislative Assembly", "appropriations or allocations from other revenue sources", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "State of Oregon", "refund bonds with like obligation bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Legislative Assembly", "enact legislation to carry out Article", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "Article XI-N", "supersedes conflicting provisions of Constitution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_N.N0
