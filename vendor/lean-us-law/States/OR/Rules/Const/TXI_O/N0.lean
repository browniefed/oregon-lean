import UsLaw.Kernel.Norm
import States.OR.Const.TXI_O.S0

namespace States.OR.Rules.Const.TXI_O.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_O.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_O.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_O.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_O.«s4»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.permission, "State of Oregon", "loan credit and incur indebtedness", [], [], "", "", "finance pension liabilities and issuance costs", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "indebtedness under section", "general obligation of State of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "contain direct promise to pay indebtedness", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "pledge full faith, credit, and taxing power", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pledge ad valorem taxing power", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "exceed one percent real market value", [], [], "", "max 1 percent", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.permission, "State of Oregon", "refund indebtedness with like obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Legislative Assembly", "enact legislation to carry out Article", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "Article XI-O", "supersedes conflicting provisions of Constitution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_O.N0
