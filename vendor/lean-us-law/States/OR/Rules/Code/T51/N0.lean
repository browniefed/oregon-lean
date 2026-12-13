import UsLaw.Kernel.Norm
import States.OR.Code.T51.S0

namespace States.OR.Rules.Code.T51.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T51.«s51.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T51.«s51.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T51.«s51.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T51.«s51.028»
noncomputable abbrev x4 : Sec := States.OR.Code.T51.«s51.035»
noncomputable abbrev x5 : Sec := States.OR.Code.T51.«s51.037»
noncomputable abbrev x6 : Sec := States.OR.Code.T51.«s51.050»
noncomputable abbrev x7 : Sec := States.OR.Code.T51.«s51.053»
noncomputable abbrev x8 : Sec := States.OR.Code.T51.«s51.055»
noncomputable abbrev x9 : Sec := States.OR.Code.T51.«s51.075»
noncomputable abbrev x10 : Sec := States.OR.Code.T51.«s51.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T51.«s51.105»
noncomputable abbrev x12 : Sec := States.OR.Code.T51.«s51.107»
noncomputable abbrev x13 : Sec := States.OR.Code.T51.«s51.115»
noncomputable abbrev x14 : Sec := States.OR.Code.T51.«s51.125»
noncomputable abbrev x15 : Sec := States.OR.Code.T51.«s51.140»
noncomputable abbrev x16 : Sec := States.OR.Code.T51.«s51.210»
noncomputable abbrev x17 : Sec := States.OR.Code.T51.«s51.230»
noncomputable abbrev x18 : Sec := States.OR.Code.T51.«s51.240»
noncomputable abbrev x19 : Sec := States.OR.Code.T51.«s51.245»
noncomputable abbrev x20 : Sec := States.OR.Code.T51.«s51.250»
noncomputable abbrev x21 : Sec := States.OR.Code.T51.«s51.260»
noncomputable abbrev x22 : Sec := States.OR.Code.T51.«s51.300»
noncomputable abbrev x23 : Sec := States.OR.Code.T51.«s51.310»
noncomputable abbrev x24 : Sec := States.OR.Code.T51.«s51.340»

