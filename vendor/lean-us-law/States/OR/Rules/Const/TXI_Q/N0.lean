import UsLaw.Kernel.Norm
import States.OR.Const.TXI_Q.S0

namespace States.OR.Rules.Const.TXI_Q.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_Q.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_Q.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_Q.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_Q.«s4»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.permission, "State of Oregon", "loan credit to acquire or improve property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.permission, "State of Oregon", "loan credit for infrastructure related to property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.permission, "State of Oregon", "loan credit to finance indebtedness under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 5⟩, [⟨.permission, "State of Oregon", "loan credit to refinance subsection (1) indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 6⟩, [⟨.permission, "State of Oregon", "loan credit to refinance prior borrowings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "State of Oregon", "incur indebtedness exceeding one percent market value", [], [], "", "max 1 percent", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "indebtedness under section 1", "general obligation of State of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "contain direct promise to pay", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "pledge full faith, credit, and taxing power", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pledge or levy ad valorem tax", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Legislative Assembly", "enact legislation to carry out Article", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "Article XI-Q", "supersedes conflicting provisions of Constitution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_Q.N0
