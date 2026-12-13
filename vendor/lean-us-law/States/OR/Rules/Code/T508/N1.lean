import UsLaw.Kernel.Norm
import States.OR.Code.T508.S0

namespace States.OR.Rules.Code.T508.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T508.«s508.955»
noncomputable abbrev x1 : Sec := States.OR.Code.T508.«s508.957»
noncomputable abbrev x2 : Sec := States.OR.Code.T508.«s508.960»
noncomputable abbrev x3 : Sec := States.OR.Code.T508.«s508.980»

noncomputable def c_s508_955 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "establish lottery for vessel permits by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.duty, "vessel", "have current year boat license for lottery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.duty, "vessel", "have previous year boat license for lottery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [], false⟩,
    ⟨⟨x0, "3/a", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "suspend lottery for up to two years", [], [], "up to 2 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 6⟩, [⟨.power, "State Fish and Wildlife Commission", "renew lottery suspension every two years", [], [], "every 2 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.duty, "State Fish and Wildlife Commission", "establish threshold permit number by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s508_957 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.permission, "permit holder", "transfer endorsed permit to another vessel", ["renewed 5 times", "5 landings"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "permit holder", "renew permit at least 5 times", [], [], "", "min 5 times", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "permit holder", "make at least 5 qualifying landings", [], [], "", "min 5 landings in prior year", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 4⟩, [⟨.permission, "permit holder", "transfer permit annually to replacement vessel", [], [], "", "1 time per calendar year", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 5⟩, [⟨.permission, "successor", "transfer permit upon sole proprietor death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.prohibition, "permit holder", "transfer endorsed permit to vessel over 5ft longer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [], true⟩,
    ⟨⟨x1, "4/a", some 8⟩, [⟨.permission, "permit holder", "transfer rockfish permit to another vessel", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 9⟩, [⟨.prohibition, "permit holder", "transfer permit to vessel over 5ft longer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 10⟩, [⟨.effect, "permit transfer", "subject to $115 fee", [], [], "", "$115", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s508_960 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.right, "permit applicant", "request board review of department denial", [], [], "", "$125 nonrefundable fee", "", [], ""⟩,
        ⟨.exemption, "permit denial", "exempt from department or commission review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Commercial Fishery Permit Board", "review permit denials under ORS chapter 183", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "board orders", "not subject to commission review", [], [], "", "", "", [], ""⟩,
        ⟨.right, "party", "appeal board orders under ORS 183.480-183.540", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Commercial Fishery Permit Board", "waive renewal or transfer requirements", ["circumstances beyond control"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "Commercial Fishery Permit Board", "adopt rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s508_980 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "policy that Columbia River rules optimize benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "rules optimize overall economic benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "rules enhance fishery economic viability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "rules contribute to native fish conservation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.purpose, "Legislative Assembly", "rules promote orderly management with Washington", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.purpose, "Legislative Assembly", "rules provide consistency with tribal agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 6⟩, [⟨.duty, "State Fish and Wildlife Commission", "adopt adaptive management actions by rule", ["harvest or conservation objectives not met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 7⟩, [⟨.power, "State Fish and Wildlife Commission", "modify or halt allocation shift schedules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 8⟩, [⟨.power, "State Fish and Wildlife Commission", "advance additional fishery opportunities or seasons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 9⟩, [⟨.power, "State Fish and Wildlife Commission", "improve hatchery fish production or releases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 10⟩, [⟨.duty, "State Fish and Wildlife Commission", "establish recreational fishing closure zone in Youngs Bay", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "evaluate zone effectiveness and adjust", [], [], "at least once every 3 years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s508_955, c_s508_957, c_s508_960, c_s508_980]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s508_955, c_s508_957, c_s508_960, c_s508_980].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T508.N1
