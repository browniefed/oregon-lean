import UsLaw.Kernel.Norm
import States.OR.Code.T685.S0

namespace States.OR.Rules.Code.T685.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T685.«s685.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T685.«s685.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T685.«s685.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T685.«s685.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T685.«s685.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T685.«s685.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T685.«s685.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T685.«s685.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T685.«s685.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T685.«s685.085»
noncomputable abbrev x10 : Sec := States.OR.Code.T685.«s685.091»
noncomputable abbrev x11 : Sec := States.OR.Code.T685.«s685.100»
noncomputable abbrev x12 : Sec := States.OR.Code.T685.«s685.102»
noncomputable abbrev x13 : Sec := States.OR.Code.T685.«s685.104»
noncomputable abbrev x14 : Sec := States.OR.Code.T685.«s685.106»
noncomputable abbrev x15 : Sec := States.OR.Code.T685.«s685.110»
noncomputable abbrev x16 : Sec := States.OR.Code.T685.«s685.112»
noncomputable abbrev x17 : Sec := States.OR.Code.T685.«s685.115»
noncomputable abbrev x18 : Sec := States.OR.Code.T685.«s685.125»
noncomputable abbrev x19 : Sec := States.OR.Code.T685.«s685.135»
noncomputable abbrev x20 : Sec := States.OR.Code.T685.«s685.145»
noncomputable abbrev x21 : Sec := States.OR.Code.T685.«s685.160»
noncomputable abbrev x22 : Sec := States.OR.Code.T685.«s685.170»
noncomputable abbrev x23 : Sec := States.OR.Code.T685.«s685.190»
noncomputable abbrev x24 : Sec := States.OR.Code.T685.«s685.195»
noncomputable abbrev x25 : Sec := States.OR.Code.T685.«s685.201»
noncomputable abbrev x26 : Sec := States.OR.Code.T685.«s685.210»
noncomputable abbrev x27 : Sec := States.OR.Code.T685.«s685.220»
noncomputable abbrev x28 : Sec := States.OR.Code.T685.«s685.222»
noncomputable abbrev x29 : Sec := States.OR.Code.T685.«s685.225»
noncomputable abbrev x30 : Sec := States.OR.Code.T685.«s685.990»

