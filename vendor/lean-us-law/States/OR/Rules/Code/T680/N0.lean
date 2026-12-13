import UsLaw.Kernel.Norm
import States.OR.Code.T680.S0

namespace States.OR.Rules.Code.T680.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T680.«s680.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T680.«s680.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T680.«s680.026»
noncomputable abbrev x3 : Sec := States.OR.Code.T680.«s680.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T680.«s680.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T680.«s680.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T680.«s680.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T680.«s680.072»
noncomputable abbrev x8 : Sec := States.OR.Code.T680.«s680.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T680.«s680.082»
noncomputable abbrev x10 : Sec := States.OR.Code.T680.«s680.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T680.«s680.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T680.«s680.150»
noncomputable abbrev x13 : Sec := States.OR.Code.T680.«s680.165»
noncomputable abbrev x14 : Sec := States.OR.Code.T680.«s680.172»
noncomputable abbrev x15 : Sec := States.OR.Code.T680.«s680.200»
noncomputable abbrev x16 : Sec := States.OR.Code.T680.«s680.205»
noncomputable abbrev x17 : Sec := States.OR.Code.T680.«s680.210»
noncomputable abbrev x18 : Sec := States.OR.Code.T680.«s680.213»
noncomputable abbrev x19 : Sec := States.OR.Code.T680.«s680.500»
noncomputable abbrev x20 : Sec := States.OR.Code.T680.«s680.505»
noncomputable abbrev x21 : Sec := States.OR.Code.T680.«s680.510»
noncomputable abbrev x22 : Sec := States.OR.Code.T680.«s680.515»
noncomputable abbrev x23 : Sec := States.OR.Code.T680.«s680.520»
noncomputable abbrev x24 : Sec := States.OR.Code.T680.«s680.527»
noncomputable abbrev x25 : Sec := States.OR.Code.T680.«s680.535»
noncomputable abbrev x26 : Sec := States.OR.Code.T680.«s680.545»
noncomputable abbrev x27 : Sec := States.OR.Code.T680.«s680.547»
noncomputable abbrev x28 : Sec := States.OR.Code.T680.«s680.550»
noncomputable abbrev x29 : Sec := States.OR.Code.T680.«s680.556»
noncomputable abbrev x30 : Sec := States.OR.Code.T680.«s680.560»
noncomputable abbrev x31 : Sec := States.OR.Code.T680.«s680.565»
noncomputable abbrev x32 : Sec := States.OR.Code.T680.«s680.990»

