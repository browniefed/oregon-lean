import UsLaw.Kernel.Norm
import States.OR.Code.T309.S0

namespace States.OR.Rules.Code.T309.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T309.«s309.020»
noncomputable abbrev x1 : Sec := States.OR.Code.T309.«s309.022»
noncomputable abbrev x2 : Sec := States.OR.Code.T309.«s309.024»
noncomputable abbrev x3 : Sec := States.OR.Code.T309.«s309.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T309.«s309.026»
noncomputable abbrev x5 : Sec := States.OR.Code.T309.«s309.067»
noncomputable abbrev x6 : Sec := States.OR.Code.T309.«s309.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T309.«s309.072»
noncomputable abbrev x8 : Sec := States.OR.Code.T309.«s309.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T309.«s309.104»
noncomputable abbrev x10 : Sec := States.OR.Code.T309.«s309.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T309.«s309.115»
noncomputable abbrev x12 : Sec := States.OR.Code.T309.«s309.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T309.«s309.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T309.«s309.200»
noncomputable abbrev x15 : Sec := States.OR.Code.T309.«s309.203»
noncomputable abbrev x16 : Sec := States.OR.Code.T309.«s309.330»
noncomputable abbrev x17 : Sec := States.OR.Code.T309.«s309.340»
noncomputable abbrev x18 : Sec := States.OR.Code.T309.«s309.360»
noncomputable abbrev x19 : Sec := States.OR.Code.T309.«s309.370»
noncomputable abbrev x20 : Sec := States.OR.Code.T309.«s309.400»
noncomputable abbrev x21 : Sec := States.OR.Code.T309.«s309.990»

