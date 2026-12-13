import UsLaw.Kernel.Norm
import States.OR.Code.T334.S0

namespace States.OR.Rules.Code.T334.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T334.«s334.003»
noncomputable abbrev x1 : Sec := States.OR.Code.T334.«s334.005»
noncomputable abbrev x2 : Sec := States.OR.Code.T334.«s334.010»
noncomputable abbrev x3 : Sec := States.OR.Code.T334.«s334.013»
noncomputable abbrev x4 : Sec := States.OR.Code.T334.«s334.015»
noncomputable abbrev x5 : Sec := States.OR.Code.T334.«s334.017»
noncomputable abbrev x6 : Sec := States.OR.Code.T334.«s334.019»
noncomputable abbrev x7 : Sec := States.OR.Code.T334.«s334.022»
noncomputable abbrev x8 : Sec := States.OR.Code.T334.«s334.025»
noncomputable abbrev x9 : Sec := States.OR.Code.T334.«s334.032»
noncomputable abbrev x10 : Sec := States.OR.Code.T334.«s334.035»
noncomputable abbrev x11 : Sec := States.OR.Code.T334.«s334.045»
noncomputable abbrev x12 : Sec := States.OR.Code.T334.«s334.090»
noncomputable abbrev x13 : Sec := States.OR.Code.T334.«s334.095»
noncomputable abbrev x14 : Sec := States.OR.Code.T334.«s334.100»
noncomputable abbrev x15 : Sec := States.OR.Code.T334.«s334.105»
noncomputable abbrev x16 : Sec := States.OR.Code.T334.«s334.108»
noncomputable abbrev x17 : Sec := States.OR.Code.T334.«s334.112»
noncomputable abbrev x18 : Sec := States.OR.Code.T334.«s334.115»
noncomputable abbrev x19 : Sec := States.OR.Code.T334.«s334.125»
noncomputable abbrev x20 : Sec := States.OR.Code.T334.«s334.127»
noncomputable abbrev x21 : Sec := States.OR.Code.T334.«s334.145»
noncomputable abbrev x22 : Sec := States.OR.Code.T334.«s334.175»
noncomputable abbrev x23 : Sec := States.OR.Code.T334.«s334.177»
noncomputable abbrev x24 : Sec := States.OR.Code.T334.«s334.185»
noncomputable abbrev x25 : Sec := States.OR.Code.T334.«s334.215»
noncomputable abbrev x26 : Sec := States.OR.Code.T334.«s334.217»
noncomputable abbrev x27 : Sec := States.OR.Code.T334.«s334.219»
noncomputable abbrev x28 : Sec := States.OR.Code.T334.«s334.225»
noncomputable abbrev x29 : Sec := States.OR.Code.T334.«s334.231»
noncomputable abbrev x30 : Sec := States.OR.Code.T334.«s334.240»
noncomputable abbrev x31 : Sec := States.OR.Code.T334.«s334.285»
noncomputable abbrev x32 : Sec := States.OR.Code.T334.«s334.293»
noncomputable abbrev x33 : Sec := States.OR.Code.T334.«s334.370»
noncomputable abbrev x34 : Sec := States.OR.Code.T334.«s334.550»
noncomputable abbrev x35 : Sec := States.OR.Code.T334.«s334.690»
noncomputable abbrev x36 : Sec := States.OR.Code.T334.«s334.710»
noncomputable abbrev x37 : Sec := States.OR.Code.T334.«s334.720»
noncomputable abbrev x38 : Sec := States.OR.Code.T334.«s334.730»
noncomputable abbrev x39 : Sec := States.OR.Code.T334.«s334.740»
noncomputable abbrev x40 : Sec := States.OR.Code.T334.«s334.750»
noncomputable abbrev x41 : Sec := States.OR.Code.T334.«s334.760»
noncomputable abbrev x42 : Sec := States.OR.Code.T334.«s334.770»