noncomputable def c_s685_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "accredited naturopathic school or college", "school offering approved four-year doctoral program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "2", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [⟨.definition, "drugs", "substances recognized in official pharmacopoeias or compendiums", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [⟨.definition, "drugs", "substances intended for diagnosis, cure, mitigation, treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 6⟩, [⟨.definition, "drugs", "nonfood substances intended to affect body structure/function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 7⟩, [⟨.definition, "drugs", "substances intended as components of specified substances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 8⟩, [⟨.definition, "minor surgery", "superficial surgical repair, care, and related anesthetics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 9⟩, [⟨.definition, "naturopathic medicine", "discipline of physiotherapy, healing processes, minor surgery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 10⟩, [⟨.definition, "naturopathic physician", "holder of Doctor of Naturopathic Medicine degree", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s685_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "person", "practice naturopathic medicine without complying with chapter", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.right, "licensees", "use terms ND, Naturopath, or Naturopathic Physician", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensees", "convey practice other than naturopathic medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.exemption, "bona fide naturopathic student", "licensure requirement during supervised clinical training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.exemption, "person authorized under ORS 676.347", "licensure requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s685_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.exemption, "licensed medical or podiatric physician", "application of chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.exemption, "licensed chiropractor", "application of chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.exemption, "religious healer", "application of chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 5⟩, [⟨.prohibition, "licensees", "practice optometry or administer chiropractic adjustments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 6⟩, [⟨.prohibition, "licensees", "practice unauthorized system or method of treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 7⟩, [⟨.prohibition, "licensees", "do major surgery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 8⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 9⟩, [⟨.permission, "licensees", "administer, dispense, or prescribe drugs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 10⟩, [⟨.permission, "licensees", "recommend specific over-the-counter pharmaceuticals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 11⟩, [⟨.permission, "licensees", "administer anesthetics or antiseptics for minor surgery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/d", some 12⟩, [⟨.permission, "licensees", "order diagnostic tests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/e", some 13⟩, [⟨.permission, "licensees", "use oral or rectal radiopaque substances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/f", some 14⟩, [⟨.permission, "licensees", "administer substances through skin or mucous membrane", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Naturopathic Medicine", "adopt rules for administering substances", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s685_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "licensees", "observe public health laws and regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.right, "licensees", "sign reports of live birth and death", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "signed reports", "fulfill state law requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "Director of Oregon Health Authority", "discriminate between naturopathic physicians and others", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "pay for services under same standards", ["OHA responsible for paying"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "applicant for license", "satisfy 2 years liberal arts/sciences study", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "applicant for license", "graduate from accredited naturopathic school or college", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 4⟩, [⟨.duty, "applicant for license", "study basic sciences, clinical sciences, specified subjects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 5⟩, [⟨.prohibition, "Oregon Board of Naturopathic Medicine", "include major surgery as required study area", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5]⟩

noncomputable def c_s685_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.procedure, "applicant", "apply to board for examination", [], [], "at least 20 days before exam", "", "", [], ""⟩,
        ⟨.duty, "applicant", "pay appropriate nonrefundable examination fee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "applicant for licensure", "provide evidence of passing NPLEX examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "applicant for licensure", "pass additional examinations required by board rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "waive basic science examination requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.duty, "applicant for licensure", "take examinations required by board rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Board of Naturopathic Medicine", "publish examination time and place", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.duty, "Oregon Board of Naturopathic Medicine", "issue license to practice naturopathic medicine", ["applicant passes exams, pays fee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "permit applicant failing exam to retake", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s685_085 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "issue reciprocal license without written examination", ["qualifications equal", "fee paid"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_091 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.exemption, "out-of-state naturopathic physician", "licensure requirement under ORS 685.020", [], [], "", "max 15 days per year", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "2", some 3⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 4⟩, [⟨.duty, "exempt naturopathic physician", "comply with chapter and board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 5⟩, [⟨.effect, "exempt naturopathic physician", "subject to board disciplinary authority under 685.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 6⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "refuse to grant or revoke exemption", ["violation of chapter or rules"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s685_100 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Oregon Board of Naturopathic Medicine", "issue license certificate upon application approval", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "display active license certificate in office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.permission, "active licensee", "apply to board for license renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x11, "3", some 5⟩, [⟨.effect, "license", "lapses upon failure to renew by December 31", [], [], "annually by December 31", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Naturopathic Medicine", "restore lapsed license", [], [], "within 30 days after lapse", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 6⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "restore license lapsed over one month", ["fee paid and application submitted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 7⟩, [⟨.permission, "active licensee", "convert license to inactive status", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "retired licensee age 70+", "convert license to retired status", [], [], "", "at least 70 years old", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/a", some 9⟩, [⟨.procedure, "inactive licensee", "apply to reactivate license inactive one year/less", [], [], "inactive 1 year or less", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon Board of Naturopathic Medicine", "credit inactive fee toward active renewal fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Naturopathic Medicine", "prorate active renewal fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/b", some 10⟩, [⟨.procedure, "inactive licensee", "apply to reactivate license inactive over 1 year", [], [], "inactive more than 1 year", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Naturopathic Medicine", "prorate active renewal fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 11⟩, [⟨.duty, "executive director of board", "issue renewal notice to licensees", [], [], "at least 60 days before due", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 12⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "assess specified fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8/a", some 13⟩, [], true⟩,
    ⟨⟨x11, "8/b", some 14⟩, [], true⟩,
    ⟨⟨x11, "8/c", some 15⟩, [], true⟩,
    ⟨⟨x11, "8/d", some 16⟩, [], true⟩,
    ⟨⟨x11, "8/e", some 17⟩, [], true⟩,
    ⟨⟨x11, "8/f", some 18⟩, [], true⟩,
    ⟨⟨x11, "8/g", some 19⟩, [], true⟩,
    ⟨⟨x11, "8/h", some 20⟩, [], true⟩,
    ⟨⟨x11, "8/i", some 21⟩, [], true⟩,
    ⟨⟨x11, "9", some 22⟩, [⟨.effect, "fees and charges", "may not exceed administrative costs", ["prior DAS approval"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s685_102 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "licensee", "submit proof of 25 CE hours annually", [], ["subsections (2) and (5)", "t:annually by December 31", "a:at least 25 hours"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "licensee", "complete board-approved pain management education program", [], [], "renewal period or prior 36 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "licensee", "complete equivalent pain management education program", [], [], "renewal period or prior 36 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "exempt licensee from CE requirements", [], [], "", "max once per 5-year period", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "exempt licensee from CE requirements", ["applicant 70+ and retired/retiring"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 5⟩, [⟨.duty, "Oregon Board of Naturopathic Medicine", "require continuing education for pharmacological substances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 6⟩, [⟨.duty, "inactive licensee", "submit proof of 10 CE hours annually", [], [], "annually by December 31; a:10 hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 7⟩, [⟨.power, "Oregon Board of Naturopathic Medicine", "set continuing education requirement for reactivation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s685_104 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Board of Naturopathic Medicine", "refuse certificate of registration", [], ["board exempted person from ORS 685.102(1)"], "", "", "", [], ""⟩,
        ⟨.duty, "Board of Naturopathic Medicine", "return fees submitted", ["person fails proof or fees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "board", "issue certificate of registration after January 1", [], [], "after January 1", "$75 restoration fee", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "completion of approved program", "does not meet subsequent year requirements", ["completed after January 1"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s685_106 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Board of Naturopathic Medicine", "offer continuing education program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Board of Naturopathic Medicine", "approve program presented by qualified persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "person seeking program approval", "submit program copy and proof of qualifications", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "periodically review program approval", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "withdraw approval from noncompliant program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "continuing education program", "consist of specified naturopathic study subjects", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s685_110 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "Board of Naturopathic Medicine", "discipline licensee or refuse license", [], [], "", "civil penalty up to $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "misleading or fraudulent representations", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "impersonating another physician", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.effect, "practicing under assumed name", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.effect, "performing an abortion", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.effect, "conviction of moral turpitude crime", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.effect, "unfitness to perform duties", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.effect, "conviction relating to practice", "grounds for disciplinary action", [], ["lawful out-of-state reproductive or gender-affirming care"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 7⟩, [⟨.effect, "committing practice-related negligence", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "9", some 8⟩, [⟨.effect, "having impairment under ORS 676.303", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "10", some 9⟩, [⟨.effect, "prescribing or dispensing outside scope", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "11", some 10⟩, [⟨.effect, "obtaining fee through fraud", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "12", some 11⟩, [⟨.effect, "gross or repeated malpractice", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "13", some 12⟩, [⟨.effect, "representing incurable condition curable", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "14", some 13⟩, [⟨.effect, "unethical or dangerous practice", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "15", some 14⟩, [⟨.effect, "willfully noncompliant service or equipment", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "16", some 15⟩, [⟨.effect, "failure to notify address change", "grounds for disciplinary action", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "17", some 16⟩, [⟨.effect, "unauthorized practice or attempt", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "18", some 17⟩, [⟨.effect, "out-of-state license suspension or revocation", "grounds for disciplinary action", [], ["lawful out-of-state reproductive or gender-affirming care"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "19", some 18⟩, [⟨.effect, "employing unlicensed persons", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "20", some 19⟩, [⟨.effect, "unauthorized natural childbirth practice", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "21", some 20⟩, [⟨.effect, "untimely response to complaint investigation", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "22", some 21⟩, [⟨.effect, "failure to pay civil penalty", "grounds for disciplinary action", [], [], "within specified time", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "23", some 22⟩, [⟨.effect, "sexual misconduct", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "24", some 23⟩, [⟨.effect, "failure to maintain confidentiality", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "25", some 24⟩, [⟨.effect, "providing substandard care", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "26", some 25⟩, [⟨.effect, "violating chapter or board rules", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s685_112 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.right, "licensee or applicant", "request voluntary limitation of license", [], [], "", "", "in writing", [], ""⟩,
        ⟨.power, "Board of Naturopathic Medicine", "grant voluntary limitation and attach conditions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Board of Naturopathic Medicine", "determine removal of voluntary limitation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Board of Naturopathic Medicine", "grant voluntary limitation", ["licensee investigated, on probation, or suspended"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_115 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "information obtained under ORS 685.225", "confidential under ORS 676.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.exemption, "person providing information in good faith", "not liable for civil damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s685_125 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Board of Naturopathic Medicine", "give opportunity for hearing under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x18, "2", some 4⟩, [⟨.power, "Board of Naturopathic Medicine", "adopt rules for administration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s685_135 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.prohibition, "naturopath", "practice natural childbirth without special certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "Board of Naturopathic Medicine", "issue certificate of special competency", ["fee paid and requirements met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.power, "Board of Naturopathic Medicine", "adopt rules for specialty certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x19, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x19, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x19, "4", some 7⟩, [⟨.duty, "naturopaths practicing natural childbirth", "satisfy educational and examination standards", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s685_145 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.establishment, "Council on Naturopathic Physicians Formulary", "established with seven members", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.effect, "one board member", "appointed to council by board", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.effect, "one licensed physician", "appointed to council by board", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.effect, "two licensed pharmacists", "appointed by State Board of Pharmacy", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.effect, "one physician", "appointed by Oregon Medical Board", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/e", some 5⟩, [⟨.effect, "two additional members", "appointed by council", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 6⟩, [⟨.procedure, "council members", "elect chair by majority vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 8⟩, [⟨.duty, "council", "establish and periodically review formulary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 9⟩, [⟨.right, "naturopathic physician", "request council add drug to formulary", [], [], "", "", "", [], ""⟩,
        ⟨.power, "council", "add drug to formulary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 10⟩, [⟨.duty, "council", "transmit formulary to board immediately", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "adopt transmitted formulary by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/d", some 11⟩, [⟨.prohibition, "naturopathic physician", "administer or prescribe nonformulary drugs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 12⟩, [⟨.effect, "term of council member", "two years until successor appointed", [], [], "", "2 years", "", [], ""⟩,
        ⟨.procedure, "appointing authority", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 13⟩, [⟨.effect, "member missing two consecutive meetings", "forfeits office", [], ["prevented by serious illness"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 14⟩, [⟨.right, "council members", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s685_160 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.establishment, "Oregon Board of Naturopathic Medicine", "created with seven resident members", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint five practicing naturopathic physicians", [], [], "", "5 members", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "Governor", "appoint two general public members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 4⟩, [⟨.power, "Governor", "select naturopathic members from nominee list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 5⟩, [⟨.duty, "Governor", "strive to balance geographic and ethnic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b/A", some 6⟩, [], true⟩,
    ⟨⟨x21, "2/b/B", some 7⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 9⟩, [⟨.effect, "board member term of office", "three years staggered; maximum two terms", [], [], "", "3 years", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor before term expiration", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of board members", "constitutes a quorum", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 10⟩, [⟨.duty, "Governor", "remove member immediately upon disqualifying event", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b/A", some 11⟩, [], true⟩,
    ⟨⟨x21, "3/b/B", some 12⟩, [], true⟩,
    ⟨⟨x21, "3/b/C", some 13⟩, [], true⟩,
    ⟨⟨x21, "4", some 14⟩, [⟨.duty, "board", "carry into effect provisions of chapter", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "issue licenses and adopt common seal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s685_170 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "Board of Naturopathic Medicine", "elect member chair annually", [], [], "annually", "", "", [], ""⟩,
        ⟨.power, "chair", "summon witnesses, administer oaths, take testimony", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "executive director or designee", "keep record of board actions and applicants", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_190 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.right, "board member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "provide higher compensation rate by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_195 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Board of Naturopathic Medicine", "require fingerprints for criminal records check", ["person meets any listed criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "2", some 1⟩, [], true⟩,
    ⟨⟨x24, "3", some 2⟩, [], true⟩,
    ⟨⟨x24, "4", some 3⟩, [], true⟩,
    ⟨⟨x24, "5", some 4⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s685_201 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.establishment, "Naturopathic Medicine Account", "established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Board of Naturopathic Medicine", "deposit received moneys into account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in account", "continuously appropriated to board", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest or income from account", "credited to account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_210 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "district attorneys", "prosecute violations of chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "justice, municipal, and circuit courts", "concurrent jurisdiction over chapter offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "Board of Naturopathic Medicine", "maintain action for injunction against violator", [], [], "", "", "", [], ""⟩,
        ⟨.power, "issuing court", "punish enjoined violator for contempt", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "injunction", "no proof of damage required; other remedies preserved", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s685_220 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "board licensee", "report suspected violation to board", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "any other person", "report suspected violation to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "violation report information", "confidential under ORS 676.165", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.exemption, "person reporting in good faith", "not liable for civil damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s685_222 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "naturopathic physician", "report prohibited conduct under ORS 676.150", [], ["confidentiality laws prohibit disclosure"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s685_225 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "Board of Naturopathic Medicine", "investigate alleged violation of chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.power, "Board of Naturopathic Medicine", "conduct investigation through specified evidentiary actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x29, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x29, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x29, "3", some 7⟩, [⟨.power, "board or designee", "issue subpoenas", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s685_990 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.penalty, "violator of chapter", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.power, "Board of Naturopathic Medicine", "impose civil penalty", [], [], "", "up to $5,000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.procedure, "Board of Naturopathic Medicine", "impose civil penalty under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s685_010, c_s685_020, c_s685_030, c_s685_040, c_s685_050, c_s685_055, c_s685_060, c_s685_070, c_s685_080, c_s685_085, c_s685_091, c_s685_100, c_s685_102, c_s685_104, c_s685_106, c_s685_110, c_s685_112, c_s685_115, c_s685_125, c_s685_135, c_s685_145, c_s685_160, c_s685_170, c_s685_190, c_s685_195, c_s685_201, c_s685_210, c_s685_220, c_s685_222, c_s685_225, c_s685_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s685_010, c_s685_020, c_s685_030, c_s685_040, c_s685_050, c_s685_055, c_s685_060, c_s685_070, c_s685_080, c_s685_085, c_s685_091, c_s685_100, c_s685_102, c_s685_104, c_s685_106, c_s685_110, c_s685_112, c_s685_115, c_s685_125, c_s685_135, c_s685_145, c_s685_160, c_s685_170, c_s685_190, c_s685_195, c_s685_201, c_s685_210, c_s685_220, c_s685_222, c_s685_225, c_s685_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T685.N0
