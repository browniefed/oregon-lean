import UsLaw.Kernel.Norm
import States.OR.Code.T326.S0

namespace States.OR.Rules.Code.T326.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T326.«s326.011»
noncomputable abbrev x1 : Sec := States.OR.Code.T326.«s326.021»
noncomputable abbrev x2 : Sec := States.OR.Code.T326.«s326.031»
noncomputable abbrev x3 : Sec := States.OR.Code.T326.«s326.041»
noncomputable abbrev x4 : Sec := States.OR.Code.T326.«s326.051»
noncomputable abbrev x5 : Sec := States.OR.Code.T326.«s326.111»
noncomputable abbrev x6 : Sec := States.OR.Code.T326.«s326.113»
noncomputable abbrev x7 : Sec := States.OR.Code.T326.«s326.115»
noncomputable abbrev x8 : Sec := States.OR.Code.T326.«s326.125»
noncomputable abbrev x9 : Sec := States.OR.Code.T326.«s326.145»
noncomputable abbrev x10 : Sec := States.OR.Code.T326.«s326.300»
noncomputable abbrev x11 : Sec := States.OR.Code.T326.«s326.310»
noncomputable abbrev x12 : Sec := States.OR.Code.T326.«s326.320»
noncomputable abbrev x13 : Sec := States.OR.Code.T326.«s326.323»
noncomputable abbrev x14 : Sec := States.OR.Code.T326.«s326.327»
noncomputable abbrev x15 : Sec := States.OR.Code.T326.«s326.340»
noncomputable abbrev x16 : Sec := States.OR.Code.T326.«s326.350»
noncomputable abbrev x17 : Sec := States.OR.Code.T326.«s326.425»
noncomputable abbrev x18 : Sec := States.OR.Code.T326.«s326.430»
noncomputable abbrev x19 : Sec := States.OR.Code.T326.«s326.432»
noncomputable abbrev x20 : Sec := States.OR.Code.T326.«s326.435»
noncomputable abbrev x21 : Sec := States.OR.Code.T326.«s326.438»
noncomputable abbrev x22 : Sec := States.OR.Code.T326.«s326.440»
noncomputable abbrev x23 : Sec := States.OR.Code.T326.«s326.442»
noncomputable abbrev x24 : Sec := States.OR.Code.T326.«s326.500»
noncomputable abbrev x25 : Sec := States.OR.Code.T326.«s326.520»
noncomputable abbrev x26 : Sec := States.OR.Code.T326.«s326.530»
noncomputable abbrev x27 : Sec := States.OR.Code.T326.«s326.540»
noncomputable abbrev x28 : Sec := States.OR.Code.T326.«s326.543»
noncomputable abbrev x29 : Sec := States.OR.Code.T326.«s326.545»
noncomputable abbrev x30 : Sec := States.OR.Code.T326.«s326.547»
noncomputable abbrev x31 : Sec := States.OR.Code.T326.«s326.549»
noncomputable abbrev x32 : Sec := States.OR.Code.T326.«s326.552»
noncomputable abbrev x33 : Sec := States.OR.Code.T326.«s326.553»
noncomputable abbrev x34 : Sec := States.OR.Code.T326.«s326.555»
noncomputable abbrev x35 : Sec := States.OR.Code.T326.«s326.556»
noncomputable abbrev x36 : Sec := States.OR.Code.T326.«s326.557»
noncomputable abbrev x37 : Sec := States.OR.Code.T326.«s326.558»
noncomputable abbrev x38 : Sec := States.OR.Code.T326.«s326.561»
noncomputable abbrev x39 : Sec := States.OR.Code.T326.«s326.565»
noncomputable abbrev x40 : Sec := States.OR.Code.T326.«s326.575»
noncomputable abbrev x41 : Sec := States.OR.Code.T326.«s326.580»
noncomputable abbrev x42 : Sec := States.OR.Code.T326.«s326.603»
noncomputable abbrev x43 : Sec := States.OR.Code.T326.«s326.604»
noncomputable abbrev x44 : Sec := States.OR.Code.T326.«s326.606»
noncomputable abbrev x45 : Sec := States.OR.Code.T326.«s326.607»
noncomputable abbrev x46 : Sec := States.OR.Code.T326.«s326.695»
noncomputable abbrev x47 : Sec := States.OR.Code.T326.«s326.726»

