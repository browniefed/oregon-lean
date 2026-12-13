import UsLaw.Kernel.Norm
import States.OR.Const.TIII.S0

namespace States.OR.Rules.Const.TIII.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TIII.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TIII.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TIII.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TIII.«s4»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "powers of government", "divided into legislative, executive, and judicial branches", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person charged with official duties", "exercise functions of another branch", [], ["expressly provided in constitution"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Legislative Assembly", "establish agency exercising budgetary control over officers/agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Legislative Assembly", "establish joint committee to exercise emergency powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.power, "joint committee", "allocate additional emergency funds to state agency", ["emergency exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.power, "joint committee", "authorize agency expenditures exceeding approved budget", ["emergency exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.power, "joint committee", "approve or revise budget for new activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.power, "joint committee", "revise or amend agency budgets by transferring classifications", ["emergency exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.duty, "Legislative Assembly", "prescribe by law what constitutes emergency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [⟨.definition, "state agency", "elected or appointed officer, board, commission, department, institution, branch", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 7⟩, [⟨.effect, "committee members", "term runs between odd-numbered year regular sessions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "committee members", "membership not ceased solely by legislative term expiration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Legislative Assembly", "require Senate confirmation for gubernatorial appointments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.prohibition, "appointee", "serve until confirmed in manner required by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "section provisions", "apply to elective offices filled by gubernatorial appointment", [], ["judges, members of Congress, local offices"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TIII.N0