noncomputable def c_s309_020 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.effect, "property value appeals board", "composed of clerk selections from pools", [], ["subsections (3) and (4)", "a:1 governing, 2 resident"], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "complete selection prior to board session", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.power, "county clerk", "select additional property value appeals boards", [], [], "", "1 governing/sub5, 2 resident", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.effect, "term of member", "begins on selection until earliest event", [], [], "second June 30, resignation, replacement", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x0, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x0, "3", some 7⟩, [⟨.duty, "governing body member", "serve as board chairperson", ["present"], [], "", "", "", [], ""⟩,
        ⟨.duty, "replacement member", "serve as board chairperson", [], ["unanimous vote elects resident pool member"], "", "", "", [], ""⟩,
        ⟨.effect, "quorum", "minimum of two members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 8⟩, [⟨.duty, "county clerk", "replace member indisposed over seven days", [], [], "", "7 consecutive days", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 9⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 10⟩, [⟨.power, "county governing body", "select resident pool member instead", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 11⟩, [⟨.permission, "county resident in pool", "serve on any board as needed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 12⟩, [⟨.prohibition, "board member", "participate in petition determination", ["did not hear evidence presented"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s309_022 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "pool member appointee", "complete training approved by Revenue Department", [], [], "for term of appointment", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "prescribe alternative methods of training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.duty, "county", "provide in budget for board expenses", [], [], "", "", "county budget", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.duty, "county", "provide for pool members' training expenses", [], [], "", "", "county budget", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.duty, "county", "provide compensation for hired appraiser", [], [], "", "", "county budget", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s309_024 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "property value appeals board", "keep written or audio record", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "property value appeals board", "no written minutes need be made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "county clerk", "serve as clerk of the board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "clerk or deputy clerk", "attend sessions at board's discretion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "district attorney or county counsel", "legal advisor of the board", [], ["potential conflict of interest"], "", "", "", [], ""⟩,
        ⟨.power, "county clerk", "appoint independent counsel as legal advisor", ["potential conflict of interest"], [], "", "", "", [], ""⟩,
        ⟨.permission, "legal advisor or deputy", "attend all sessions of the board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.power, "board", "hire registered appraisers and other personnel", [], [], "", "", "at discretion of county clerk", [], ""⟩,
        ⟨.power, "boards of various counties", "make reciprocal arrangements to exchange appraisers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s309_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "clerk of the board", "give public notice of board meeting", [], [], "before board convenes", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.procedure, "clerk of the board", "post notices in six conspicuous places", [], [], "", "6 conspicuous places", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.duty, "clerk of the board", "file affidavit of notice in clerk office", [], [], "on or before board convenes", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.right, "persons interested", "appear at appointed time and place", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s309_026 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "property value appeals board", "convene on or after first Monday February", [], [], "first Monday February to April 15", "", "", [], ""⟩,
        ⟨.duty, "property value appeals board", "meet at courthouse or annex", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "property value appeals board", "post meeting place notice daily", ["meeting place not courthouse or annex"], [], "", "", "", [], ""⟩,
        ⟨.duty, "property value appeals board", "continue sessions daily until functions completed", [], ["legal holidays"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "property value appeals board", "hear petitions for reduction of value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x4, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.duty, "property value appeals board", "hear reduction petitions only if added timely", ["value added prior to December 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.duty, "property value appeals board", "consider applications to waive penalty liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 8⟩, [⟨.duty, "property value appeals board", "adjourn no later than April 15", [], [], "no later than April 15", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s309_067 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "county governing body", "appoint pool of governing body members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "county governing body", "appoint pool of non-employee county residents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.duty, "county governing body", "place sufficient names in pools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.duty, "county governing body", "include contact info and training description", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "file pools in county clerk records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.effect, "newly filed pool", "takes precedence over previously filed pool", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "designate effective date of pool", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county clerk", "select members from previously filed pool", ["new pool becomes effective"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [⟨.duty, "county governing body", "appoint pools on or before October 15", [], [], "on or before October 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 7⟩, [⟨.duty, "county governing body", "make appointments in writing designating pool", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s309_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "member of appeals board", "take and subscribe to oath", [], [], "before proceeding to duties", "", "", [], ""⟩,
        ⟨.duty, "member of the board", "administer oath", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "member of appeals board", "file oath with county clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s309_072 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "county governing body", "record board proceedings in journal", [], [], "", "", "journal of county governing body", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s309_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.permission, "property owner or interested person", "petition board for relief under ORS 309.026", [], ["provided in ORS 305.403"], "", "", "", [], ""⟩,
        ⟨.definition, "interest that obligates person to pay", "contract, lease, or intervening instrumentality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.procedure, "petitioner", "file petition with clerk of board", [], [], "after tax statement delivery through December 31", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 3⟩, [⟨.duty, "petition", "be made in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 4⟩, [⟨.duty, "petition", "state facts and grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/c", some 5⟩, [⟨.duty, "petition", "be signed and verified by oath", [], [], "", "", "person under subsection (1) or (4)", [], ""⟩], true⟩,
    ⟨⟨x8, "3/d", some 6⟩, [⟨.duty, "petition", "state address for notice of board action", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "send notice to subsection (1) or (4) person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/e", some 7⟩, [⟨.duty, "petition", "state if petitioner or representative desires hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a", some 9⟩, [], true⟩,
    ⟨⟨x8, "4/a/A", some 10⟩, [⟨.permission, "relative of owner", "sign petition and appear before board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a/B", some 11⟩, [⟨.permission, "licensed attorney or public accountant", "sign petition and appear before board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a/C", some 12⟩, [⟨.permission, "legal guardian or conservator", "sign petition and appear before board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a/D", some 13⟩, [⟨.permission, "licensed real estate broker", "sign petition and appear before board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a/E", some 14⟩, [⟨.permission, "state certified, licensed, or registered appraiser", "sign petition and appear before board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a/F", some 15⟩, [⟨.permission, "lessee of property", "sign petition and appear before board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a/G", some 16⟩, [⟨.permission, "attorney-in-fact under general power of attorney", "sign petition and appear before board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 17⟩, [⟨.duty, "petition signed by representative", "include signed written authorization to act", [], ["guardian, conservator, attorney-in-fact, Oregon attorney"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/c", some 18⟩, [⟨.power, "board", "request guardian or conservator authenticate status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/d", some 19⟩, [⟨.duty, "petition signed by attorney-in-fact", "be accompanied by copy of power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 20⟩, [⟨.duty, "board", "give petitioner written notice of hearing", ["petitioner requested hearing"], [], "at least five days before", "", "", [], ""⟩,
        ⟨.duty, "board", "issue written order rejecting defective petition", ["petition denied under subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 21⟩, [⟨.right, "property owner or interested person", "represent self or be represented at hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s309_104 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Department of Revenue", "prescribe rules for electronic petition filing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s309_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "property value appeals board", "record disposition of petition by formal order", [], ["resolved by stipulation under ORS 308.242"], "", "", "", [], ""⟩,
        ⟨.duty, "property value appeals board", "mail copy of order to petitioner", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "personal delivery of board order", "waives requirement to mail copy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "property value appeals board", "deliver order to assessor and roll officer", [], [], "same day as mailed or delivered", "", "", [], ""⟩,
        ⟨.duty, "property value appeals board", "specify roll changes and direct officer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "legal advisor of board", "be available to aid order preparation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "property value appeals board", "enter pre-convening stipulation into record", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "pre-convening stipulation", "formal order, mailing, and delivery requirements", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pre-convening stipulation", "treated as if petition were withdrawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a", some 3⟩, [⟨.power, "board", "issue amended orders correcting errors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 4⟩, [⟨.power, "board", "authorize member or clerk to amend orders", [], [], "", "", "correcting clerical errors", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 5⟩, [⟨.procedure, "board", "issue error of jurisdiction amended order", [], [], "", "", "during session or call of chairperson", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 6⟩, [⟨.duty, "board", "make amended order on or before June 30", [], [], "on or before June 30", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 7⟩, [⟨.effect, "provisions of subsection (1)", "apply to amended orders", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "mail and deliver amended order within five days", [], [], "within 5 days after adjournment or amendment", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 8⟩, [⟨.right, "aggrieved person", "appeal board order to Oregon Tax Court", [], ["ORS 308.295 penalty waiver order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 9⟩, [], false⟩,
    ⟨⟨x10, "8/a", some 10⟩, [⟨.definition, "clerical error", "order error arising from or omitting minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/b", some 11⟩, [⟨.definition, "error of jurisdiction", "error resulting from misapplying ORS 309.026 authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s309_115 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "court or board order value", "entered on rolls for five assessment years", [], ["provided under subsection (2) or (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.power, "assessor or department", "apply annual trending or indexing to class", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.power, "assessor or department", "apply annual trending or depreciation to property", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.effect, "additions or retirements from returns", "may adjust real market value", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [⟨.effect, "valuations under ORS 308.505 to 308.674", "may adjust real market value", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/e", some 6⟩, [⟨.effect, "increases from additions, remodeling, or rehabilitation", "may adjust real market value", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/f", some 7⟩, [⟨.effect, "changes from subdividing or partitioning property", "may adjust real market value", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/g", some 8⟩, [⟨.effect, "changes from rezoning and consistent use", "may adjust real market value", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/h", some 9⟩, [⟨.effect, "loss from damage, destruction, or other loss", "may adjust real market value", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/i", some 10⟩, [⟨.effect, "changes indicated by subsequent sale", "may adjust real market value", [], [], "during five-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 11⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 12⟩, [⟨.exemption, "industrial or personal property trending", "subsection (1) does not apply", [], [], "", "", "state-appraised industrial property", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 13⟩, [⟨.exemption, "return-based additions or retirements", "subsection (1) does not apply", [], [], "", "", "state-appraised industrial property", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 14⟩, [⟨.exemption, "property damage, destruction, or value loss", "subsection (1) does not apply", [], [], "", "", "state-appraised industrial property", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 15⟩, [⟨.effect, "subsequent order correcting value", "applies for five assessment years next following", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s309_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "officer in charge of roll", "enter roll corrections showing superseded assessor entry", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s309_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "property value appeals board", "hear personal property accelerated collection appeals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s309_200 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "county assessor", "collect sales data for ratio study", [], [], "between January 1 and December 31", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "county assessor", "prepare and complete certified ratio study", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "file sales data and ratio study with department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "county assessor", "file ratio study with board clerk", [], [], "not later than October 15", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s309_203 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of Revenue", "give recommendations or orders to county assessor", [], [], "on or before June 15", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "send copies to county governing body", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "act on orders or notify department of objections", [], [], "on or before July 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "Department of Revenue", "examine certified ratio studies", [], [], "between May 1 and September 1", "", "", [], ""⟩,
        ⟨.duty, "assessor and department", "cooperate to keep department informed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "notify assessor and county governing body", ["real market value standard in jeopardy"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "issue written order adjusting property classes", [], [], "on or before September 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "Department of Revenue", "order real market value adjustment", ["ratio deviates over five percent"], [], "", "> 5 percent", "", [], ""⟩,
        ⟨.duty, "county assessor", "apply adjustment and compute corrected assessed values", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "five percent tolerance from 100 percent", "presumed to meet ORS 308.232 requirements", [], [], "", "5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "Department of Revenue", "order change to bring class to 100%", ["class deviates over 10 percent"], [], "", "> 10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.right, "person", "appeal valuation increase under ORS 309.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 5⟩, [⟨.duty, "Department of Revenue", "immediately give notice showing adjustment reasons", ["adjustment ordered under subsection (2)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s309_330 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "county assessor", "transmit summary of assessment roll to Director", [], [], "within 10 days of delivery, by November 4", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "county assessor", "show summary on department prescribed forms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s309_340 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "Department of Revenue", "record and compile assessment roll summaries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s309_360 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Department of Revenue", "examine and compare certified assessment summaries", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "obtain information to determine taxable property value", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s309_370 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "Department of Revenue", "combine examination results in table", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of Department of Revenue", "sign approved table and retain on file", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s309_400 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Department of Revenue", "order roll officer to change property valuations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "Department of Revenue", "make correction or change in assessment roll", ["officer fails to comply with order"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s309_990 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.penalty, "person willfully furnishing false statement", "perjury", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s309_020, c_s309_022, c_s309_024, c_s309_025, c_s309_026, c_s309_067, c_s309_070, c_s309_072, c_s309_100, c_s309_104, c_s309_110, c_s309_115, c_s309_120, c_s309_150, c_s309_200, c_s309_203, c_s309_330, c_s309_340, c_s309_360, c_s309_370, c_s309_400, c_s309_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s309_020, c_s309_022, c_s309_024, c_s309_025, c_s309_026, c_s309_067, c_s309_070, c_s309_072, c_s309_100, c_s309_104, c_s309_110, c_s309_115, c_s309_120, c_s309_150, c_s309_200, c_s309_203, c_s309_330, c_s309_340, c_s309_360, c_s309_370, c_s309_400, c_s309_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T309.N0