noncomputable def c_s326_011 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "State Board of Education", "consider educational goals curriculum and maintenance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_021 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.establishment, "State Treasurer or designee", "member of State Board of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.establishment, "Secretary of State designee", "member of State Board of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.power, "Governor", "appoint nine board members", [], [], "four-year term", "", "", [], ""⟩,
        ⟨.prohibition, "appointed member", "serve more than two consecutive terms", [], [], "", "2 full terms", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.duty, "Governor", "select members from districts and large", [], [], "", "", "one per congressional district; three large", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 5⟩, [⟨.duty, "Governor", "select one licensed teacher member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 6⟩, [⟨.duty, "Governor", "select one classified staff member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 7⟩, [⟨.power, "Governor", "remove appointed members for cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 8⟩, [⟨.effect, "State Treasurer Secretary of State", "nonvoting ex officio board members", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s326_031 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "vacancy appointment", "serves remainder of unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor from same congressional district", ["vacancy in congressional district appointment"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_041 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "State Board of Education", "meet at least six times yearly", [], [], "", "at least 6 times", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "State Board of Education", "elect chairperson for one year", [], [], "commencing July 1", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "elect new chairperson to June 30", ["office of chairperson permanently vacated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.right, "board member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s326_051 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "State Board of Education", "establish kindergarten and school standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "State Board of Education", "adopt rules for governance of schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "State Board of Education", "prescribe required or minimum study courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.duty, "State Board of Education", "adopt rules consistent with ORS 342.437", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [⟨.duty, "State Board of Education", "adopt rules on interscholastic activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 6⟩, [⟨.duty, "State Board of Education", "adopt nondiscrimination rules for interscholastic activities", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "discrimination", "meaning given in ORS 659.850", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/g", some 7⟩, [⟨.duty, "State Board of Education", "adopt rules eliminating mercury materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 8⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 9⟩, [⟨.power, "State Board of Education", "accept and use donated money property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Education", "deposit received money in special fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 10⟩, [⟨.power, "State Board of Education", "apply for accept contract disburse federal funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/A", some 11⟩, [], true⟩,
    ⟨⟨x4, "2/b/B", some 12⟩, [], true⟩,
    ⟨⟨x4, "2/b/C", some 13⟩, [], true⟩,
    ⟨⟨x4, "2/c", some 14⟩, [⟨.power, "State Board of Education", "adopt rules to administer nutrition programs", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s326_111 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.establishment, "Department of Education", "department created under State Board of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.establishment, "agencies and officers added", "component of Department of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.establishment, "administrative organizations and staffs", "component of Department of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.duty, "Department of Education", "exercise board's and state's school functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 6⟩, [⟨.power, "Department of Education", "conduct investigations and issue subpoenas", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court judge", "compel obedience by contempt proceedings", ["application on failure to comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 7⟩, [⟨.effect, "investigative information", "confidential and exempt from disclosure", [], [], "", "", "during ongoing investigation", [], ""⟩], true⟩,
    ⟨⟨x5, "4/c", some 8⟩, [⟨.power, "State Board of Education", "adopt rules for subpoena info gathering", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s326_113 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "departing department employee", "transfer unused sick leave to district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.permission, "departing district employee", "transfer unused sick leave to department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s326_115 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.establishment, "Department of Education Account", "account separate from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "deposit non-General Fund moneys into account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in account", "continuously appropriated to Department of Education", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_125 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.establishment, "Office of School Facilities", "office within Department of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "Office of School Facilities", "distribute hardship facility grants to districts", [], [], "", "maximum $500,000", "", [], ""⟩,
        ⟨.power, "State Board of Education", "establish hardship grant eligibility rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "Office of School Facilities", "provide technical assistance and facility standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.duty, "Office of School Facilities", "administer technical assistance certification program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.duty, "Office of School Facilities", "provide technical assistance grants to districts", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "establish technical assistance grant requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d/A", some 5⟩, [⟨.effect, "facilities assessment grant limit", "maximum $40,000", [], [], "", "maximum $40,000", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d/B", some 6⟩, [⟨.effect, "long-range facilities plan grant limit", "maximum $40,000", [], [], "", "maximum $40,000", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d/C", some 7⟩, [⟨.effect, "environmental hazards assessment grant limit", "maximum $40,000", [], [], "", "maximum $40,000", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d/D", some 8⟩, [⟨.effect, "seismic assessment grant limit", "maximum $40,000", [], [], "", "maximum $40,000", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e", some 9⟩, [⟨.duty, "Office of School Facilities", "maintain Oregon School Facilities Database", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e/A", some 10⟩, [⟨.duty, "Oregon School Facilities Database", "include comparative analysis and planning information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e/B", some 11⟩, [⟨.duty, "Oregon School Facilities Database", "include information required by board rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/f", some 12⟩, [⟨.duty, "Office of School Facilities", "administer ORS 286A.801 grant program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/g", some 13⟩, [⟨.duty, "Office of School Facilities", "administer statewide facilities assessment program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 14⟩, [⟨.duty, "State Board of Education", "adjust maximum technical assistance grants biennially", [], [], "", "", "based on Consumer Price Index", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s326_145 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.establishment, "youth advisory group", "established for section purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.duty, "Deputy Superintendent of Public Instruction", "select youth advisory group members", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "youth advisory group member", "term of office is one year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.duty, "youth advisory group", "majority must be youth aged 14-18", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "youth advisory group", "include two youth from each ESD", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x9, "2/c/A", some 5⟩, [⟨.duty, "Deputy Superintendent of Public Instruction", "consult specified entities to select members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c/A/i", some 6⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/ii", some 7⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/iii", some 8⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/iv", some 9⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/v", some 10⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/vi", some 11⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/vii", some 12⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/viii", some 13⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/ix", some 14⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/x", some 15⟩, [], true⟩,
    ⟨⟨x9, "2/c/A/xi", some 16⟩, [], true⟩,
    ⟨⟨x9, "2/c/B", some 17⟩, [⟨.duty, "Deputy Superintendent of Public Instruction", "consult Youth Development Division to select members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 18⟩, [⟨.permission, "youth advisory group", "include other members recommended and selected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 19⟩, [⟨.power, "Deputy Superintendent of Public Instruction", "provide alternate members for youth members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f/A", some 21⟩, [], true⟩,
    ⟨⟨x9, "2/f/A/i", some 22⟩, [⟨.duty, "Deputy Superintendent of Public Instruction", "ensure at least 70% from underrepresented communities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f/A/ii", some 23⟩, [⟨.duty, "Deputy Superintendent of Public Instruction", "ensure at least 50% per region from underrepresented communities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f/A/iii", some 24⟩, [⟨.duty, "Deputy Superintendent of Public Instruction", "include specified categories of youth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f/A/iii/I", some 25⟩, [], true⟩,
    ⟨⟨x9, "2/f/A/iii/II", some 26⟩, [], true⟩,
    ⟨⟨x9, "2/f/A/iii/III", some 27⟩, [], true⟩,
    ⟨⟨x9, "2/f/A/iii/IV", some 28⟩, [], true⟩,
    ⟨⟨x9, "2/f/A/iii/V", some 29⟩, [], true⟩,
    ⟨⟨x9, "2/f/A/iii/VI", some 30⟩, [], true⟩,
    ⟨⟨x9, "2/f/B", some 31⟩, [⟨.definition, "underrepresented or underserved communities", "communities with developed statewide education plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/g", some 32⟩, [⟨.effect, "youth advisory group member", "may be selected up to two terms", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Deputy Superintendent of Public Instruction", "select member for unexpired term upon vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 33⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 34⟩, [], true⟩,
    ⟨⟨x9, "3/a/A", some 35⟩, [⟨.duty, "Department of Education", "reimburse youth member travel and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a/B", some 36⟩, [⟨.duty, "Department of Education", "fund expenses not otherwise reimbursed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 37⟩, [⟨.duty, "Department of Education", "provide resources reimbursing adult assisting youth member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 38⟩, [], true⟩,
    ⟨⟨x9, "4/a", some 39⟩, [⟨.duty, "youth advisory group", "develop goals, success criteria and progress measures", [], [], "", "", "", [], ""⟩,
        ⟨.power, "youth advisory group", "modify processes, work plans, meeting structures, roles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 40⟩, [⟨.duty, "youth advisory group", "examine initiatives; make recommendations on leadership", [], [], "", "", "", [], ""⟩,
        ⟨.power, "youth advisory group", "recommend methods for evaluating initiatives and progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/c", some 41⟩, [⟨.duty, "youth advisory group", "connect with youth leaders; explore networks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "youth advisory group", "make recommendations on regional leadership networks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/d", some 42⟩, [⟨.duty, "youth advisory group", "assist with surveys, findings and recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/e", some 43⟩, [⟨.duty, "youth advisory group", "evaluate bias incident and crime reporting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "youth advisory group", "recommend support for victims of bias incidents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/f", some 44⟩, [⟨.duty, "youth advisory group", "report biennially to Legislative Assembly and Governor", [], [], "every two years", "", "", [], ""⟩,
        ⟨.duty, "youth advisory group", "provide interim updates to local entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/a", some 46⟩, [⟨.duty, "youth advisory group", "meet at least six times each year", [], [], "", "at least 6 times yearly", "", [], ""⟩,
        ⟨.duty, "youth advisory group", "meet at times requested by majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/b", some 47⟩, [⟨.duty, "youth advisory group", "meet in place and manner determined by majority", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "youth advisory group members", "attend meetings electronically", [], ["otherwise provided by majority"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 48⟩, [], true⟩,
    ⟨⟨x9, "6/a", some 49⟩, [⟨.duty, "Department of Education", "provide staff support to youth advisory group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/b", some 50⟩, [⟨.duty, "Department of Education", "support members in participating in group", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 46, some 47, some 48, some 49, some 50]⟩

noncomputable def c_s326_300 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "Governor", "is Superintendent of Public Instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.duty, "Governor", "appoint Deputy Superintendent of Public Instruction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Deputy Superintendent of Public Instruction", "have 5 years school administration experience", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "deputy superintendent appointment", "subject to confirmation by Senate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.duty, "deputy superintendent", "perform duties designated by Governor", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Governor", "responsible for acts of deputy superintendent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [⟨.power, "Governor", "remove deputy superintendent following consultation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 5⟩, [⟨.duty, "deputy superintendent", "receive salary set by Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "deputy superintendent", "be reimbursed for actual and necessary expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s326_310 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "Superintendent of Public Instruction", "superintend school officers and public schools", [], ["as provided by listed statutes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Superintendent of Public Instruction", "act as board administrative officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Superintendent of Public Instruction", "act as Department of Education head", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "Superintendent of Public Instruction", "assist boards in answering legal questions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "decision of superintendent", "guides school officers and teachers", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Superintendent of Public Instruction", "submit question to State Board of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.duty, "Superintendent of Public Instruction", "compile public school statistical information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.power, "Superintendent of Public Instruction", "appoint necessary personnel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Superintendent of Public Instruction", "designate persons to sign official papers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.duty, "Superintendent of Public Instruction", "administer adult education in public schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.duty, "Superintendent of Public Instruction", "perform other necessary functions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s326_320 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Superintendent of Public Instruction", "establish and collect supplies and publication fees", [], ["otherwise provided by law or rules"], "", "", "", [], ""⟩,
        ⟨.duty, "Superintendent of Public Instruction", "set fees not exceeding specified costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Superintendent of Public Instruction", "deposit moneys in Education Cash Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "keep record of deposited moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s326_323 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "Superintendent of Public Instruction", "use facsimile signature on personal services contracts", ["contract value is $3,000 or less"], [], "", "$3,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_327 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Superintendent of Public Instruction", "enter agreement to ensure Chinese language instruction", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_340 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.establishment, "Education Training Revolving Account", "established separate from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Superintendent of Public Instruction", "deposit conference fees with State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "account interest", "credited to Education Training Revolving Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "Superintendent of Public Instruction", "disburse account moneys to entitled persons", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s326_350 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "Superintendent of Public Instruction", "authorize staff as organization executive directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.establishment, "Educational Organizations Fund", "established separate from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Superintendent of Public Instruction", "deposit received moneys with State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to Educational Organizations Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.power, "fund interest", "disburse fund moneys to entitled persons", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s326_425 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.establishment, "Early Learning Council", "established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.purpose, "Early Learning Council", "coordinate unified early learning services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x17, "3", some 4⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 5⟩, [⟨.duty, "Early Learning Council", "designate state advisory council committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/A", some 6⟩, [], true⟩,
    ⟨⟨x17, "3/a/B", some 7⟩, [], true⟩,
    ⟨⟨x17, "3/b", some 8⟩, [⟨.duty, "Early Learning Council", "coordinate integrated early learning services system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 9⟩, [⟨.duty, "Early Learning Council", "coordinate Oregon Early Learning System", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 10⟩, [⟨.effect, "Early Learning Council", "consists of members appointed under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/a", some 12⟩, [⟨.power, "Governor", "appoint 11 voting council members", [], [], "", "11 members", "", [], ""⟩,
        ⟨.prohibition, "council member", "serve more than two consecutive terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 13⟩, [], true⟩,
    ⟨⟨x17, "5/b/A", some 14⟩, [⟨.duty, "Governor", "ensure representation of each congressional district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b/B", some 15⟩, [⟨.duty, "Governor", "ensure representation of state tribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b/C", some 16⟩, [⟨.duty, "Governor", "ensure representation of early learning workforce", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b/D", some 17⟩, [⟨.duty, "Governor", "ensure members meet specified qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b/D/i", some 18⟩, [], true⟩,
    ⟨⟨x17, "5/b/D/ii", some 19⟩, [], true⟩,
    ⟨⟨x17, "5/b/D/iii", some 20⟩, [], true⟩,
    ⟨⟨x17, "5/b/E", some 21⟩, [⟨.duty, "Governor", "solicit recommendations from legislative leaders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 22⟩, [⟨.duty, "Governor", "appoint nonvoting ex officio state agency members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 23⟩, [⟨.duty, "Early Learning System Director", "direct and supervise council activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 24⟩, [⟨.power, "Early Learning Council", "adopt necessary rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Early Learning Council", "appoint advisory committee for child care rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s326_430 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1/a", some 1⟩, [⟨.establishment, "Department of Early Learning and Care", "established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "department", "divide functions into administrative divisions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Early Learning System Director", "appoint supervisor for each division", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "division supervisors", "serve at pleasure of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.purpose, "department", "provide education, care and family support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x18, "2/a/A", some 5⟩, [], true⟩,
    ⟨⟨x18, "2/a/B", some 6⟩, [], true⟩,
    ⟨⟨x18, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x18, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x18, "3", some 9⟩, [⟨.duty, "department", "function under Early Learning Council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 10⟩, [⟨.effect, "Early Learning System Director", "serves as administrative officer of department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s326_432 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Early Learning System Director", "supervise and control department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "Early Learning System Director", "appointed by Governor; serves at pleasure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "Early Learning System Director", "receive salary and expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.power, "Early Learning System Director", "appoint personnel, prescribe duties, fix compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.power, "Early Learning System Director", "accept grants, gifts and payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.power, "Early Learning System Director", "delegate duty, function or power", [], ["otherwise prohibited by law or rule"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s326_435 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.establishment, "Department of Early Learning and Care Fund", "established separate from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "fund moneys", "consist of specified donations, transfers, earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x20, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x20, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x20, "3", some 7⟩, [⟨.appropriation, "Department of Early Learning and Care", "moneys continuously appropriated to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 8⟩, [⟨.power, "Department of Early Learning and Care", "establish accounts and subaccounts within fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s326_438 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Department of Early Learning and Care", "disburse moneys consistent with intended purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "Department of Early Learning and Care", "disburse moneys consistently with intended purposes", ["provisions for disbursement not provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x21, "3", some 5⟩, [⟨.effect, "section", "applies to appropriated or allocated moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s326_440 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "Early Learning and Human Services Directors", "delegate departmental duties and powers interagency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Early Learning and Human Services Directors", "delegate eligibility determinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "Early Learning and Human Services Directors", "delegate administrative proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.power, "Early Learning and Human Services Directors", "delegate authority to make/receive payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.power, "Early Learning and Human Services Directors", "delegate recovery of erroneous or overpayments", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s326_442 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Department of Early Learning and Care", "enter agreements on custody and use of records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "records, papers, files and communications", "limited to furnished purposes and applicable law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.permission, "Department of Early Learning and Care", "maintain records in shared data system", ["subject to mutual agreement"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s326_500 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.establishment, "STEM Investment Council", "created under joint direction of board and commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.purpose, "council", "assist in strategy advancing STEM educational goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/A", some 3⟩, [⟨.purpose, "council", "goal for 4th and 8th grade proficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/B", some 4⟩, [⟨.purpose, "council", "goal for post-secondary STEM degrees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 5⟩, [⟨.duty, "council", "determine percentages and numbers for goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 6⟩, [], true⟩,
    ⟨⟨x24, "3/a", some 7⟩, [⟨.duty, "council", "recommend on STEM Investment Grant Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/b", some 8⟩, [⟨.duty, "council", "recommend on distribution under ORS 327.372", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/c", some 9⟩, [⟨.duty, "council", "recommend on other STEM investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 10⟩, [⟨.procedure, "Superintendent and executive director", "jointly appoint nine private sector council members", [], [], "", "9 members", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 11⟩, [], true⟩,
    ⟨⟨x24, "5/a", some 12⟩, [⟨.duty, "council", "recruit K-12 and post-secondary advisory members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5/b", some 13⟩, [⟨.permission, "council", "recruit additional nonvoting advisory members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5/c", some 14⟩, [⟨.permission, "council", "establish advisory and technical committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6/a", some 16⟩, [⟨.procedure, "Superintendent and executive director", "jointly appoint council director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6/b", some 17⟩, [⟨.duty, "council director", "direct and supervise council activities", [], ["otherwise directed by superintendent and director"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 18⟩, [⟨.exemption, "members of council", "no compensation or expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "8", some 19⟩, [⟨.duty, "council", "submit annual report on progress and funds", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s326_520 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "State Board of Education", "acquire intellectual property of any kind", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.procedure, "State Board of Education", "acquire intellectual property by gift", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.procedure, "State Board of Education", "acquire by purchase with Invention Fund money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.procedure, "State Board of Education", "acquire by assignment contract with revenue share", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s326_530 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "State Board of Education", "manage develop or dispose of acquired property", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "contract with any person regarding property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "State Board of Education", "determine transaction terms without competitive bids", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "State Board of Education", "no formal publicity or advertising required", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Education", "disseminate information in research and industrial circles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "State Board of Education", "reassign property to transferor upon compensation", ["inadvisable to develop or manage"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s326_540 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.establishment, "Board of Education Invention Fund", "separate special fund in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "credit intellectual property revenues to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.appropriation, "State Board of Education", "moneys continuously appropriated for specified purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.purpose, "Board of Education Invention Fund", "pay agreed share of intellectual property assignor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.purpose, "Board of Education Invention Fund", "advance research in controlled institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 4⟩, [⟨.purpose, "Board of Education Invention Fund", "acquire, manage or develop intellectual property", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s326_543 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.definition, "Education service district", "meaning in ORS 334.003", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.definition, "Facility", "school operated under ORS 346.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x28, "1/c/A", some 4⟩, [⟨.definition, "Post-secondary institution", "community college defined in ORS 341.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/c/B", some 5⟩, [⟨.definition, "Post-secondary institution", "public university listed in ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/c/C", some 6⟩, [⟨.definition, "Post-secondary institution", "Oregon Health and Science University", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/d", some 7⟩, [⟨.definition, "School district", "meaning in ORS 330.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 8⟩, [⟨.prohibition, "any person", "extinguish or diminish covered entity property by adverse possession", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s326_545 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x29, "1/a/A", some 2⟩, [⟨.definition, "Public education provider", "school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a/B", some 3⟩, [⟨.definition, "Public education provider", "public charter school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a/C", some 4⟩, [⟨.definition, "Public education provider", "education service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a/D", some 5⟩, [⟨.definition, "Public education provider", "community college", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a/E", some 6⟩, [⟨.definition, "Public education provider", "public university listed in ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 7⟩, [⟨.definition, "Public school building", "building used to provide educational services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 8⟩, [⟨.definition, "Student bathroom", "bathroom accessible by students in kindergarten or above", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 9⟩, [⟨.duty, "public education provider", "provide free tampons and pads in student bathrooms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 10⟩, [⟨.exemption, "public education provider and employees", "immune from criminal or civil liability for product use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 11⟩, [⟨.duty, "board and commission", "adopt rules for administration of section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a", some 12⟩, [⟨.procedure, "board and commission", "rules provide required dispensers per bathroom", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 13⟩, [⟨.procedure, "board and commission", "rules provide product types available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/c", some 14⟩, [⟨.procedure, "board and commission", "rules provide products in alternate location", ["provider lacks control of bathrooms"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/d", some 15⟩, [⟨.power, "board and commission", "rules modify or exempt bathrooms not commonly accessible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/e", some 16⟩, [], true⟩,
    ⟨⟨x29, "4/e/A", some 17⟩, [⟨.procedure, "board and commission", "distribution based on average daily membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/e/B", some 18⟩, [⟨.effect, "distributions to ESDs", "capped at 7.5 percent of available amounts", [], [], "", "7.5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/e/C", some 19⟩, [⟨.procedure, "board and commission", "distribution based on FTE student enrollment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/e/D", some 20⟩, [⟨.procedure, "board and commission", "distribution from established university support fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s326_547 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "Department of Education", "establish and maintain public education facility database", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.effect, "facility information database", "provides preschool through grade 12 facility information", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Education", "require districts to provide facility information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/A", some 3⟩, [⟨.procedure, "Department of Education", "database includes facility name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/B", some 4⟩, [⟨.procedure, "Department of Education", "database includes facility square footage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/C", some 5⟩, [⟨.procedure, "Department of Education", "database includes year built", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/D", some 6⟩, [⟨.procedure, "Department of Education", "database includes major renovations in past 30 years", [], [], "", "30 years", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/E", some 7⟩, [⟨.procedure, "Department of Education", "database includes outstanding bonded indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/F", some 8⟩, [⟨.procedure, "Department of Education", "database includes year, amount, purpose of last bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/G", some 9⟩, [⟨.procedure, "Department of Education", "database includes operations and maintenance costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/H", some 10⟩, [⟨.procedure, "Department of Education", "database includes technical upgrades needed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/I", some 11⟩, [⟨.procedure, "Department of Education", "database includes health and safety upgrades needed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/J", some 12⟩, [⟨.procedure, "Department of Education", "database includes energy usage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/K", some 13⟩, [⟨.procedure, "Department of Education", "database includes other publicly available information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 14⟩, [], true⟩,
    ⟨⟨x30, "2/b/A", some 15⟩, [⟨.duty, "Department of Education", "make database accessible by the public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b/B", some 16⟩, [⟨.permission, "facility information database", "include functions available only to department and districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 17⟩, [⟨.right, "school district or ESD", "request waiver from Superintendent of Public Instruction", ["unable to provide data from existing resources"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 18⟩, [⟨.power, "Department of Education", "contract with entity to maintain database", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s326_549 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Superintendent of Public Instruction", "convene school facilities advisory group", [], [], "at least annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.procedure, "Superintendent of Public Instruction", "appoint finance, architecture, engineering, construction experts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.procedure, "Superintendent of Public Instruction", "appoint school district representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [⟨.duty, "school facilities advisory group", "assist superintendent on school facility issues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/a", some 5⟩, [⟨.duty, "school facilities advisory group", "review ORS 286A.801 grant program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 6⟩, [⟨.duty, "school facilities advisory group", "review technical assistance provider certification program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/c", some 7⟩, [⟨.duty, "school facilities advisory group", "review Oregon School Facilities Database maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/d", some 8⟩, [⟨.duty, "school facilities advisory group", "advise superintendent on needed program changes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s326_552 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.purpose, "State of Oregon", "enact Interstate Compact on Educational Opportunity", [], [], "", "", "Article I", [], ""⟩], true⟩,
    ⟨⟨x32, "A", some 0⟩, [⟨.purpose, "compacting states", "facilitate timely enrollment of military children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "B", some 1⟩, [⟨.purpose, "compacting states", "facilitate student placement process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "C", some 2⟩, [⟨.purpose, "compacting states", "facilitate qualification and activity participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "D", some 3⟩, [⟨.purpose, "compacting states", "facilitate on-time graduation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "E", some 4⟩, [⟨.purpose, "compacting states", "promulgate and enforce administrative rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "F", some 5⟩, [⟨.purpose, "compacting states", "uniform collection and sharing of information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "G", some 6⟩, [⟨.purpose, "compacting states", "promote coordination with other compacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "H", some 7⟩, [⟨.purpose, "compacting states", "promote flexibility and cooperation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1", some 8⟩, [], true⟩,
    ⟨⟨x32, "_1/A", some 9⟩, [⟨.definition, "Active duty", "full-time duty in active uniformed service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/B", some 10⟩, [⟨.definition, "Children of military families", "K-12 child in active duty household", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/C", some 11⟩, [⟨.definition, "Compact commissioner", "voting representative appointed under Article VIII", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/D", some 12⟩, [⟨.definition, "Deployment", "month prior to departure through six months after", [], [], "", "1 month; 6 months", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/E", some 13⟩, [⟨.definition, "Education records", "official records maintained by school or LEA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/F", some 14⟩, [⟨.definition, "Extracurricular activities", "voluntary activity sponsored or sanctioned by LEA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/G", some 15⟩, [⟨.definition, "Interstate Commission on Educational Opportunity for Military Children", "commission created under Article IX", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/H", some 16⟩, [⟨.definition, "Local education agency", "local school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/I", some 17⟩, [⟨.definition, "Member state", "state that has enacted this compact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/J", some 18⟩, [⟨.definition, "Military installation", "military base, post, yard or facility", [], ["civil works or flood control"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/K", some 19⟩, [⟨.definition, "Nonmember state", "state that has not enacted compact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/L", some 20⟩, [⟨.definition, "Receiving state", "state to which military child is sent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/M", some 21⟩, [⟨.definition, "Rule", "written statement promulgated under Article XII", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/N", some 22⟩, [⟨.definition, "Sending state", "state from which military child is sent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/O", some 23⟩, [⟨.definition, "State", "state, DC, Puerto Rico, or US territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/P", some 24⟩, [⟨.definition, "State education agency", "Department of Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/Q", some 25⟩, [⟨.definition, "Student", "child of military family enrolled K-12", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/R", some 26⟩, [], true⟩,
    ⟨⟨x32, "_1/R/1", some 27⟩, [⟨.definition, "Transition", "formal and physical school transfer process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/R/2", some 28⟩, [⟨.definition, "Transition", "period moving from sending to receiving school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/S", some 29⟩, [⟨.definition, "Uniformed service", "Army, Navy, Air Force, Marines, NOAA, USPHS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_1/T", some 30⟩, [⟨.definition, "Veteran", "person discharged under conditions other than dishonorable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_2", some 31⟩, [], true⟩,
    ⟨⟨x32, "_2/A", some 32⟩, [], true⟩,
    ⟨⟨x32, "_2/A/1", some 33⟩, [⟨.effect, "compact", "applies to children of active duty members", [], ["Section B"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_2/A/2", some 34⟩, [⟨.effect, "compact", "applies to children of severely injured members", [], [], "one year after discharge", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_2/A/3", some 35⟩, [⟨.effect, "compact", "applies to children of members dying active", [], [], "one year after death", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_2/B", some 36⟩, [⟨.effect, "compact provisions", "apply only to local education agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_2/C", some 37⟩, [], true⟩,
    ⟨⟨x32, "_2/C/1", some 38⟩, [⟨.exemption, "children of inactive National Guard or reserve", "compact does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_2/C/2", some 39⟩, [⟨.exemption, "children of retired uniformed service members", "compact does not apply", [], ["Section A"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_2/C/3", some 40⟩, [⟨.exemption, "children of uniformed service veterans", "compact does not apply", [], ["Section A"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_2/C/4", some 41⟩, [⟨.exemption, "children of civilian DOD or contract employees", "compact does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_3", some 42⟩, [], true⟩,
    ⟨⟨x32, "_3/A", some 43⟩, [⟨.duty, "sending state record custodian", "furnish unofficial education records to parent", ["official records cannot be released"], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiving state school", "enroll and place student upon unofficial records", [], [], "as quickly as possible", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_3/B", some 44⟩, [⟨.duty, "receiving state school", "request official records from sending school", [], [], "simultaneous with enrollment", "", "", [], ""⟩,
        ⟨.duty, "sending state school", "furnish official records within 10 days", [], [], "within 10 days or Interstate Commission rule", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_3/C", some 45⟩, [⟨.duty, "compacting states", "allow 30 days for required immunizations", [], [], "", "30 days", "", [], ""⟩,
        ⟨.duty, "student", "obtain initial vaccinations of series within 30 days", [], [], "", "30 days", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_3/D", some 46⟩, [⟨.right, "students", "continue enrollment at commensurate grade level", [], [], "", "", "regardless of age", [], ""⟩,
        ⟨.right, "students", "enroll in next highest grade level", ["completed prerequisite grade level", "regardless of age"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "receiving state school", "admit transfer student on validated level", ["transferring after start of year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_4", some 47⟩, [], true⟩,
    ⟨⟨x32, "_4/A", some 48⟩, [⟨.duty, "receiving state school", "initially honor student course placement", ["courses are offered"], [], "", "", "", [], ""⟩,
        ⟨.permission, "receiving state school", "perform subsequent evaluations for appropriate course placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_4/B", some 49⟩, [⟨.duty, "receiving state school", "initially honor educational program placement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "receiving state school", "perform subsequent evaluations for appropriate placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_4/C", some 50⟩, [], true⟩,
    ⟨⟨x32, "_4/C/1", some 51⟩, [⟨.duty, "receiving state", "provide comparable services under student IEP", ["IDEA compliance"], [], "", "", "", [], ""⟩,
        ⟨.permission, "receiving state school", "perform subsequent evaluations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_4/C/2", some 52⟩, [⟨.duty, "receiving state", "make reasonable accommodations under existing plan", ["Rehabilitation Act and ADA compliance"], [], "", "", "", [], ""⟩,
        ⟨.permission, "receiving state school", "perform subsequent evaluations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_4/D", some 53⟩, [⟨.power, "local education agency administrative officials", "waive course or program prerequisites", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_4/E", some 54⟩, [⟨.right, "student", "receive additional excused absences for deployment visits", [], [], "", "", "discretion of LEA superintendent", [], ""⟩], true⟩,
    ⟨⟨x32, "_5", some 55⟩, [], true⟩,
    ⟨⟨x32, "_5/A", some 56⟩, [], true⟩,
    ⟨⟨x32, "_5/A/1", some 57⟩, [⟨.effect, "special power of attorney", "sufficient for enrollment and parental actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_5/A/2", some 58⟩, [⟨.prohibition, "local education agency", "charge tuition to transitioning military child", ["placed with noncustodial parent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_5/A/3", some 59⟩, [⟨.permission, "transitioning military child", "continue attending prior school", ["placed with noncustodial parent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_5/B", some 60⟩, [⟨.duty, "state and local education agencies", "facilitate extracurricular inclusion regardless of deadlines", ["otherwise qualified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_6", some 61⟩, [], true⟩,
    ⟨⟨x32, "_6/A", some 62⟩, [⟨.duty, "local education agency administrative officials", "waive specific graduation courses or justify denial", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local education agency", "provide alternative coursework acquisition means", ["waiver denied and qualifies at sending"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_6/B", some 63⟩, [⟨.duty, "states", "accept sending state exit exams or alternatives", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Section C provisions", "apply to senior transfer", ["alternatives cannot be accommodated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_6/C", some 64⟩, [⟨.duty, "sending and receiving local education agencies", "ensure receipt of sending agency diploma", ["senior ineligible", "meets sending requirements"], [], "", "", "", [], ""⟩,
        ⟨.duty, "member state", "use best efforts for on-time graduation", ["one state is nonmember"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_7", some 65⟩, [], true⟩,
    ⟨⟨x32, "_7/A", some 66⟩, [⟨.duty, "each member state", "coordinate participation and compliance via State Council", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "each member state", "determine State Council membership", [], [], "", "", "", [], ""⟩,
        ⟨.power, "each member state", "appoint other superintendent if high concentration lacking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_7/B", some 67⟩, [⟨.duty, "Governor of member state", "appoint uniformed military family education liaison", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education of Oregon", "assist military family education liaison", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_7/C", some 68⟩, [⟨.duty, "Governor or member state", "appoint experienced compact commissioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_7/D", some 69⟩, [⟨.effect, "compact commissioner and liaison", "ex officio State Council members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8", some 70⟩, [⟨.establishment, "member states", "Interstate Commission on Educational Opportunity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/A", some 71⟩, [⟨.effect, "Interstate Commission", "body corporate and joint agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/B", some 72⟩, [⟨.effect, "Interstate Commission", "consist of compact commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/B/1", some 73⟩, [⟨.right, "each represented member state", "one vote at Commission meeting", [], [], "", "1 vote", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/B/2", some 74⟩, [⟨.effect, "majority of member states", "constitutes quorum for business", [], ["larger quorum in bylaws"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/B/3", some 75⟩, [⟨.prohibition, "voting representative", "delegate vote to another member state", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor or State Council", "delegate voting authority for specified meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/B/4", some 76⟩, [⟨.power, "Interstate Commission", "provide by bylaws for electronic meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/C", some 77⟩, [⟨.effect, "Interstate Commission", "include ex officio nonvoting organization representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/D", some 78⟩, [⟨.duty, "Interstate Commission", "meet at least once annually", [], [], "", "at least once", "", [], ""⟩,
        ⟨.power, "chairperson", "call additional meetings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "chairperson", "call additional meetings upon majority request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/E", some 79⟩, [⟨.duty, "Interstate Commission", "establish executive committee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "executive committee members", "serve one-year term with one vote", [], [], "", "1-year term; 1 vote", "", [], ""⟩,
        ⟨.power, "executive committee", "act for Commission during interim", [], ["rule making"], "", "", "", [], ""⟩,
        ⟨.duty, "executive committee", "oversee day-to-day compact administration", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Department of Defense", "ex officio nonvoting executive committee member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/F", some 80⟩, [⟨.power, "Interstate Commission", "establish bylaws for public records access", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Interstate Commission", "exempt records affecting privacy or proprietary interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/G", some 81⟩, [⟨.duty, "Interstate Commission", "give public notice; hold open meetings", [], ["rules or compact provide otherwise"], "", "", "", [], ""⟩,
        ⟨.power, "Commission and committees", "close meeting by two-thirds vote", [], [], "", "two-thirds vote", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/G/1", some 82⟩, [⟨.effect, "closed meeting grounds", "solely internal personnel practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/G/2", some 83⟩, [⟨.effect, "closed meeting grounds", "matters exempt by statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/G/3", some 84⟩, [⟨.effect, "closed meeting grounds", "privileged trade secrets or financial information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/G/4", some 85⟩, [⟨.effect, "closed meeting grounds", "accusing of crime or formal censure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/G/5", some 86⟩, [⟨.effect, "closed meeting grounds", "unwarranted invasion of personal privacy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/G/6", some 87⟩, [⟨.effect, "closed meeting grounds", "investigative records for law enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/G/7", some 88⟩, [⟨.effect, "closed meeting grounds", "civil action or legal proceeding participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/H", some 89⟩, [⟨.duty, "Interstate Commission", "cause legal counselor to certify closure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Interstate Commission", "keep detailed minutes of meetings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Interstate Commission", "seal closed meeting minutes and documents", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Interstate Commission", "release sealed minutes by majority vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/I", some 90⟩, [⟨.duty, "Interstate Commission", "collect standardized data on transition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_8/J", some 91⟩, [⟨.duty, "Interstate Commission", "create reporting process for alleged violations", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "creates no private right of action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9", some 92⟩, [], true⟩,
    ⟨⟨x32, "_9/A", some 93⟩, [⟨.power, "Interstate Commission", "provide for dispute resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/B", some 94⟩, [⟨.power, "Interstate Commission", "promulgate binding rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/C", some 95⟩, [⟨.power, "Interstate Commission", "issue advisory opinions upon state request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/D", some 96⟩, [⟨.power, "Interstate Commission", "enforce compliance using necessary means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/E", some 97⟩, [⟨.power, "Interstate Commission", "establish and maintain offices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/F", some 98⟩, [⟨.power, "Interstate Commission", "purchase and maintain insurance and bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/G", some 99⟩, [⟨.power, "Interstate Commission", "hire or contract for personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/H", some 100⟩, [⟨.power, "Interstate Commission", "establish and appoint committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/I", some 101⟩, [⟨.power, "Interstate Commission", "appoint officers and establish personnel policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/J", some 102⟩, [⟨.power, "Interstate Commission", "accept donations and grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/K", some 103⟩, [⟨.power, "Interstate Commission", "own, lease or use property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/L", some 104⟩, [⟨.power, "Interstate Commission", "sell or dispose of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/M", some 105⟩, [⟨.power, "Interstate Commission", "establish budget and make expenditures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/N", some 106⟩, [⟨.power, "Interstate Commission", "adopt seal and bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/O", some 107⟩, [⟨.duty, "Interstate Commission", "report annually to member state branches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/P", some 108⟩, [⟨.power, "Interstate Commission", "coordinate education and public awareness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/Q", some 109⟩, [⟨.power, "Interstate Commission", "establish uniform data standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/R", some 110⟩, [⟨.duty, "Interstate Commission", "maintain corporate books and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/S", some 111⟩, [⟨.power, "Interstate Commission", "perform necessary functions for compact purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_9/T", some 112⟩, [⟨.power, "Interstate Commission", "provide for uniform information sharing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10", some 113⟩, [], true⟩,
    ⟨⟨x32, "_10/A", some 114⟩, [⟨.duty, "Interstate Commission", "adopt bylaws by majority vote", [], [], "within 12 months after first meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/A/1", some 115⟩, [⟨.procedure, "Interstate Commission", "establish fiscal year in bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/A/2", some 116⟩, [⟨.procedure, "Interstate Commission", "establish committees in bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/A/3", some 117⟩, [⟨.procedure, "Interstate Commission", "govern delegation of authority in bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/A/4", some 118⟩, [⟨.procedure, "Interstate Commission", "provide meeting notice procedures in bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/A/5", some 119⟩, [⟨.procedure, "Interstate Commission", "establish officer titles in bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/A/6", some 120⟩, [⟨.procedure, "Interstate Commission", "provide operations conclusion mechanism in bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/A/7", some 121⟩, [⟨.procedure, "Interstate Commission", "provide start-up rules in bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/B", some 122⟩, [⟨.duty, "Interstate Commission", "elect chairperson, vice chairperson and treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "chairperson or vice chairperson", "preside at all Commission meetings", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "elected officers", "serve without compensation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "elected officers", "reimbursement for ordinary and necessary expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/C", some 123⟩, [], true⟩,
    ⟨⟨x32, "_10/C/1", some 124⟩, [], true⟩,
    ⟨⟨x32, "_10/C/1/a", some 125⟩, [⟨.duty, "executive committee", "manage Interstate Commission affairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/C/1/b", some 126⟩, [⟨.duty, "executive committee", "oversee organizational structure and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/C/1/c", some 127⟩, [⟨.duty, "executive committee", "coordinate communications and activities with governments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/C/2", some 128⟩, [⟨.power, "executive committee", "appoint executive director with Commission approval", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "executive director", "serve as secretary; hire authorized staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/D", some 129⟩, [⟨.exemption, "executive director and employees", "immune from civil suit and liability", [], ["intentional or willful and wanton misconduct"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/D/1", some 130⟩, [⟨.effect, "director, employees or representatives", "liability limited by state tort law", [], ["intentional or willful and wanton misconduct"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/D/2", some 131⟩, [⟨.duty, "Interstate Commission", "defend director, employees and representatives", [], ["intentional or willful and wanton misconduct"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_10/D/3", some 132⟩, [⟨.duty, "member state or Commission", "indemnify director, employees and representatives", [], ["intentional or willful and wanton misconduct"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_11", some 133⟩, [], true⟩,
    ⟨⟨x32, "_11/A", some 134⟩, [⟨.power, "Interstate Commission", "promulgate reasonable rules to achieve purposes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rule beyond compact scope", "invalid and of no effect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_11/B", some 135⟩, [⟨.procedure, "Interstate Commission", "make rules conforming substantially to Model APA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_11/C", some 136⟩, [⟨.right, "any person", "file petition for judicial review of rule", [], [], "within 30 days after promulgation", "", "", [], ""⟩,
        ⟨.effect, "petition for judicial review", "does not stay rule", [], ["substantial likelihood of success"], "", "", "", [], ""⟩,
        ⟨.duty, "court", "give deference to Commission actions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "find rule unlawful if reasonable authority exercise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_11/D", some 137⟩, [⟨.effect, "compact rule", "has no force in compacting states", ["majority of legislatures reject rule"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12", some 138⟩, [], true⟩,
    ⟨⟨x32, "_12/A", some 139⟩, [], true⟩,
    ⟨⟨x32, "_12/A/1", some 140⟩, [⟨.duty, "member state branches", "enforce compact; effectuate purposes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "compact and rules", "have standing as statutory law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/A/2", some 141⟩, [⟨.duty, "all courts", "take judicial notice of compact and rules", [], [], "", "", "proceedings affecting Commission", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/A/3", some 142⟩, [⟨.right, "Interstate Commission", "receive service of process; intervene", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to serve Commission", "renders judgment or order void", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/B", some 143⟩, [], true⟩,
    ⟨⟨x32, "_12/B/1", some 144⟩, [⟨.duty, "Interstate Commission", "notify defaulting and member states", ["member state defaults"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Interstate Commission", "specify conditions to cure default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/B/2", some 145⟩, [⟨.duty, "Interstate Commission", "provide remedial training and technical assistance", ["member state defaults"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/B/3", some 146⟩, [⟨.effect, "defaulting state", "terminated from compact", ["fails to cure", "majority vote"], [], "", "", "", [], ""⟩,
        ⟨.effect, "cure of default", "does not relieve incurred obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/B/4", some 147⟩, [⟨.procedure, "Interstate Commission", "suspend or terminate membership", [], ["all other compliance means exhausted"], "", "", "", [], ""⟩,
        ⟨.duty, "Interstate Commission", "give notice of suspension or termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/B/5", some 148⟩, [⟨.duty, "suspended or terminated state", "responsible for incurred assessments and liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/B/6", some 149⟩, [⟨.exemption, "Interstate Commission", "no costs regarding defaulting or terminated state", [], ["mutually agreed upon in writing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/B/7", some 150⟩, [⟨.right, "defaulting state", "appeal Commission action in federal court", [], [], "", "", "", [], ""⟩,
        ⟨.right, "prevailing party", "all litigation costs including attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/C", some 151⟩, [], true⟩,
    ⟨⟨x32, "_12/C/1", some 152⟩, [⟨.duty, "Interstate Commission", "attempt to resolve disputes", ["requested by member state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/C/2", some 153⟩, [⟨.power, "Interstate Commission", "promulgate rule for dispute resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/D", some 154⟩, [], true⟩,
    ⟨⟨x32, "_12/D/1", some 155⟩, [⟨.duty, "Interstate Commission", "enforce compact provisions and rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/D/2", some 156⟩, [⟨.power, "Interstate Commission", "initiate federal legal action against defaulting state", [], [], "", "", "", [], ""⟩,
        ⟨.right, "prevailing party", "all litigation costs including attorney fees", ["judicial enforcement necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_12/D/3", some 157⟩, [⟨.effect, "compact remedies", "not exclusive remedies of Commission", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Interstate Commission", "avail itself of other legal remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_13", some 158⟩, [], true⟩,
    ⟨⟨x32, "_13/A", some 159⟩, [⟨.duty, "Interstate Commission", "pay reasonable expenses of operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_13/B", some 160⟩, [⟨.power, "Interstate Commission", "levy and collect annual member assessment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Interstate Commission", "promulgate rule for allocating annual assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_13/C", some 161⟩, [⟨.prohibition, "Interstate Commission", "incur obligations prior to securing funds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Interstate Commission", "pledge credit of member states", [], ["by authority of member state"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_13/D", some 162⟩, [⟨.duty, "Interstate Commission", "keep accurate accounts of receipts, disbursements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Interstate Commission", "have funds audited yearly by CPA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_14", some 163⟩, [], true⟩,
    ⟨⟨x32, "_14/A", some 164⟩, [⟨.right, "any state", "eligible to become member state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_14/B", some 165⟩, [⟨.effect, "compact", "effective upon enactment by 10 states", [], [], "no earlier than December 1, 2007", "at least 10 states", "", [], ""⟩,
        ⟨.duty, "Interstate Commission", "invite nonmember governors to participate nonvoting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_14/C", some 166⟩, [⟨.power, "Interstate Commission", "propose compact amendments for enactment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proposed amendment", "binding upon unanimous consent of members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_15", some 167⟩, [], true⟩,
    ⟨⟨x32, "_15/A", some 168⟩, [], true⟩,
    ⟨⟨x32, "_15/A/1", some 169⟩, [⟨.effect, "compact", "continues in force and binding", [], [], "", "", "", [], ""⟩,
        ⟨.right, "member state", "withdraw by repealing enacting statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_15/A/2", some 170⟩, [⟨.effect, "withdrawal", "takes effect one year after repealing statute", [], [], "1 year after repealing statute", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_15/A/3", some 171⟩, [⟨.duty, "withdrawing state", "immediately notify Commission chairperson of repeal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Interstate Commission", "notify member states of withdrawal intent", [], [], "within 60 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_15/A/4", some 172⟩, [⟨.duty, "withdrawing state", "responsible for all incurred assessments, liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_15/A/5", some 173⟩, [⟨.effect, "reinstatement after withdrawal", "occurs upon reenacting or date determined", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_15/B", some 174⟩, [], true⟩,
    ⟨⟨x32, "_15/B/1", some 175⟩, [⟨.effect, "compact", "dissolves when membership reduced to one", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_15/B/2", some 176⟩, [⟨.effect, "compact", "becomes null and void upon dissolution", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Interstate Commission", "conclude affairs; distribute surplus funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_16", some 177⟩, [], true⟩,
    ⟨⟨x32, "_16/A", some 178⟩, [⟨.effect, "compact provisions", "severable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_16/B", some 179⟩, [⟨.effect, "compact provisions", "liberally construed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_16/C", some 180⟩, [⟨.effect, "compact provisions", "does not prohibit other interstate compacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_17", some 181⟩, [], true⟩,
    ⟨⟨x32, "_17/A", some 182⟩, [], true⟩,
    ⟨⟨x32, "_17/A/1", some 183⟩, [⟨.permission, "member state", "enforce consistent laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_17/A/2", some 184⟩, [⟨.effect, "conflicting state laws", "superseded to extent of conflict", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_17/B", some 185⟩, [], true⟩,
    ⟨⟨x32, "_17/B/1", some 186⟩, [⟨.effect, "lawful Commission actions", "binding upon member states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_17/B/2", some 187⟩, [⟨.effect, "Commission agreements", "binding in accordance with terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "_17/B/3", some 188⟩, [⟨.effect, "compact provision exceeding constitution", "ineffective to extent of conflict", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75, some 76, some 77, some 78, some 79, some 80, some 81, some 82, some 83, some 84, some 85, some 86, some 87, some 88, some 89, some 90, some 91, some 92, some 93, some 94, some 95, some 96, some 97, some 98, some 99, some 100, some 101, some 102, some 103, some 104, some 105, some 106, some 107, some 108, some 109, some 110, some 111, some 112, some 113, some 114, some 115, some 116, some 117, some 118, some 119, some 120, some 121, some 122, some 123, some 124, some 125, some 126, some 127, some 128, some 129, some 130, some 131, some 132, some 133, some 134, some 135, some 136, some 137, some 138, some 139, some 140, some 141, some 142, some 143, some 144, some 145, some 146, some 147, some 148, some 149, some 150, some 151, some 152, some 153, some 154, some 155, some 156, some 157, some 158, some 159, some 160, some 161, some 162, some 163, some 164, some 165, some 166, some 167, some 168, some 169, some 170, some 171, some 172, some 173, some 174, some 175, some 176, some 177, some 178, some 179, some 180, some 181, some 182, some 183, some 184, some 185, some 186, some 187, some 188]⟩

noncomputable def c_s326_553 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "Department of Education", "fund annual assessment", ["Interstate Commission levies assessment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.permission, "Department of Education", "accept contributions of funds and assistance", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Education", "agree to consistent conditions on funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s326_555 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.establishment, "State Council", "State Council for Educational Opportunity", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "appoint other individuals to state council", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_556 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.duty, "State Council", "meet through electronic means annually", [], [], "at least once each calendar year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_557 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "Department of Education", "provide administrative support to State Council", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_558 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.power, "State Council", "adopt policies to carry out duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_561 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Department of Education", "develop and implement student data method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.duty, "department method", "facilitate electronic transfers of student records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.duty, "department method", "facilitate electronic health records interoperability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 4⟩, [⟨.duty, "department method", "minimize reporting burdens for school districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/d", some 5⟩, [⟨.duty, "department method", "minimize likelihood of duplicate student record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/e", some 6⟩, [⟨.duty, "department method", "ensure department data access for research", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/f", some 7⟩, [⟨.duty, "department method", "establish student data standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 8⟩, [], true⟩,
    ⟨⟨x38, "3/a", some 9⟩, [⟨.duty, "department method", "allow collection of student identity data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 10⟩, [⟨.duty, "department method", "allow collection of student demographic information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/c", some 11⟩, [⟨.duty, "department method", "allow collection of statewide assessment data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/d", some 12⟩, [⟨.duty, "department method", "allow collection of course completion data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/e", some 13⟩, [⟨.duty, "department method", "allow collection of student education records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/f", some 14⟩, [⟨.duty, "department method", "allow collection of special education data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/g", some 15⟩, [⟨.duty, "department method", "allow collection of daily attendance data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/h", some 16⟩, [⟨.duty, "department method", "allow collection of necessary health data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 17⟩, [⟨.duty, "Department of Education", "provide method training to districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 18⟩, [⟨.power, "State Board of Education", "adopt administration rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s326_565 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.power, "State Board of Education", "adopt student education records standards rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/a", some 1⟩, [⟨.duty, "record standards", "incorporate ORS 326.561 electronic data method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/b", some 2⟩, [⟨.duty, "record standards", "include ORS 326.575 record transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/c", some 3⟩, [⟨.permission, "record standards", "apply differently to adults", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 4⟩, [⟨.duty, "State Board of Education", "distribute rules to districts; publish online", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 5⟩, [⟨.duty, "school districts", "make rules available to schools, public", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s326_575 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "educational institution", "request student records from prior school", [], [], "within 10 days of enrollment", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "prior educational institution", "transfer education records to requesting entity", [], [], "within 10 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [], true⟩,
    ⟨⟨x40, "3/a", some 5⟩, [⟨.duty, "educational institution", "request records for substitute care student", [], [], "within 5 days of enrollment", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 6⟩, [⟨.duty, "prior educational institution", "transfer records for substitute care student", [], [], "within 5 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 7⟩, [⟨.duty, "custodial educational institution", "annually notify parents of review rights", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "specify review and amendment procedure", [], [], "", "", "", [], ""⟩,
        ⟨.right, "parent or eligible student", "hearing if proposed record amendments rejected", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "specify hearing procedure by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5", some 8⟩, [], true⟩,
    ⟨⟨x40, "5/a", some 9⟩, [⟨.definition, "Day treatment program", "program described in ORS 343.961", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/b", some 10⟩, [⟨.definition, "Detention facility", "meaning given in ORS 419A.004", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/c", some 11⟩, [⟨.definition, "Educational institution", "public or private educational entity listed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/d", some 12⟩, [⟨.definition, "Residential treatment program", "program described in ORS 343.961", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/e", some 13⟩, [⟨.definition, "Substitute care program", "family foster, shelter, or group care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/f", some 14⟩, [⟨.definition, "Youth care center", "center as defined in ORS 420.855", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s326_580 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.definition, "educational institution", "institution as defined in ORS 326.575", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.definition, "educational institution", "state agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/c", some 3⟩, [⟨.definition, "educational institution", "local correctional facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 4⟩, [⟨.power, "State Board of Education", "adopt electronic student record standards rules", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "educational institution", "transfer student record information electronically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 5⟩, [⟨.power, "State Board of Education", "define electronic student record contents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 6⟩, [⟨.duty, "State Board of Education", "include participation criteria in program standards", [], [], "", "", "", [], ""⟩,
        ⟨.right, "educational institution", "apply for certificate of program participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 7⟩, [], true⟩,
    ⟨⟨x41, "5/a", some 8⟩, [⟨.exemption, "approved educational institution", "no physical record transfer required", [], ["special education records required by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5/b", some 9⟩, [⟨.permission, "approved educational institution", "elect to designate electronic official record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5/c", some 10⟩, [⟨.duty, "approved educational institution", "retain official student record under law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s326_603 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.power, "Department of Education", "require fingerprints of contractor or employee", [], [], "", "", "direct unsupervised contact with students", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.power, "Department of Education", "require fingerprints of newly hired person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x42, "1/c/A", some 4⟩, [⟨.power, "Department of Education", "require fingerprints of community college faculty", [], [], "", "", "early childhood education program site", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c/B", some 5⟩, [⟨.power, "Department of Education", "require fingerprints of community college faculty", [], [], "", "", "K-12 site regular school day", [], ""⟩], true⟩,
    ⟨⟨x42, "1/d", some 6⟩, [⟨.power, "Department of Education", "require fingerprints of public charter school employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/a", some 8⟩, [⟨.duty, "school district", "send person's information and fingerprints to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 9⟩, [⟨.permission, "private school", "send person's information and fingerprints to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 10⟩, [⟨.duty, "Department of Education", "request State Police criminal records check", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Education", "charge school district or private school fee", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "school district or private school", "recover costs from person", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "school district", "withhold fee from person upon request", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "private school", "withhold fee from person upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 11⟩, [⟨.prohibition, "Department of Education", "require fingerprints if previously checked in Oregon", [], ["person lived outside state during interval"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 12⟩, [⟨.exemption, "prospective contractor or employee", "submitting to fingerprinting", [], ["employment or contract offered"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6", some 13⟩, [⟨.duty, "Department of Education", "determine whether person knowingly made false statement", ["conviction found despite contrary statement"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "develop process and criteria for determination appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7/a", some 15⟩, [⟨.duty, "Superintendent of Public Instruction", "inform school of conviction or false statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7/b", some 16⟩, [⟨.prohibition, "school district", "employ or contract with convicted person", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "private school", "choose not to employ convicted person", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "superintendent notification", "removes person from dismissal procedures and appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7/c", some 17⟩, [⟨.permission, "school district or private school", "employ person falsely denying unlisted crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8", some 18⟩, [⟨.duty, "school district", "terminate person refusing check or fingerprinting", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "termination for refusal", "removes person from dismissal procedures and appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "9", some 19⟩, [⟨.prohibition, "school district", "hire, employ, or contract with convicted person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10", some 20⟩, [], true⟩,
    ⟨⟨x42, "10/a", some 21⟩, [], true⟩,
    ⟨⟨x42, "10/a/A", some 22⟩, [⟨.definition, "private school", "school offering prekindergarten through grade 12 education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10/a/B", some 23⟩, [⟨.definition, "private school", "instructional programs not limited to specified arts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10/b", some 24⟩, [], true⟩,
    ⟨⟨x42, "10/b/A", some 25⟩, [⟨.definition, "school district", "school district defined in ORS 330.003", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10/b/B", some 26⟩, [⟨.definition, "school district", "Oregon School for the Deaf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10/b/C", some 27⟩, [⟨.definition, "school district", "educational program under Youth Corrections Education Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10/b/D", some 28⟩, [⟨.definition, "school district", "public charter school under ORS 338.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10/b/E", some 29⟩, [⟨.definition, "school district", "education service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10/b/F", some 30⟩, [⟨.definition, "school district", "approved recovery school under ORS 336.680", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s326_604 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.definition, "care", "provision of care to children or disabled", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [], true⟩,
    ⟨⟨x43, "2/a/A", some 3⟩, [⟨.power, "Department of Education", "require fingerprints of employee or applicant", ["working in designated position"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/a/B", some 4⟩, [⟨.power, "Department of Education", "require fingerprints of contractor, vendor, or volunteer", ["working in designated position"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x43, "2/b/A", some 6⟩, [⟨.effect, "designated position", "position with unsupervised access to children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/B", some 7⟩, [⟨.effect, "designated position", "position with contact with care recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/C", some 8⟩, [⟨.effect, "designated position", "position with access to children's confidential information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/D", some 9⟩, [⟨.effect, "designated position", "IT position with system control or access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/E", some 10⟩, [⟨.effect, "designated position", "position with access to legally protected information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/F", some 11⟩, [⟨.effect, "designated position", "position with payroll, money, or property responsibilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/G", some 12⟩, [⟨.effect, "designated position", "position with mailroom duties as primary duty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/H", some 13⟩, [⟨.effect, "designated position", "position with department auditing responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/I", some 14⟩, [⟨.effect, "designated position", "position with personnel or human resources functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/J", some 15⟩, [⟨.effect, "designated position", "position with access to sensitive personal information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 16⟩, [⟨.power, "Department of Education", "require fingerprints for regulatory and licensing purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 17⟩, [⟨.power, "Department of Education", "make fitness determinations based on criminal records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s326_606 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.prohibition, "Department of Education", "adopt check rules without prior notice hearing", [], [], "", "", "under ORS 326.604", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s326_607 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1/a", some 1⟩, [⟨.duty, "school board or charter body", "adopt and implement volunteer background check policy", ["volunteers have direct unsupervised child contact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/b", some 2⟩, [⟨.permission, "private school governing body", "adopt volunteer background check policy", ["volunteers have direct unsupervised child contact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 3⟩, [], true⟩,
    ⟨⟨x45, "2/a", some 4⟩, [⟨.power, "Department of Education", "conduct Oregon Law Enforcement Data System check", ["requested by school and individual consents"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/b", some 5⟩, [⟨.power, "Department of Education", "conduct state or nationwide criminal records check", ["requested by school and individual consents"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 6⟩, [], true⟩,
    ⟨⟨x45, "3/a", some 7⟩, [⟨.power, "Department of Education", "charge fee up to $5 for LEDS", [], [], "", "maximum $5", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3/b", some 8⟩, [⟨.power, "Department of Education", "charge established rule fee for nationwide check", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s326_695 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x46, "1/a/A", some 2⟩, [⟨.definition, "Juvenile Detention Education Program", "educational services to youths in youth care center", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/a/B", some 3⟩, [⟨.definition, "Juvenile Detention Education Program", "educational services to youths lodged overnight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 4⟩, [⟨.definition, "Youth Corrections Education Program", "educational services to youths in correction facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 5⟩, [⟨.duty, "Department of Education", "administer education programs providing quality education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/a", some 7⟩, [⟨.power, "Superintendent of Public Instruction", "contract with districts to provide program personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/b", some 8⟩, [⟨.exemption, "education programs", "not considered component district of service district", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "education service district", "count program youths in average daily membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 9⟩, [], true⟩,
    ⟨⟨x46, "4/a", some 10⟩, [⟨.procedure, "Superintendent of Public Instruction", "consider number of youths for contract payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/b", some 11⟩, [⟨.procedure, "Superintendent of Public Instruction", "consider facility characteristics for contract payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/c", some 12⟩, [⟨.procedure, "Superintendent of Public Instruction", "consider population diversity for contract payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/d", some 13⟩, [⟨.procedure, "Superintendent of Public Instruction", "consider special education numbers for contract payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/e", some 14⟩, [⟨.procedure, "Superintendent of Public Instruction", "consider transition supports level for contract payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5", some 15⟩, [⟨.duty, "Department of Education", "use Juvenile Justice Education Fund for contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6", some 16⟩, [⟨.power, "State Board of Education", "adopt rules for administration and payment appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6/a", some 17⟩, [⟨.procedure, "State Board of Education", "consult with Oregon Youth Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6/b", some 18⟩, [⟨.procedure, "State Board of Education", "consult with contracted school districts and ESDs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6/c", some 19⟩, [⟨.procedure, "State Board of Education", "consult with county juvenile departments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s326_726 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], true⟩,
    ⟨⟨x47, "1/a", some 1⟩, [⟨.duty, "Department of Education", "designate dyslexia specialist to assist students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/b", some 2⟩, [⟨.duty, "Department of Education", "designate dyslexia specialist for section compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 3⟩, [⟨.duty, "each school district", "ensure trained teacher per K-5 school", [], [], "", "at least 1 teacher", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 4⟩, [], true⟩,
    ⟨⟨x47, "3/a", some 5⟩, [⟨.effect, "dyslexia training opportunity", "must comply with international dyslexia standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/b", some 6⟩, [⟨.effect, "dyslexia training opportunity", "must enable understanding and recognizing dyslexia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/c", some 7⟩, [⟨.effect, "dyslexia training opportunity", "must enable systematic explicit evidence-based instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 8⟩, [], true⟩,
    ⟨⟨x47, "4/a", some 9⟩, [⟨.duty, "Department of Education", "develop annual list collaborating with TSPC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/b", some 10⟩, [⟨.duty, "Department of Education", "include at least one entirely online opportunity", [], [], "", "at least 1", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 11⟩, [], true⟩,
    ⟨⟨x47, "5/a", some 12⟩, [⟨.duty, "each school district", "screen every kindergarten student for dyslexia", ["first enrolls in kindergarten"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5/b", some 13⟩, [⟨.duty, "each school district", "screen every first grade student for dyslexia", ["first enrolls in first grade"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6", some 14⟩, [], true⟩,
    ⟨⟨x47, "6/a", some 15⟩, [⟨.duty, "Department of Education", "identify cost-effective screening tests considering factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6/a/A", some 16⟩, [⟨.effect, "kindergarten screening test factors", "include phonological awareness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6/a/B", some 17⟩, [⟨.effect, "kindergarten screening test factors", "include rapid naming skills", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6/a/C", some 18⟩, [⟨.effect, "kindergarten screening test factors", "include sound-letter correspondence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6/a/D", some 19⟩, [⟨.effect, "kindergarten screening test factors", "include family history of reading difficulty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6/b", some 20⟩, [⟨.duty, "Department of Education", "provide guidance for parent notifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "7", some 21⟩, [⟨.duty, "Department of Education", "develop and provide best practices guidance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "8/a", some 23⟩, [⟨.effect, "noncompliant school district", "considered nonstandard under ORS 327.158", [], ["timely waiver secured"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "8/b", some 24⟩, [⟨.power, "State Board of Education", "adopt waiver criteria for noncompliance outside control", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 23, some 24]⟩

noncomputable def all : List Coverage := [c_s326_011, c_s326_021, c_s326_031, c_s326_041, c_s326_051, c_s326_111, c_s326_113, c_s326_115, c_s326_125, c_s326_145, c_s326_300, c_s326_310, c_s326_320, c_s326_323, c_s326_327, c_s326_340, c_s326_350, c_s326_425, c_s326_430, c_s326_432, c_s326_435, c_s326_438, c_s326_440, c_s326_442, c_s326_500, c_s326_520, c_s326_530, c_s326_540, c_s326_543, c_s326_545, c_s326_547, c_s326_549, c_s326_552, c_s326_553, c_s326_555, c_s326_556, c_s326_557, c_s326_558, c_s326_561, c_s326_565, c_s326_575, c_s326_580, c_s326_603, c_s326_604, c_s326_606, c_s326_607, c_s326_695, c_s326_726]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s326_011, c_s326_021, c_s326_031, c_s326_041, c_s326_051, c_s326_111, c_s326_113, c_s326_115, c_s326_125, c_s326_145, c_s326_300, c_s326_310, c_s326_320, c_s326_323, c_s326_327, c_s326_340, c_s326_350, c_s326_425, c_s326_430, c_s326_432, c_s326_435, c_s326_438, c_s326_440, c_s326_442, c_s326_500, c_s326_520, c_s326_530, c_s326_540, c_s326_543, c_s326_545, c_s326_547, c_s326_549, c_s326_552].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s326_553, c_s326_555, c_s326_556, c_s326_557, c_s326_558, c_s326_561, c_s326_565, c_s326_575, c_s326_580, c_s326_603, c_s326_604, c_s326_606, c_s326_607, c_s326_695, c_s326_726].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T326.N0
