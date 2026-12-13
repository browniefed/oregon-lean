import UsLaw.Kernel.Norm
import States.OR.Code.T10.S0

namespace States.OR.Rules.Code.T10.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T10.«s10.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T10.«s10.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T10.«s10.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T10.«s10.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T10.«s10.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T10.«s10.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T10.«s10.061»
noncomputable abbrev x7 : Sec := States.OR.Code.T10.«s10.065»
noncomputable abbrev x8 : Sec := States.OR.Code.T10.«s10.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T10.«s10.080»
noncomputable abbrev x10 : Sec := States.OR.Code.T10.«s10.090»
noncomputable abbrev x11 : Sec := States.OR.Code.T10.«s10.092»
noncomputable abbrev x12 : Sec := States.OR.Code.T10.«s10.095»
noncomputable abbrev x13 : Sec := States.OR.Code.T10.«s10.097»
noncomputable abbrev x14 : Sec := States.OR.Code.T10.«s10.100»
noncomputable abbrev x15 : Sec := States.OR.Code.T10.«s10.105»
noncomputable abbrev x16 : Sec := States.OR.Code.T10.«s10.107»
noncomputable abbrev x17 : Sec := States.OR.Code.T10.«s10.115»
noncomputable abbrev x18 : Sec := States.OR.Code.T10.«s10.125»
noncomputable abbrev x19 : Sec := States.OR.Code.T10.«s10.205»
noncomputable abbrev x20 : Sec := States.OR.Code.T10.«s10.215»
noncomputable abbrev x21 : Sec := States.OR.Code.T10.«s10.235»
noncomputable abbrev x22 : Sec := States.OR.Code.T10.«s10.245»
noncomputable abbrev x23 : Sec := States.OR.Code.T10.«s10.255»
noncomputable abbrev x24 : Sec := States.OR.Code.T10.«s10.265»
noncomputable abbrev x25 : Sec := States.OR.Code.T10.«s10.275»
noncomputable abbrev x26 : Sec := States.OR.Code.T10.«s10.810»
noncomputable abbrev x27 : Sec := States.OR.Code.T10.«s10.820»
noncomputable abbrev x28 : Sec := States.OR.Code.T10.«s10.990»

