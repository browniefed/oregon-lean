import UsLaw.Kernel.Norm
import States.OR.Code.T703.S0

namespace States.OR.Rules.Code.T703.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T703.«s703.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T703.«s703.030»
noncomputable abbrev x2 : Sec := States.OR.Code.T703.«s703.050»
noncomputable abbrev x3 : Sec := States.OR.Code.T703.«s703.060»
noncomputable abbrev x4 : Sec := States.OR.Code.T703.«s703.070»
noncomputable abbrev x5 : Sec := States.OR.Code.T703.«s703.080»
noncomputable abbrev x6 : Sec := States.OR.Code.T703.«s703.090»
noncomputable abbrev x7 : Sec := States.OR.Code.T703.«s703.100»
noncomputable abbrev x8 : Sec := States.OR.Code.T703.«s703.110»
noncomputable abbrev x9 : Sec := States.OR.Code.T703.«s703.120»
noncomputable abbrev x10 : Sec := States.OR.Code.T703.«s703.130»
noncomputable abbrev x11 : Sec := States.OR.Code.T703.«s703.140»
noncomputable abbrev x12 : Sec := States.OR.Code.T703.«s703.200»
noncomputable abbrev x13 : Sec := States.OR.Code.T703.«s703.210»
noncomputable abbrev x14 : Sec := States.OR.Code.T703.«s703.220»
noncomputable abbrev x15 : Sec := States.OR.Code.T703.«s703.230»
noncomputable abbrev x16 : Sec := States.OR.Code.T703.«s703.240»
noncomputable abbrev x17 : Sec := States.OR.Code.T703.«s703.300»
noncomputable abbrev x18 : Sec := States.OR.Code.T703.«s703.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T703.«s703.325»
noncomputable abbrev x20 : Sec := States.OR.Code.T703.«s703.335»
noncomputable abbrev x21 : Sec := States.OR.Code.T703.«s703.401»
noncomputable abbrev x22 : Sec := States.OR.Code.T703.«s703.405»
noncomputable abbrev x23 : Sec := States.OR.Code.T703.«s703.407»
noncomputable abbrev x24 : Sec := States.OR.Code.T703.«s703.411»
noncomputable abbrev x25 : Sec := States.OR.Code.T703.«s703.415»
noncomputable abbrev x26 : Sec := States.OR.Code.T703.«s703.425»
noncomputable abbrev x27 : Sec := States.OR.Code.T703.«s703.430»
noncomputable abbrev x28 : Sec := States.OR.Code.T703.«s703.435»
noncomputable abbrev x29 : Sec := States.OR.Code.T703.«s703.440»
noncomputable abbrev x30 : Sec := States.OR.Code.T703.«s703.445»
noncomputable abbrev x31 : Sec := States.OR.Code.T703.«s703.447»
noncomputable abbrev x32 : Sec := States.OR.Code.T703.«s703.450»
noncomputable abbrev x33 : Sec := States.OR.Code.T703.«s703.460»
noncomputable abbrev x34 : Sec := States.OR.Code.T703.«s703.465»
noncomputable abbrev x35 : Sec := States.OR.Code.T703.«s703.470»
noncomputable abbrev x36 : Sec := States.OR.Code.T703.«s703.473»
noncomputable abbrev x37 : Sec := States.OR.Code.T703.«s703.480»
noncomputable abbrev x38 : Sec := States.OR.Code.T703.«s703.490»
noncomputable abbrev x39 : Sec := States.OR.Code.T703.«s703.990»
noncomputable abbrev x40 : Sec := States.OR.Code.T703.«s703.993»
noncomputable abbrev x41 : Sec := States.OR.Code.T703.«s703.995»

