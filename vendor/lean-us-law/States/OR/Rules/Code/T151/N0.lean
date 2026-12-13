import UsLaw.Kernel.Norm
import States.OR.Code.T151.S0

namespace States.OR.Rules.Code.T151.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T151.«s151.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T151.«s151.211»
noncomputable abbrev x2 : Sec := States.OR.Code.T151.«s151.213»
noncomputable abbrev x3 : Sec := States.OR.Code.T151.«s151.216»
noncomputable abbrev x4 : Sec := States.OR.Code.T151.«s151.219»
noncomputable abbrev x5 : Sec := States.OR.Code.T151.«s151.221»
noncomputable abbrev x6 : Sec := States.OR.Code.T151.«s151.223»
noncomputable abbrev x7 : Sec := States.OR.Code.T151.«s151.225»
noncomputable abbrev x8 : Sec := States.OR.Code.T151.«s151.229»
noncomputable abbrev x9 : Sec := States.OR.Code.T151.«s151.235»
noncomputable abbrev x10 : Sec := States.OR.Code.T151.«s151.485»
noncomputable abbrev x11 : Sec := States.OR.Code.T151.«s151.487»
noncomputable abbrev x12 : Sec := States.OR.Code.T151.«s151.489»
noncomputable abbrev x13 : Sec := States.OR.Code.T151.«s151.491»
noncomputable abbrev x14 : Sec := States.OR.Code.T151.«s151.493»
noncomputable abbrev x15 : Sec := States.OR.Code.T151.«s151.495»
noncomputable abbrev x16 : Sec := States.OR.Code.T151.«s151.497»
noncomputable abbrev x17 : Sec := States.OR.Code.T151.«s151.505»