noncomputable def c_s10_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "chapter definitions", "apply unless context requires otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Clerk of court", "authorized trial court administrator or employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Juror", "any juror or prospective juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Jury", "temporary body selected to indict or try", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s10_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "jury", "grand jury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "jury", "trial jury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "jury", "jury of inquest", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s10_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Chief Justice", "make rules for electronic documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "rules under this section", "ORS 84.072 does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s10_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "state", "deny jury service on discriminatory grounds", [], ["otherwise specifically provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.right, "person", "eligible as civil trial juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.exemption, "noncitizen", "ineligible as civil trial juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.exemption, "nonresident of county", "ineligible as civil trial juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.exemption, "person under 18", "ineligible as civil trial juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.exemption, "person with withdrawn rights", "ineligible as civil trial juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 7⟩, [⟨.right, "person", "eligible as criminal or grand juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/A", some 8⟩, [⟨.exemption, "noncitizen", "ineligible as criminal or grand juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/B", some 9⟩, [⟨.exemption, "nonresident of county", "ineligible as criminal or grand juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C", some 10⟩, [⟨.exemption, "person under 18", "ineligible as criminal or grand juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/D", some 11⟩, [⟨.exemption, "person with withdrawn rights", "ineligible as criminal or grand juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/E", some 12⟩, [⟨.exemption, "person with recent felony conviction", "ineligible as criminal or grand juror", [], [], "within 15 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/F", some 13⟩, [⟨.exemption, "person with recent violent misdemeanor", "ineligible as criminal or grand juror", [], [], "within 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 14⟩, [], true⟩,
    ⟨⟨x3, "3/b/A", some 15⟩, [⟨.definition, "Felony sentence", "felony incarceration, post-prison supervision, parole, probation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b/B", some 16⟩, [⟨.definition, "Has been convicted of felony", "meaning given in ORS 166.270", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b/C", some 17⟩, [⟨.definition, "Misdemeanor sentence", "misdemeanor incarceration or probation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 18⟩, [⟨.exemption, "person with physical disability", "not ineligible or excludable from jury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 19⟩, [⟨.exemption, "person discharged from jury service", "ineligible as circuit court juror", [], ["need for additional jurors"], "within 24 months", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s10_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "judge or clerk of court", "excuse person showing undue hardship", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person", "request excuse by phone, mail, court method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "judge", "excuse juror who would impair or prejudice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "judge or clerk of court", "excuse requesting person aged 70 or older", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person", "request excuse by phone, mail, court method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "judge or clerk of court", "excuse breast-feeding woman upon request", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "woman", "request excuse in writing or court method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "judge or clerk of court", "excuse requesting sole caregiver of dependent", [], ["public need outweighs individual circumstances"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s10_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "judge or clerk of court", "allow deferral of jury service", [], [], "beginning within one year", "", "", [], ""⟩,
        ⟨.prohibition, "judge or clerk of court", "allow more than one deferral", [], ["as provided in this section"], "", "", "", [], ""⟩,
        ⟨.duty, "judge or clerk of court", "include deferred person in subsequent term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "judge or clerk of court", "allow additional deferrals for good cause", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person requesting deferral", "provide at least 10 available dates", [], [], "within six-month period", "not less than 10 dates", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s10_061 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "juror fee", "ten dollars per day of attendance", [], [], "", "$10 per day", "courts other than circuit courts", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.effect, "juror fee", "ten dollars per day", [], [], "first two days", "$10 per day", "circuit court", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.effect, "juror fee", "twenty-five dollars per day", [], [], "third and subsequent days", "$25 per day", "circuit court", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "juror receiving employer wages", "waive juror fee", [], ["employment agreement provides otherwise"], "", "", "", [], ""⟩,
        ⟨.effect, "fee waiver requirement", "does not affect mileage reimbursement claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [⟨.power, "city or county governing body", "provide additional juror fee and expense reimbursement", [], [], "", "", "courts other than circuit courts", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s10_065 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "juror in non-circuit court", "paid mileage at eight cents per mile", [], [], "", "8 cents a mile", "courts other than circuit courts", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "juror in circuit court", "paid mileage at twenty cents per mile", [], [], "", "20 cents a mile", "circuit court", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "State Court Administrator", "reimburse juror public transportation costs", [], [], "", "", "circuit court", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.permission, "juror serving in circuit court", "be paid for lodging and dependent care", [], [], "", "", "circuit court", [], ""⟩,
        ⟨.duty, "State Court Administrator", "establish expense policies and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.effect, "juror", "paid mileage and expenses for each day", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.duty, "State Court Administrator", "establish policies for mileage and expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s10_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "state", "pay circuit court fees, mileage, expenses", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "clerk of court", "prepare certified statement of service and amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "state", "pay ordered food, drink, lodging, transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "circuit court", "offer juror opportunity to waive expenses", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Judicial Department", "waived amounts continuously appropriated to identified programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.exemption, "county-reimbursed expenses", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s10_080 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "person", "ask to be selected for jury", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "procure or offer jury place for anyone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "person summoning jury", "select or summon person who requested placement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s10_090 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.penalty, "employer", "unlawful employment practice for coercing juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.prohibition, "employer", "require use of paid leave for summons", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "employer", "allow unpaid leave for jury summons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "this section", "does not alter employee wage policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "person summoning jurors", "notify each juror of statutory rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.right, "employee alleging violation", "bring civil action or file BOLI complaint", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s10_092 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.penalty, "employer of 10 or more", "unlawful employment practice for ceasing insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.power, "employer", "deduct advanced insurance payments from employee pay", [], [], "", "up to 10 percent gross pay", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.power, "employer", "deduct remaining advanced amounts from final pay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.right, "employee alleging violation", "bring civil action or file BOLI complaint", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s10_095 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "jury", "judges of effect or value of evidence", [], ["statute declares conclusive", "subject to court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "court", "instruct jury evaluation requires legal discretion", [], [], "", "", "all proper occasions", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "court", "instruct jury witness numbers not controlling", [], [], "", "", "all proper occasions", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "court", "instruct jury false witness may be distrusted", [], [], "", "", "all proper occasions", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.duty, "court", "instruct jury view accomplice oral admissions cautiously", [], [], "", "", "all proper occasions", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "court", "instruct jury civil standard is preponderance", [], [], "", "", "all proper occasions", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.duty, "court", "instruct jury criminal standard is reasonable doubt", [], [], "", "", "all proper occasions", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 6⟩, [⟨.duty, "court", "instruct jury estimate evidence by production power", [], [], "", "", "all proper occasions", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 7⟩, [⟨.duty, "court", "instruct jury distrust weaker evidence when stronger available", [], [], "", "", "all proper occasions", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s10_097 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "court", "identify juror by name in public proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "court", "ensure juror names available to parties", [], ["good cause to order otherwise"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s10_100 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "court", "order jury view of litigation premises", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "speak to jury during view", [], ["judge or appointed person"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10_105 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "presiding judge", "establish jury service term length", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "require service over 10 days", [], ["necessary to complete trial", "a:10 days"], "", "", "", [], ""⟩,
        ⟨.definition, "day of service", "each day juror attends as required", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10_107 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Chief Justice", "expedite one day one trial jury procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10_115 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "assistive communication device", "equipment facilitating communication by disabled person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.definition, "juror with a disability", "hard of hearing or speech impaired juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.definition, "qualified interpreter", "person able to communicate with disabled juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.duty, "court", "appoint qualified interpreter and assistive device", ["written request", "court finding"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "fix interpreter compensation and expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public authority paying juror fees", "pay interpreter compensation and device cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 5⟩, [⟨.duty, "court", "administer oath to qualified interpreter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 6⟩, [⟨.duty, "qualified interpreter or operator", "be present during jury deliberations", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "qualified interpreter or operator", "participate in deliberations except facilitating communication", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "instruct jury and interpreter regarding participation limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 7⟩, [⟨.duty, "court", "instruct jury on presence of interpreter or operator", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s10_125 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "sheriff", "provide security for sequestered jury", ["ordered by judge or clerk"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "pay cost of providing jury security", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10_205 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.effect, "ORS 10.205 to 10.265", "govern selecting and summoning circuit court jurors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "presiding judge", "authorize juror identification numbers instead of names", [], ["ORS 10.215 (4)", "promotes efficiency"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s10_215 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "State Court Administrator", "cause master jury list prepared annually", [], [], "at least once each year", "", "", [], ""⟩,
        ⟨.definition, "source lists", "elector list, transportation records, approved sources", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Court Administrator and courts", "use source lists only for juror administration", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "source lists", "contain Address Confidentiality Program participant information", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Court Administrator and courts", "disclose source lists or derived jury lists", [], ["specifically provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "public body", "make source list available without charge", ["written request", "u:ORS 802.260"], [], "", "", "", [], ""⟩,
        ⟨.duty, "public body", "provide copy of list without charge", ["written request", "u:ORS 802.260"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.effect, "master jury list", "at least two percent of county population", [], [], "", "2 percent of population", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.duty, "State Court Administrator", "include name, residence, ID on master list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.duty, "State Court Administrator", "certify master jury list compliance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "provide certified copy to circuit court", [], [], "as soon as possible", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 5⟩, [⟨.duty, "trial court administrator", "maintain new master jury list separately", [], [], "", "", "", [], ""⟩,
        ⟨.power, "presiding judge", "designate when new master list becomes effective", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "select panel names from effective master list", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trial and state administrators", "preserve prior master jury list records", [], [], "period prescribed under ORS 8.125", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 6⟩, [⟨.power, "State Court Administrator", "adjust master jury list and authorize panel adjustments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "ensure record of adjustments is maintained", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8", some 7⟩, [⟨.definition, "public body", "meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s10_235 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.permission, "presiding judge", "select and summon additional jurors", ["service term jury list exhausted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "presiding judge", "order additional names from master jury list", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court or sheriff", "summon added persons by written notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.power, "presiding judge", "order additional names from source lists", ["master jury list exhausted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 5⟩, [⟨.power, "judge of circuit court", "direct officer to summon additional eligible persons", ["immediate need for additional jurors"], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk, sheriff or officer", "summon persons as directed by judge", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5]⟩

noncomputable def c_s10_245 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "judge or clerk of court", "question summoned person on eligibility", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge or clerk of court", "discharge person determined not eligible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "presiding judge", "provide method to complete eligibility form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.penalty, "person making material false statement", "punished for contempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.duty, "summoned person", "include signed declaration and acknowledgment on form", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "completed eligibility form", "notarization not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.permission, "another person", "complete eligibility form for summoned person", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "another person", "indicate completion on form and reason", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 5⟩, [⟨.power, "judge of circuit court", "direct nonresponding person to appear forthwith", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge of circuit court", "order person failing to appear show cause", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "nonappearing or unexcused person", "punished for contempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 6⟩, [⟨.power, "judge or clerk of court", "question person on form responses and ineligibility", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge or clerk of court", "note pertinent acquired information on form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "8", some 7⟩, [⟨.effect, "review of completed form", "satisfies questioning requirement in subsection (1)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge or clerk of court", "discharge person ineligible based on completed form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s10_255 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "clerk of court", "cause record on summoned jurors prepared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "clerk of court", "record those who did not attend", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "clerk of court", "record those discharged for ineligibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "clerk of court", "record those discharged for other reasons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.duty, "clerk of court", "record those deferred and deferred term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [⟨.duty, "clerk of court", "record those attending and not discharged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 5⟩, [⟨.duty, "clerk of court", "record per diem fees and mileage due", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s10_265 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "clerk of court", "preserve juror selection records", [], [], "period established under ORS 8.125", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10_275 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "panel challenger seeking jury records", "include access request in challenge motion", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "panel challenger seeking jury records", "serve motion and affidavit on administrators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.duty, "panel challenger seeking jury records", "specify purpose for seeking jury records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.duty, "panel challenger seeking jury records", "identify with particularity relevant records sought", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 3⟩, [⟨.power, "court", "order release of confidential jury records", ["likely relevant", "not unduly burdensome"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x25, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x25, "3", some 6⟩, [], true⟩,
    ⟨⟨x25, "3/a", some 7⟩, [⟨.power, "court", "require advance payment for record copies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x25, "3/b/A", some 9⟩, [⟨.power, "court", "require return of all originals and copies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b/B", some 10⟩, [⟨.power, "court", "restrict use solely to jury challenge motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b/C", some 11⟩, [⟨.power, "court", "prohibit distributing records to non-agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b/D", some 12⟩, [⟨.power, "court", "prohibit contacting persons without court authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 13⟩, [⟨.right, "trial or State Court Administrator", "intervene as matter of right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 14⟩, [⟨.effect, "ORS 10.275 procedure", "exclusive means to compel jury records production", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 138.585 procedure", "exclusive means for post-conviction jury records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s10_810 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.definition, "jury of inquest", "body of six persons inquiring into facts", [], [], "", "6 persons", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10_820 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.effect, "jury of inquest verdict", "sufficient if two-thirds concur", [], [], "", "2/3 of jurors", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10_990 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.penalty, "violator of ORS 10.080", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "court", "order nonattending summoned person show cause", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "nonattending person", "punished for contempt", ["failure to show good cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.penalty, "inattentive or departing juror", "punished for contempt of court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s10_010, c_s10_020, c_s10_025, c_s10_030, c_s10_050, c_s10_055, c_s10_061, c_s10_065, c_s10_075, c_s10_080, c_s10_090, c_s10_092, c_s10_095, c_s10_097, c_s10_100, c_s10_105, c_s10_107, c_s10_115, c_s10_125, c_s10_205, c_s10_215, c_s10_235, c_s10_245, c_s10_255, c_s10_265, c_s10_275, c_s10_810, c_s10_820, c_s10_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s10_010, c_s10_020, c_s10_025, c_s10_030, c_s10_050, c_s10_055, c_s10_061, c_s10_065, c_s10_075, c_s10_080, c_s10_090, c_s10_092, c_s10_095, c_s10_097, c_s10_100, c_s10_105, c_s10_107, c_s10_115, c_s10_125, c_s10_205, c_s10_215, c_s10_235, c_s10_245, c_s10_255, c_s10_265, c_s10_275, c_s10_810, c_s10_820, c_s10_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T10.N0
