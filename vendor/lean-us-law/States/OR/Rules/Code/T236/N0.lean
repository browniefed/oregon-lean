import UsLaw.Kernel.Norm
import States.OR.Code.T236.S0

namespace States.OR.Rules.Code.T236.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T236.«s236.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T236.«s236.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T236.«s236.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T236.«s236.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T236.«s236.100»
noncomputable abbrev x5 : Sec := States.OR.Code.T236.«s236.115»
noncomputable abbrev x6 : Sec := States.OR.Code.T236.«s236.140»
noncomputable abbrev x7 : Sec := States.OR.Code.T236.«s236.145»
noncomputable abbrev x8 : Sec := States.OR.Code.T236.«s236.147»
noncomputable abbrev x9 : Sec := States.OR.Code.T236.«s236.210»
noncomputable abbrev x10 : Sec := States.OR.Code.T236.«s236.215»
noncomputable abbrev x11 : Sec := States.OR.Code.T236.«s236.217»
noncomputable abbrev x12 : Sec := States.OR.Code.T236.«s236.220»
noncomputable abbrev x13 : Sec := States.OR.Code.T236.«s236.225»
noncomputable abbrev x14 : Sec := States.OR.Code.T236.«s236.240»
noncomputable abbrev x15 : Sec := States.OR.Code.T236.«s236.310»
noncomputable abbrev x16 : Sec := States.OR.Code.T236.«s236.320»
noncomputable abbrev x17 : Sec := States.OR.Code.T236.«s236.325»
noncomputable abbrev x18 : Sec := States.OR.Code.T236.«s236.350»
noncomputable abbrev x19 : Sec := States.OR.Code.T236.«s236.360»
noncomputable abbrev x20 : Sec := States.OR.Code.T236.«s236.370»
noncomputable abbrev x21 : Sec := States.OR.Code.T236.«s236.605»
noncomputable abbrev x22 : Sec := States.OR.Code.T236.«s236.610»
noncomputable abbrev x23 : Sec := States.OR.Code.T236.«s236.620»
noncomputable abbrev x24 : Sec := States.OR.Code.T236.«s236.630»
noncomputable abbrev x25 : Sec := States.OR.Code.T236.«s236.640»
noncomputable abbrev x26 : Sec := States.OR.Code.T236.«s236.990»