noncomputable def c_s151_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "governing body of county", "contract for representation of eligible persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "court or magistrate", "appoint contracted attorney for eligible person", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s151_211 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "appointed counsel", "commission employees, nonprofit attorneys, panel attorneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Chief Justice", "Chief Justice of Supreme Court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Commission", "Oregon Public Defense Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "Nonprofit public defense organization", "nonprofit employing attorneys providing defense services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s151_213 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "state government", "Oregon Public Defense Commission established", [], [], "", "", "executive branch", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.procedure, "Governor", "appoint nine voting four nonvoting members", [], [], "", "9 voting; 4 nonvoting", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x2, "2/a/A/i", some 4⟩, [⟨.duty, "Governor", "appoint voting member represented by provider", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/A/ii", some 5⟩, [⟨.duty, "Governor", "appoint two voting members, one experienced", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/A/iii", some 6⟩, [⟨.duty, "Governor", "appoint two nonvoting public defense providers", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/B", some 7⟩, [], true⟩,
    ⟨⟨x2, "2/a/B/i", some 8⟩, [⟨.duty, "Governor", "appoint voting former non-active judge", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/B/ii", some 9⟩, [⟨.duty, "Governor", "appoint two voting members, one experienced", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/C", some 10⟩, [], true⟩,
    ⟨⟨x2, "2/a/C/i", some 11⟩, [⟨.duty, "Governor", "appoint voting law school faculty member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/C/ii", some 12⟩, [⟨.duty, "Governor", "appoint nonvoting member of Senate", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/D", some 13⟩, [], true⟩,
    ⟨⟨x2, "2/a/D/i", some 14⟩, [⟨.duty, "Governor", "appoint voting juvenile or defense expert", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/D/ii", some 15⟩, [⟨.duty, "Governor", "appoint nonvoting House member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/E", some 16⟩, [⟨.duty, "Governor", "appoint jointly recommended voting member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 17⟩, [⟨.duty, "appointing authorities", "consider diversity, experience, commitment, and input", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b/A", some 18⟩, [], true⟩,
    ⟨⟨x2, "2/b/B", some 19⟩, [], true⟩,
    ⟨⟨x2, "2/b/C", some 20⟩, [], true⟩,
    ⟨⟨x2, "2/b/D", some 21⟩, [], true⟩,
    ⟨⟨x2, "2/c", some 22⟩, [⟨.prohibition, "specified justice officials and employees", "serve on commission", [], ["appointed legislative nonvoting members"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c/A", some 23⟩, [], true⟩,
    ⟨⟨x2, "2/c/B", some 24⟩, [], true⟩,
    ⟨⟨x2, "2/c/C", some 25⟩, [], true⟩,
    ⟨⟨x2, "2/d", some 26⟩, [⟨.prohibition, "primary public defense providers", "serve as voting commission member", ["having financial interest at state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/e", some 27⟩, [⟨.definition, "law enforcement agency", "entity employing specified law enforcement officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 28⟩, [⟨.effect, "commission member term", "four years, max two consecutive terms", [], [], "", "4 years; max 2 terms", "", [], ""⟩,
        ⟨.power, "Governor", "remove member for cause; fill vacancies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 29⟩, [⟨.procedure, "voting members of commission", "elect chairperson and vice chairperson biennially", [], [], "every two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 30⟩, [⟨.effect, "majority of voting members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a", some 32⟩, [⟨.duty, "all commission members", "review policies, budget, and meet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a/A", some 33⟩, [], true⟩,
    ⟨⟨x2, "6/a/B", some 34⟩, [], true⟩,
    ⟨⟨x2, "6/a/C", some 35⟩, [], true⟩,
    ⟨⟨x2, "6/b", some 36⟩, [], false⟩,
    ⟨⟨x2, "6/b/A", some 37⟩, [⟨.duty, "voting commission members", "approve policies procedures standards guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b/B", some 38⟩, [⟨.duty, "voting commission members", "approve agency request budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 39⟩, [], true⟩,
    ⟨⟨x2, "7/a", some 40⟩, [⟨.prohibition, "commission members", "make decisions handling individual cases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/b", some 41⟩, [⟨.prohibition, "commission members", "have access to case files", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/c", some 42⟩, [⟨.prohibition, "commission members", "interfere with staff representation duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 43⟩, [⟨.right, "commission member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9/a", some 45⟩, [⟨.duty, "Governor", "appoint qualified executive director with confirmation", ["after consultation with commission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9/b", some 46⟩, [⟨.effect, "executive director term", "four years; removable for cause", [], [], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9/c", some 47⟩, [⟨.procedure, "Governor", "reappoint executive director or fill vacancies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9/d", some 48⟩, [⟨.definition, "consultation with the commission", "chair consultation, interview participation, candidate review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 45, some 46, some 47, some 48]⟩

noncomputable def c_s151_216 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "Oregon Public Defense Commission", "establish and maintain public defense system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "1/b/A", some 3⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies ensuring constitutional compensation and caseloads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b/B", some 4⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies ensuring data and training funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b/C", some 5⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies recognizing geographic overhead costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 6⟩, [⟨.duty, "Oregon Public Defense Commission", "establish operational and contracting systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 7⟩, [⟨.duty, "Oregon Public Defense Commission", "review caseload policies annually and revise", [], [], "at least every four years", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 8⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt statewide workload plan based on caseload policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 9⟩, [⟨.duty, "Oregon Public Defense Commission", "submit agency request budget to DAS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 10⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt commensurate compensation, classification, affirmative action plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h", some 11⟩, [], true⟩,
    ⟨⟨x3, "1/h/A", some 12⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies regarding financial eligibility determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h/B", some 13⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies regarding counsel appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h/C", some 14⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies regarding fair appointed counsel compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h/D", some 15⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies regarding counsel compensation disputes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h/E", some 16⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies regarding state-paid representation costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h/F", some 17⟩, [⟨.duty, "Oregon Public Defense Commission", "adopt policies regarding preauthorized fees and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/i", some 18⟩, [⟨.duty, "Oregon Public Defense Commission", "reimburse State Court Administrator for eligibility personnel", [], [], "", "", "Public Defense Services Account", [], ""⟩], true⟩,
    ⟨⟨x3, "1/j", some 19⟩, [⟨.duty, "Oregon Public Defense Commission", "oversee minimum standards for effective assistance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "commission policies and standards", "apply to commission employees and contractors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/k", some 20⟩, [⟨.power, "commission", "set appointed counsel training and supervision standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/L", some 21⟩, [⟨.duty, "commission", "establish mandatory data collection system and policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/m", some 22⟩, [⟨.power, "commission", "contract with and hire attorneys for compliance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "includeQualitative data collection in all defense contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/n", some 23⟩, [⟨.duty, "commission", "report compliance metrics and recommendations biennially", [], [], "at least every two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/o", some 24⟩, [⟨.duty, "commission", "develop standard operating expectations for defense providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/p", some 25⟩, [⟨.duty, "commission", "ensure standardized financial eligibility policies with Judicial Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/q", some 26⟩, [⟨.duty, "commission", "ensure access to comprehensive training programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/r", some 27⟩, [⟨.power, "commission", "contract with DAS for population forecasts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/s", some 28⟩, [⟨.power, "commission", "establish other affairs policies and promulgate rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 29⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 30⟩, [⟨.duty, "commission", "safeguard sufficient time and confidential space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 31⟩, [⟨.duty, "commission", "control appointed counsel workload for effective representation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "avoid impairing economic incentives or disincentives", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "develop workload controls", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 32⟩, [⟨.duty, "commission", "match counsel qualifications to case complexity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 33⟩, [⟨.duty, "appointed counsel", "continuously represent client throughout pendency of case", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/e", some 34⟩, [⟨.power, "commission", "establish subject-matter specific CLE requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/f", some 35⟩, [⟨.duty, "commission and defense providers", "systematically review appointed counsel efficiency and representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 36⟩, [⟨.duty, "commission", "organize effectively consistent with budget structure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 37⟩, [⟨.duty, "commission", "hire appointed counsel and establish trial division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/a", some 39⟩, [⟨.duty, "commission", "maintain panel of qualified contracting counsel", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "develop attorney certification and periodic review process", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "panel attorneys", "are not employees of commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 40⟩, [], true⟩,
    ⟨⟨x3, "5/b/A", some 41⟩, [⟨.prohibition, "panel attorneys", "pay panel counsel below established hourly rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b/B", some 42⟩, [⟨.duty, "panel attorneys", "adjust panel pay by management COLA percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b/C", some 43⟩, [⟨.prohibition, "panel attorneys", "provide conflicting or impairing economic terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/a", some 45⟩, [⟨.power, "panel attorneys", "contract with nonprofit defense organizations and firms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/b", some 46⟩, [⟨.power, "panel attorneys", "contract with subcontracting entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/c", some 47⟩, [⟨.prohibition, "panel attorneys", "contract paying flat fee per case", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 48⟩, [⟨.duty, "panel attorneys", "make policies available on commission website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 49⟩, [⟨.effect, "commission policies", "supersede conflicting rules of named entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 50⟩, [⟨.power, "commission", "accept gifts, grants, or contributions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "commission", "accept gifts creating conflict of interest", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "deposit gifts in account for specified purposes", [], [], "", "", "Public Defense Services Account", [], ""⟩], true⟩,
    ⟨⟨x3, "10", some 51⟩, [⟨.duty, "commission", "request budget funds necessary to carry out duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "11", some 52⟩, [⟨.power, "commission", "adopt rules pursuant to ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 39, some 40, some 41, some 42, some 43, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52]⟩

noncomputable def c_s151_219 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "executive director", "designate deputy director serving at pleasure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "executive director", "hire necessary staff for commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "executive director", "recommend cost-effective legal services delivery methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.duty, "executive director", "implement and ensure compliance with policies and contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [⟨.duty, "executive director", "prepare and submit biennial budget to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 6⟩, [⟨.duty, "executive director", "negotiate legal services contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/g", some 7⟩, [⟨.duty, "executive director", "employ personnel or contract for necessary services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/h", some 8⟩, [⟨.duty, "executive director", "supervise personnel, operation, and activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i", some 9⟩, [⟨.duty, "executive director", "provide necessary services, facilities, and materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/j", some 10⟩, [⟨.duty, "executive director", "pay commission expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/k", some 11⟩, [⟨.duty, "executive director", "submit annual activities report to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/L", some 12⟩, [⟨.duty, "executive director", "provide legal representation and advice for staff", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "provide representation in litigation if requested", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/m", some 13⟩, [⟨.duty, "executive director", "maintain accurate list and qualifications of defense attorneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 14⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 15⟩, [⟨.power, "executive director", "designate representatives for bills and preauthorizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 16⟩, [⟨.power, "executive director", "establish external advisory group on operating expectations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s151_221 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "officers and employees of commission", "are exempt state employees not under ORS 240", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s151_223 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Oregon Public Defense Commission", "contract with subcontracting entities meeting standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "subcontracting entity", "have designated administrator managing distribution and complaints", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.duty, "subcontracting entity", "have defined policies on membership structure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.duty, "subcontracting entity", "have internal policies for conflicts, ethics, removal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 5⟩, [⟨.duty, "subcontracting entity", "comply with commission oversight and reporting policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/e", some 6⟩, [⟨.duty, "subcontracting entity", "hold regular member or governing body meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 7⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 8⟩, [⟨.duty, "entity board or steering committee", "approve policies, budgets, and initiatives", ["entity has five or more attorneys"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 9⟩, [⟨.duty, "entity board or steering committee", "ensure attorney performance and legal compliance", ["entity has five or more attorneys"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 10⟩, [⟨.duty, "entity board or steering committee", "oversee administrator", ["entity has five or more attorneys"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/d", some 11⟩, [⟨.power, "entity board or steering committee", "resolve disputes among entity members", ["entity has five or more attorneys"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s151_225 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.establishment, "State Treasury", "Public Defense Services Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Public Defense Services Account", "continuously appropriated to commission for public defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.purpose, "Public Defense Services Account", "administration and support of public defense system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.purpose, "Public Defense Services Account", "reimbursement of State Court Administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.purpose, "Public Defense Services Account", "legal representation in foster care matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 4⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 5⟩, [⟨.appropriation, "State Court Administrator moneys", "deposited in Public Defense Services Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 6⟩, [⟨.appropriation, "Judicial Department moneys", "deposited in Public Defense Services Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 7⟩, [⟨.appropriation, "federal matching funds", "deposited in Public Defense Services Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 8⟩, [⟨.appropriation, "miscellaneous commission revenues", "deposited in Public Defense Services Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 9⟩, [⟨.appropriation, "accepted gifts, grants, or contributions", "deposited in separate subaccount for specified purpose", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s151_229 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.establishment, "State Treasury", "Oregon Public Defense Commission Lawyer Trust Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "trust account", "interest credited to trust account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "trust account", "continuously appropriated to commission for client payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "trust account", "consists of moneys received on client behalf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "Oregon Public Defense Commission", "establish subaccounts within trust account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "Oregon Public Defense Commission", "transfer earned interest under professional conduct rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.exemption, "moneys in trust account", "not subject to allotment under ORS 291.234-260", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s151_235 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "DAS", "issue public defense population forecasts to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.power, "DAS", "issue forecasts to other budgeting state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.procedure, "DAS", "issue population forecasts semi-annually", [], [], "April 15 and October 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 5⟩, [⟨.duty, "DAS", "discretely identify adult and juvenile populations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 6⟩, [⟨.duty, "DAS", "identify margin of error for populations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 7⟩, [⟨.duty, "DAS", "attribute population changes to policies or baseline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 8⟩, [⟨.duty, "named agencies and other state agencies", "provide DAS information necessary to prepare forecasts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 9⟩, [⟨.definition, "baseline underlying the forecast", "includes population demographics and crime trends", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s151_485 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "financially eligible for appointed counsel", "unable to retain counsel without substantial hardship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.procedure, "applicant, parent, or custodian", "submit detailed financial statement on prescribed form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Public Defense Commission", "adopt uniform financial eligibility guidelines and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.power, "court", "terminate appointed counsel", ["defendant financially able to obtain counsel"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "appoint counsel during criminal proceedings", ["defendant unable to pay retained counsel"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.right, "public body", "initiate civil proceeding for expended legal assistance", [], [], "within two years of judgment; i:defendant not qualified for legal assistance", "", "", [], ""⟩,
        ⟨.definition, "legal assistance", "includes counsel, transcripts, witness fees, required goods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 6⟩, [⟨.effect, "civil proceeding", "subject to statutory exemptions from execution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 6]⟩

noncomputable def c_s151_487 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "court", "enter limited judgment ordering payment to account", ["person able to pay without hardship"], [], "", "", "", [], ""⟩,
        ⟨.effect, "amount required to be paid", "subject to commission guidelines and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.prohibition, "court or attorney", "base contempt or counsel withdrawal on noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.prohibition, "person, organization, or agency", "request or accept payment for appointed representation", [], ["authorized in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [], true⟩,
    ⟨⟨x11, "4/a", some 4⟩, [⟨.duty, "Oregon Public Defense Commission", "issue guidelines for determining partial ability to pay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 5⟩, [⟨.duty, "Oregon Public Defense Commission", "issue guidelines regarding required payment amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 6⟩, [⟨.effect, "ability to pay determination", "subject to review at any time", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s151_489 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "State Court Administrator", "locate eligibility verification personnel in courts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "prescribe policies and procedures for personnel use", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s151_491 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "state courts or designees", "require written authorizations for records access", [], [], "", "", "verifying financial eligibility", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "state courts", "obtain public records without fees", [], [], "", "", "performing verification duties", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s151_493 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "state agency", "release requested information to state court", ["receives eligibility verification request"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state court", "forward signed certification authorizing release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "court", "order release of person's financial information", ["counsel appointed for eligibility"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s151_495 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "state courts", "keep financial eligibility information confidential", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state courts", "use eligibility information for other purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.permission, "court or prosecutor", "introduce information in noneligibility proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.permission, "court or prosecutor", "introduce information in false information proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.permission, "court", "use information in sentencing proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 5⟩, [⟨.permission, "court or Department of Revenue", "use information to collect delinquent amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s151_497 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.definition, "counsel", "includes legal advisor under ORS 135.045", [], [], "", "", "ORS 151.485 to 151.497", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s151_505 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "trial appellate or post-conviction court", "include money award for repayment of costs", [], [], "at conclusion of case", "", "", [], ""⟩,
        ⟨.effect, "award under section", "monetary obligation payable to state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "costs in money award", "include attorney fees and authorized expenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reasonable attorney fee", "presumed reasonable hours at commission rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.prohibition, "court", "require payment unless person able to pay", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "consider financial resources and burden of costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 4⟩, [⟨.right, "person required to pay costs", "petition for remission of payment", [], ["in contumacious default"], "", "", "", [], ""⟩,
        ⟨.power, "court", "remit amount due or modify payment", ["manifest hardship or treatment interference"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 5⟩, [⟨.permission, "person", "participate in community service exchange program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 6⟩, [⟨.duty, "collector of money award", "pay moneys into Criminal Fine Account", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "money award in criminal judgment", "Type 2 Level II obligation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s151_010, c_s151_211, c_s151_213, c_s151_216, c_s151_219, c_s151_221, c_s151_223, c_s151_225, c_s151_229, c_s151_235, c_s151_485, c_s151_487, c_s151_489, c_s151_491, c_s151_493, c_s151_495, c_s151_497, c_s151_505]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s151_010, c_s151_211, c_s151_213, c_s151_216, c_s151_219, c_s151_221, c_s151_223, c_s151_225, c_s151_229, c_s151_235, c_s151_485, c_s151_487, c_s151_489, c_s151_491, c_s151_493, c_s151_495, c_s151_497, c_s151_505].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T151.N0
