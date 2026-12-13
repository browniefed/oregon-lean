import UsLaw.Kernel.Norm
import States.OR.Code.T686.S0

namespace States.OR.Rules.Code.T686.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T686.«s686.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T686.«s686.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T686.«s686.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T686.«s686.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T686.«s686.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T686.«s686.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T686.«s686.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T686.«s686.075»
noncomputable abbrev x8 : Sec := States.OR.Code.T686.«s686.085»
noncomputable abbrev x9 : Sec := States.OR.Code.T686.«s686.095»
noncomputable abbrev x10 : Sec := States.OR.Code.T686.«s686.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T686.«s686.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T686.«s686.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T686.«s686.132»
noncomputable abbrev x14 : Sec := States.OR.Code.T686.«s686.135»
noncomputable abbrev x15 : Sec := States.OR.Code.T686.«s686.150»
noncomputable abbrev x16 : Sec := States.OR.Code.T686.«s686.155»
noncomputable abbrev x17 : Sec := States.OR.Code.T686.«s686.160»
noncomputable abbrev x18 : Sec := States.OR.Code.T686.«s686.170»
noncomputable abbrev x19 : Sec := States.OR.Code.T686.«s686.210»
noncomputable abbrev x20 : Sec := States.OR.Code.T686.«s686.220»
noncomputable abbrev x21 : Sec := States.OR.Code.T686.«s686.230»
noncomputable abbrev x22 : Sec := States.OR.Code.T686.«s686.240»
noncomputable abbrev x23 : Sec := States.OR.Code.T686.«s686.246»
noncomputable abbrev x24 : Sec := States.OR.Code.T686.«s686.255»
noncomputable abbrev x25 : Sec := States.OR.Code.T686.«s686.260»
noncomputable abbrev x26 : Sec := States.OR.Code.T686.«s686.270»
noncomputable abbrev x27 : Sec := States.OR.Code.T686.«s686.290»
noncomputable abbrev x28 : Sec := States.OR.Code.T686.«s686.360»
noncomputable abbrev x29 : Sec := States.OR.Code.T686.«s686.370»
noncomputable abbrev x30 : Sec := States.OR.Code.T686.«s686.375»
noncomputable abbrev x31 : Sec := States.OR.Code.T686.«s686.410»
noncomputable abbrev x32 : Sec := States.OR.Code.T686.«s686.420»
noncomputable abbrev x33 : Sec := States.OR.Code.T686.«s686.435»
noncomputable abbrev x34 : Sec := States.OR.Code.T686.«s686.440»
noncomputable abbrev x35 : Sec := States.OR.Code.T686.«s686.442»
noncomputable abbrev x36 : Sec := States.OR.Code.T686.«s686.445»
noncomputable abbrev x37 : Sec := States.OR.Code.T686.«s686.450»
noncomputable abbrev x38 : Sec := States.OR.Code.T686.«s686.455»
noncomputable abbrev x39 : Sec := States.OR.Code.T686.«s686.460»
noncomputable abbrev x40 : Sec := States.OR.Code.T686.«s686.465»
noncomputable abbrev x41 : Sec := States.OR.Code.T686.«s686.470»
noncomputable abbrev x42 : Sec := States.OR.Code.T686.«s686.510»
noncomputable abbrev x43 : Sec := States.OR.Code.T686.«s686.600»
noncomputable abbrev x44 : Sec := States.OR.Code.T686.«s686.990»

