import UsLaw.Kernel.Norm
import States.OR.Code.T188.S0

namespace States.OR.Rules.Code.T188.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T188.«s188.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T188.«s188.016»
noncomputable abbrev x2 : Sec := States.OR.Code.T188.«s188.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T188.«s188.110»
noncomputable abbrev x4 : Sec := States.OR.Code.T188.«s188.120»
noncomputable abbrev x5 : Sec := States.OR.Code.T188.«s188.125»
noncomputable abbrev x6 : Sec := States.OR.Code.T188.«s188.140»
noncomputable abbrev x7 : Sec := States.OR.Code.T188.«s188.300»
noncomputable abbrev x8 : Sec := States.OR.Code.T188.«s188.305»

noncomputable def c_s188_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Legislative Assembly or Secretary", "consider apportionment criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "Legislative Assembly or Secretary", "make each district contiguous", [], ["impracticable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "Legislative Assembly or Secretary", "make each district equal population", [], ["impracticable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.duty, "Legislative Assembly or Secretary", "utilize geographic or political boundaries", [], ["impracticable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.duty, "Legislative Assembly or Secretary", "not divide communities of common interest", [], ["impracticable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.duty, "Legislative Assembly or Secretary", "connect each district by transportation links", [], ["impracticable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 6⟩, [⟨.prohibition, "Legislative Assembly or Secretary", "draw district favoring party, incumbent, person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 7⟩, [⟨.prohibition, "Legislative Assembly or Secretary", "draw district diluting minority voting strength", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 8⟩, [⟨.duty, "Legislative Assembly or Secretary", "include two House districts per Senate district", [], [], "", "2 House per Senate", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s188_016 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Legislative Assembly", "hold at least 10 public hearings", [], [], "prior to proposing plan", "at least 10 hearings", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.duty, "Legislative Assembly or Secretary", "hold six public hearings", [], ["impracticable"], "after proposal, before adoption", "6 hearings", "", [], ""⟩,
        ⟨.effect, "plan adoption", "not delayed by hearing impracticability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.duty, "Legislative Assembly or Secretary", "conduct hearings in districts or videoconferencing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 7⟩, [⟨.duty, "Legislative Assembly or Secretary", "provide public notice of hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 8⟩, [⟨.duty, "Legislative Assembly or Secretary", "hold one subsection (1) hearing per district", [], [], "", "at least 1 hearing", "each congressional district", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 9⟩, [⟨.duty, "Legislative Assembly or Secretary", "hold hearings in population shift areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 12⟩, [⟨.duty, "Legislative Assembly or Secretary", "permit remote public testimony via video", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7, some 8, some 9, some 12]⟩

noncomputable def c_s188_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Secretary of State", "adopt necessary rules for reapportionment duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s188_110 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "electorate", "elect one US Representative per district", [], [], "general election every 2 years", "1 Representative", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s188_120 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Governor", "call special election to fill vacancy", ["vacancy before 61st day before election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Governor", "call special election to fill Senator vacancy", ["vacancy 62nd day through election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.procedure, "Governor", "hold Senate special election within timeframe", [], [], "80 to 150 days post-vacancy", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 5⟩, [⟨.procedure, "major political party", "select and certify Representative nominee", ["election called before 80th day"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "place nominee name on ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 6⟩, [⟨.duty, "Secretary of State", "conduct special primary election", ["election called after 79th day"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "candidate", "file declaration or nominating petition", [], [], "within 10 days of writ", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a", some 8⟩, [⟨.duty, "Governor", "fill US Senator vacancy by appointment", [], [], "no later than 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 9⟩, [], true⟩,
    ⟨⟨x4, "6/b/A", some 10⟩, [⟨.duty, "appointed Senator", "be qualified citizen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b/B", some 11⟩, [⟨.duty, "appointed Senator", "be affiliated with same political party", [], [], "at least 180 days pre-vacancy", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/c", some 12⟩, [⟨.procedure, "state", "determine political affiliation under ORS 236.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/d", some 13⟩, [⟨.effect, "Senate appointment", "expires at term end or successor election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/e", some 14⟩, [⟨.prohibition, "Governor", "appoint Governor to US Senator vacancy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s188_125 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.definition, "Elector", "meaning given that term in ORS 247.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.definition, "Legislatively adopted reapportionment plan", "congressional plan passed and signed or enacted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [⟨.right, "elector", "petition Marion County Circuit Court challenging plan", [], [], "on or before August 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [⟨.right, "elector", "petition court requesting congressional reapportionment", ["Assembly failed or veto not overridden"], [], "on or before August 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/A", some 6⟩, [], false⟩,
    ⟨⟨x5, "2/b/B", some 7⟩, [], false⟩,
    ⟨⟨x5, "3", some 8⟩, [⟨.duty, "Secretary of State", "serve as respondent in elector petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 9⟩, [⟨.right, "elector", "petition to intervene", [], [], "on or before August 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 11⟩, [⟨.permission, "petitioner", "include materials from legislative record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 12⟩, [], true⟩,
    ⟨⟨x5, "5/b/A", some 13⟩, [⟨.duty, "petitioner challenging plan", "include challenged plan and defect explanation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b/B", some 14⟩, [⟨.duty, "petitioner requesting plan", "include proposed plan and compliance explanation", ["no legislative plan passed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/c", some 15⟩, [⟨.duty, "intervenor", "include explanation of defects in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 16⟩, [⟨.duty, "Chief Justice", "appoint special judicial panel and presiding judge", ["petition filed under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 17⟩, [], true⟩,
    ⟨⟨x5, "7/a", some 18⟩, [⟨.power, "special judicial panel", "consolidate filed petitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/b", some 19⟩, [⟨.power, "special judicial panel", "allow amicus curiae briefs and argument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/c", some 20⟩, [⟨.power, "special judicial panel", "request appointment of special master", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Chief Justice", "appoint qualified judge as special master", ["special judicial panel requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 21⟩, [], true⟩,
    ⟨⟨x5, "8/a", some 22⟩, [⟨.duty, "special judicial panel", "affirm plan if compliant; else create plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/b", some 23⟩, [⟨.duty, "special judicial panel", "consider submitted plans; may create plan", ["no legislative plan passed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9/a", some 25⟩, [⟨.duty, "special judicial panel", "decide whether to dismiss challenge petition", [], [], "by September 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9/b", some 26⟩, [⟨.right, "party to action", "appeal dismissal to Supreme Court", [], [], "on or before September 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10/a", some 28⟩, [⟨.duty, "special judicial panel", "decide other petitions under subsection (2)", [], [], "by October 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10/b", some 29⟩, [⟨.right, "party to action", "appeal decision to Supreme Court", [], [], "on or before October 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11", some 30⟩, [], true⟩,
    ⟨⟨x5, "11/a", some 31⟩, [⟨.duty, "Supreme Court", "hear appeal under subsection (9) or (10)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11/b", some 32⟩, [], true⟩,
    ⟨⟨x5, "11/b/A", some 33⟩, [⟨.duty, "Supreme Court", "affirm plan if compliant; else create plan", ["legislatively adopted plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11/b/B", some 34⟩, [⟨.duty, "Supreme Court", "affirm plan if compliant; else create plan", ["unanimous panel plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11/b/C", some 35⟩, [⟨.power, "Supreme Court", "try cause anew upon the record; decide plan", ["split panel plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12", some 36⟩, [], true⟩,
    ⟨⟨x5, "12/a", some 37⟩, [⟨.duty, "Supreme Court", "decide approval of legislative plan unchanged", ["subsection (9) appeal"], [], "by October 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12/b", some 38⟩, [⟨.duty, "Supreme Court", "direct panel to make changes", ["amendment or substitution needed"], [], "by November 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12/c", some 39⟩, [⟨.duty, "special judicial panel", "submit revised plan to Supreme Court", [], [], "by December 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12/d", some 40⟩, [⟨.duty, "Supreme Court", "review revised plan and approve final plan", [], [], "by December 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13", some 41⟩, [], true⟩,
    ⟨⟨x5, "13/a", some 42⟩, [⟨.duty, "Supreme Court", "decide approval of plan without changes", ["subsection (10) appeal", "legislative or unanimous"], [], "by November 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13/b", some 43⟩, [⟨.duty, "Supreme Court", "decide approval of split decision plan", [], [], "by November 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13/c", some 44⟩, [⟨.duty, "Supreme Court", "direct panel to make changes", ["changes required"], [], "by November 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13/d", some 45⟩, [⟨.duty, "special judicial panel", "submit revised plan to Supreme Court", [], [], "by December 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13/e", some 46⟩, [⟨.duty, "Supreme Court", "review revised plan and approve final plan", [], [], "by December 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "14", some 47⟩, [⟨.effect, "final reapportionment plan", "operative January 1 following final deadline", [], [], "January 1 next following", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 25, some 26, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47]⟩

noncomputable def c_s188_140 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "State of Oregon", "portioned into First Congressional District", [], [], "", "", "specified counties and census tracts", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.definition, "Second District", "specified counties and census tracts/blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.definition, "Third District", "specified parts of Clackamas, Multnomah, and Hood River", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.effect, "Fourth Congressional District", "consists of specified counties and census tracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.definition, "Fifth District", "described Oregon congressional district territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.definition, "Sixth District", "specified tracts and blocks within designated counties", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s188_300 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "First District", "specified census tracts, blocks, and Curry County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.definition, "Second District", "specified census tracts and blocks in Douglas, Jackson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.definition, "Third District", "specified census tracts in Josephine County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.definition, "Fourth District", "specified tracts in Douglas, Jackson, Josephine counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.definition, "Fifth District", "specified Jackson County census tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.definition, "Sixth District", "specified Jackson County census tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 6⟩, [⟨.definition, "Seventh District", "specified Lane County census tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 7⟩, [⟨.definition, "Eighth District", "specified census tracts in Lane County", [], [], "", "", "Lane County", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 8⟩, [⟨.definition, "Ninth District", "specified tracts in Coos, Douglas, Lane", [], [], "", "", "Coos, Douglas, Lane Counties", [], ""⟩], true⟩,
    ⟨⟨x7, "10", some 9⟩, [⟨.definition, "Tenth District", "specified tracts and Lincoln County", [], [], "", "", "Benton, Lane, Lincoln Counties", [], ""⟩], true⟩,
    ⟨⟨x7, "11", some 10⟩, [⟨.definition, "Eleventh District", "specified tracts and blocks in Linn, Marion", [], [], "", "", "Linn County and Marion County", [], ""⟩], true⟩,
    ⟨⟨x7, "12", some 11⟩, [⟨.effect, "Twelfth District", "comprises specified Lane and Linn tracts and blocks", [], [], "", "", "Lane County; Linn County", [], ""⟩], true⟩,
    ⟨⟨x7, "13", some 12⟩, [⟨.effect, "Thirteenth District", "comprises specified Lane County tracts and blocks", [], [], "", "", "Lane County", [], ""⟩], true⟩,
    ⟨⟨x7, "14", some 13⟩, [⟨.effect, "Fourteenth District", "comprises specified Lane County tracts and blocks", [], [], "", "", "Lane County", [], ""⟩], true⟩,
    ⟨⟨x7, "15", some 14⟩, [⟨.effect, "Fifteenth District", "comprises specified Benton, Linn, Marion tracts, blocks", [], [], "", "", "Benton, Linn, Marion counties", [], ""⟩], true⟩,
    ⟨⟨x7, "16", some 15⟩, [⟨.effect, "Sixteenth District", "comprises specified Benton County tracts and blocks", [], [], "", "", "Benton County", [], ""⟩], true⟩,
    ⟨⟨x7, "17", some 16⟩, [⟨.definition, "Seventeenth District", "specified Linn and Marion County census tracts/blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "18", some 17⟩, [⟨.definition, "Eighteenth District", "specified areas of Clackamas and Marion Counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "19", some 18⟩, [⟨.definition, "Nineteenth District", "specified area of Marion County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "20", some 19⟩, [⟨.definition, "Twentieth District", "specified areas of Marion and Polk Counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "21", some 20⟩, [⟨.definition, "Twenty-first District", "specified area of Marion County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "22", some 21⟩, [⟨.definition, "Twenty-second District", "specified area of Marion County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "23", some 22⟩, [⟨.definition, "Twenty-third District", "specified tracts and blocks", [], [], "", "", "Polk County and Yamhill County", [], ""⟩], true⟩,
    ⟨⟨x7, "24", some 23⟩, [⟨.definition, "Twenty-fourth District", "specified tracts and blocks", [], [], "", "", "Polk County and Yamhill County", [], ""⟩], true⟩,
    ⟨⟨x7, "25", some 24⟩, [⟨.definition, "Twenty-fifth District", "specified census tracts in Washington County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "26", some 25⟩, [⟨.definition, "Twenty-sixth District", "specified census tracts in Clackamas, Washington, Yamhill", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "27", some 26⟩, [⟨.definition, "Twenty-seventh District", "specified census tracts in Washington County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "28", some 27⟩, [⟨.definition, "Twenty-eighth District", "specified census tracts in Multnomah, Washington counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "29", some 28⟩, [⟨.definition, "Twenty-ninth District", "specified portion of Washington County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "30", some 29⟩, [⟨.definition, "Thirtieth District", "specified portion of Washington County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "31", some 30⟩, [⟨.definition, "Thirty-first District", "specified Columbia, Multnomah, Washington, Yamhill portions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "32", some 31⟩, [⟨.definition, "Thirty-second District", "Clatsop, Tillamook, specified Columbia portion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "33", some 32⟩, [⟨.definition, "Thirty-third District", "specified Multnomah and Washington portions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "34", some 33⟩, [⟨.definition, "Thirty-fourth District", "specified Multnomah and Washington tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "35", some 34⟩, [⟨.definition, "Thirty-fifth District", "specified Washington County tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "36", some 35⟩, [⟨.definition, "Thirty-sixth District", "specified Washington County tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "37", some 36⟩, [⟨.definition, "Thirty-seventh District", "specified Clackamas and Washington tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "38", some 37⟩, [⟨.definition, "Thirty-eighth District", "specified Clackamas and Multnomah tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "39", some 38⟩, [⟨.definition, "Thirty-ninth District", "specified Clackamas and Multnomah tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "40", some 39⟩, [⟨.definition, "Fortieth District", "specified census tracts in Clackamas County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "41", some 40⟩, [⟨.definition, "Forty-first District", "specified tracts in Clackamas and Multnomah", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "42", some 41⟩, [⟨.definition, "Forty-second District", "specified census tracts in Multnomah County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "43", some 42⟩, [⟨.definition, "Forty-third District", "specified Multnomah County census tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "44", some 43⟩, [⟨.definition, "Forty-fourth District", "specified Multnomah County census tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "45", some 44⟩, [⟨.definition, "Forty-fifth District", "specified Multnomah County census tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "46", some 45⟩, [⟨.definition, "Forty-sixth District", "specified Multnomah County census tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "47", some 46⟩, [⟨.definition, "Forty-seventh District", "described Multnomah County area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "48", some 47⟩, [⟨.definition, "Forty-eighth District", "described Clackamas and Multnomah area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "49", some 48⟩, [⟨.definition, "Forty-ninth District", "described Multnomah County area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "50", some 49⟩, [⟨.definition, "Fiftieth District", "described Multnomah County area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "51", some 50⟩, [⟨.definition, "Fifty-first District", "described Clackamas County area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "52", some 51⟩, [⟨.definition, "Fifty-second District", "specified tracts and blocks", [], [], "", "", "Clackamas, Hood River, Multnomah, Wasco", [], ""⟩], true⟩,
    ⟨⟨x7, "53", some 52⟩, [⟨.definition, "Fifty-third District", "specified tracts and blocks", [], [], "", "", "Deschutes County", [], ""⟩], true⟩,
    ⟨⟨x7, "54", some 53⟩, [⟨.definition, "Fifty-fourth District", "specified tracts and blocks", [], [], "", "", "Deschutes County", [], ""⟩], true⟩,
    ⟨⟨x7, "55", some 54⟩, [⟨.definition, "Fifty-fifth District", "specified Deschutes and Klamath tracts and blocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "56", some 55⟩, [⟨.definition, "Fifty-sixth District", "specified census tracts and blocks in Jackson and Klamath Counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "57", some 56⟩, [⟨.definition, "Fifty-seventh District", "described geographic areas and census tracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "58", some 57⟩, [⟨.effect, "Fifty-eighth District", "composed of described areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "59", some 58⟩, [⟨.effect, "Fifty-ninth District", "composed of described areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "60", some 59⟩, [⟨.effect, "Sixtieth District", "composed of described areas", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59]⟩

noncomputable def c_s188_305 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s188_010, c_s188_016, c_s188_025, c_s188_110, c_s188_120, c_s188_125, c_s188_140, c_s188_300, c_s188_305]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s188_010, c_s188_016, c_s188_025, c_s188_110, c_s188_120, c_s188_125, c_s188_140, c_s188_300, c_s188_305].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T188.N0