noncomputable def c_s703_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Board", "Board on Public Safety Standards and Training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Department", "Department of Public Safety Standards and Training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Director", "director of the department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Internship", "prescribed study of polygraphs under supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Person", "individual, firm, association, partnership or corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Polygraph examiner", "person detecting deception through multi-channel instrumentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Trainee", "person licensed to engage in internship", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s703_030 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "ORS 703.010 to 703.310", "regulate persons detecting deception via instrumentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.procedure, "ORS 703.010 to 703.310", "liberally construed to regulate covered persons", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "covered person", "claim exemption based on terminology used", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s703_050 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "person", "act or advertise as examiner without license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_060 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "trainee license", "permits holder to engage in internship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "general license", "permits holder to administer specific examinations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s703_070 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "license applicant", "submit application in writing under oath", [], [], "", "", "Department of Public Safety Standards", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.prohibition, "department", "refund submitted fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "prescribe form and required information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s703_080 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "applicant for trainee license", "satisfy ORS 703.090 (1)(a) to (d)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "applicant for trainee license", "graduate from approved polygraph examiners course", [], ["paragraph (b) satisfied"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "applicant for trainee license", "provide documentation of equivalent military experience", [], ["paragraph (a) satisfied"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.duty, "applicant for general license", "satisfy ORS 703.090 (1)(a) to (g)", [], [], "", "", "", [], ""⟩,
        ⟨.right, "trainee", "receive general license upon satisfying requirements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "require proof satisfying additional requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s703_090 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "applicant for polygraph examiner license", "be at least 18 years old", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "applicant for polygraph examiner license", "be US citizen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.duty, "applicant for polygraph examiner license", "not show behavior indicating unlikely public-interest service", [], [], "preceding 10 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.duty, "applicant for polygraph examiner license", "provide criminal conviction circumstances information", ["previously convicted"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 670.280", "applies to department considering conviction information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/e/A", some 6⟩, [⟨.duty, "applicant for polygraph examiner license", "have AACRAO accredited baccalaureate degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/e/B", some 7⟩, [⟨.duty, "applicant for polygraph examiner license", "have high school diploma or equivalent; active experience", [], [], "", "5 years experience", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/f", some 8⟩, [⟨.duty, "applicant for polygraph examiner license", "complete approved course and 200 examinations; or government examiner", [], [], "", "200 examinations or 5 years", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/g", some 9⟩, [⟨.duty, "applicant for polygraph examiner license", "pass department competency examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 10⟩, [⟨.effect, "military training or experience", "satisfies subsection (1)(e) or (f)", ["department determines substantially equivalent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 11⟩, [⟨.duty, "department", "require applicant fingerprinting for background check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 12⟩, [⟨.duty, "department", "prepare statement of facts supporting refusal", ["refusing under subsection (1)(c)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "give copy of statement to applicant", ["refusing under subsection (1)(c)"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "department", "ORS 181A.195 (10) does not apply", ["refusing license under subsection (4)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 13⟩, [⟨.exemption, "department and employee", "immune from civil liability for license refusal", ["refusing under subsection (4)"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "department, employee, employer, agent", "immune from liability for employment-related decisions", ["good faith compliance with section"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "department or employee", "not liable for defamation or privacy invasion", ["lawful dissemination under ORS 181A.195"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s703_100 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "polygraph examiner’s license", "issued for one year", [], [], "", "1 year", "", [], ""⟩,
        ⟨.power, "department", "renew polygraph examiner license on prescribed conditions", [], ["suspended or revoked"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.right, "person with expired polygraph license", "obtain renewal license without examination", [], [], "within two years of expiration", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.right, "person whose license expired during service", "obtain renewal license without examination", [], [], "within two years after service", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s703_110 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.appropriation, "department", "charge $50 original license fee", [], [], "", "$50", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.appropriation, "department", "charge $50 annual renewal fee", [], [], "", "$50", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.appropriation, "department", "charge $50 competency examination fee", [], [], "", "$50", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.appropriation, "department", "charge $35 trainee license issuance fee", [], [], "", "$35", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.appropriation, "department", "charge $35 trainee extension or renewal fee", [], [], "", "$35", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.power, "department", "establish duplicate license fee by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "duplicate license fee", "equals actual cost of issuance to nearest dollar", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s703_120 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "department", "license nonresident polygraph examiner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "nonresident applicant", "include irrevocable consent designating director process agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.procedure, "party in court action", "serve nonresident examiner by mailing two copies", [], [], "", "", "Oregon court of competent jurisdiction", [], ""⟩,
        ⟨.duty, "director", "retain one process copy; mail other copy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s703_130 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "department", "grant reciprocity license without examination", [], [], "", "$50 fee", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "applicant for reciprocity license", "be at least 18 years old", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "applicant for reciprocity license", "be US citizen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "applicant for reciprocity license", "be licensed under substantially equivalent requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "applicant for reciprocity license", "be licensed by reciprocal state or territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.duty, "applicant for reciprocity license", "comply with ORS 703.120", ["nonresident"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s703_140 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "polygraph examiner", "display license prominently at business or employment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trainee", "display license prominently at internship place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "polygraph examiner", "notify department in writing of address change", [], [], "within 30 days of change", "", "", [], ""⟩,
        ⟨.duty, "department", "suspend license immediately upon discovering noncompliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s703_200 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "department", "issue polygraph examiner and trainee licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "department", "prescribe manner and contents of examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "department", "prescribe internship requirements for trainee licensees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s703_210 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "department", "refuse, revoke, or suspend examiner or trainee license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "polygraph examiner", "inform examinee of nature, advise of results", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "polygraph examiner", "inform examinee participation is voluntary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.prohibition, "license applicant", "make material misstatement in license application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.prohibition, "examiner or trainee", "willfully violate ORS 703.010 to 703.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.prohibition, "examiner or trainee", "make willful misrepresentation or false advertising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.prohibition, "examiner or trainee", "demonstrate inability or incompetency in duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 6⟩, [⟨.prohibition, "examiner or trainee", "permit another to use license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 7⟩, [⟨.prohibition, "examiner or trainee", "willfully aid or abet statutory violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 8⟩, [⟨.duty, "examiner or trainee", "provide requested complaint information within reasonable time", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s703_220 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "examiner or trainee", "surrender license to department immediately", ["receipt of suspension or revocation notice"], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "restore suspended or revoked license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_230 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "department", "conduct proceedings under ORS chapter 183", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judicial review of department action", "provided under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "board, or department with approval", "adopt administrative rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s703_240 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.appropriation, "department", "deposit all fees and revenues in account", [], [], "", "", "Police Standards and Training Account", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_300 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "unlicensed polygraph operator", "bring or maintain action for compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "polygraph examiner", "use instrument recording required physiological patterns", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "polygraph examiner", "record patterns of other physiological changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.prohibition, "person", "use noncomplying instrument or mechanical device", [], ["ORS 703.335"], "", "", "", [], ""⟩,
        ⟨.power, "department", "initiate proceedings to enjoin noncomplying instrument use", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s703_325 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.definition, "ORS 703.010 to 703.310", "Polygraph Examiners Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_335 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.permission, "police officer", "use noncomplying device to test individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "police officer", "use device in official crime investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "police officer", "be certified to use device by agency", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s703_401 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "client", "person engaging investigator for lawful activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "investigator", "licensed investigator obtaining or furnishing specified information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x21, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x21, "2/e", some 6⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s703_405 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.prohibition, "unlicensed person", "act as or represent being investigator", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_407 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.exemption, "expert witness in court", "ORS 703.405 licensing requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.exemption, "person preparing expert court testimony", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s703_411 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.exemption, "exclusive single employer employee", "ORS 703.401 to 703.490, 703.993 and 703.995", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.exemption, "government officer or employee performing duties", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.exemption, "private security professional", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.exemption, "full-time peace officer investigating for single client", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [⟨.exemption, "secured valuables transportation provider", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 5⟩, [⟨.exemption, "property protection animal provider or trainer", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 6⟩, [⟨.exemption, "financial rating information provider", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "8", some 7⟩, [⟨.exemption, "licensed attorney performing attorney duties", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "9", some 8⟩, [⟨.exemption, "legal assistant or paralegal employed by attorney", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "10", some 9⟩, [⟨.exemption, "licensed insurers, insurance adjusters, and producers", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "11", some 10⟩, [⟨.exemption, "secured creditor or lessor repossessing property", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "12", some 11⟩, [⟨.exemption, "cattle association livestock brand inspector", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "13", some 12⟩, [⟨.exemption, "interstate common carrier by rail", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "14", some 13⟩, [⟨.exemption, "news media and employees gathering news", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "15", some 14⟩, [⟨.exemption, "legal process service company attempting service", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "16", some 15⟩, [⟨.exemption, "landlord or agent in rental transactions", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "17", some 16⟩, [⟨.exemption, "engineer or engineer's employee performing duties", "= |", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "engineer", "meaning given in ORS 672.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "18", some 17⟩, [⟨.exemption, "accountant or accountant's employee performing duties", "ORS 703.401 to 703.490, 703.993 and 703.995", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "accountant", "individual holding active license under ORS 673.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s703_415 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "private investigator license applicant", "be at least 18 years old", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "private investigator license applicant", "be eligible to work in US", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.prohibition, "private investigator license applicant", "commit act constituting denial grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.duty, "private investigator license applicant", "obtain passing score on competency test", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.duty, "private investigator license applicant", "submit to fingerprinting and background checks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.duty, "private investigator license applicant", "maintain bond, credit, security, or insurance", [], [], "", "at least $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 6⟩, [⟨.duty, "private investigator license applicant", "satisfy experience, education, or combination requirement", [], [], "", "at least 1,500 hours", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s703_425 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "applicant for investigator license", "apply in writing on department form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x26, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x26, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x26, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x26, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x26, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x26, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x26, "1/L", some 12⟩, [], true⟩,
    ⟨⟨x26, "2", some 13⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 14⟩, [⟨.duty, "applicant for investigator license", "pay application fee prescribed by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 15⟩, [⟨.duty, "applicant for investigator license", "submit recent photographs prescribed by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 16⟩, [⟨.duty, "applicant for investigator license", "submit complete sets of fingerprints", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/d", some 17⟩, [⟨.duty, "applicant for investigator license", "provide three non-relative professional references", [], [], "", "3 references", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/e", some 18⟩, [⟨.duty, "applicant for investigator license", "submit proof of financial security or insurance", [], [], "", "at least $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/f", some 19⟩, [⟨.duty, "applicant for investigator license", "submit proof of passing competency test score", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 20⟩, [⟨.duty, "applicant for investigator license", "disclose denial grounds; notify criminal charges", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "conduct special review of disclosing applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 21⟩, [⟨.duty, "department", "forward fingerprints to state police for checks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 22⟩, [⟨.effect, "coverage under firm's insurance", "meets security requirement", ["coverage at least $5,000 per investigator"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s703_430 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "department", "issue private investigator's license", ["applicant satisfies ORS 703.415, 703.425 and rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.duty, "department", "issue provisional investigator's license", ["applicant satisfies 703.415(1)-(6), 703.425 and rules"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "provisional investigator licensee", "employ or supervise other investigators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 4⟩, [⟨.power, "department", "issue temporary investigator's license", ["licensed in another jurisdiction"], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "adopt rules for temporary investigator licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 5⟩, [⟨.power, "department", "issue interim investigator's license", ["applicant meets paragraphs (A) to (D)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b/A", some 6⟩, [⟨.duty, "interim license applicant", "have pending investigator license application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b/B", some 7⟩, [⟨.duty, "interim license applicant", "work only for specified requesting employer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b/C", some 8⟩, [⟨.prohibition, "interim license applicant", "have criminal conviction, plea, or bond forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b/D", some 9⟩, [⟨.duty, "interim license applicant", "meet board rules for interim license", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "adopt rules for interim investigator licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 10⟩, [⟨.effect, "investigator license", "expires two years after issuance or renewal", [], [], "", "2 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s703_435 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "Department", "issue identification card", ["issuing license under ORS 703.430"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "investigator", "carry identification card at all times", [], [], "", "", "engaged in investigating", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.permission, "investigator", "apply to department for replacement", ["license or card lost or destroyed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "investigator", "state circumstances of loss or destruction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "investigator", "provide recent photographs and replacement fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s703_440 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "Department", "enter reciprocal investigator licensing agreement", ["other state requirements substantially similar"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_445 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "investigator", "apply for renewal and pay fee", [], [], "on or before renewal date", "", "", [], ""⟩,
        ⟨.permission, "person", "pay renewal fee plus late penalty", [], [], "within 30 days after renewal date", "penalty up to 2x fee", "", [], ""⟩,
        ⟨.penalty, "person", "forfeit right to work as investigator", ["unpaid 30 days after renewal date"], [], "", "", "", [], ""⟩,
        ⟨.permission, "person", "reinstate only upon initial application procedures", ["forfeited under this subsection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "Department", "request State Police criminal records checks", [], [], "prior to renewing license", "", "", [], ""⟩,
        ⟨.effect, "grounds for initial license denial", "are grounds for refusing renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.permission, "investigator", "request inactive status", [], [], "any time during licensing period", "", "", [], ""⟩,
        ⟨.duty, "Department", "place investigator on inactive status", ["inactive license fee paid"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "investigator on inactive status", "work as investigator", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s703_447 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1/a", some 1⟩, [⟨.duty, "licensed private investigator", "complete 32 hours continuing education", [], [], "every two years", "at least 32 hours", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.duty, "provisional investigator", "complete 40 hours continuing education", [], [], "every two years", "at least 40 hours", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.permission, "investigator", "carry over continuing education hours", [], [], "to next licensing period", "up to 15 hours", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [⟨.duty, "investigator", "provide proof of completed continuing education", ["applying for license renewal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 5⟩, [⟨.definition, "continuing education", "beneficial educational endeavor for investigator's work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/a", some 6⟩, [⟨.permission, "investigator", "obtain continuing education through conferences courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/b", some 7⟩, [⟨.permission, "investigator", "obtain continuing education through independent studies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/c", some 8⟩, [⟨.permission, "investigator", "obtain continuing education by publishing articles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/d", some 9⟩, [⟨.permission, "investigator", "obtain continuing education as provided by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s703_450 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], true⟩,
    ⟨⟨x32, "1", some 0⟩, [⟨.prohibition, "licensed investigator", "knowingly make false report to client", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.prohibition, "licensed investigator", "commit fraud or deceit toward client", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.prohibition, "licensed investigator", "knowingly violate court order or injunction", [], [], "", "", "in course of business", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [⟨.prohibition, "licensed investigator", "commit act reflecting adversely on fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 4⟩, [⟨.prohibition, "licensed investigator", "act unprofessionally while acting as investigator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 5⟩, [⟨.prohibition, "licensed investigator", "use unlicensed persons for investigative activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7", some 6⟩, [⟨.duty, "licensed investigator", "be responsible for conduct of supervisees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8", some 7⟩, [⟨.duty, "licensed investigator", "inform client of right to contract", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "written contract", "clearly state task and payment rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "9", some 8⟩, [], true⟩,
    ⟨⟨x32, "9/a", some 9⟩, [⟨.duty, "licensed investigator", "furnish timely and adequate oral report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "9/b", some 10⟩, [⟨.duty, "licensed investigator", "furnish written report", [], [], "within seven days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "10", some 11⟩, [⟨.duty, "licensed investigator", "keep separate case files for clients", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "case files", "include agreements dates correspondence reports accountings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "11", some 12⟩, [⟨.duty, "licensed investigator", "maintain term of employment records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "12", some 13⟩, [⟨.duty, "licensed investigator", "maintain records and files for seven years", [], [], "", "at least 7 years", "", [], ""⟩], true⟩,
    ⟨⟨x32, "13", some 14⟩, [⟨.duty, "licensed investigator", "maintain required security or insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "14", some 15⟩, [⟨.duty, "licensed investigator", "conspicuously post license at principal business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "15", some 16⟩, [⟨.duty, "licensed investigator", "include name and license number in ads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "16", some 17⟩, [⟨.prohibition, "licensed investigator", "attempt to give impression of agency", [], ["performing services for governmental agency"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "17", some 18⟩, [⟨.duty, "licensed investigator", "maintain confidentiality of each client", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "18", some 19⟩, [⟨.prohibition, "licensed investigator", "submit false information to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "19", some 20⟩, [⟨.prohibition, "licensed investigator", "impede compliance investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "20", some 21⟩, [⟨.duty, "licensed investigator", "return license and card to department", [], [], "within 15 days after expiration", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s703_460 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "licensed investigator", "provide legal name and home contact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "licensed investigator", "provide business name address and phone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 3⟩, [⟨.duty, "nonresident licensed investigator", "designate agent for service of process", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "nonresident licensed investigator", "submit new form when changing agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/a", some 4⟩, [⟨.effect, "eligible service agent", "resident individual maintaining state business office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 5⟩, [⟨.effect, "eligible service agent", "corporation maintaining state business office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 6⟩, [⟨.duty, "investigator", "notify department of changed information", [], [], "within 10 business days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s703_465 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "Department", "refuse suspend revoke or reprimand investigator", ["for violation of statutes or rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "Department", "consider fitness facts in disciplinary decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.power, "Department", "allow investigator to complete rehabilitation course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.prohibition, "applicant or licensee", "reapply for license", [], [], "until three years after order", "", "", [], ""⟩,
        ⟨.duty, "reapplicant", "prove grounds no longer exist", [], [], "", "", "preponderance of evidence", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s703_470 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.right, "investigator", "opportunity for hearing under ORS 183", ["department proposes discipline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.effect, "judicial review of orders", "governed by ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s703_473 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.effect, "investigator personal identifying information", "confidential and exempt from public disclosure", [], ["written consent to disclose given"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.effect, "investigator client files", "confidential and exempt from public disclosure", [], ["except as provided by rule"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.effect, "investigation information and complaints", "confidential and exempt from disclosure", [], [], "until dismissal or proposed order", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s703_480 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.duty, "Board", "establish investigator fitness standards", [], [], "", "", "with Private Security Policy Committee", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.power, "Board", "prescribe licensing fees and late penalties", [], [], "", "", "with Private Security Policy Committee", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.duty, "Board", "adopt test of investigator competency", [], [], "", "", "with Private Security Policy Committee", [], ""⟩], true⟩,
    ⟨⟨x37, "1/d", some 4⟩, [⟨.power, "Board", "establish rules of professional conduct", [], [], "", "", "with Private Security Policy Committee", [], ""⟩], true⟩,
    ⟨⟨x37, "1/e", some 5⟩, [⟨.power, "Board", "specify crimes requiring license denial revocation", [], [], "", "", "with Private Security Policy Committee", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 6⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 7⟩, [⟨.duty, "Department", "investigate alleged violations of investigator laws", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "investigation information", "confidential if allegation determined false", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 8⟩, [⟨.duty, "Department", "collect fees prescribed by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/c", some 9⟩, [⟨.duty, "Department", "establish website listing investigators and details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/d", some 10⟩, [⟨.duty, "Department", "provide professional development information to investigators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 11⟩, [⟨.power, "Board", "adopt rules for duties and powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 12⟩, [⟨.power, "Department", "adopt rules for duties and powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 13⟩, [⟨.power, "Board and Department", "adopt rules jointly with mutual approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s703_490 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.duty, "Department", "pay moneys received into General Fund", [], [], "", "", "credited to Police Standards Account", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_990 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "ORS 703.010 to 703.310", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s703_993 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.penalty, "person knowingly falsifying application data", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.penalty, "person knowingly practicing without license", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.penalty, "investigator failing to carry card", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s703_995 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.penalty, "violator of investigator statutes", "civil penalty up to $500", [], [], "", "max $500 per offense", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.penalty, "violator of investigator statutes", "costs of disciplinary proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 3⟩, [⟨.penalty, "violator of ORS 703.405", "civil penalty up to $5,000", [], [], "", "max $5,000; $10,000 yearly", "", [], ""⟩,
        ⟨.duty, "Department", "consider factors in determining penalty amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 4⟩, [⟨.procedure, "Department", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 5⟩, [⟨.effect, "judicial review of penalties", "governed by ORS 183.480", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "reduce amount of civil penalty", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s703_010, c_s703_030, c_s703_050, c_s703_060, c_s703_070, c_s703_080, c_s703_090, c_s703_100, c_s703_110, c_s703_120, c_s703_130, c_s703_140, c_s703_200, c_s703_210, c_s703_220, c_s703_230, c_s703_240, c_s703_300, c_s703_310, c_s703_325, c_s703_335, c_s703_401, c_s703_405, c_s703_407, c_s703_411, c_s703_415, c_s703_425, c_s703_430, c_s703_435, c_s703_440, c_s703_445, c_s703_447, c_s703_450, c_s703_460, c_s703_465, c_s703_470, c_s703_473, c_s703_480, c_s703_490, c_s703_990, c_s703_993, c_s703_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s703_010, c_s703_030, c_s703_050, c_s703_060, c_s703_070, c_s703_080, c_s703_090, c_s703_100, c_s703_110, c_s703_120, c_s703_130, c_s703_140, c_s703_200, c_s703_210, c_s703_220, c_s703_230, c_s703_240, c_s703_300, c_s703_310, c_s703_325, c_s703_335, c_s703_401, c_s703_405, c_s703_407, c_s703_411, c_s703_415, c_s703_425, c_s703_430, c_s703_435, c_s703_440, c_s703_445, c_s703_447, c_s703_450, c_s703_460, c_s703_465, c_s703_470, c_s703_473, c_s703_480, c_s703_490, c_s703_990, c_s703_993, c_s703_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T703.N0