noncomputable def c_s334_003 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "component school district", "common or union high school district within ESD", [], ["withdrawn under ORS 334.015"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.definition, "education service district", "district created under ORS 334.010 providing services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.definition, "joint school district", "school district located within multiple ESD territories", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s334_005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "ESD mission", "assist school districts and Department of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.purpose, "ESD role", "ensure equity, implement Act, foster standards, coordinate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.purpose, "ESD role", "leadership and service distinct from regulatory role", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "education service districts", "maintain distinction from regulatory role of agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [], true⟩,
    ⟨⟨x1, "4/a", some 8⟩, [⟨.duty, "education service district", "provide component districts participation in service decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 9⟩, [⟨.duty, "education service district", "provide variety of flexible delivery models", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 10⟩, [⟨.duty, "education service district", "remain accountable to public, districts, State Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/a", some 11⟩, [], true⟩,
    ⟨⟨x1, "5/b", some 12⟩, [], true⟩,
    ⟨⟨x1, "5/c", some 13⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s334_010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.establishment, "education service district", "regional district of counties and school districts", [], [], "", "", "", [], ""⟩,
        ⟨.establishment, "education service district board", "governing body of education service district", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s334_013 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "education service districts", "constitute regions specified in paragraphs (a)-(s)", [], ["merger or other law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x3, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x3, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x3, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x3, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x3, "1/L", some 12⟩, [], true⟩,
    ⟨⟨x3, "1/m", some 13⟩, [], true⟩,
    ⟨⟨x3, "1/n", some 14⟩, [], true⟩,
    ⟨⟨x3, "1/o", some 15⟩, [], true⟩,
    ⟨⟨x3, "1/p", some 16⟩, [], true⟩,
    ⟨⟨x3, "1/q", some 17⟩, [], true⟩,
    ⟨⟨x3, "1/r", some 18⟩, [], true⟩,
    ⟨⟨x3, "1/s", some 19⟩, [], true⟩,
    ⟨⟨x3, "2", some 20⟩, [⟨.effect, "joint school district", "included in ESD containing its administrative office", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s334_015 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "component school districts", "withdraw from education service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "school district board", "withdraw district by two-thirds affirmative vote", [], [], "", "two-thirds vote", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.duty, "school district board", "submit notice of intent to withdraw", [], [], "by November 1 prior year", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.duty, "school district board", "submit notice of withdrawal to ESD board", [], [], "by March 1 of year", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 5⟩, [⟨.duty, "ESD board of directors", "issue order recognizing withdrawal of school district", [], [], "within 60 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 6⟩, [⟨.effect, "withdrawal of school district", "becomes effective July 1 following order", [], [], "July 1 after order", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s334_017 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "withdrawing school district", "interview former ESD employees for similar vacancies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.exemption, "withdrawing school district", "interviewing former employee absent similar vacant position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.exemption, "superintendent and administrators", "interview requirement under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.effect, "interview requirement", "applies only during 12 months following withdrawal", [], [], "12 months post-withdrawal", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s334_019 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "school district board", "choose to rejoin education service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "school district board", "rejoin by two-thirds vote of board", [], [], "by November 1 prior year", "two-thirds vote", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "school district board", "notify ESD board of intent to rejoin", [], [], "by November 1 prior year", "", "", [], ""⟩,
        ⟨.duty, "ESD board of directors", "issue order recognizing rejoining of district", [], [], "within 60 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.effect, "rejoining of school district", "becomes effective July 1 after order issued", [], [], "July 1 after order", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s334_022 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "State Board of Education", "distinguish funding by single-county versus multicounty ESDs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s334_025 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "ESD board of directors", "consist of seven, nine or 11 members", [], ["ORS 255.400 to 255.424"], "", "7, 9 or 11", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "education service district", "elect at least five directors by zones", [], ["ORS 255.400 to 255.424"], "", "at least 5", "", [], ""⟩,
        ⟨.permission, "ESD board of directors", "elect one or two board members at-large", [], [], "", "1 or 2", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "ESD board of directors", "establish local advisory committees upon district petition", ["petition of two districts"], [], "", "", "", [], ""⟩,
        ⟨.duty, "local advisory committees", "advise board on matters of concern", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "local advisory committees", "represent two or more component school districts", [], [], "", "2 or more", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.power, "ESD board of directors", "increase or decrease board members by resolution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "ESD board of directors", "enter resolution in time for elections officer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "resolution of board", "has no effect on current members' terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s334_032 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "ESD board of directors", "divide ESD into at most 11 zones", [], ["ORS 255.400 to 255.424"], "", "maximum 11 zones", "", [], ""⟩,
        ⟨.duty, "ESD board of directors", "establish zones giving majority counties board member", ["if possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.right, "majority land-area county", "one member on board or budget committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.permission, "ESD board of directors", "readjust zone boundaries once each year", [], [], "", "once per year", "", [], ""⟩,
        ⟨.duty, "ESD board of directors", "readjust zone boundaries immediately upon boundary change", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s334_035 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "ESD candidate", "nominated under ORS 255.235; zone-specific petition requirements", [], ["ORS 255.400 to 255.424", "ORS 334.035"], "", "", "districts under 550,000", [], ""⟩,
        ⟨.duty, "ESD candidate", "be qualified to vote in the election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.right, "qualified nominated person", "name placed on ballot as director candidate", [], ["ORS 255.400 to 255.424"], "", "", "districts 550,000 or more", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s334_045 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "ESD board members", "elected at regular district election under 255.335", [], ["ORS 255.400 to 255.424"], "term commencing July 1", "", "", [], ""⟩,
        ⟨.effect, "county registrar of elections", "elections officer for district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "education service district", "pay election printing, signature, and general costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.procedure, "ESD board member elections", "held as provided in ORS chapter 255", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s334_090 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "ESD director term of office", "four years", [], ["ORS 255.400 to 255.424"], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.procedure, "ESD director term", "begins July 1 and ends June 30", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "ESD director", "take oath of office before assuming duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.procedure, "newly appointed ESD director", "take office at board meeting next following", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "director candidate or appointee", "be elector and resident for one year", [], [], "", "1 year", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.prohibition, "ESD employee", "serve as director of employing ESD", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 6⟩, [⟨.procedure, "education service district", "hold regular district election to fill vacancy", [], [], "term expires June 30", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/a", some 7⟩, [⟨.procedure, "electors of zone", "elect successor if director elected from zone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b", some 8⟩, [⟨.procedure, "electors of district", "elect successor if director elected at large", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 9⟩, [⟨.power, "district board", "determine zone versus at-large positions before nominations", [], [], "", "", "zoned district over 550,000", [], ""⟩], true⟩,
    ⟨⟨x12, "9", some 10⟩, [⟨.power, "remaining directors", "fill zone or at-large board vacancy", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "fill vacancies if majority of positions vacant", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board appointee", "serves until June 30 following next election", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "elected successor", "serve unexpired or full term beginning July 1", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s334_095 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "ESD board", "declare office of director vacant upon specified events", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x13, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x13, "2", some 7⟩, [⟨.prohibition, "ESD board", "declare vacancy if director's district withdraws", [], ["term expires or subsection (1)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x13, "2/b", some 9⟩, [], true⟩,
    ⟨⟨x13, "3", some 10⟩, [⟨.right, "relocated zone director", "serve until next regular election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 11⟩, [⟨.power, "court of competent jurisdiction", "remove director guilty of misfeasance or malfeasance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 12⟩, [⟨.right, "electors", "recall board members under ORS chapter 249", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s334_100 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "ESD board", "meet during July and elect officers", [], [], "during July", "", "", [], ""⟩,
        ⟨.prohibition, "board member", "serve as chairperson over two consecutive years", [], [], "", "2 years", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.procedure, "ESD board", "hold regular and special meetings on determined dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.exemption, "ESD board members", "receive no compensation for services", [], [], "", "", "", [], ""⟩,
        ⟨.right, "ESD board members", "reimbursement for necessary travel and other expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.effect, "majority of board members", "constitute a quorum", [], [], "", "", "", [], ""⟩,
        ⟨.power, "lesser number of members", "adjourn and compel presence of absent members", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "ESD board", "affirmative vote of majority required for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.duty, "ESD board", "perform body duties at public recorded meeting", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "informal member consent", "not act of board and not binding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s334_105 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.definition, "pilot education service district", "Willamette Education Service District", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.definition, "pilot education service district", "High Desert Education Service District", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.definition, "pilot education service district", "Northwest Regional Education Service District", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s334_108 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "pilot ESD board", "consist of nine members", [], [], "", "9 members", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.procedure, "component school district boards", "elect five zone directors", [], [], "", "5 directors", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "elected zone directors", "appoint four designated directors", [], [], "", "4 directors", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x16, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x16, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x16, "2", some 6⟩, [⟨.duty, "pilot ESD board", "divide district into five equal census zones", [], [], "", "5 zones", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 7⟩, [⟨.permission, "pilot ESD board", "readjust zone boundaries once each year", [], [], "", "once per year", "", [], ""⟩,
        ⟨.duty, "pilot ESD board", "readjust zone boundaries immediately upon boundary change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 9⟩, [⟨.duty, "component school district boards", "elect successor zone director prior to term end", [], [], "", "", "", [], ""⟩,
        ⟨.right, "elected director", "eligible for reelection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 10⟩, [⟨.duty, "elected zone directors", "appoint successor appointed director prior to term end", [], [], "", "", "", [], ""⟩,
        ⟨.right, "appointed director", "eligible for reappointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 11⟩, [⟨.procedure, "pilot ESD board", "fill vacancy occurring before end of term", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11]⟩

noncomputable def c_s334_112 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.exemption, "pilot education service district", "ORS 334.095 does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "pilot ESD board", "declare office of director vacant", ["incumbent dies or resigns"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "pilot ESD board", "declare office of director vacant", ["incumbent removed or election declared void"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.duty, "pilot ESD board", "declare office of director vacant", ["incumbent ceases being school district resident"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.duty, "pilot ESD board", "declare office of director vacant", ["incumbent ceases being zone resident"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 5⟩, [⟨.duty, "pilot ESD board", "declare office of director vacant", ["incumbent ceases duties for two months"], ["prevented by sickness or unavoidable cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 6⟩, [⟨.prohibition, "pilot ESD board", "declare vacant director's office prior to 2013-06-30", [], ["reason described in subsection (1)"], "prior to June 30, 2013", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 7⟩, [⟨.power, "court of competent jurisdiction", "remove director for misfeasance or malfeasance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s334_115 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "pilot education service district", "report governance structure to legislative committees", [], [], "prior to October 1 even-numbered year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s334_125 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.establishment, "education service district", "body corporate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "ESD board", "transact all business within ESD jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.right, "ESD board", "sue and be sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x19, "3/a/A", some 4⟩, [⟨.duty, "ESD board", "distribute school funds empowered to apportion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a/B", some 5⟩, [⟨.duty, "ESD board", "conduct audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a/C", some 6⟩, [⟨.duty, "ESD board", "perform budget and tax levying duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a/D", some 7⟩, [⟨.duty, "ESD board", "contract bonded indebtedness and levy taxes", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a/E", some 8⟩, [⟨.duty, "ESD board", "create county education bond district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 9⟩, [⟨.power, "ESD board", "contract bonded indebtedness for capital costs", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "ESD board", "exceed 7.95 percent taxable real market value", [], [], "", "7.95 percent", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 10⟩, [], true⟩,
    ⟨⟨x19, "4/a", some 11⟩, [⟨.power, "ESD board", "provide services required by local service plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 12⟩, [⟨.power, "ESD board", "provide funds to component school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/c", some 13⟩, [⟨.duty, "ESD board", "provide funds to withdrawn school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/d", some 14⟩, [⟨.power, "ESD board", "contract with withdrawn or outside school districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 15⟩, [⟨.power, "ESD board", "employ and fix compensation of personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 16⟩, [], true⟩,
    ⟨⟨x19, "6/a", some 17⟩, [⟨.power, "ESD board", "locate, buy, accept, or lease property", [], [], "", "up to 30 years", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b", some 18⟩, [⟨.power, "ESD board", "acquire personal property by lease-purchase agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/c", some 19⟩, [⟨.power, "ESD board", "lease, sell, and convey unnecessary property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/d", some 20⟩, [⟨.power, "ESD board", "purchase relocatable structures in installment transactions", [], [], "", "not more than 10 years", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/e", some 21⟩, [⟨.power, "ESD board", "accept and use donated money or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 22⟩, [⟨.power, "ESD board", "adopt rules necessary to carry out duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 23⟩, [⟨.power, "education service district", "contract for service delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "9/a", some 25⟩, [⟨.duty, "education service district", "review operations and submit consolidation plans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "ESD and component districts", "submit annual report to State Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "9/b", some 26⟩, [⟨.definition, "operations", "specified administrative, business, and operational services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 25, some 26]⟩

noncomputable def c_s334_127 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "ESD real property", "passes to successor district", [], [], "", "", "", [], ""⟩,
        ⟨.power, "successor district", "treat real property as predecessor did", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "school district and ESD", "determine disposition of located real property", ["school district withdraws from ESD"], [], "", "", "", [], ""⟩,
        ⟨.effect, "education service district", "retains real property if unable to agree", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s334_145 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "county", "provide space for ESD board and staff", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "charge reasonable sum as rent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "ESD board", "rent space required if offered inadequate", [], [], "", "", "", [], ""⟩,
        ⟨.power, "ESD board", "purchase required space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.power, "education service district", "provide space for specified service providers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s334_175 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "education service district", "provide regionalized core services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.purpose, "regionalized core services", "assist districts in legal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.purpose, "regionalized core services", "improve student learning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.purpose, "regionalized core services", "enhance quality of instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.purpose, "regionalized core services", "enable equitable access to resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e", some 5⟩, [⟨.purpose, "regionalized core services", "maximize operational and fiscal efficiencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 6⟩, [⟨.duty, "education service district", "provide services per local service plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 7⟩, [⟨.duty, "local service plan", "include programs for special needs children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 8⟩, [⟨.duty, "local service plan", "include technology support for component districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 9⟩, [], true⟩,
    ⟨⟨x22, "2/c/A", some 10⟩, [⟨.duty, "local service plan", "include services supporting state and federal compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c/B", some 11⟩, [⟨.duty, "local service plan", "include services facilitating standards review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c/C", some 12⟩, [⟨.duty, "local service plan", "include continuous school improvement planning services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c/D", some 13⟩, [⟨.duty, "local service plan", "include schoolwide behavior and climate services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c/E", some 14⟩, [⟨.duty, "local service plan", "include career and technical education services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 15⟩, [⟨.duty, "local service plan", "include administrative and support services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/e", some 16⟩, [⟨.duty, "local service plan", "include other legally required services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 17⟩, [⟨.permission, "local service plan", "include other regional needs services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 18⟩, [⟨.duty, "local service plan", "contain annual performance measures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 19⟩, [], true⟩,
    ⟨⟨x22, "5/a", some 20⟩, [⟨.procedure, "ESD board", "adopt local service plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/b", some 21⟩, [⟨.procedure, "component school districts", "approve local service plan by resolution", [], [], "on or before March 1", "two-thirds of districts with majority ADM", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 22⟩, [⟨.power, "ESD board", "amend local service plan at any time", ["component districts approve amendment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 23⟩, [⟨.power, "component school district", "contract with public entity for services", ["local service plan inadequate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "8", some 24⟩, [⟨.power, "education service district", "provide services directly or through schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "9", some 25⟩, [⟨.power, "education service district", "provide services cooperatively or by contract", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s334_177 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "local revenues of ESD", "meaning in ORS 327.019 excluding (8)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "ESD board", "expend at least 90 percent funds", [], [], "", "at least 90 percent", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/a", some 3⟩, [⟨.right, "eligible school district board", "request percentage of funds be distributed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x23, "3/b/A", some 5⟩, [⟨.duty, "requesting school district board", "make request to ESD board", [], [], "by November 1 prior year", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b/B", some 6⟩, [⟨.duty, "requesting school district board", "designate percentage of amounts to be distributed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x23, "3/c/A", some 8⟩, [⟨.duty, "ESD board", "approve request submitted under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c/B", some 9⟩, [⟨.duty, "ESD board", "determine amounts attributable based on ADMw", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/d", some 10⟩, [], true⟩,
    ⟨⟨x23, "3/d/A", some 11⟩, [⟨.effect, "school district", "act only in advisory governance capacity", ["designated percentage over 50 under 100"], [], "", "over 50% under 100%", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/d/B", some 12⟩, [⟨.effect, "school district", "considered withdrawn from education service district", ["designated percentage is 100 percent"], [], "", "100 percent", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 13⟩, [⟨.duty, "ESD board", "expend 100 percent School Improvement Fund", [], [], "", "100 percent", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 14⟩, [⟨.effect, "expenditure requirements", "apply only to retained amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s334_185 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "education service district", "provide entrepreneurial services and facilities", ["part of plan", "business plan", "need addressed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.procedure, "entrepreneurial services", "be part of local service plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.procedure, "entrepreneurial services", "be provided pursuant to business plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.procedure, "entrepreneurial services", "have primary purpose addressing component need", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 4⟩, [⟨.duty, "education service district", "submit entrepreneurial services for component approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 5⟩, [⟨.prohibition, "education service district", "include noncomponent pupils in percentage computation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 6⟩, [⟨.permission, "entrepreneurial services and facilities", "provided under contract or reimbursable basis", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reimbursable expenditures", "limited to moneys received and exempt budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 7⟩, [⟨.duty, "budget estimates", "show receivable estimates as offsetting items", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s334_215 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "ESD board", "accept gifts and bequests of money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "ESD board", "deposit money in special fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "ESD board", "expend money for donated purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s334_217 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "State Board of Education", "establish adequacy standards by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "designated nonstandard ESD", "file plan to meet standards", ["determined nonstandard by Superintendent"], [], "", "", "", [], ""⟩,
        ⟨.power, "Superintendent of Public Instruction", "accept, reject, or modify filed plan", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "nonstandard district", "comply with plan approved by superintendent", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "nonstandard district", "conditionally standard until deficiencies corrected", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "nonstandard district", "designated standard upon correcting all deficiencies", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "nonstandard district", "correct all deficiencies within 180 days", [], [], "within 180 days from acceptance", "", "", [], ""⟩,
        ⟨.power, "Superintendent of Public Instruction", "impose sanctions if corrections not made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "State Board of Education", "establish noncompliance sanctions by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/a", some 3⟩, [⟨.power, "State Board of Education", "order mandatory merger of nonstandard ESD", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 4⟩, [⟨.power, "State Board of Education", "impose sanctions described in ORS 342.173", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/c", some 5⟩, [⟨.power, "State Board of Education", "withhold funds from State School Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/d", some 6⟩, [⟨.power, "State Board of Education", "remove superintendent of ESD", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/e", some 7⟩, [⟨.power, "State Board of Education", "assume temporary governance of ESD", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/f", some 8⟩, [⟨.power, "State Board of Education", "dissolve education service district", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s334_219 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "ESD board", "produce annual performance and finance report", [], [], "no later than October 1", "", "", [], ""⟩,
        ⟨.purpose, "annual report", "provide information and improve service districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.duty, "annual report", "include size and demographics of ESD", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.duty, "annual report", "include number of students served", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 4⟩, [⟨.duty, "annual report", "include services provided and alignment with goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/d", some 5⟩, [⟨.duty, "annual report", "include hours of services by category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/e", some 6⟩, [⟨.duty, "annual report", "include staff of ESD by category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/f", some 7⟩, [⟨.duty, "annual report", "include use of distance learning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/g", some 8⟩, [⟨.duty, "annual report", "include revenue, expenditures, and salary information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 9⟩, [], true⟩,
    ⟨⟨x27, "3/a", some 10⟩, [], true⟩,
    ⟨⟨x27, "3/a/A", some 11⟩, [⟨.duty, "ESD board", "submit report to component school districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a/B", some 12⟩, [⟨.duty, "ESD board", "submit report to Department of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 13⟩, [⟨.duty, "ESD board", "make report available at offices and online", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s334_225 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "education service district board", "employ licensed superintendent", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "superintendent", "serve as board's executive officer; give bond", [], [], "", "", "", [], ""⟩,
        ⟨.power, "education service district board", "prescribe superintendent duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "education service district board", "fix term, compensation, office, traveling expenses", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "contract for employment", "provide for termination prior to expiration", [], [], "", "", "", [], ""⟩,
        ⟨.power, "education service district board", "terminate superintendent without cause", ["contract allows", "at least 12 months' notice"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "education service district board", "wrongful termination or subsection (4) termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "education service district board", "designate superintendent as district clerk", [], [], "", "", "", [], ""⟩,
        ⟨.power, "education service district board", "appoint deputies to superintendent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x28, "4/a/A", some 5⟩, [⟨.prohibition, "education service district board", "direct superintendent to violate applicable law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/a/B", some 6⟩, [⟨.prohibition, "education service district board", "take adverse employment action for legal compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/a/C", some 7⟩, [⟨.prohibition, "education service district board", "employ superintendent under contract waiving protections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/b", some 8⟩, [], true⟩,
    ⟨⟨x28, "4/b/A", some 9⟩, [⟨.definition, "local, state or federal law", "directive having the force of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/b/B", some 10⟩, [⟨.definition, "superintendent", "includes an interim superintendent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s334_231 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.definition, "classified school employee", "represented employee not requiring teaching/admin license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.right, "classified school employee", "dismissed, demoted or disciplined only for cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s334_240 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "ORS 294.305 to 294.565", "governs education service district board", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.duty, "education service district board", "appoint component board members or designees", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "education service district", "majority of budget committee be component members/designees", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "budget committee", "meet if ESD board cannot fill positions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.duty, "budget committee", "prepare district operational and administrative budget", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "education service district board", "adopt budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.duty, "education service district board", "ensure preparation of annual audit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s334_285 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "education service district board", "certify taxes and apportionment to assessor", [], [], "before July 15 annually", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "extend levy uniformly on assessment roll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "education service district board", "split taxes into elementary and secondary portions", ["necessary to avoid double taxation"], [], "", "", "", [], ""⟩,
        ⟨.effect, "elementary portion", "two-thirds of total taxes", ["necessary to avoid double taxation"], [], "", "2/3", "", [], ""⟩,
        ⟨.effect, "high school portion", "one-third of total taxes", ["necessary to avoid double taxation"], [], "", "1/3", "", [], ""⟩,
        ⟨.duty, "education service district board", "certify elementary and high school amounts", [], [], "before July 15", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "extend split taxes on rolls", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "elementary taxes", "apply to property provided elementary education", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "high school taxes", "apply to property provided high school education", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s334_293 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "each education service district", "levy direct annual tax to pay bonds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "education service district board", "include bond taxes in district budget", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s334_370 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "education service district board", "include emergency aid fund in budget", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "emergency aid fund", "maximum five percent of combined budget", [], [], "", "<= 5 percent", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s334_550 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.definition, "obligations", "contractual obligations, contracts and collective bargaining agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x34, "1/b/A", some 3⟩, [⟨.definition, "reorganized", "change in education service district boundaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b/B", some 4⟩, [⟨.definition, "reorganized", "change in ESD governance structure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 5⟩, [⟨.effect, "employees of reorganized district", "considered employees of new district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "new education service district", "succeeds previous district as contract party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 6⟩, [⟨.right, "employees in new district", "retain seniority, sick leave, vacation leave", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 7⟩, [⟨.effect, "property of reorganized district", "considered property of new district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 8⟩, [⟨.effect, "obligations of reorganized district", "considered obligations of new district", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s334_690 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.effect, "State Board of Education", "constitutes boundary board for ESDs", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.duty, "State Board of Education", "consider student population of 10,000", [], [], "", ">= 10,000 students", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.duty, "State Board of Education", "consider ability to support staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 3⟩, [⟨.duty, "State Board of Education", "consider community, topography, climate and highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/d", some 4⟩, [⟨.duty, "State Board of Education", "consider driving time under 2.5 hours", [], [], "", "<= 2.5 hours", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/e", some 5⟩, [⟨.duty, "State Board of Education", "consider presence of post-secondary institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 6⟩, [⟨.procedure, "boundary change", "filed with county assessor and Revenue Department", [], [], "", "", "for ad valorem taxation", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s334_710 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "joining ESD boards", "present petition to state board", ["resolutions or mutual consent"], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.effect, "resolutions", "from boards representing 2/3 districts and majority ADM", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.effect, "mutual consent", "majority vote of each board approves petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.duty, "State Board of Education", "review petitions, give notice, hold hearings", [], [], "within 15 days after meeting", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s334_720 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "State Board of Education", "cause proposed district effect discussed at hearings", [], [], "", "", "", [], ""⟩,
        ⟨.right, "resident of affected districts", "be heard regarding proposal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "State Board of Education", "order proposed merger", ["board determines proposal feasible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.effect, "new district", "exists May 31 of following year", [], [], "May 31 following order", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s334_730 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [], true⟩,
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "boards of directors", "meet together upon call of board chair", [], [], "immediately after order; u:ORS 255.400 to 255.424", "", "", [], ""⟩,
        ⟨.duty, "joint board of directors", "divide district into seven to 11 zones", [], [], "", "7 to 11 zones", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "joint board of directors", "call special election to elect directors", [], [], "within 90 days after zones established", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s334_740 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.procedure, "zone director candidate nomination", "petition signed by registered zone electors", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩,
        ⟨.procedure, "at-large candidate nomination", "petition signed by district electors", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩,
        ⟨.duty, "candidate", "be qualified voter and qualified director candidate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s334_750 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], true⟩,
    ⟨⟨x40, "1", some 0⟩, [⟨.procedure, "new board of directors", "take office July 1 following election", [], ["ORS 255.400 to 255.424"], "July 1 following election", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.effect, "minority of directors", "serve terms expiring June 30 after first election", [], [], "June 30 after first election", "", "", [], ""⟩,
        ⟨.effect, "majority of directors", "serve terms expiring June 30 after second election", [], [], "June 30 after second election", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.procedure, "directors first elected", "determine by lot length of term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 3⟩, [⟨.effect, "preexisting boards of directors", "terms terminate when new board qualifies", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s334_760 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.power, "board of directors of new ESD", "take essential actions prior to district existence", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "budgets of component ESDs", "pay board expenditures on prorated basis", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s334_770 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.effect, "new board of directors", "has same duties and authority as ESD boards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s334_003, c_s334_005, c_s334_010, c_s334_013, c_s334_015, c_s334_017, c_s334_019, c_s334_022, c_s334_025, c_s334_032, c_s334_035, c_s334_045, c_s334_090, c_s334_095, c_s334_100, c_s334_105, c_s334_108, c_s334_112, c_s334_115, c_s334_125, c_s334_127, c_s334_145, c_s334_175, c_s334_177, c_s334_185, c_s334_215, c_s334_217, c_s334_219, c_s334_225, c_s334_231, c_s334_240, c_s334_285, c_s334_293, c_s334_370, c_s334_550, c_s334_690, c_s334_710, c_s334_720, c_s334_730, c_s334_740, c_s334_750, c_s334_760, c_s334_770]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s334_003, c_s334_005, c_s334_010, c_s334_013, c_s334_015, c_s334_017, c_s334_019, c_s334_022, c_s334_025, c_s334_032, c_s334_035, c_s334_045, c_s334_090, c_s334_095, c_s334_100, c_s334_105, c_s334_108, c_s334_112, c_s334_115, c_s334_125, c_s334_127, c_s334_145, c_s334_175, c_s334_177, c_s334_185, c_s334_215, c_s334_217, c_s334_219, c_s334_225, c_s334_231, c_s334_240, c_s334_285, c_s334_293, c_s334_370, c_s334_550, c_s334_690, c_s334_710, c_s334_720, c_s334_730, c_s334_740, c_s334_750, c_s334_760, c_s334_770].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T334.N0