noncomputable def c_s686_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Animal medical problem", "wound injury disease discomfort abnormality deformity defect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Board", "Oregon State Veterinary Medical Examining Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Veterinary college of good repute", "legally organized veterinary college approved by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Veterinary facility", "meaning given by board by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Veterinary technician", "individual certified or trained as specified", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s686_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.prohibition, "any person", "practice veterinary medicine surgery dentistry without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.prohibition, "any person", "use medical letters or veterinary titles", [], ["legally entitled to use designation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.exemption, "valid veterinary licensee", "provisions of ORS 348.609(1) to (4)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s686_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "person diagnosing or treating animal problem", "practices veterinary medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "person prescribing or administering animal drug", "practices veterinary medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "person inducing animal anesthesia", "practices veterinary medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "person performing animal surgery or dentistry", "practices veterinary medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.effect, "person performing embryo transfer or fertility evaluation", "practices veterinary medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.effect, "person giving veterinary instruction or demonstration", "practices veterinary medicine", [], ["state or federal agent or employee"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 6⟩, [⟨.effect, "person advertising readiness to perform acts", "practices veterinary medicine", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s686_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "commissioned federal veterinary officers", "ORS 686.020 (1)(a)", ["engaged in official capacity"], ["enter into private practice"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.exemption, "person, agent or employee", "ORS 167.322 and 686.020 (1)(a)", [], [], "", "", "humane veterinary care on own animal", [], ""⟩,
        ⟨.exemption, "person, agent or employee", "ORS 167.322 and 686.020 (1)(a)", [], [], "", "", "gratuitous services or dehorning/vaccinating cattle", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.exemption, "licensed pharmacist", "ORS 686.020 (1)(a)", [], [], "", "", "selling remedies/instruments at regular business", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.permission, "allied health practitioner", "practice allied method on animals", ["conforms with rules", "veterinarian referral"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.exemption, "person", "ORS 686.020 (1)(a)", [], [], "", "", "lay testing poultry via whole blood", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [⟨.permission, "certified euthanasia technician", "inject approved euthanasia substances", ["holding active current certificate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 6⟩, [⟨.power, "board", "specify circumstances unlicensed persons may assist", [], [], "", "", "by rule", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 7⟩, [⟨.permission, "veterinarian licensed elsewhere", "consult with Oregon licensed veterinarian", [], [], "up to 30 days in 365", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 8⟩, [⟨.exemption, "representatives of Agriculture Department", "ORS 686.020 (1)(a)", ["discharging department-authorized duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "10", some 9⟩, [⟨.exemption, "unlicensed livestock association representative", "ORS 686.020 (1)(a)", ["takes blood samples", "Agriculture Department authorization"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "11", some 10⟩, [⟨.exemption, "permitted wildlife rehabilitator", "ORS 686.020 (1)(a)", [], [], "", "", "rehabilitating wildlife for wild restoration", [], ""⟩], true⟩,
    ⟨⟨x3, "12", some 11⟩, [⟨.exemption, "institution students, agents, employees", "ORS 686.020 (1)(a)", [], [], "", "", "under institution auspices", [], ""⟩], true⟩,
    ⟨⟨x3, "13", some 12⟩, [], true⟩,
    ⟨⟨x3, "13/a", some 13⟩, [⟨.exemption, "OSU employed veterinarians", "ORS 686.020 (1)(a)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "13/b", some 14⟩, [⟨.exemption, "veterinary course instructors", "ORS 686.020 (1)(a)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "13/c", some 15⟩, [], true⟩,
    ⟨⟨x3, "13/c/A", some 16⟩, [⟨.exemption, "veterinary science students", "ORS 686.020 (1)(a)", ["participating in approved/accredited program"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "13/c/B", some 17⟩, [⟨.exemption, "veterinary science students", "ORS 686.020 (1)(a)", ["under direct supervision of approved veterinarian"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s686_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "applicant for license", "graduate from reputable veterinary college", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "applicant for license", "satisfactorily pass ORS 686.075 examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "applicant for license", "complete one-year practice or internship", [], [], "", "at least 1 year", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s686_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "applicant", "make written application on board form", [], [], "", "", "to executive director", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "executive director of board", "permanently file applications and papers", [], ["examination papers destroyed after 5 years"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s686_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.permission, "board", "issue temporary license to applicant", ["holds valid out-of-state license"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.permission, "board", "issue temporary license to applicant", ["actively engaged in practice for year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.right, "temporary licensee", "engage in active practice; take examination", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "temporary license", "invalid beyond next qualified license examination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "extend temporary license until next exam", ["unanimous consent", "good reason"], [], "", "", "", [], ""⟩,
        ⟨.duty, "temporary licensee", "pass next examination to continue practice", [], ["as otherwise provided in section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s686_075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "board", "give written examination to license applicants", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "supplement written examination with oral exam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "board", "adopt and use national professional exam", [], [], "", "", "by rule", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.procedure, "board", "design exam testing scientific/practical fitness", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "conduct written exam without knowing applicant name", [], [], "until judging or grading completed", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s686_085 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "applicant for license", "serve one-year internship before licensure", ["association with licensed veterinarian"], ["subsections (3) and (4)"], "not less than 1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "applicant for license", "serve one-year internship before licensure", ["supervised educational/regulatory/research work"], ["subsections (3) and (4)"], "not less than 1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.duty, "applicant for license", "serve one-year internship before licensure", ["livestock sanitary control work"], ["subsections (3) and (4)"], "not less than 1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.establishment, "board", "issue internship permits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "internship permit", "valid for up to two years", [], [], "", "at most 2 years", "", [], ""⟩,
        ⟨.power, "board", "extend internship permit period for reason", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.effect, "student qualifying time", "counted toward one-year internship", ["subject to board approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 6⟩, [⟨.exemption, "ORS 686.065 or experienced applicants", "internship requirements of this section", [], [], "", "at least 1 year practice", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s686_095 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "board", "issue license to qualifying applicant", ["sufficient exam", "complies with chapter"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "president and executive director", "sign license and attest with seal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "board", "renew license or permit", ["holder requests renewal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "board", "renew license or permit", ["holder pays fee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.duty, "board", "renew license or permit", ["holder presents evidence of educational activities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 4⟩, [⟨.permission, "board", "renew license upon late fee payment", ["renewal fees unpaid"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s686_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "board", "discipline permit or license holder", ["consent of 5 members", "unprofessional conduct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.power, "board", "discipline permit or license holder", ["physical condition prevents safe practice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.power, "board", "discipline permit or license holder", ["has ORS 676.303 impairment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.power, "board", "discipline permit or license holder", ["professes to cure incurable contagious diseases"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [⟨.power, "board", "discipline permit or license holder", ["cares/treats deformity to deceive public"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/e", some 6⟩, [⟨.power, "board", "discipline permit or license holder", ["makes knowingly false animal test statements"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s686_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.definition, "unprofessional or dishonorable conduct", "fraudulent use of certificates or forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.definition, "unprofessional or dishonorable conduct", "dilatory methods or misrepresentation in meat inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.definition, "unprofessional or dishonorable conduct", "misrepresentation of services rendered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.definition, "unprofessional or dishonorable conduct", "failure to report/negligent handling of epidemics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.definition, "unprofessional or dishonorable conduct", "dispensing live virus without instruction or authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.definition, "unprofessional or dishonorable conduct", "connection with or lending name to illegal practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 6⟩, [⟨.definition, "unprofessional or dishonorable conduct", "impairment as defined in ORS 676.303", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 7⟩, [⟨.definition, "unprofessional or dishonorable conduct", "fraud or dishonesty regarding animal disease tests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9", some 8⟩, [⟨.definition, "unprofessional or dishonorable conduct", "false or misleading advertising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "10", some 9⟩, [⟨.definition, "unprofessional or dishonorable conduct", "conviction of moral turpitude crime or felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "11", some 10⟩, [⟨.definition, "unprofessional or dishonorable conduct", "conviction of cruelty to animals charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "12", some 11⟩, [⟨.definition, "unprofessional or dishonorable conduct", "revocation/suspension/refusal of veterinary license elsewhere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "13", some 12⟩, [⟨.definition, "unprofessional or dishonorable conduct", "failure to keep premises/equipment clean and sanitary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "14", some 13⟩, [⟨.definition, "unprofessional or dishonorable conduct", "gross ignorance, incompetence or inefficiency in profession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "15", some 14⟩, [⟨.definition, "unprofessional or dishonorable conduct", "permitting assistant to perform unauthorized procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s686_132 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "board", "refuse to issue or renew license/permit", ["act/omission constitutes unprofessional conduct"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_135 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.procedure, "board", "accord opportunity for hearing under ORS 183", ["proposing refusal, nonrenewal or discipline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.procedure, "board", "follow ORS chapter 183", [], [], "", "", "rules, hearings, orders, review", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "conduct investigation/proceeding information", "confidential as provided under ORS 676.175", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s686_150 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "board", "revoke, suspend or refuse license renewal", ["determines disciplinary action is necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "board", "place person on probation", ["determines disciplinary action is necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "board", "suspend execution of board order", ["determines disciplinary action is necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.power, "board", "place limitations on license or permit", ["determines disciplinary action is necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.power, "board", "issue reprimand or assess proceedings costs", ["determines disciplinary action is necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.power, "board", "require board-approved community services", ["determines disciplinary action is necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.penalty, "board", "impose civil penalty per violation", ["determines disciplinary action is necessary"], [], "", "not to exceed $1,000", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s686_155 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "board", "impose fine for administrative/clerical violation", ["violation creates no risk of harm"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "fine under this section", "may not exceed $100", [], [], "", "maximum $100", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s686_160 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "practitioner", "reapply within six months of disciplinary action", [], [], "six months", "", "", [], ""⟩,
        ⟨.procedure, "practitioner", "reapply by paying fee and complying requirements", [], [], "after six months", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.procedure, "suspended licensee", "pay regular annual renewal fee to practice", [], [], "after suspension elapsed", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s686_170 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "board", "appoint committee of veterinarians to investigate", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "committee member", "reside in accused person's territory", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "board", "pay committee expenses from board account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "board and committee", "conduct investigation under ORS 676.165", ["upon receipt of complaint"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s686_210 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.establishment, "state", "Oregon State Veterinary Medical Examining Board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint eight board members", [], [], "", "8 members; 4-year term", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "board members", "be residents of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public members", "be licensed or related to licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.permission, "statewide professional associations", "submit suggested nominees to Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "consider suggested nominees; ensure diversity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "Governor", "fill vacancies for residue of term", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Senate", "confirm board appointments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.effect, "chapter", "does not prevent executive director assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.power, "board", "adopt rules to administer chapter", [], [], "", "", "under ORS chapter 183", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s686_220 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.procedure, "board", "elect president from members at first meeting", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "members present", "elect temporary chairperson", ["president absent"], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of board", "constitutes quorum", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_230 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.right, "board member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_240 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "board", "employ investigator or other employees", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "board", "pay employees out of board funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_246 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.establishment, "State Treasury", "Oregon State Veterinary Medical Examining Board Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "deposit received moneys into account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "moneys continuously appropriated to board", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest and income", "credited to account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_255 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.power, "board", "impose fees for license/permit issuance/renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.power, "board", "impose fees for examination for licensure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.power, "board", "impose fees for temporary license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/d", some 4⟩, [⟨.power, "board", "impose fees for duplicate license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/e", some 5⟩, [⟨.power, "board", "impose fees for veterinary technician license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/f", some 6⟩, [⟨.power, "board", "impose fees for delinquent renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/g", some 7⟩, [⟨.power, "board", "impose fees for euthanasia certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/h", some 8⟩, [⟨.power, "board", "impose fees for license verification under reciprocity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 9⟩, [⟨.effect, "fees and charges", "not exceed administration costs", ["subject to DAS approval"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s686_260 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "board", "investigate alleged violation of chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.power, "board", "take evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.power, "board", "take depositions of witnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.power, "board", "compel appearance of witnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 5⟩, [⟨.power, "board", "require answers to interrogatories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/e", some 6⟩, [⟨.power, "board", "compel production of books and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/f", some 7⟩, [⟨.power, "board", "issue subpoenas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/g", some 8⟩, [⟨.power, "board", "inspect practice premises for standards compliance", ["evidence of noncompliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/h", some 9⟩, [⟨.power, "board", "inspect veterinary facility premises", ["evidence of noncompliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/i", some 10⟩, [⟨.power, "board", "order mental, physical or competency examination", ["evidence of incapacity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 11⟩, [⟨.duty, "board", "report case to district attorney/Attorney General", ["reason to believe criminal violation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s686_270 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Veterinary Medical Examining Board", "bring action to enjoin violations", [], [], "", "", "in its own name", [], ""⟩,
        ⟨.procedure, "board", "prosecute action as nonjury civil case", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "enter permanent injunction against defendant", ["court finds defendant violating or threatening"], [], "", "", "", [], ""⟩,
        ⟨.effect, "action for injunction", "proof of special injury not necessary", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator of injunction", "punished by contempt", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "injunction or contempt action", "does not prejudice criminal prosecution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_290 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.effect, "justice and circuit courts", "concurrent jurisdiction of chapter prosecutions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_360 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "veterinary technician", "perform duties under veterinarian supervision", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Veterinary Medical Examining Board", "promulgate rules regarding technician services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "3", some 2⟩, [], true⟩,
    ⟨⟨x28, "4", some 3⟩, [], true⟩,
    ⟨⟨x28, "5", some 4⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s686_370 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "Veterinary Medical Examining Board", "administer written examination to technician applicants", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Veterinary Medical Examining Board", "conduct written examination with grading anonymized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "veterinary technicians", "pass board-administered examination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Veterinary Medical Examining Board", "establish deadlines, scores and procedures by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s686_375 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "Veterinary Medical Examining Board", "issue veterinary technician license to applicant", ["application, fee paid, satisfactory evidence"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_410 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "licensed veterinarian or technician", "satisfactorily continue professional education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.permission, "Veterinary Medical Examining Board", "issue inactive license without active practice", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "inactive license holder", "practice veterinary medicine actively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.definition, "actively practicing veterinary medicine", "practicing for more than 30 days", [], [], "", ">30 days/year", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 5⟩, [⟨.power, "Veterinary Medical Examining Board", "make rules on continuing education criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 6⟩, [⟨.power, "Veterinary Medical Examining Board", "prescribe completion certificate form content by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 7⟩, [], true⟩,
    ⟨⟨x31, "4/a", some 8⟩, [⟨.duty, "Veterinary Medical Examining Board", "consider need for formal scheduled activities", [], [], "", "", "in rulemaking", [], ""⟩], true⟩,
    ⟨⟨x31, "4/b", some 9⟩, [⟨.duty, "Veterinary Medical Examining Board", "consider alternate study methods", [], [], "", "", "in rulemaking", [], ""⟩], true⟩,
    ⟨⟨x31, "4/c", some 10⟩, [⟨.duty, "Veterinary Medical Examining Board", "consider necessity for examinations or evaluations", [], [], "", "", "in rulemaking", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s686_420 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "license", "expires December 31 or board-specified date", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Veterinary Medical Examining Board", "give notice of pending expiration", [], [], "at least 60 days before", "", "", [], ""⟩,
        ⟨.procedure, "Veterinary Medical Examining Board", "mail notice and evidence forms to address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "Veterinary Medical Examining Board", "determine renewal applicant educational activity compliance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Veterinary Medical Examining Board", "excuse applicant from requirement for exceptional circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.permission, "person", "renew expired license", ["written application, equivalent education, fees paid"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s686_435 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.definition, "Domestic animal", "animal with keeper that is not livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.definition, "Keeper", "owner or agent with apparent authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.definition, "Livestock", "equines, bovines, camelids, sheep, goats, swine, fowl", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 4⟩, [⟨.permission, "veterinary facility", "provide for removal of domestic animal", ["keeper does not retake possession"], [], "", "", "", [], ""⟩,
        ⟨.duty, "veterinary facility", "send certified letter before removal", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "veterinary facility", "address letter to last known address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 5⟩, [⟨.permission, "veterinary facility", "remove domestic animal", ["four days post receipt, refusal or return"], [], "", ">=4 days", "", [], ""⟩,
        ⟨.permission, "veterinary facility", "remove domestic animal", ["four days post failure to retake"], [], "", ">=4 days", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a", some 6⟩, [⟨.permission, "veterinary facility", "place animal with rescue or shelter", [], [], "", "", "removal", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 7⟩, [⟨.permission, "veterinary facility", "adopt out domestic animal", [], [], "", "", "removal", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 8⟩, [⟨.permission, "veterinary facility", "humanely euthanize animal", ["cannot reasonably place or adopt out"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 11⟩, [⟨.duty, "veterinary facility", "keep record of removal date and method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 12⟩, [⟨.power, "Veterinary Medical Examining Board", "adopt rules governing domestic animal removal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 11, some 12]⟩

noncomputable def c_s686_440 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.exemption, "veterinarian or veterinary technician", "not civilly liable for emergency acts", ["conditions in 1/a and 1/b"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.other, "animal brought by nonowner", "condition for civil immunity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.other, "owner unknown or uncontactable before decision", "condition for civil immunity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 3⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 4⟩, [⟨.effect, "immunity", "applies to injury or death during treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 5⟩, [⟨.effect, "immunity", "applies to euthanasia of serious cases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 6⟩, [⟨.effect, "immunity", "inapplicable to gross negligence in treatment", [], ["subsection 4"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 7⟩, [⟨.exemption, "veterinarian", "completely immune civilly for euthanasia decision", ["circumstances in subsection 1"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s686_442 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.purpose, "Legislative Assembly", "find link between animal and human abuse", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_445 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.permission, "veterinarians and veterinary technicians", "report abandoned, neglected or abused animal", [], ["ORS 686.455"], "", "", "", [], ""⟩,
        ⟨.exemption, "veterinarian or technician making report", "immune from civil or criminal liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "veterinarians licensed and practicing", "report trapping device injuries to Dean", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s686_450 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.definition, "Aggravated animal abuse", "animal abuse described in ORS 167.322", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x37, "1/b/A", some 3⟩, [⟨.exemption, "good animal husbandry", "excluded from aggravated animal abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b/B", some 4⟩, [⟨.exemption, "exemptions in ORS 167.335", "excluded from aggravated animal abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 5⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 6⟩, [⟨.definition, "Law enforcement agency", "city or municipal police department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 7⟩, [⟨.definition, "Law enforcement agency", "police department established by a university", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/c", some 8⟩, [⟨.definition, "Law enforcement agency", "any county sheriff’s office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/d", some 9⟩, [⟨.definition, "Law enforcement agency", "The Oregon State Police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/e", some 10⟩, [⟨.definition, "Law enforcement agency", "authorized law enforcement division of humane society", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/f", some 11⟩, [⟨.definition, "Law enforcement agency", "law enforcement division of animal control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 12⟩, [⟨.definition, "Veterinarian", "person licensed under ORS chapter 686", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s686_455 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "veterinarian", "immediately report suspected aggravated animal abuse", ["reasonable cause to believe abuse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.procedure, "veterinarian", "report to law enforcement agency orally/writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.procedure, "veterinarian", "include animal name and description if known", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.procedure, "veterinarian", "include owner contact information if known", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 4⟩, [⟨.procedure, "veterinarian", "include nature and extent of abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/d", some 5⟩, [⟨.procedure, "veterinarian", "include evidence of previous abuse if known", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/e", some 6⟩, [⟨.procedure, "veterinarian", "include explanation given for abuse if known", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/f", some 7⟩, [⟨.procedure, "veterinarian", "include other helpful information if known", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s686_460 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "law enforcement agency", "investigate suspected aggravated animal abuse report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "law enforcement agency", "process case as criminal investigation", ["reasonable cause of abuse found"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s686_465 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.exemption, "veterinarian reporting in good faith", "not liable in civil or criminal proceeding", ["reasonable grounds under ORS 686.455"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_470 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "person licensed or certified", "report prohibited conduct under ORS 676.150", [], ["confidentiality laws prohibit disclosure"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_510 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.power, "Veterinary Medical Examining Board", "establish certified Euthanasia Task Force", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Veterinary Medical Examining Board", "assess application and certification fees", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "assessed fees", "continuously appropriated to board for task force", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s686_600 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.prohibition, "veterinary facility", "offer veterinary services without compliance", [], ["facility registers and designates veterinarian"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.duty, "veterinary facility", "register with examining board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [⟨.duty, "veterinary facility", "designate responsible licensed veterinarian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 3⟩, [], true⟩,
    ⟨⟨x43, "2/a", some 4⟩, [⟨.power, "Veterinary Medical Examining Board", "adopt registration form and manner rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 5⟩, [⟨.power, "Veterinary Medical Examining Board", "adopt renewal form and manner rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/c", some 6⟩, [⟨.power, "Veterinary Medical Examining Board", "adopt registration and renewal fee rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/d", some 7⟩, [⟨.power, "Veterinary Medical Examining Board", "adopt facility health and safety standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 8⟩, [⟨.power, "Veterinary Medical Examining Board", "inspect veterinary facility for compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 9⟩, [⟨.power, "Veterinary Medical Examining Board", "suspend or revoke facility registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "5", some 10⟩, [⟨.effect, "facility fees", "may not exceed administrative costs", [], [], "", "", "subject to DAS prior approval", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s686_990 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.penalty, "violator of ORS 686.020(1)(a)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.penalty, "violator of ORS 686.020(1)", "civil penalty up to $5,000", [], [], "", "up to $5000", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.penalty, "person failing to report abuse", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s686_010, c_s686_020, c_s686_030, c_s686_040, c_s686_045, c_s686_055, c_s686_065, c_s686_075, c_s686_085, c_s686_095, c_s686_110, c_s686_120, c_s686_130, c_s686_132, c_s686_135, c_s686_150, c_s686_155, c_s686_160, c_s686_170, c_s686_210, c_s686_220, c_s686_230, c_s686_240, c_s686_246, c_s686_255, c_s686_260, c_s686_270, c_s686_290, c_s686_360, c_s686_370, c_s686_375, c_s686_410, c_s686_420, c_s686_435, c_s686_440, c_s686_442, c_s686_445, c_s686_450, c_s686_455, c_s686_460, c_s686_465, c_s686_470, c_s686_510, c_s686_600, c_s686_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s686_010, c_s686_020, c_s686_030, c_s686_040, c_s686_045, c_s686_055, c_s686_065, c_s686_075, c_s686_085, c_s686_095, c_s686_110, c_s686_120, c_s686_130, c_s686_132, c_s686_135, c_s686_150, c_s686_155, c_s686_160, c_s686_170, c_s686_210, c_s686_220, c_s686_230, c_s686_240, c_s686_246, c_s686_255, c_s686_260, c_s686_270, c_s686_290, c_s686_360, c_s686_370, c_s686_375, c_s686_410, c_s686_420, c_s686_435, c_s686_440, c_s686_442, c_s686_445, c_s686_450, c_s686_455, c_s686_460, c_s686_465, c_s686_470, c_s686_510, c_s686_600, c_s686_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T686.N0