noncomputable def c_s51_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "justice court", "court held by justice of peace", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "justice court", "has no terms; always open", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s51_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "county governing body", "establish or modify justice districts", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county governing body", "permit more than six justice districts", [], [], "", "6 districts", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "county governing body", "require justice of peace bar licensure", [], [], "when establishing district boundaries", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s51_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.procedure, "county governing body", "pass ordinance to become court of record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.procedure, "Supreme Court", "enter order acknowledging declaration filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 4⟩, [⟨.procedure, "county governing body", "file statement court satisfies record requirements", [], [], "before becoming court of record", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 5⟩, [⟨.procedure, "county governing body", "file clerk address and telephone number", [], [], "before becoming court of record", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 6⟩, [⟨.procedure, "county governing body", "file date court commences record operations", [], [], "before becoming court of record", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 7⟩, [⟨.prohibition, "Supreme Court", "charge fee for filing declaration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "enter order acknowledging declaration and give notice", [], [], "within 30 days after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 8⟩, [⟨.duty, "county", "provide court reporter or recording device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 9⟩, [⟨.effect, "judgment in record justice court", "appealable under ORS chapters 19 and 138", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 10⟩, [⟨.duty, "justice of peace", "be licensee of Oregon State Bar", [], [], "", "", "justice court of record", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 11⟩, [⟨.prohibition, "justice court", "become court of record", ["within 50 driving miles of circuit court"], [], "", "50 miles", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s51_028 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.procedure, "county governing body", "file declaration identifying cessation date", [], [], "date not under 31 days after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.prohibition, "Supreme Court", "charge fee for filing declaration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "enter acknowledging order and give notice", [], [], "within 30 days after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "judgment entered after cessation date", "appealable under ORS 52.815, 52.820, 55.160-55.335", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s51_035 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "qualifying city", "agree county justice court has municipal jurisdiction", [], ["ORS 3.136"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s51_037 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "city", "agree with county for judicial services", [], [], "", "", "", [], ""⟩,
        ⟨.power, "justice of peace", "exercise municipal court jurisdiction under agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city and county", "pay fines to city; reimburse county expenses", [], ["agreement provides otherwise"], "", "", "", [], ""⟩,
        ⟨.effect, "justice of peace", "exercise of jurisdiction not holding multiple offices", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s51_050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "justice courts", "concurrent jurisdiction of all county offenses", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "justice courts", "no trial jurisdiction over felonies or drug misdemeanors", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "justice courts", "no jurisdiction over city charter offenses", [], ["ORS 51.037"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s51_053 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "justice court", "notify defendant of transfer right", [], [], "immediately after not guilty plea; court not of record", "", "", [], ""⟩,
        ⟨.procedure, "defendant", "elect transfer to circuit court", [], [], "within 10 days after plea", "", "", [], ""⟩,
        ⟨.duty, "justice court", "immediately transfer case to circuit court", ["defendant elects transfer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.right, "defendant", "request transfer to circuit court", ["adverse pretrial ruling", "court not of record"], [], "within 10 days after ruling order", "", "", [], ""⟩,
        ⟨.duty, "justice court", "transfer case upon request and consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.effect, "transferred violation case", "subject to ORS 21.135 and 55.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.right, "prosecutor and defendant", "appeal circuit court orders after transfer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s51_055 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "justice or municipal court", "notify State Police of Class A conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.power, "Department of State Police", "make rules establishing notification requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.power, "Department of State Police", "make rules establishing system entry procedures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Police", "provide entry unnecessary if record exists", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s51_075 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.power, "justice court", "hear money recovery actions to $10,000", [], [], "", "$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.power, "justice court", "hear personal property recovery to $10,000", [], [], "", "$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.power, "justice court", "hear penalty or forfeiture recovery to $10,000", [], [], "", "$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.power, "justice court", "hear real property possession recovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/e", some 5⟩, [⟨.power, "justice court", "give judgment upon defendant confession", [], ["statutory penalty or forfeiture"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 6⟩, [⟨.definition, "amount in controversy", "excludes costs, disbursements, and attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 7⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 8⟩, [⟨.prohibition, "justice court", "no jurisdiction where real property title questioned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 9⟩, [⟨.prohibition, "justice court", "no jurisdiction for false imprisonment libel slander", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 10⟩, [⟨.prohibition, "justice court", "no jurisdiction for adult in custody action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 11⟩, [⟨.effect, "justice court civil jurisdiction", "concurrent with circuit or municipal court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s51_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "plaintiff", "commence civil action where party resides", [], ["except as provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.permission, "plaintiff", "commence action in any justice district", ["defendant does not reside in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "plaintiff", "commence action in shared justice district", ["all parties reside in same district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.effect, "motions for change of venue", "subject to circuit court venue laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s51_105 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.right, "party", "arrange audio recording or stenographic reporting", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "justice court", "prohibit recording or reporting under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "stenographic reporter", "be certified in shorthand reporting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party arranging stenographic reporting", "provide court reporter contact information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.permission, "parties and court", "use arranged recording during proceeding", ["all parties and court agree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.effect, "arranged recording", "is official record of proceeding", ["all parties and court agree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.duty, "party arranging recording", "pay all recording or reporting costs", [], ["other parties agree to pay"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s51_107 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "justice court", "notify defendant of right to appeal contact", [], [], "when entering violation or misdemeanor judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "justice court", "provide appeal contact info upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 4⟩, [⟨.duty, "justice court", "notify parties of right to adverse contact", [], [], "when entering civil judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 5⟩, [⟨.duty, "justice court", "provide possessed adverse contact info upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5]⟩

noncomputable def c_s51_115 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "case record", "consists of docket and case file", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "clerk of justice court", "enter action and party names in docket", [], [], "commencement of action", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.duty, "clerk of justice court", "note filing date of document in docket", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.duty, "clerk of justice court", "note order or judgment date in docket", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.duty, "clerk of justice court", "note provisional remedy and process dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 5⟩, [⟨.duty, "clerk of justice court", "note party appearance or default dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e", some 6⟩, [⟨.duty, "clerk of justice court", "note trial postponement details in docket", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/f", some 7⟩, [⟨.duty, "clerk of justice court", "note jury demand and trial time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/g", some 8⟩, [⟨.duty, "clerk of justice court", "note jury impanelment and witness names", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/h", some 9⟩, [⟨.duty, "clerk of justice court", "note jury verdict or disagreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/i", some 10⟩, [⟨.duty, "clerk of justice court", "note judgment and signature date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/j", some 11⟩, [⟨.duty, "clerk of justice court", "note notice of appeal filing date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/k", some 12⟩, [⟨.duty, "clerk of justice court", "note undertaking and justification of surety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/L", some 13⟩, [⟨.duty, "clerk of justice court", "note satisfaction of judgment in docket", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/m", some 14⟩, [⟨.duty, "clerk of justice court", "note memorandum of security release orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/n", some 15⟩, [⟨.duty, "clerk of justice court", "note other material or required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/a", some 17⟩, [⟨.definition, "case file", "every document filed with clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 18⟩, [⟨.effect, "case file", "includes official agreed audio or stenographic reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 19⟩, [⟨.power, "justice court", "maintain docket or case files electronically", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19]⟩

noncomputable def c_s51_125 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "justice of the peace", "safely keep all case records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "justice court case records", "are public records under ORS 192.311-192.478", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "justice of the peace", "transfer records to circuit court clerk", ["justice court abolished"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s51_140 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "county governing body", "provide office courtroom and clerical assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "county governing body", "provide books supplies and office equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "county governing body", "provide latest ORS and official supplements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s51_210 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "justice of peace district", "elect one justice of the peace", [], [], "term of six years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s51_230 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.procedure, "justice of peace district", "elect justice at next general election", [], [], "preceding term expiration", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s51_240 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "justice of the peace", "be US citizen and state resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.duty, "justice of the peace", "reside or have office in district", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "principal office", "primary location conducting business or profession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.duty, "justice of the peace", "maintain state residence for three years", [], [], "prior to appointment or candidacy", "3 years", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.duty, "justice of the peace", "maintain district residence for one year", [], [], "prior to appointment or candidacy", "1 year", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x18, "1/e/A", some 6⟩, [⟨.duty, "justice of the peace", "be Oregon State Bar licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e/B", some 7⟩, [⟨.duty, "justice of the peace", "complete special jurisdiction judicial course", [], [], "within 12 months after taking office", "12 months", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e/C", some 8⟩, [⟨.duty, "justice of the peace", "complete approved equivalent judicial course", [], [], "within 12 months after taking office", "12 months", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 9⟩, [⟨.power, "presiding judge", "grant 12-month extension for course completion", ["exigent circumstances prevent completion"], [], "", "up to 12 months", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 10⟩, [⟨.duty, "justice of the peace", "be Oregon State Bar licensee", [], [], "", "", "justice court of record", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s51_245 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "nonlawyer justice of peace", "participate in 30 educational hours", [], [], "every two calendar years", "30 hours", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "nonlawyer justice of peace", "submit annual educational report", [], [], "not later than March 1", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s51_250 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.procedure, "justice of the peace", "commence office first Monday in January", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.procedure, "elected person", "file certificate of election", [], [], "before entering office", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.procedure, "elected person", "file subscribed oath of office", [], [], "before entering office", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.procedure, "elected person", "file approved official undertaking", [], [], "before entering office", "$2,500 to $10,000", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s51_260 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Governor", "appoint qualified person to fill vacancy", [], [], "immediately", "", "", [], ""⟩,
        ⟨.procedure, "appointee to vacancy", "qualify as person elected to office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "county court", "appoint justice of peace pro tempore", ["temporary absence or incapacity", "public interest"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county court", "appoint pro tempore exceeding one year", [], [], "", "1 year", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "Governor", "appoint qualified person to temporary vacancy", ["absence or inability over 60 days", "public interest"], [], "", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.duty, "temporary appointee", "qualify immediately and perform duties", [], [], "", "", "", [], ""⟩,
        ⟨.right, "temporary appointee", "receive salary absent justice would receive", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "appointing authority", "revoke appointment during actual trial or hearing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "appointing authority", "terminate temporary appointment by written notice", [], [], "", "", "filed with county clerk", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.right, "justice of the peace", "two weeks paid vacation every year", [], [], "", "2 weeks", "", [], ""⟩,
        ⟨.power, "county court", "appoint pro tempore during paid vacation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s51_300 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "circuit judge or justice", "exercise powers of any county justice court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.permission, "circuit judge or justice", "exercise powers at request of justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.permission, "circuit judge or justice", "exercise powers upon vacancy until filled", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.permission, "circuit judge or justice", "exercise powers during absence, incapacity, disqualification", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s51_310 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "justice of the peace", "collect fee for plaintiff's first appearance", [], [], "in advance", "$90", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "justice of the peace", "collect fee for defendant's first appearance", [], [], "in advance", "$90", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.duty, "justice of the peace", "collect fee for small claims filing/hearing", [], [], "in advance", "$37", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [⟨.duty, "justice of the peace", "collect fee for transcript of judgment", [], [], "in advance", "$9", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e", some 5⟩, [⟨.duty, "justice of the peace", "collect fee for small claims transcript", [], [], "in advance", "$9", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/f", some 6⟩, [⟨.duty, "justice of the peace", "collect fee for certified copy of judgment", [], [], "in advance", "$9", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/g", some 7⟩, [⟨.duty, "justice of the peace", "collect fee for writ of execution/garnishment", [], [], "in advance", "$20 each", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/h", some 8⟩, [⟨.duty, "justice of the peace", "collect fee for notice of restitution", [], [], "in advance", "$10 each", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/i", some 9⟩, [⟨.duty, "justice of the peace", "collect fee for filing motion under 21.200", [], [], "in advance", "$30", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/j", some 10⟩, [⟨.duty, "justice of the peace", "collect fees for copying records and files", [], [], "in advance", "", "under ORS 205.320", [], ""⟩], true⟩,
    ⟨⟨x23, "1/k", some 11⟩, [⟨.duty, "justice of the peace", "collect fee for each official certificate", [], [], "in advance", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/L", some 12⟩, [⟨.duty, "justice of the peace", "collect fee for acknowledgment or proof", [], [], "in advance", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/m", some 13⟩, [⟨.duty, "justice of the peace", "collect costs in criminal cases", ["conviction or forfeiture"], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 14⟩, [⟨.duty, "justice of the peace", "pay collected fees to county treasurer", [], ["marriage ceremony fees"], "by last day of next month", "", "", [], ""⟩,
        ⟨.duty, "justice of the peace", "take receipt of county treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s51_340 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "justices of the peace", "report collected fines monthly to county treasurer", [], [], "once each month", "", "", [], ""⟩,
        ⟨.duty, "justices of the peace", "pay full amount of fines to treasurer", [], [], "at same time", "", "", [], ""⟩,
        ⟨.duty, "justices of the peace", "report collecting no fines if applicable", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s51_010, c_s51_020, c_s51_025, c_s51_028, c_s51_035, c_s51_037, c_s51_050, c_s51_053, c_s51_055, c_s51_075, c_s51_100, c_s51_105, c_s51_107, c_s51_115, c_s51_125, c_s51_140, c_s51_210, c_s51_230, c_s51_240, c_s51_245, c_s51_250, c_s51_260, c_s51_300, c_s51_310, c_s51_340]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s51_010, c_s51_020, c_s51_025, c_s51_028, c_s51_035, c_s51_037, c_s51_050, c_s51_053, c_s51_055, c_s51_075, c_s51_100, c_s51_105, c_s51_107, c_s51_115, c_s51_125, c_s51_140, c_s51_210, c_s51_230, c_s51_240, c_s51_245, c_s51_250, c_s51_260, c_s51_300, c_s51_310, c_s51_340].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T51.N0
