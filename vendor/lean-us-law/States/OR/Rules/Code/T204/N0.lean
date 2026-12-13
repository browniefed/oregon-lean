import UsLaw.Kernel.Norm
import States.OR.Code.T204.S0

namespace States.OR.Rules.Code.T204.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T204.«s204.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T204.«s204.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T204.«s204.013»
noncomputable abbrev x3 : Sec := States.OR.Code.T204.«s204.016»
noncomputable abbrev x4 : Sec := States.OR.Code.T204.«s204.017»
noncomputable abbrev x5 : Sec := States.OR.Code.T204.«s204.020»
noncomputable abbrev x6 : Sec := States.OR.Code.T204.«s204.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T204.«s204.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T204.«s204.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T204.«s204.112»
noncomputable abbrev x10 : Sec := States.OR.Code.T204.«s204.116»
noncomputable abbrev x11 : Sec := States.OR.Code.T204.«s204.121»
noncomputable abbrev x12 : Sec := States.OR.Code.T204.«s204.126»
noncomputable abbrev x13 : Sec := States.OR.Code.T204.«s204.601»
noncomputable abbrev x14 : Sec := States.OR.Code.T204.«s204.635»

noncomputable def c_s204_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "county electors", "elect sheriff at primary or general election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "county electors", "elect county clerk at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.duty, "county electors", "elect county assessor at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.duty, "county electors", "elect county treasurer at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.duty, "county electors", "elect successor county commissioner at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [⟨.duty, "county electors", "elect commissioner to fill vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 7⟩, [⟨.duty, "county governing body", "appoint county surveyor", [], ["charter or ordinance provides otherwise"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s204_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "ORS 204.005 officer term", "four years", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "one commissioner term", "two years", ["multiple elected and one fills vacancy"], [], "", "2 years", "", [], ""⟩,
        ⟨.effect, "other commissioner terms", "four years", ["multiple elected and one fills vacancy"], [], "", "4 years", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s204_013 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "office of county commissioner", "designated by number Position 1, 2, or 3", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "county clerk", "assign position number to each commissioner office", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "certify assigned number to incumbent commissioner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "send copy to Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "file copy in county clerk office", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s204_016 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "candidate for ORS 204.005 office", "be US citizen and Oregon elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "candidate for elective office", "reside in county one year before election", [], ["surveyor in county under 25,000 population"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "candidate for surveyor", "be registered professional land surveyor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [], true⟩,
    ⟨⟨x3, "4/a", some 4⟩, [⟨.duty, "candidate for assessor", "qualify as registered appraiser or trainee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 5⟩, [⟨.duty, "candidate for assessor", "have two years required experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 6⟩, [⟨.duty, "Department of Revenue", "prepare applications and determine assessor qualifications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "furnish certificates evidencing satisfactory compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s204_017 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "candidate for county commissioner", "state position number on election documents", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ballot", "display candidate name only for designated position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.right, "elector", "vote for one candidate per position", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "candidate receiving highest votes", "nominated or elected", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s204_020 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "elected officer term", "commences first Monday of January", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "elected officer", "file subscribed oath of office with clerk", [], [], "before entering upon office", "", "", [], ""⟩,
        ⟨.duty, "elected officer", "file official undertaking", [], [], "before entering upon office", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "county governing body", "require official undertaking or letter of credit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s204_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s204_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "county judge pro tem", "subscribe and file oath with clerk", [], [], "before entering upon duties", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s204_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.right, "county judge pro tem", "compensation at same rate as judge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s204_112 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "county governing body", "appoint county compensation board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county compensation board", "consist of three to five knowledgeable members", [], [], "", "3 to 5 members", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "county compensation board", "annually recommend elective officer compensation schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "county compensation board", "annually review comparable public and private compensation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county compensation board", "prepare and approve recommended compensation schedule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county compensation board", "submit recommended compensation schedule to governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "county governing body", "fix sheriff salary not less than subordinates", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s204_116 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "county governing body", "fix compensation of members, officers, employees", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "officer, deputy, or employee", "pay received fees into county treasury", [], ["fixed compensation", "governing body determination", "ORS 106.120 or 205.320"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s204_121 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "county civil service law", "prevails over ORS 204.112, 204.116, 204.126, 204.601", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s204_126 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "elective county officer compensation", "remains in effect until changed with approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.procedure, "county governing body", "submit proposed change to budget committee", [], [], "before change is effective", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s204_601 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "county court", "fix number of paid deputies and employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "county officer", "appoint deputies and employees", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "deputies and employees", "hold office during pleasure of appointing officer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s204_635 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "sheriff", "appoint deputies in writing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "deputies", "continue during pleasure of sheriff", [], [], "", "", "", [], ""⟩,
        ⟨.power, "sheriff", "appoint deputies solely for civil process service", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "file certified appointment copy with clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "deputy sheriff", "take and file oath with clerk", [], [], "before entering upon duties", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "sheriff", "specially authorize person for particular act", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "file appointment copy unless indorsed on paper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "deputy", "perform any act or duty of principal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "responsible for conduct of deputy or appointee", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.exemption, "sheriff", "exempt from liability for deputies", [], [], "", "", "counties with deputy civil service", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s204_005, c_s204_010, c_s204_013, c_s204_016, c_s204_017, c_s204_020, c_s204_065, c_s204_070, c_s204_075, c_s204_112, c_s204_116, c_s204_121, c_s204_126, c_s204_601, c_s204_635]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s204_005, c_s204_010, c_s204_013, c_s204_016, c_s204_017, c_s204_020, c_s204_065, c_s204_070, c_s204_075, c_s204_112, c_s204_116, c_s204_121, c_s204_126, c_s204_601, c_s204_635].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T204.N0