noncomputable def c_s680_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "ORS 679.010 definitions", "apply to ORS 680.010 to 680.205", [], ["context requires otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "person not authorized by law", "practice hygiene or purport without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.exemption, "licensed out-of-state hygienists", "licensing requirement", ["making approved clinical presentation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.exemption, "bona fide Oregon hygiene students", "licensing requirement", ["engaged in accredited clinical studies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.exemption, "bona fide out-of-state students", "licensing requirement", ["authorized Oregon rotation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c/A", some 5⟩, [], true⟩,
    ⟨⟨x1, "2/c/B", some 6⟩, [], true⟩,
    ⟨⟨x1, "2/d", some 7⟩, [⟨.exemption, "students or graduates in studies", "licensing requirement", ["studies offered by accredited program"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 8⟩, [⟨.exemption, "examination candidates accepted by board", "licensing requirement", ["conducted in approved clinic"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/f", some 9⟩, [⟨.exemption, "federal employee dental hygienists", "licensing requirement", ["discharging official duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/g", some 10⟩, [⟨.exemption, "hygiene instructors in accredited programs", "licensing requirement", ["exclusively engaged in teaching"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/h", some 11⟩, [⟨.exemption, "public health dental hygienists", "licensing requirement", [], ["direct delivery of clinical services"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/i", some 12⟩, [⟨.exemption, "trained counselors and health assistants", "licensing requirement", ["applying fluoride varnishes in programs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/j", some 13⟩, [⟨.exemption, "persons providing dental screenings", "licensing requirement", ["acting under ORS 336.213 rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/k", some 14⟩, [⟨.exemption, "out-of-state licensed dental hygienists", "licensing requirement", ["practicing under ORS 676.347"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s680_026 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "trained counselors and health assistants", "apply fluoride varnishes to children's teeth", ["children in specified programs"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "applicant for hygiene license", "take examination", ["at least 18", "accredited graduate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.right, "foreign trained hygiene program graduates", "apply for licensure examination", ["applicant meets board rules"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s680_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "person desiring hygiene practice", "file application with board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.duty, "applicant", "pay application and examination fee", [], [], "at time of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.duty, "applicant", "furnish evidence of police conviction details", [], [], "at time of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [⟨.duty, "applicant", "present diploma from accredited program", [], [], "at time of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.duty, "out-of-state practicing applicant", "furnish affidavit of legal hygiene practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 6⟩, [⟨.power, "Oregon Board of Dentistry", "refuse license for law conviction", ["ORS 670.280 findings made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 7⟩, [⟨.power, "Oregon Board of Dentistry", "refuse license for prior discipline", ["conduct demonstrably relates to practice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 8⟩, [⟨.power, "Oregon Board of Dentistry", "refuse license for falsification or cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 9⟩, [⟨.effect, "fees paid", "not refundable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s680_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Oregon Board of Dentistry", "administer written, laboratory, clinical examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Oregon Board of Dentistry", "include English questions on dental hygiene", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 3⟩, [⟨.power, "Oregon Board of Dentistry", "accept national standardized written exam results", ["passed exam within five years"], [], "five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x5, "3/b/A", some 5⟩, [⟨.duty, "Oregon Board of Dentistry", "accept regional, national, state clinical results", ["passed exam within five years"], [], "five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b/B", some 6⟩, [⟨.power, "Oregon Board of Dentistry", "accept board-recognized agency clinical results", ["passed exam within five years"], [], "five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 7⟩, [⟨.duty, "Oregon Board of Dentistry", "accept regional, national, state exam results", ["3,500 active practice hours", "prerequisites"], [], "preceding five years", "3,500 hours", "", [], ""⟩,
        ⟨.power, "Oregon Board of Dentistry", "accept board-recognized agency exam results", ["3,500 active practice hours", "prerequisites"], [], "preceding five years", "3,500 hours", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s680_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Oregon Board of Dentistry", "adopt rules requiring education and examination", ["applicant failed examination three times"], [], "", "3 times", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_072 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "Oregon Board of Dentistry", "issue or renew dental hygiene license", ["qualifications met and fees paid"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Oregon Board of Dentistry", "impose specified application fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x8, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x8, "2", some 6⟩, [⟨.effect, "fees and charges", "may not exceed administrative costs", ["subject to department approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 8⟩, [⟨.power, "Oregon Board of Dentistry", "waive license fee for retired licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 9⟩, [⟨.procedure, "retired or inactive licensee", "apply to reinstate or convert license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "retired or inactive licensee", "submit clinical competence evidence", ["retired or inactive over one year"], [], "over one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 10⟩, [⟨.duty, "dental hygienist", "advise board of address change", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 11⟩, [⟨.duty, "dental hygienist", "renew license every two years", [], [], "every two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 12⟩, [⟨.duty, "even-year licensed hygienist", "renew license by September 30", [], [], "by September 30 even years", "", "", [], ""⟩,
        ⟨.duty, "odd-year licensed hygienist", "renew license by September 30", [], [], "by September 30 odd years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 13⟩, [⟨.power, "Oregon Board of Dentistry", "charge fee for delinquent renewal", ["more than 10 days delinquent"], [], "10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 14⟩, [⟨.effect, "fees paid", "not refundable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s680_082 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Oregon Board of Dentistry", "issue dental hygiene instructor's license", ["statutory requirements met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.power, "Oregon Board of Dentistry", "establish instructor license rules and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 5⟩, [⟨.power, "Oregon Board of Dentistry", "refuse instructor license for conviction, cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x9, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x9, "3/c", some 8⟩, [], true⟩,
    ⟨⟨x9, "4", some 9⟩, [⟨.duty, "instructor licensee", "restrict practice to university employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 10⟩, [⟨.effect, "instructor licensee", "subject to professional ethics and discipline", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s680_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "Oregon Board of Dentistry", "discipline hygienist or reinstate license", [], [], "", "", "as provided in ORS 679.140", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "ORS 679.160 and 679.250", "apply to hygiene license disciplinary proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s680_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.appropriation, "Oregon Board of Dentistry", "use examination and licensing fees", [], [], "", "", "same purposes as dentist fees", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_150 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.permission, "dentist", "employ dental hygienist in office", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "dental hygienist", "practice under dentist's general supervision", [], [], "", "", "in dentist's office", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.permission, "public institution or facility", "employ dental hygienist", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "dental hygienist", "practice under dentist's general supervision", [], [], "", "", "public institution or facility", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.permission, "dental hygienist", "practice under general supervision", [], [], "", "", "where limited access patients located", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.power, "Oregon Board of Dentistry", "adopt rules specifying locations and supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.exemption, "dental hygienist", "dentist supervision requirement", ["applying sealants or fluoride under 680.205"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s680_165 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Oregon Board of Dentistry", "appoint consultant or committees to report", [], [], "", "", "licensed dental hygienists", [], ""⟩,
        ⟨.permission, "person or organization", "provide information and data for study", [], ["laws governing privileged communications"], "", "", "", [], ""⟩,
        ⟨.exemption, "person or organization", "free from liability for providing information", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "consultant or committee member", "free from liability for publishing findings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "testimony and proceedings", "confidential", [], ["subpoena of actual records"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.exemption, "consultant or committee member", "free from monetary liability for acts", ["without malice", "reasonable effort", "reasonable belief"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s680_172 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.permission, "dental hygienists and assistants", "perform oral health screenings", [], [], "", "", "under adopted protocols", [], ""⟩,
        ⟨.duty, "dental hygienists and assistants", "provide screening results to individuals or parents", ["minors needing referral"], [], "", "", "", [], ""⟩,
        ⟨.effect, "screening results", "not a diagnosis", [], [], "", "", "ORS 679 or 680.010-680.205", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_200 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "Oregon Board of Dentistry", "grant expanded practice permit", ["applicant meets statutory criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "Oregon Board of Dentistry", "grant expanded practice permit", ["applicant meets statutory criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "Oregon Board of Dentistry", "grant expanded practice permit", ["applicant meets statutory criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x15, "1/d/A/i", some 6⟩, [⟨.duty, "Oregon Board of Dentistry", "grant expanded practice permit", ["applicant meets statutory criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d/A/ii", some 7⟩, [⟨.duty, "Oregon Board of Dentistry", "grant expanded practice permit", ["applicant meets statutory criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d/B", some 8⟩, [⟨.duty, "Oregon Board of Dentistry", "grant expanded practice permit", ["applicant meets statutory criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 9⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 10⟩, [⟨.effect, "expanded practice permit", "expires two years after issuance", [], ["renewed on or before expiration"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 11⟩, [⟨.effect, "expanded practice permit", "expires two years after issuance", [], ["renewed on or before expiration"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 12⟩, [⟨.effect, "expanded practice permit", "expires two years after issuance", [], ["renewed on or before expiration"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 13⟩, [⟨.effect, "expanded practice permit", "expires two years after issuance", [], ["renewed on or before expiration"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 14⟩, [⟨.power, "Oregon Board of Dentistry", "refuse, suspend or revoke permit", ["specified conviction, discipline, or falsification"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s680_205 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x16, "1/a/A", some 2⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/B", some 3⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/C", some 4⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/D", some 5⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/E", some 6⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/F", some 7⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/G", some 8⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/H", some 9⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/I", some 10⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "qualifying facility patients unable to receive care", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 11⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "adults who are homebound", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 12⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "specified students, trainees, and WIC beneficiaries", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 13⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "patients in specified healthcare settings", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 14⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "patients below federal poverty level", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 15⟩, [⟨.permission, "expanded practice dental hygienist", "render services without dentist supervision", [], [], "", "", "board-determined underserved populations", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 16⟩, [⟨.duty, "expanded practice dental hygienist", "refer each patient to dentist", [], ["different criteria in agreement"], "at least once each calendar year", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 17⟩, [⟨.permission, "expanded practice dental hygienist", "render agreed-upon expanded services", ["entered into approved agreement with dentist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 18⟩, [⟨.duty, "expanded practice agreement", "set scope for local anesthesia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 19⟩, [⟨.duty, "expanded practice agreement", "set scope for temporary restorations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 20⟩, [⟨.duty, "expanded practice agreement", "set scope for prescribing specified drugs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/d", some 21⟩, [⟨.duty, "expanded practice agreement", "set scope for interim therapeutic restorations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/e", some 22⟩, [⟨.duty, "expanded practice agreement", "set referral parameters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 23⟩, [⟨.prohibition, "expanded practice dental hygienist", "administer nitrous oxide", [], ["under indirect supervision of licensed dentist"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 24⟩, [⟨.permission, "expanded practice dental hygienist", "assess and apply sealants; prescribe fluoride", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 25⟩, [⟨.duty, "expanded practice dental hygienist", "procure other required board permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 26⟩, [], true⟩,
    ⟨⟨x16, "7/a", some 27⟩, [⟨.definition, "interim therapeutic restoration", "direct provisional restoration stabilizing tooth temporarily", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b", some 28⟩, [⟨.definition, "interim therapeutic restoration", "direct provisional restoration stabilizing tooth temporarily", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s680_210 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Oregon Board of Dentistry", "compile data on hygienists", [], [], "every odd-numbered year", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.power, "Department of Consumer and Business", "adopt rules requiring insurer reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.duty, "Department of Consumer and Business", "provide collected insurance information to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.duty, "Oregon Board of Dentistry", "report to interim legislative committee", [], [], "on or before October 1 even-numbered years", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s680_213 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "Oregon Board of Dentistry", "approve interim therapeutic restoration courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "expanded practice dental hygienist", "complete approved training course", [], [], "before performing interim therapeutic restorations", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.exemption, "qualifying pilot project hygienist", "exempt from completing training course", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s680_500 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.definition, "denture", "removable upper or lower prosthetic appliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.definition, "denturist", "person licensed to practice denture technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [⟨.definition, "practice of denture technology", "constructing, repairing, or altering removable appliances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x19, "3/b/A", some 5⟩, [⟨.definition, "practice of denture technology", "taking impressions for denture technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b/B", some 6⟩, [⟨.definition, "practice of denture technology", "taking bite registrations for denture technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b/C", some 7⟩, [⟨.definition, "practice of denture technology", "try-ins of removable dental appliances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b/D", some 8⟩, [⟨.definition, "practice of denture technology", "insertions of removable dental appliances", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s680_505 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "unlicensed person", "engage in practice of denture technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "unlicensed person", "use title denturist or related terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s680_510 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.exemption, "supervised person", "exempt from denture technology prohibitions", [], [], "", "", "activities under ORS 680.500(3)(a)", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.exemption, "authorized dentist or physician", "exempt from denture technology prohibitions", [], [], "", "", "practice under chapters 677 and 679", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.exemption, "student or qualified person", "exempt from denture technology prohibitions", [], ["exceeding two years"], "", "", "under direct supervision for clinical experience", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s680_515 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "Health Licensing Office", "issue denture technology license", ["applicant meets statutory requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "Health Licensing Office", "issue denture technology license", ["applicant meets statutory requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "Health Licensing Office", "issue denture technology license", ["applicant meets statutory requirements"], [], "", "", "", [], ""⟩,
        ⟨.duty, "failing applicant", "complete additional clinical and laboratory training", [], [], "", "", "to qualify for reexamination", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.duty, "Health Licensing Office", "issue denture technology license", ["applicant meets statutory requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 5⟩, [⟨.duty, "educational program", "include specified courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [⟨.power, "State Board of Denture Technology", "accept out-of-state educational training", ["office determines program meets standards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 7⟩, [⟨.effect, "military training or experience", "satisfies associate degree or clinical hours", ["office determines substantial equivalence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 8⟩, [⟨.power, "Health Licensing Office", "adopt rules waiving practical examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 9⟩, [⟨.power, "Health Licensing Office", "adopt rules for temporary licenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s680_520 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "State Board of Denture Technology", "hold applicant examinations", [], [], "at least once a year", "", "", [], ""⟩,
        ⟨.duty, "State Board of Denture Technology", "give timely and appropriate notice", [], [], "", "", "to each applicant", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "State Board of Denture Technology", "administer sufficiently thorough examination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Health Licensing Office", "require additional examination subjects by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s680_527 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Health Licensing Office", "issue license without examination", ["applicant meets reciprocity criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "Health Licensing Office", "issue license without examination", ["applicant meets reciprocity criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.power, "Health Licensing Office", "issue license without examination", ["applicant meets reciprocity criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.power, "Health Licensing Office", "issue license without examination", ["applicant meets reciprocity criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [⟨.power, "Health Licensing Office", "issue license without examination", ["applicant meets reciprocity criteria"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s680_535 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "Health Licensing Office", "impose discipline against denturist", [], [], "", "", "contested cases under ORS chapter 183", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_545 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.prohibition, "unendorsed denturist licensed pre-2004", "treat person without signed provider statement", ["statement dated within 30 days"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_547 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.permission, "dentist and denturist", "cooperate and maintain business association", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_550 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "State Board of Denture Technology", "establish quality assessment policies and criteria", [], [], "", "", "subject to Health Licensing Office approval", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_556 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.establishment, "State Board of Denture Technology", "board of seven Governor-appointed members", [], [], "", "7 members", "within Health Licensing Office", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint four active licensed denturists", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.duty, "Governor", "appoint one active licensed dentist", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.duty, "Governor", "appoint two public members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a", some 5⟩, [⟨.power, "Governor", "select denturists from nominee lists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x29, "2/b/A", some 7⟩, [⟨.duty, "Governor", "strive to balance geographic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b/B", some 8⟩, [⟨.duty, "Governor", "strive to balance ethnic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/a", some 10⟩, [⟨.effect, "member term", "three years staggered", [], [], "", "3 years", "", [], ""⟩,
        ⟨.power, "Governor", "fill board vacancies for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b", some 11⟩, [], true⟩,
    ⟨⟨x29, "3/b/A", some 12⟩, [⟨.duty, "Health Licensing Office", "remove board member immediately", ["member non-resident of state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b/B", some 13⟩, [⟨.duty, "Health Licensing Office", "remove board member immediately", ["member absent three consecutive meetings unexcused"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b/C", some 14⟩, [⟨.duty, "Health Licensing Office", "remove board member immediately", ["denturist member loses active/good-standing status"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b/D", some 15⟩, [⟨.duty, "Health Licensing Office", "remove board member immediately", ["dentist member loses active/good-standing status"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 16⟩, [⟨.right, "board members", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Health Licensing Office", "provide by rule higher compensation rate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s680_560 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "State Board of Denture Technology", "hold meeting at least annually", [], [], "at least once each year", "", "", [], ""⟩,
        ⟨.duty, "State Board of Denture Technology", "elect chairperson annually from its members", [], [], "annually", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s680_565 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "Health Licensing Office", "administer statutes and adopt rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "Director of Health Licensing Office", "keep record of proceedings and register", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.duty, "Health Licensing Office", "issue license to qualified applicant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s680_990 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.penalty, "violator of ORS 680.010-680.205", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.penalty, "violator of ORS 680.505", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s680_010, c_s680_020, c_s680_026, c_s680_040, c_s680_050, c_s680_060, c_s680_070, c_s680_072, c_s680_075, c_s680_082, c_s680_100, c_s680_110, c_s680_150, c_s680_165, c_s680_172, c_s680_200, c_s680_205, c_s680_210, c_s680_213, c_s680_500, c_s680_505, c_s680_510, c_s680_515, c_s680_520, c_s680_527, c_s680_535, c_s680_545, c_s680_547, c_s680_550, c_s680_556, c_s680_560, c_s680_565, c_s680_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s680_010, c_s680_020, c_s680_026, c_s680_040, c_s680_050, c_s680_060, c_s680_070, c_s680_072, c_s680_075, c_s680_082, c_s680_100, c_s680_110, c_s680_150, c_s680_165, c_s680_172, c_s680_200, c_s680_205, c_s680_210, c_s680_213, c_s680_500, c_s680_505, c_s680_510, c_s680_515, c_s680_520, c_s680_527, c_s680_535, c_s680_545, c_s680_547, c_s680_550, c_s680_556, c_s680_560, c_s680_565, c_s680_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T680.N0