noncomputable def c_s236_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.effect, "office", "becomes vacant upon death, resignation, removal", [], [], "before expiration of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.effect, "office", "becomes vacant when noninhabitant of jurisdiction", [], [], "before expiration of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.effect, "office", "becomes vacant upon conviction of crime", [], [], "before expiration of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.effect, "office", "becomes vacant upon refusal of oath/bond", [], [], "before expiration of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.effect, "office", "becomes vacant when election declared void", [], [], "before expiration of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [⟨.effect, "office", "becomes vacant upon mental illness finding", [], [], "before expiration of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/g", some 7⟩, [⟨.effect, "office", "becomes vacant when lacking required qualifications", [], [], "before expiration of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/h", some 8⟩, [⟨.effect, "office", "becomes vacant when Senate confirmation fails", [], [], "before expiration of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 9⟩, [⟨.exemption, "incumbent", "subsection (1)(b)", ["residence within jurisdiction not required"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s236_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Governor", "declare vacant office of bonded officer", ["judgment obtained for bond breach"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s236_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "subversive organization member or affiliate", "be candidate or appointed to office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "election official", "place name of subversive on ballot", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s236_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.definition, "public officer or employee", "person rendering service and paid thereby", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.definition, "public employer", "state, county, city, district, or entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.duty, "public employers", "grant unpaid leave for Peace Corps", [], [], "", "at least two years", "", [], ""⟩,
        ⟨.right, "public officer or employee", "reinstatement at prevailing salary and seniority", [], [], "upon expiration of leave", "", "", [], ""⟩,
        ⟨.effect, "failure to report within 90 days", "cause for dismissal", [], [], "within 90 days after service", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s236_100 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.prohibition, "appointing authority", "appoint non-affiliated person to partisan office", ["predecessor printed on election ballot"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.prohibition, "appointing authority", "appoint non-affiliated person to partisan office", ["predecessor not printed on ballot"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 4⟩, [⟨.power, "appointing authority", "appoint person regardless of party affiliation", ["predecessor printed without party designation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 5⟩, [⟨.power, "appointing authority", "appoint person regardless of party affiliation", ["predecessor unprinted and non-affiliated on registration"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s236_115 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "appointing authority", "include diversity in appointment criteria", ["non-full-time person compensated under 292.495"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.procedure, "appointing authority", "include diversity of viewpoint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.procedure, "appointing authority", "include demographic variety reflecting population", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.procedure, "appointing authority", "include remediation of racial or gender disparities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 4⟩, [⟨.duty, "appointing authority", "report annually to Governor's office", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s236_140 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "appointive state office", "held for indefinite term <= 4 years", [], ["specified for office by law"], "", "", "", [], ""⟩,
        ⟨.effect, "person holding appointive office", "serves at pleasure of appointing power", [], ["different removal standard specified by law"], "", "", "", [], ""⟩,
        ⟨.power, "appointive power", "appoint successor in all cases", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s236_145 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "board or commission member", "be employed by board in salaried position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "board or commission member", "be employed while serving on board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "board or commission member", "be employed within one year after term", [], [], "within one year after expiration", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s236_147 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.exemption, "executive director appointee", "ORS 236.145", ["serves as ex officio member"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s236_210 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "county court or commissioners", "appoint person to fill elective vacancy", [], [], "until vacancy filled by election", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "remaining county court or commissioners", "appoint person to fill nonpartisan vacancy", [], ["subsection (3) of this section", "t:until vacancy filled by election"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "Governor", "fill judicial county judge vacancy", [], [], "", "", "section 16, Article V", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "appointed person", "qualify in manner required of predecessor", [], [], "before taking office", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s236_215 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "remaining members of county court", "appoint qualified elector to fill vacancy", [], [], "until term expires or election", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "remaining members of county court", "make appointment from nominees list", [], [], "", "3 to 5 nominees", "", [], ""⟩,
        ⟨.power, "remaining members of county court", "consider additional qualified persons", ["fewer than three nominees furnished"], [], "", "", "", [], ""⟩,
        ⟨.duty, "remaining members of county court", "appoint 180-day member of political party", [], [], "at least 180 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "remaining members of county court", "fill vacancy by appointment", [], [], "within 30 days after occurrence", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s236_217 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "major political party", "nominate qualified persons to fill vacancy", [], [], "", "3 to 5 nominees", "", [], ""⟩,
        ⟨.procedure, "major political party", "use one-person, one-vote nominating procedure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk or elections officer", "assist party in determining registered electors", ["requested by nominating party"], [], "", "", "", [], ""⟩,
        ⟨.duty, "major political party", "notify county clerk of nominated persons", [], [], "no later than 20 days", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "notify remaining members of county court", ["nominees received"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s236_220 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "chief deputy of affected office", "perform official acts and duties of office", [], ["office of county commissioner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "chief deputy", "deemed to occupy chief deputy position", [], [], "", "", "civil service and PERS status", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s236_225 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Governor", "appoint two qualified persons to governing body", ["vacancies in all offices"], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointees of Governor", "appoint one qualified person", ["vacancies in all offices"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint one qualified person to governing body", ["vacancies in all but one office"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor appointee and incumbent", "appoint another qualified person", ["vacancies in all but one office"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint one to office of county judge", ["county judge office is vacant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Governor", "appoint minimum qualified persons for quorum", ["more than three members", "quorum lacking"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor appointees and incumbents", "appoint qualified persons to remaining vacancies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "all persons appointed", "perform duties until vacancies filled by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "ORS 236.100", "applies to appointments under section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s236_240 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "county court", "remove delinquent treasurer", ["suit commenced on official bond"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s236_310 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.right, "person receiving certificate of election", "resign as commissioner of county court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s236_320 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "elected state officers", "make resignation to Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "elected officers", "make resignation to special election ordering officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "appointed officers", "make resignation to appointing body or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.duty, "resigning officer", "make resignation in writing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s236_325 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.permission, "holder of public office", "resign effective at future date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.permission, "person receiving certificate of election", "resign effective at future date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.power, "appointing authority", "begin vacancy process and select successor", [], ["election required by law"], "prior to resignation effective date", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 5⟩, [⟨.power, "appointing authority", "appoint successor to fill vacancy", [], ["elected resigns pre-term and incumbent holds"], "after resignation effective date", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 6⟩, [⟨.effect, "resignation", "binding", [], ["withdrawn in writing within three days"], "by end of third business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 7⟩, [⟨.duty, "filing officer", "accept nominating filings", ["effective date 21+ days before deadline", "withdrawal deadline passed"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "public office", "vacancy filled at next general election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 8⟩, [⟨.exemption, "office of Governor", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s236_350 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "disciplinary action", "employer action punishing public safety officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "just cause", "cause reasonably related to work performance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.definition, "public safety officer", "full-time peace officer commissioned by listed entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.definition, "public safety officer", "corrections, parole and probation, youth correction officer", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s236_360 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "employers of public safety officers", "adopt written procedures implementing provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.duty, "employer", "conduct interview on duty or waking hours", [], ["seriousness requires otherwise"], "", "", "", [], ""⟩,
        ⟨.duty, "employer", "compensate appropriately if off duty", ["interview conducted off duty"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.right, "public safety officer", "have chosen representative present at interview", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 4⟩, [⟨.prohibition, "interviewers", "question officer more than two at once", [], [], "", "max 2 interviewers", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d", some 5⟩, [⟨.duty, "interviewers", "inform officer of compel authority and identities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/e", some 6⟩, [⟨.right, "public safety officer", "not answer until informed of circumstances", [], ["preliminary general overview questions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/f", some 7⟩, [⟨.prohibition, "employer", "conduct interview for unreasonable time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/g", some 8⟩, [⟨.duty, "employer", "allow officer to attend to physical needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/h/A", some 10⟩, [⟨.prohibition, "employer", "threaten punitive action or use offensive language", [], ["subparagraph B"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/h/B", some 11⟩, [⟨.duty, "employer", "inform officer refusal may bring discipline", ["compelled noncriminal interview", "officer refuses"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/i/A", some 13⟩, [⟨.right, "public safety officer", "record interview; receive recording and transcript", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/i/B", some 14⟩, [⟨.duty, "employer", "give officer copy of written statement report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/i/C", some 15⟩, [⟨.procedure, "employer", "give materials before subsequent interviews", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/j", some 16⟩, [⟨.duty, "employer", "inform officer of right to counsel", [], [], "promptly when criminal charge determined", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/k", some 17⟩, [⟨.prohibition, "employer", "compel representative disclosure or discipline representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 18⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 19⟩, [⟨.exemption, "employer", "safeguards do not apply to informal contacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 20⟩, [⟨.exemption, "employer", "safeguards do not apply to criminal investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 21⟩, [⟨.prohibition, "employer", "take disciplinary action without just cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 22⟩, [], true⟩,
    ⟨⟨x19, "5/a", some 23⟩, [⟨.duty, "employer", "notify officer in writing of proposed action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5/b", some 24⟩, [⟨.duty, "employer", "provide opportunity to respond at informal hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/a", some 26⟩, [⟨.duty, "employer", "complete investigation and notify officer", [], ["paragraphs (b) and (c)"], "within six months of first interview", "", "", [], ""⟩,
        ⟨.power, "employer", "extend investigation to 12 months with notice", [], [], "", "max 12 months", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b", some 27⟩, [], true⟩,
    ⟨⟨x19, "6/b/A", some 28⟩, [⟨.exemption, "employer", "investigation time limit does not apply", ["officer incapacitated or unavailable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b/B", some 29⟩, [⟨.exemption, "employer", "investigation time limit does not apply", ["allegation of workers' comp fraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b/C", some 30⟩, [⟨.exemption, "employer", "investigation time limit does not apply", ["officer waives limit in writing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b/D", some 31⟩, [⟨.exemption, "employer", "investigation time limit does not apply", ["reasonable extension to coordinate jurisdictions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b/E", some 32⟩, [⟨.exemption, "employer", "investigation time limit does not apply", ["involves multiple officers and extension needed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/c", some 33⟩, [], true⟩,
    ⟨⟨x19, "6/c/A", some 34⟩, [⟨.effect, "investigation time limit", "tolled while criminal investigation or prosecution pending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/c/B", some 35⟩, [⟨.effect, "investigation time limit", "tolled while civil litigation pending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/c/C", some 36⟩, [⟨.effect, "investigation time limit", "tolled while complainant's criminal matter pending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 37⟩, [⟨.permission, "employer", "reopen investigation", ["new outcome-affecting evidence discovered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/a", some 38⟩, [], true⟩,
    ⟨⟨x19, "7/b/A", some 40⟩, [], true⟩,
    ⟨⟨x19, "7/b/B", some 41⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 40, some 41]⟩

noncomputable def c_s236_370 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.exemption, "ORS 236.350 to 236.370", "does not apply to listed officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.exemption, "ORS 236.350 to 236.370", "does not apply to probationary officers", [], [], "", "probationary period", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.exemption, "ORS 236.350 to 236.370", "does not apply to county civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.exemption, "ORS 236.350 to 236.370", "does not apply to equivalent civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.exemption, "ORS 236.350 to 236.370", "does not apply to chief executive officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.exemption, "ORS 236.350 to 236.370", "does not apply to covered supervisory employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 5⟩, [⟨.exemption, "ORS 236.350 to 236.370", "does not apply to covered bargaining unit", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s236_605 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "public employee", "employee paid from public funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "public employer", "listed entities accepting transferred public program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x21, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x21, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x21, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x21, "2/g", some 8⟩, [], true⟩,
    ⟨⟨x21, "3", some 9⟩, [⟨.definition, "transfer", "excludes transfer between nonprofit corporations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s236_610 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.prohibition, "public employer", "deprive public employee of employment solely transferred", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "public employee", "transferred without further civil service exam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.prohibition, "receiving employer", "reduce employee salary", [], [], "first 12 months of employment", "", "", [], ""⟩,
        ⟨.procedure, "receiving employer", "place employee at closest salary schedule rate", [], [], "after first 12 months", "", "", [], ""⟩,
        ⟨.right, "transferring and receiving employers", "negotiate salary funding source", ["receiving employer is nonprofit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "transferring employer", "liquidate accrued compensatory time", [], [], "at time of transfer", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x22, "4/a/A", some 5⟩, [⟨.permission, "transferred public employee", "elect to retain accrued sick leave", [], [], "at time of transfer", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/a/B", some 6⟩, [⟨.permission, "transferred public employee", "elect to retain vacation leave", [], [], "at time of transfer", "up to 80 hours", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/a/C", some 7⟩, [⟨.permission, "transferred public employee", "elect to retain additional vacation leave", ["agreed by employers and employee"], [], "at time of transfer", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/b", some 8⟩, [⟨.duty, "transferring employer", "pay receiving employer value of retained leave", [], [], "at time of transfer", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/c", some 9⟩, [⟨.duty, "receiving employer", "grant leaves according to rules or agreement", [], [], "after transfer", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 10⟩, [⟨.duty, "receiving employer", "arrange waiver of preexisting condition waiting period", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "transferring employer", "reimburse additional waiver premium costs", [], [], "", "up to 12 months", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 11⟩, [⟨.duty, "transferring employer", "furnish employment records to receiving employer", [], [], "at time of transfer", "", "", [], ""⟩,
        ⟨.procedure, "public employers", "set time of transfer by written agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 12⟩, [⟨.duty, "public employers", "enter agreement addressing PERS liability or surplus", ["transferring employer participates in PERS"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s236_620 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "receiving public employer", "place transferred employee on employee roster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.effect, "employee probation service", "applies to regular probation of receiving employer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.permission, "transferred employee", "elect prior or receiving retirement system", [], [], "written election within 30 days", "", "", [], ""⟩,
        ⟨.effect, "transferred employee", "retains prior rights and benefits; makes contributions", ["elects to continue prior retirement"], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiving employer", "make retirement contributions for electing employee", ["employee elects prior retirement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.right, "transferred employee", "retain accrued seniority", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "receiving employer", "demote or lay off regular employee", [], [], "", "", "at time transfer occurs", [], ""⟩,
        ⟨.effect, "employee seniority", "regarded as seniority with receiving employer", [], [], "thereafter", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [⟨.right, "transferred employee", "enjoy same privileges and subject to regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 5⟩, [⟨.power, "Public Employees Retirement Board", "terminate membership in PERS for transferred employee", ["loss of federal tax qualification"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s236_630 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "receiving public employer", "place transferred employee in comparable position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "receiving public employer", "consider qualifications, experience, salary, and duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "receiving public employer", "offer available lesser position by qualifications", ["no comparable position exists"], [], "", "", "", [], ""⟩,
        ⟨.right, "transferred employee", "hearing and review on placement findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "receiving employer", "list employee as regular laid-off employee", ["no position exists"], [], "", "", "", [], ""⟩,
        ⟨.right, "transferred employee", "priority appointment over other eligible persons", ["no position exists"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s236_640 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.right, "transferred employee", "entitled to prior position with transferring employer", ["remained in good standing", "agreement ends"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s236_990 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.penalty, "violator of ORS 236.145", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s236_010, c_s236_020, c_s236_030, c_s236_040, c_s236_100, c_s236_115, c_s236_140, c_s236_145, c_s236_147, c_s236_210, c_s236_215, c_s236_217, c_s236_220, c_s236_225, c_s236_240, c_s236_310, c_s236_320, c_s236_325, c_s236_350, c_s236_360, c_s236_370, c_s236_605, c_s236_610, c_s236_620, c_s236_630, c_s236_640, c_s236_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s236_010, c_s236_020, c_s236_030, c_s236_040, c_s236_100, c_s236_115, c_s236_140, c_s236_145, c_s236_147, c_s236_210, c_s236_215, c_s236_217, c_s236_220, c_s236_225, c_s236_240, c_s236_310, c_s236_320, c_s236_325, c_s236_350, c_s236_360, c_s236_370, c_s236_605, c_s236_610, c_s236_620, c_s236_630, c_s236_640, c_s236_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T236.N0
