import UsLaw.Kernel.Norm
import States.OR.Code.T774.S0

namespace States.OR.Rules.Code.T774.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T774.«s774.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T774.«s774.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T774.«s774.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T774.«s774.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T774.«s774.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T774.«s774.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T774.«s774.110»
noncomputable abbrev x7 : Sec := States.OR.Code.T774.«s774.120»
noncomputable abbrev x8 : Sec := States.OR.Code.T774.«s774.130»
noncomputable abbrev x9 : Sec := States.OR.Code.T774.«s774.140»
noncomputable abbrev x10 : Sec := States.OR.Code.T774.«s774.160»
noncomputable abbrev x11 : Sec := States.OR.Code.T774.«s774.180»
noncomputable abbrev x12 : Sec := States.OR.Code.T774.«s774.190»
noncomputable abbrev x13 : Sec := States.OR.Code.T774.«s774.210»
noncomputable abbrev x14 : Sec := States.OR.Code.T774.«s774.250»
noncomputable abbrev x15 : Sec := States.OR.Code.T774.«s774.990»

noncomputable def c_s774_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Board", "Citizens' Utility Board of Governors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Consumer or utility consumer", "natural person 18 or older Oregon resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "District", "electoral district for Board of Governors members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Member", "member of Citizens' Utility Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Utility", "utility regulated by PUC under chapters 757/759", [], ["municipality, cooperative, or people's utility district"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s774_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "people of Oregon", "declare utility consumer advocacy and funding need", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s774_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "Citizens' Utility Board", "created as independent nonprofit public corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Citizens' Utility Board", "perpetual succession, sue, purchase and dispose property", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Citizens' Utility Board", "net earnings inure to individual or member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "Citizens' Utility Board", "represent and protect interests of utility consumers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.power, "Citizens' Utility Board", "conduct, fund or contract for research", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.power, "Citizens' Utility Board", "represent utility consumers before governmental bodies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 5⟩, [⟨.power, "Citizens' Utility Board", "accept grants and contributions; contract for services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/d", some 6⟩, [⟨.power, "Citizens' Utility Board", "adopt and modify bylaws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s774_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "all consumers", "eligible for membership in Citizens' Utility Board", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "consumer", "becomes member upon contribution of $5 to $100", [], [], "", "$5 to $100 per year", "", [], ""⟩,
        ⟨.right, "each member", "cast one vote for Board of Governors", [], [], "", "1 vote", "", [], ""⟩,
        ⟨.duty, "Citizens' Utility Board", "establish method for low-income membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Citizens' Utility Board", "cause certified public accountant audit prepared annually", [], [], "each year", "", "", [], ""⟩,
        ⟨.effect, "annual audit", "public record subject to statutory inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s774_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Citizens' Utility Board of Governors", "manage affairs of Citizens' Utility Board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Citizens' Utility Board of Governors", "delegate authority to executive committee", [], [], "", "not fewer than 5 members", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s774_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.establishment, "Citizens’ Utility Board of Governors", "composed of three persons per congressional district", [], [], "", "3 per district", "", [], ""⟩,
        ⟨.procedure, "Citizens’ Utility Board of Governors", "elected by mail ballot as board prescribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "member term of office", "four years", [], [], "", "4 years", "", [], ""⟩,
        ⟨.prohibition, "person", "serve more than two consecutive terms", [], [], "", "2 consecutive terms", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "candidate or member", "be Citizens' Utility Board member and resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "each candidate", "file statement of financial interests", [], [], "at least 45 days before", "", "", [], ""⟩,
        ⟨.duty, "each candidate", "maintain complete record of contributions and expenditures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each candidate", "make campaign records available for public inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.prohibition, "utility employee", "eligible for appointment or election to board", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "member obtaining utility employment", "maintain position on board", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "elected director on board", "hold or seek elective office or state post", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person owning utility stocks over $3,000", "eligible to serve as elected member", [], [], "", "excess of $3,000", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.power, "Citizens’ Utility Board of Governors", "disqualify candidate or member for violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.procedure, "Citizens’ Utility Board of Governors", "mail recall ballots upon 20 percent petition", [], [], "", "20 percent of members", "", [], ""⟩,
        ⟨.effect, "member of the board", "recalled if majority votes for recall", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Citizens’ Utility Board of Governors", "conduct elections and recall as board prescribes", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Citizens’ Utility Board of Governors", "count election and recall ballots at meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 7⟩, [⟨.power, "remaining members of board", "fill vacancies on board", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s774_110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "Citizens’ Utility Board of Governors", "meetings open to public", [], ["executive meetings under ORS 192.660"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s774_120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "each utility", "include board materials in consumer billings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "Citizens’ Utility Board", "intentionally make false material statement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "utility", "file false statement complaint with PUC", [], [], "within five days of receipt", "", "", [], ""⟩,
        ⟨.duty, "Public Utility Commission of Oregon", "review complaint within 10 days", [], [], "within 10 days", "", "", [], ""⟩,
        ⟨.duty, "Public Utility Commission of Oregon", "notify board in writing of false statements", ["commission determines false statements made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.exemption, "utility", "not required to enclose materials over six times", [], [], "", "maximum 6 times yearly", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "Citizens’ Utility Board", "notify utility of intention to include material", [], [], "at least 30 days prior", "", "", [], ""⟩,
        ⟨.duty, "Citizens’ Utility Board", "supply material to utility", [], [], "at least 20 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.duty, "Citizens’ Utility Board", "include return address on billing material", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "utility", "not required to deliver mistakenly sent mail", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "utility", "retain mistakenly sent materials for 60 days", [], [], "60 days from receipt", "", "", [], ""⟩,
        ⟨.duty, "utility", "notify board of receipt and provide demand access", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s774_130 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.exemption, "Citizens’ Utility Board", "not required to pay postage charges", ["materials weigh 0.4 ounce or less"], [], "", "0.4 ounce or less", "", [], ""⟩,
        ⟨.duty, "Citizens’ Utility Board", "reimburse proportional postage costs for excess weight", ["materials weigh over 0.4 ounce"], [], "", "over 0.4 ounce", "", [], ""⟩,
        ⟨.duty, "Citizens’ Utility Board", "reimburse utility reasonable costs determined by PUC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Citizens’ Utility Board", "reimburse utility within 60 days of statement", [], [], "within 60 days", "", "", [], ""⟩,
        ⟨.effect, "reimbursement amount", "may not exceed fair market value", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s774_140 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "utility, employees, officers, directors, agents", "interfere with distribution of authorized material", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "utility, employees, officers, directors, agents", "interfere with consumer's right to contribute", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "utility, employees, officers, directors, agents", "hamper, harass, penalize or retaliate against consumer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "utility", "change mailing, accounting, or billing procedures", ["change interferes with material distribution"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s774_160 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.permission, "Citizens’ Utility Board", "submit received complaint to appropriate agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public agencies", "periodically inform board of action taken", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s774_180 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.right, "Citizens’ Utility Board", "intervene as of right in agency proceeding", ["board determines utility consumers affected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.right, "Citizens’ Utility Board", "standing to obtain judicial or administrative review", ["board determines utility consumers affected"], [], "", "", "", [], ""⟩,
        ⟨.right, "Citizens’ Utility Board", "intervene as of right in review proceeding", ["board determines utility consumers affected"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s774_190 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.exemption, "Citizens’ Utility Board", "exempt from specified procurement and property laws", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "employee", "board employee excluded from public retirement definition", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Citizens’ Utility Board and employees", "exempt from State Personnel Relations Law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.exemption, "board determinations and actions", "exempt from ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.right, "board, officers, employees, agents, members", "same liability protections as nonprofit corporation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s774_210 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "utility, employees, officers, directors, agents", "liable for damages for statutory violation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.right, "Citizens’ Utility Board", "obtain equitable relief without bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "statutory recovery or enforcement", "in addition to all other remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s774_250 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "invalid or unconstitutional provision", "remaining provisions severed and unaffected", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s774_990 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.penalty, "violator", "Class A misdemeanor", ["willful violation of designated statutes"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s774_010, c_s774_020, c_s774_030, c_s774_040, c_s774_060, c_s774_070, c_s774_110, c_s774_120, c_s774_130, c_s774_140, c_s774_160, c_s774_180, c_s774_190, c_s774_210, c_s774_250, c_s774_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s774_010, c_s774_020, c_s774_030, c_s774_040, c_s774_060, c_s774_070, c_s774_110, c_s774_120, c_s774_130, c_s774_140, c_s774_160, c_s774_180, c_s774_190, c_s774_210, c_s774_250, c_s774_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T774.N0
