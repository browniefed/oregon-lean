import UsLaw.Kernel.Norm
import States.OR.Const.TIV.S0

namespace States.OR.Rules.Const.TIV.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TIV.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TIV.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TIV.«s10a»
noncomputable abbrev x3 : Sec := States.OR.Const.TIV.«s11»
noncomputable abbrev x4 : Sec := States.OR.Const.TIV.«s12»
noncomputable abbrev x5 : Sec := States.OR.Const.TIV.«s13»
noncomputable abbrev x6 : Sec := States.OR.Const.TIV.«s14»
noncomputable abbrev x7 : Sec := States.OR.Const.TIV.«s15»
noncomputable abbrev x8 : Sec := States.OR.Const.TIV.«s16»
noncomputable abbrev x9 : Sec := States.OR.Const.TIV.«s17»
noncomputable abbrev x10 : Sec := States.OR.Const.TIV.«s18»
noncomputable abbrev x11 : Sec := States.OR.Const.TIV.«s19»
noncomputable abbrev x12 : Sec := States.OR.Const.TIV.«s1b»
noncomputable abbrev x13 : Sec := States.OR.Const.TIV.«s2»
noncomputable abbrev x14 : Sec := States.OR.Const.TIV.«s20»
noncomputable abbrev x15 : Sec := States.OR.Const.TIV.«s21»
noncomputable abbrev x16 : Sec := States.OR.Const.TIV.«s22»
noncomputable abbrev x17 : Sec := States.OR.Const.TIV.«s23»
noncomputable abbrev x18 : Sec := States.OR.Const.TIV.«s24»
noncomputable abbrev x19 : Sec := States.OR.Const.TIV.«s25»
noncomputable abbrev x20 : Sec := States.OR.Const.TIV.«s26»
noncomputable abbrev x21 : Sec := States.OR.Const.TIV.«s27»
noncomputable abbrev x22 : Sec := States.OR.Const.TIV.«s28»
noncomputable abbrev x23 : Sec := States.OR.Const.TIV.«s29»
noncomputable abbrev x24 : Sec := States.OR.Const.TIV.«s3»
noncomputable abbrev x25 : Sec := States.OR.Const.TIV.«s30»
noncomputable abbrev x26 : Sec := States.OR.Const.TIV.«s31»
noncomputable abbrev x27 : Sec := States.OR.Const.TIV.«s32»
noncomputable abbrev x28 : Sec := States.OR.Const.TIV.«s33»
noncomputable abbrev x29 : Sec := States.OR.Const.TIV.«s34»
noncomputable abbrev x30 : Sec := States.OR.Const.TIV.«s4»
noncomputable abbrev x31 : Sec := States.OR.Const.TIV.«s6»
noncomputable abbrev x32 : Sec := States.OR.Const.TIV.«s7»
noncomputable abbrev x33 : Sec := States.OR.Const.TIV.«s8»
noncomputable abbrev x34 : Sec := States.OR.Const.TIV.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "legislative power", "vested in Legislative Assembly", [], ["initiative and referendum reserved to people"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.effect, "initiative power", "reserved to people to propose and enact laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.procedure, "qualified voters", "propose initiative law by signed petition", [], [], "", "six percent of gubernatorial vote", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.procedure, "qualified voters", "propose initiative amendment by signed petition", [], [], "", "eight percent of gubernatorial vote", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 5⟩, [⟨.duty, "qualified voters", "include full text of proposal in petition", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proposed law or amendment", "shall embrace one subject and connected matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/e", some 6⟩, [⟨.duty, "petitioners", "file initiative petition not less than four months", [], [], "at least 4 months before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 8⟩, [⟨.effect, "referendum power", "reserved to people to approve or reject Acts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 9⟩, [⟨.procedure, "qualified voters", "order referendum by signed petition", [], [], "within 90 days after session", "four percent of gubernatorial vote", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 10⟩, [⟨.power, "Legislative Assembly", "order referendum on an Act by law", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "referendum bills", "not subject to gubernatorial veto", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 12⟩, [⟨.duty, "petitioners", "file petitions or orders with Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "provide manner for Secretary of State signature verification", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "complete verification within 30 days after filing deadline", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 13⟩, [⟨.procedure, "state", "submit initiative and referendum measures to people", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/c", some 14⟩, [⟨.procedure, "state", "hold initiative and referendum elections at general elections", [], ["otherwise ordered by Legislative Assembly"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/d", some 15⟩, [⟨.effect, "initiative or referendum measure", "becomes effective 30 days after approved", [], [], "30 days after approval", "", "", [], ""⟩,
        ⟨.effect, "referendum on part of Act", "does not delay remainder from becoming effective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 16⟩, [⟨.effect, "initiative and referendum powers", "reserved to voters of municipality and district", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly and cities", "provide manner of exercising local initiative/referendum powers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "city qualified voters requirement", "maximum 15 percent for initiative, 10 for referendum", [], [], "", "up to 15% initiative; 10% referendum", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Legislative Assembly", "hold annual sessions at Capitol", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "begin session on day designated by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.prohibition, "Legislative Assembly", "exceed 160 calendar days session", ["odd-numbered year", "subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.prohibition, "Legislative Assembly", "exceed 35 calendar days session", ["even-numbered year", "subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.power, "Legislative Assembly", "hold organizational session", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "consider measure or reconsider veto", [], [], "", "", "in organizational session", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.power, "each house", "extend regular session five days", [], [], "", "5 days; 2/3 vote", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "begin extension day after session", [], ["Sunday extends to Monday"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s10a : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "presiding officers", "convene Legislative Assembly in emergency", ["written request of house majorities"], [], "within five days after receipt", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "each house", "choose officers, judge members, determine rules", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "either house", "adjourn over three days or elsewhere", [], ["concurrence of other house"], "", "3 days", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "two thirds of each house", "constitute quorum to do business", [], [], "", "2/3", "", [], ""⟩,
        ⟨.power, "smaller number of members", "meet, adjourn day to day, compel attendance", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "members of house failing organization", "receive compensation after five days", ["quorum attends", "organization fails 5 days"], [], "", "5 days", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s13 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "each house", "keep journal of proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each house", "enter yeas and nays on journal", ["request of two members"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "house", "require one tenth of present members", ["motion to adjourn"], [], "", "1/10 members present", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "each house and committees", "deliberations shall be open", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each house and houses jointly", "adopt rules to implement openness requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "either house", "punish members for disorderly behavior", [], [], "", "", "", [], ""⟩,
        ⟨.power, "either house", "expel member by two-thirds vote", [], ["second time for same cause"], "", "2/3 vote", "", [], ""⟩,
        ⟨.effect, "unexcused absence from ten sessions", "deemed disorderly behavior; disqualifies next term", [], [], "", "10 sessions", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s16 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "either house", "punish nonmember disrespect by imprisonment", [], [], "during session", "", "", [], ""⟩,
        ⟨.prohibition, "either house", "imprison nonmember exceeding twenty-four hours", [], [], "", "24 hours", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s17 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "each house", "exercise all powers necessary for chamber", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s18 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.permission, "either house", "originate, amend, or reject bills", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Senate", "originate bills for raising revenue", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s19 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "each house", "read bill by title on three days", [], ["emergency two-thirds vote"], "", "", "", [], ""⟩,
        ⟨.duty, "each house", "read bill section by section on passage", [], ["two-thirds vote suspension"], "", "", "", [], ""⟩,
        ⟨.duty, "each house", "take vote on final passage by yeas/nays", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s1b : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "any person", "pay or receive value based on signature count", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "any person", "payment for signatures not based on count", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "Senate and House", "consist of sixteen and thirty-four members", [], [], "until 1860", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "increase number of Senators and Representatives", ["after 1860", "keep ratio"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "exceed thirty Senators and sixty Representatives", [], [], "", "maximum 30 Senators; 60 Representatives", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "Legislative Assembly", "embrace one subject expressed in title", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Act subject omitted in title", "void only as to unexpressed subject", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "amendatory Act", "may include germane matters", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Legislative Assembly", "plainly word every act and joint resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s22 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.prohibition, "Legislative Assembly", "revise or amend act by title reference", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "set forth and publish revised act/section", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "conflicting multiple amendatory acts", "act last signed by Governor controls", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s23 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "Legislative Assembly", "pass special or local laws in enumerated cases", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "Legislative Assembly", "provide general law for suit against State", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "pass special act authorizing suit or damages", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s25 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.procedure, "each House", "pass bill or resolution by majority", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.procedure, "each House", "pass revenue-raising bill by three-fifths", [], [], "", "3/5 elected members", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "presiding officers", "sign all passed bills and joint resolutions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s26 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.right, "member of either house", "protest and enter reasons on journal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s27 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "Statute", "is public law", [], ["otherwise declared in Statute"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "act", "takes effect ninety days after session", [], ["emergency declared in act"], "", "90 days", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s29 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.right, "members of Legislative Assembly", "receive salary established as other elected officers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.procedure, "electors", "choose senators and representatives by district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.procedure, "Legislative Assembly", "provide by law for filling legislative vacancies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.duty, "appointee", "inhabit district for one year preceding appointment", [], ["paragraph (c) of this subsection"], "one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 4⟩, [⟨.duty, "appointee", "inhabit district for one year or since reapportionment", ["appointment in reapportionment year"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s30 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "Senator or Representative", "hold office elected by Assembly during term", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Senator or Representative", "hold civil office created or increased during term", [], ["officer elective by people"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "members of Legislative Assembly", "take and subscribe constitutional oath", [], [], "before entering duties", "", "", [], ""⟩,
        ⟨.power, "Governor, Secretary of State, Supreme Court judge", "administer oath to members", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s32 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.power, "Legislative Assembly", "define taxable income by federal law reference", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "provide review of income tax laws", [], [], "", "", "each regular session", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "amend or repeal income tax laws", [], ["by legislative Act"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.procedure, "each house", "two-thirds vote to reduce voter-approved sentence", [], [], "", "2/3 elected members", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s34 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "House of Representatives", "impeach statewide executive branch officials", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "House of Representatives", "deliver impeachment resolution by two-thirds vote", [], [], "", "2/3 Representatives", "", [], ""⟩,
        ⟨.power, "Senate", "try impeachment received from House", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Chief Justice", "preside when Senate tries impeachment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Senators", "swear or affirm to do justice", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Senate", "convict on impeachment by two-thirds vote", [], [], "", "2/3 Senators", "", [], ""⟩,
        ⟨.effect, "impeachment judgment", "limited to removal and disqualification", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "impeached person", "remains subject to criminal/civil liability", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "invoke Section 10a for impeachment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "Senators and Representatives", "elected for four and two-year terms", [], [], "commencing second Monday in January", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.effect, "Senators", "divided into two classes elected biennially", [], [], "", "one-half elected biennially", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.effect, "legislators expiring January 1961", "continue in office until second Monday in January", [], [], "expired", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Legislative Assembly", "fix and apportion legislative seats by population", [], [], "odd-numbered year session after federal enumeration", "", "", [], ""⟩,
        ⟨.effect, "senatorial district", "consists of two representative districts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "specifically assign holdover Senators to senatorial district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ratio to population", "determined by dividing total population by member count", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reapportionment", "becomes operative as described in subsection (6)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.power, "Supreme Court", "review enacted reapportionment on petition of elector", [], [], "petition on or before August 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.duty, "Supreme Court", "dismiss petition and confirm reapportionment", ["complies with subsection (1)"], [], "on or before September 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 4⟩, [⟨.effect, "noncompliant reapportionment", "void upon Supreme Court determination", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "file order directing Secretary of State reapportionment", [], [], "on or before September 15", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "conduct public hearing on reapportionment and prepare transcript", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "file corrected reapportionment with Supreme Court", [], [], "on or before November 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/d", some 5⟩, [⟨.duty, "Supreme Court", "review corrected reapportionment and correct if necessary", [], [], "on or before November 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/e", some 6⟩, [⟨.effect, "corrected reapportionment", "becomes operative as described in subsection (6)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 7⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 8⟩, [⟨.duty, "Secretary of State", "make reapportionment, conduct hearing, and file record", ["Legislative Assembly fails by July 1"], [], "by August 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 9⟩, [⟨.power, "Supreme Court", "review Secretary of State reapportionment on elector petition", [], [], "petition on or before September 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/c", some 10⟩, [⟨.duty, "Supreme Court", "dismiss petition and confirm reapportionment", ["complies with subsection (1)"], [], "on or before October 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/d", some 11⟩, [⟨.effect, "noncompliant reapportionment", "void upon Supreme Court determination", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "return reapportionment to Secretary of State with opinion", [], [], "by November 1", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "correct reapportionment and file with Supreme Court", [], [], "on or before December 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/e", some 12⟩, [⟨.duty, "Supreme Court", "review corrected reapportionment and correct if necessary", [], [], "on or before December 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/f", some 13⟩, [⟨.effect, "corrected reapportionment", "becomes operative as described in subsection (6)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 14⟩, [⟨.effect, "operative reapportionment", "is a law of the state", [], ["initiative and referendum"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 15⟩, [⟨.effect, "holdover Senator", "subject to recall by electors of assigned district", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "gather 15 percent of gubernatorial vote for recall", [], [], "", "15 percent", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6/a", some 17⟩, [⟨.effect, "reapportionment", "operative second Monday in January of next odd-numbered year", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6/b", some 18⟩, [⟨.effect, "reapportionment", "operative January 1 following reapportionment deadline", [], [], "", "", "for electing legislators to next term", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "multi-county senatorial district", "composed of contiguous counties without dividing any county", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "divide single-county districts into subdistricts by law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subdistricts", "composed of contiguous territory with substantially equal population ratios", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x33, "1/a/A", some 2⟩, [⟨.prohibition, "person not US citizen", "be Senator or Representative", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a/B", some 3⟩, [⟨.prohibition, "person not district inhabitant for year", "be Senator or Representative", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 4⟩, [⟨.duty, "candidate after final apportionment", "be district inhabitant from January 1", [], [], "date of election", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 5⟩, [⟨.duty, "Senators and Representatives", "be at least twenty-one years old", [], [], "", "21 years", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 6⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 7⟩, [⟨.prohibition, "person convicted of felony during term", "be Senator or Representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 8⟩, [⟨.prohibition, "person convicted between election and term", "be Senator or Representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 9⟩, [⟨.prohibition, "felon without completed sentence", "be elected Senator or Representative", [], [], "prior to taking office", "", "", [], ""⟩,
        ⟨.definition, "sentence received for the conviction", "prison term, probation, post-prison, monetary obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 10⟩, [], true⟩,
    ⟨⟨x33, "5/a", some 11⟩, [⟨.effect, "office of convicted Senator/Representative", "become vacant on date of conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/b", some 12⟩, [⟨.effect, "convicted electee", "ineligible to take office; vacancy occurs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 13⟩, [], true⟩,
    ⟨⟨x33, "6/a", some 14⟩, [⟨.permission, "ineligible person under subsection (3)", "be Senator or Representative after term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b", some 15⟩, [⟨.permission, "ineligible person under subsection (3)", "be candidate prior to term expiration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7/a", some 17⟩, [⟨.prohibition, "non-inhabitant of district", "be Senator or Representative during term", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩,
        ⟨.effect, "absence for legislative business", "does not lose status as inhabitant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7/b", some 18⟩, [⟨.permission, "person following apportionment deadline", "be inhabitant of any district", [], [], "until expiration of term", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.right, "Senators and Representatives", "privileged from arrest during session", [], ["treason, felony, breach of peace"], "", "", "", [], ""⟩,
        ⟨.exemption, "Senators and Representatives", "not subject to civil process", [], [], "during session and fifteen days before", "", "", [], ""⟩,
        ⟨.exemption, "member", "not questioned for debate words", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s10a, c_s11, c_s12, c_s13, c_s14, c_s15, c_s16, c_s17, c_s18, c_s19, c_s1b, c_s2, c_s20, c_s21, c_s22, c_s23, c_s24, c_s25, c_s26, c_s27, c_s28, c_s29, c_s3, c_s30, c_s31, c_s32, c_s33, c_s34, c_s4, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s10a, c_s11, c_s12, c_s13, c_s14, c_s15, c_s16, c_s17, c_s18, c_s19, c_s1b, c_s2, c_s20, c_s21, c_s22, c_s23, c_s24, c_s25, c_s26, c_s27, c_s28, c_s29, c_s3, c_s30, c_s31, c_s32, c_s33, c_s34, c_s4, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TIV.N0
