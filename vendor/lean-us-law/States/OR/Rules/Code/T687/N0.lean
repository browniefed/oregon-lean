import UsLaw.Kernel.Norm
import States.OR.Code.T687.S0

namespace States.OR.Rules.Code.T687.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T687.«s687.011»
noncomputable abbrev x1 : Sec := States.OR.Code.T687.«s687.021»
noncomputable abbrev x2 : Sec := States.OR.Code.T687.«s687.031»
noncomputable abbrev x3 : Sec := States.OR.Code.T687.«s687.041»
noncomputable abbrev x4 : Sec := States.OR.Code.T687.«s687.051»
noncomputable abbrev x5 : Sec := States.OR.Code.T687.«s687.054»
noncomputable abbrev x6 : Sec := States.OR.Code.T687.«s687.056»
noncomputable abbrev x7 : Sec := States.OR.Code.T687.«s687.059»
noncomputable abbrev x8 : Sec := States.OR.Code.T687.«s687.061»
noncomputable abbrev x9 : Sec := States.OR.Code.T687.«s687.071»
noncomputable abbrev x10 : Sec := States.OR.Code.T687.«s687.081»
noncomputable abbrev x11 : Sec := States.OR.Code.T687.«s687.086»
noncomputable abbrev x12 : Sec := States.OR.Code.T687.«s687.095»
noncomputable abbrev x13 : Sec := States.OR.Code.T687.«s687.115»
noncomputable abbrev x14 : Sec := States.OR.Code.T687.«s687.121»
noncomputable abbrev x15 : Sec := States.OR.Code.T687.«s687.122»
noncomputable abbrev x16 : Sec := States.OR.Code.T687.«s687.123»
noncomputable abbrev x17 : Sec := States.OR.Code.T687.«s687.250»
noncomputable abbrev x18 : Sec := States.OR.Code.T687.«s687.405»
noncomputable abbrev x19 : Sec := States.OR.Code.T687.«s687.410»
noncomputable abbrev x20 : Sec := States.OR.Code.T687.«s687.415»
noncomputable abbrev x21 : Sec := States.OR.Code.T687.«s687.420»
noncomputable abbrev x22 : Sec := States.OR.Code.T687.«s687.425»
noncomputable abbrev x23 : Sec := States.OR.Code.T687.«s687.430»
noncomputable abbrev x24 : Sec := States.OR.Code.T687.«s687.445»
noncomputable abbrev x25 : Sec := States.OR.Code.T687.«s687.460»
noncomputable abbrev x26 : Sec := States.OR.Code.T687.«s687.470»
noncomputable abbrev x27 : Sec := States.OR.Code.T687.«s687.475»
noncomputable abbrev x28 : Sec := States.OR.Code.T687.«s687.480»
noncomputable abbrev x29 : Sec := States.OR.Code.T687.«s687.482»
noncomputable abbrev x30 : Sec := States.OR.Code.T687.«s687.485»
noncomputable abbrev x31 : Sec := States.OR.Code.T687.«s687.490»
noncomputable abbrev x32 : Sec := States.OR.Code.T687.«s687.493»
noncomputable abbrev x33 : Sec := States.OR.Code.T687.«s687.495»
noncomputable abbrev x34 : Sec := States.OR.Code.T687.«s687.895»
noncomputable abbrev x35 : Sec := States.OR.Code.T687.«s687.991»

noncomputable def c_s687_011 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Certified class", "class approved by board from specified institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x0, "2", some 5⟩, [⟨.definition, "Manual", "use of hands, feet or body parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 7⟩, [⟨.definition, "Massage, massage therapy or bodywork", "pressure, friction or gymnastics on body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 8⟩, [⟨.exemption, "manipulative thrusting to articulations", "excluded from massage, massage therapy, bodywork", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 10⟩, [⟨.definition, "Massage facility", "facility where person practices massage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 11⟩, [], true⟩,
    ⟨⟨x0, "4/b/A", some 12⟩, [⟨.exemption, "licensed career school", "excluded from massage facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b/B", some 13⟩, [⟨.exemption, "college or university", "excluded from massage facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b/C", some 14⟩, [⟨.exemption, "facility owned by authorized healthcare practitioner", "excluded from massage facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 15⟩, [⟨.definition, "Massage therapist", "person licensed under specified sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 16⟩, [⟨.definition, "Practice of massage", "performance of massage for compensation nonsexually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 17⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 18⟩, [], true⟩,
    ⟨⟨x0, "7", some 19⟩, [⟨.definition, "Preceptor", "licensed massage therapist supervising clinical students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 20⟩, [], true⟩,
    ⟨⟨x0, "8/a", some 21⟩, [⟨.definition, "Supervision", "overseeing and directing certified class training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/b", some 22⟩, [⟨.definition, "Supervision", "overseeing disciplined licensee or permit holder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/c", some 23⟩, [⟨.definition, "Supervision", "voluntary consultation with less experienced practitioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 24⟩, [⟨.definition, "Unprofessional or dishonorable conduct", "behavior contrary to board ethical standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s687_021 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.prohibition, "person", "engage in massage practice without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.prohibition, "person", "operate massage facility without permit", [], ["individual therapist working from home"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.prohibition, "person", "advertise engaging in massage practice", [], ["licensed or holding permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.prohibition, "person", "use \"massage\" in business name", [], ["licensed or holding permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 5⟩, [⟨.power, "State Board of Massage Therapists", "exempt type of massage facility by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.power, "AG, prosecutor or board", "maintain action for injunction against violator", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "injunction", "may issue without proof of actual damages", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "injunction", "does not relieve person from other remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s687_031 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.exemption, "licensed practitioners and directed workers", "provisions of specified massage statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.exemption, "trainers of athletes or teams", "provisions of specified massage statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.exemption, "athletic department massage at public institution", "provisions of specified massage statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.exemption, "athletic department massage at school", "provisions of specified massage statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x2, "1/e/A", some 6⟩, [⟨.exemption, "student training massage clinic", "provisions of specified massage statutes", ["charge does not exceed cost", "student not compensated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e/B", some 7⟩, [⟨.exemption, "student training massage clinic", "provisions of specified massage statutes", ["charge does not exceed cost", "student not compensated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 8⟩, [], true⟩,
    ⟨⟨x2, "1/f/A", some 9⟩, [⟨.exemption, "enrolled student practicing nonclinical massage", "provisions of specified massage statutes", ["clearly identified as student", "student not compensated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f/B", some 10⟩, [⟨.exemption, "enrolled student practicing nonclinical massage", "provisions of specified massage statutes", ["clearly identified as student", "student not compensated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g", some 11⟩, [], true⟩,
    ⟨⟨x2, "1/g/A", some 12⟩, [⟨.exemption, "authorized nonresident temporary massage practitioner", "provisions of specified massage statutes", [], [], "not exceeding 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g/B", some 13⟩, [⟨.exemption, "authorized nonresident temporary massage practitioner", "provisions of specified massage statutes", [], [], "not exceeding 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g/C", some 14⟩, [⟨.exemption, "authorized nonresident temporary massage practitioner", "provisions of specified massage statutes", [], [], "not exceeding 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/h", some 15⟩, [⟨.exemption, "practitioners of psychotherapy or counseling", "provisions of specified massage statutes", ["within license scope or express agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i", some 16⟩, [⟨.exemption, "reflexology practitioners", "provisions of specified massage statutes", ["no therapist claim", "thumb reflex work"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j", some 17⟩, [], true⟩,
    ⟨⟨x2, "1/j/A", some 18⟩, [⟨.exemption, "qualified bodywork practitioners", "provisions of specified massage statutes", ["satisfy certified practice and disclosure conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j/B", some 19⟩, [], true⟩,
    ⟨⟨x2, "1/j/B/i", some 20⟩, [⟨.exemption, "qualified bodywork practitioners", "provisions of specified massage statutes", ["satisfy certified practice and disclosure conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j/B/ii", some 21⟩, [⟨.exemption, "qualified bodywork practitioners", "provisions of specified massage statutes", ["satisfy certified practice and disclosure conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j/B/iii", some 22⟩, [⟨.exemption, "qualified bodywork practitioners", "provisions of specified massage statutes", ["satisfy certified practice and disclosure conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j/C", some 23⟩, [], true⟩,
    ⟨⟨x2, "1/j/C/i", some 24⟩, [⟨.exemption, "qualified bodywork practitioners", "provisions of specified massage statutes", ["satisfy certified practice and disclosure conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j/C/ii", some 25⟩, [⟨.exemption, "qualified bodywork practitioners", "provisions of specified massage statutes", ["satisfy certified practice and disclosure conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j/D", some 26⟩, [⟨.exemption, "qualified bodywork practitioners", "provisions of specified massage statutes", ["satisfy certified practice and disclosure conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 27⟩, [⟨.power, "State Board of Massage Therapists", "verify certification of practitioner claiming exemption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s687_041 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "applicant", "apply on board forms with information", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "pay application fee with application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "applicant", "state criminal arrest or conviction history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "State Board of Massage Therapists", "require fingerprinting and request records check", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Massage Therapists", "require photograph of applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "law enforcement agencies in state", "cooperate with board in administering statutes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agencies in state", "investigate and report applicant criminal findings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s687_051 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "license applicant", "furnish board with required personal references", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "license applicant", "have attained age of 18 years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "license applicant", "furnish required educational certificates or transcripts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d/A", some 5⟩, [⟨.duty, "license applicant", "complete 625 contact hours certified classes", [], [], "", "minimum 625 contact hours", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d/A/i", some 6⟩, [], true⟩,
    ⟨⟨x4, "1/d/A/ii", some 7⟩, [], true⟩,
    ⟨⟨x4, "1/d/A/iii", some 8⟩, [], true⟩,
    ⟨⟨x4, "1/d/A/iv", some 9⟩, [], true⟩,
    ⟨⟨x4, "1/d/A/v", some 10⟩, [], true⟩,
    ⟨⟨x4, "1/d/B", some 11⟩, [⟨.duty, "license applicant", "obtain credentialing review approval from board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 12⟩, [⟨.duty, "license applicant", "pass massage competency examination", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Massage Therapists", "accept passed national standardized examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 13⟩, [⟨.duty, "license applicant", "submit application and payment within one year", [], [], "within one year of exam", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 14⟩, [⟨.duty, "license applicant", "be person of good moral character", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "lack of good moral character", "conduct reflecting moral turpitude or doubts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 15⟩, [⟨.power, "board", "require satisfactory evidence of safe practice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "consider indications of impairment or misconduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 16⟩, [⟨.power, "board", "adopt rules establishing subject hour requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 17⟩, [⟨.duty, "renewal applicant", "submit evidence of 12 continuing education hours", [], [], "", "minimum 12 hours", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 18⟩, [⟨.duty, "inactive status applicant", "no longer practice massage in state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s687_054 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "State Board of Massage Therapists", "license out-of-state licensee by indorsement/reciprocity", ["licensing jurisdiction requirements not less"], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Massage Therapists", "adopt rules determining necessity of examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "State Board of Massage Therapists", "license by indorsement state-licensed health professional", ["passes practical examination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "State Board of Massage Therapists", "enter reciprocal licensing agreement with jurisdictions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s687_056 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "State Board of Massage Therapists", "issue temporary practice permit to applicant", ["applicant satisfies permit criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x6, "2", some 4⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x6, "2/a/A", some 6⟩, [⟨.right, "temporary permit holder", "practice massage for educational or clinical programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a/B", some 7⟩, [⟨.right, "temporary permit holder", "practice massage during disaster relief emergency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a/C", some 8⟩, [⟨.right, "temporary permit holder", "consult with licensed massage therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 9⟩, [⟨.effect, "temporary practice permit", "valid for up to 180 days", [], [], "calendar year", "not more than 180 days", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s687_059 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "permit applicant", "submit application prescribed by board rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "permit applicant", "comply with health and safety requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "permit applicant", "pay facility permit fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.duty, "natural person applicant", "be at least 18 years old", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.duty, "entity applicant", "comport with business formation laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 6⟩, [⟨.duty, "massage facility permittee", "provide massage therapy only through licensees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 7⟩, [⟨.power, "board", "authorize relocating massage facility", ["permittee satisfies relocation requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 8⟩, [], true⟩,
    ⟨⟨x7, "3/b", some 9⟩, [], true⟩,
    ⟨⟨x7, "3/c", some 10⟩, [], true⟩,
    ⟨⟨x7, "4", some 11⟩, [⟨.power, "board", "authorize transferring facility permit to person", ["transferee satisfies transfer requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 12⟩, [], true⟩,
    ⟨⟨x7, "4/b", some 13⟩, [], true⟩,
    ⟨⟨x7, "4/c", some 14⟩, [], true⟩,
    ⟨⟨x7, "4/d", some 15⟩, [], true⟩,
    ⟨⟨x7, "5", some 16⟩, [⟨.power, "board", "authorize transferring massage facility name", ["permittee satisfies name transfer requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/a", some 17⟩, [], true⟩,
    ⟨⟨x7, "5/b", some 18⟩, [], true⟩,
    ⟨⟨x7, "5/c", some 19⟩, [], true⟩,
    ⟨⟨x7, "5/d", some 20⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s687_061 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "licenses and permits", "expire on date established by board", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "licensee or permittee", "renew after payment of renewal fee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee or permittee", "pay delinquency fee prior to renewal", ["fee unpaid by expiration date"], [], "", "", "", [], ""⟩,
        ⟨.permission, "licensee or permittee", "renew within three years of expiration", [], [], "within three years after expiration", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.penalty, "unlicensed practitioner or facility operator", "disciplinary action civil penalty injunction prosecution", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board or prosecutor", "initiate proceeding after renewal fees paid", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "payment of renewal fees", "does not stay initiated proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s687_071 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for license issuance or renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for facility permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for examinations and reexaminations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for inactive status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/e", some 5⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for renewal delinquency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/f", some 6⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for temporary practice permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/g", some 7⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for exam application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/h", some 8⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for facility relocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/i", some 9⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for facility permit transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/j", some 10⟩, [⟨.duty, "State Board of Massage Therapists", "impose fees for facility name transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 11⟩, [⟨.effect, "initial license or permit fee", "prorated to one-half biennial rate", ["effective period under 12 months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 12⟩, [⟨.duty, "board", "examine applicant paying fee and meeting qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 13⟩, [⟨.appropriation, "board moneys", "continuously appropriated for statutory administration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s687_081 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "State Board of Massage Therapists", "discipline deny suspend revoke or refuse renewal", ["grounds in paragraphs (a) to (k)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x10, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x10, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x10, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x10, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x10, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x10, "2", some 12⟩, [⟨.power, "State Board of Massage Therapists", "impose and modify probation conditions", ["probation imposed under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 13⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 14⟩, [], true⟩,
    ⟨⟨x10, "2/c", some 15⟩, [], true⟩,
    ⟨⟨x10, "2/d", some 16⟩, [], true⟩,
    ⟨⟨x10, "3", some 17⟩, [⟨.power, "board", "impose emergency suspension without hearing", ["practice constitutes serious danger to public"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "institute hearing proceedings simultaneous with suspension", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "emergency suspension", "continues until court relief or board termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 18⟩, [⟨.power, "board", "impose civil penalty under ORS 687.250", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 19⟩, [⟨.duty, "board", "consider statutory factors prior to sanction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/a", some 20⟩, [], true⟩,
    ⟨⟨x10, "5/b", some 21⟩, [], true⟩,
    ⟨⟨x10, "5/c", some 22⟩, [], true⟩,
    ⟨⟨x10, "5/d", some 23⟩, [], true⟩,
    ⟨⟨x10, "5/e", some 24⟩, [], true⟩,
    ⟨⟨x10, "6", some 25⟩, [⟨.power, "board", "assess reasonable costs of disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 26⟩, [⟨.duty, "board", "adopt code of ethical standards", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "ensure awareness of ethical standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 27⟩, [⟨.duty, "board", "conduct investigation upon receipt of complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "9", some 28⟩, [⟨.effect, "investigatory and proceeding information", "confidential as provided under ORS 676.175", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s687_086 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "State Board of Massage Therapists", "accord hearing opportunity under ORS chapter 183", ["board proposes sanction or discipline"], [], "", "", "", [], ""⟩,
        ⟨.duty, "administrative law judge", "conduct disciplinary hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.procedure, "board and courts", "conduct rulemaking hearings orders under chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s687_095 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "massage therapist", "report prohibited conduct under ORS 676.150", ["reasonable cause", "disclosure permitted by law"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_115 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.establishment, "State Board of Massage Therapists", "semi-independent agency of seven Governor-appointed members", [], [], "", "7 members", "", [], ""⟩,
        ⟨.duty, "board members", "be residents of this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint four licensed massage therapists", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "Governor", "appoint three public members", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/A", some 3⟩, [⟨.prohibition, "public member", "be massage therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/B", some 4⟩, [⟨.prohibition, "public member", "be close family of massage therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 6⟩, [⟨.permission, "Governor", "select massage therapist members from nominee list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 7⟩, [⟨.duty, "Governor", "strive to balance geographic and ethnic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b/A", some 8⟩, [], true⟩,
    ⟨⟨x13, "2/b/B", some 9⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 11⟩, [⟨.effect, "board member term", "four years staggered serving at Governor's pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.power, "Governor", "appoint vacancy for remainder of unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 12⟩, [⟨.duty, "Governor", "immediately remove member from board", ["member meets statutory disqualification criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b/A", some 13⟩, [], true⟩,
    ⟨⟨x13, "3/b/B", some 14⟩, [], true⟩,
    ⟨⟨x13, "3/b/C", some 15⟩, [], true⟩,
    ⟨⟨x13, "4", some 16⟩, [⟨.right, "board members", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "provide higher compensation rate by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 17⟩, [], true⟩,
    ⟨⟨x13, "5/a", some 18⟩, [⟨.power, "board", "hold meetings at board-determined times and locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5/b", some 19⟩, [⟨.power, "board", "hire define duties and fix administrator salary", [], [], "", "", "", [], ""⟩,
        ⟨.power, "administrator", "hire define duties and supervise employees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "administrator", "employ special consultants with board approval", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "board funds", "pay all salaries compensation and expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s687_121 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules on premises sanitary conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules on facility health safety requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules on practice methods and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules on licensing and permitting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules setting class certification standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 5⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules requiring therapists supply addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 6⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules requiring facility permittees supply address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 7⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules fixing indorsement or reciprocity requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 8⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules on inactive licenses and permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10", some 9⟩, [⟨.power, "State Board of Massage Therapists", "adopt rules necessary for statutory administration", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s687_122 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "State Board of Massage Therapists", "investigate alleged violations", ["upon complaint or own motion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.power, "State Board of Massage Therapists", "take evidence in investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.power, "State Board of Massage Therapists", "take depositions of witnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.power, "State Board of Massage Therapists", "compel appearance of witnesses in person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 5⟩, [⟨.power, "State Board of Massage Therapists", "require answers to interrogatories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/e", some 6⟩, [⟨.power, "State Board of Massage Therapists", "compel production of books and documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 7⟩, [⟨.power, "State Board of Massage Therapists", "issue subpoenas under chairperson signature and seal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 8⟩, [⟨.duty, "judge of circuit court", "compel obedience by contempt proceedings", ["person fails to comply with subpoena"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s687_123 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "State Board of Massage Therapists", "inspect massage facility or premises", ["upon complaint about facility or premises"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_250 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "State Board of Massage Therapists", "report warranting cases to district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "State Board of Massage Therapists", "assess civil penalty against violator", [], [], "", "not to exceed $5000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.appropriation, "moneys from civil penalties", "deposited into account and continuously appropriated", [], ["ORS 182.462 (1)(e)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.power, "State Board of Massage Therapists", "post placard on exterior of premises", ["facility unlawfully employs unlicensed practitioners"], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Massage Therapists", "assess civil penalty for placard removal", [], [], "", "not to exceed $100 per day", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s687_405 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.definition, "direct entry midwifery", "providing enumerated services for compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "3", some 2⟩, [], true⟩,
    ⟨⟨x18, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s687_410 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.prohibition, "person", "use licensed direct entry midwife title", [], ["person possesses active license"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_415 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "person", "practice direct entry midwifery in state", [], ["holds direct entry midwifery license"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.exemption, "licensed health care practitioner", "practice direct entry midwifery without license", ["services within scope of license"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/A", some 4⟩, [⟨.exemption, "traditional midwife", "practice direct entry midwifery without license", ["does not use restricted legend drugs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/B", some 5⟩, [⟨.duty, "traditional midwife", "not advertise being a midwife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/C", some 6⟩, [], true⟩,
    ⟨⟨x20, "2/b/C/i", some 7⟩, [⟨.duty, "traditional midwife", "disclose lack of professional state license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/C/ii", some 8⟩, [⟨.duty, "traditional midwife", "disclose education not reviewed by state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/C/iii", some 9⟩, [⟨.duty, "traditional midwife", "disclose lack of authority for medications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/C/iv", some 10⟩, [⟨.duty, "traditional midwife", "disclose increased risk of harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/C/v", some 13⟩, [⟨.duty, "traditional midwife", "disclose hospital transport plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/C/vi", some 14⟩, [⟨.duty, "traditional midwife", "disclose absence of complaint recourse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/C/vii", some 15⟩, [⟨.duty, "traditional midwife", "disclose types of licensed midwives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 16⟩, [⟨.permission, "student midwife or assistant", "assist direct entry midwife", ["supervised by licensed direct entry midwife"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 17⟩, [⟨.effect, "direct entry midwifery license", "required for medical assistance reimbursement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s687_420 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "establish qualifications consistent with CPM requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require applicant hold CPM credential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require applicant complete approved examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require applicant infant and adult CPR certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 5⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require written emergency transport plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/f", some 6⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require high school diploma or equivalency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x21, "1/g/A", some 8⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require participation in 25 assisted deliveries", [], [], "", "25 assisted deliveries", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g/B", some 9⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require participation in 25 primary deliveries", [], [], "", "25 primary deliveries", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g/C", some 10⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require participation in 100 prenatal visits", [], [], "", "100 prenatal visits", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g/D", some 11⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require participation in 25 newborn examinations", [], [], "", "25 newborn examinations", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g/E", some 12⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require participation in 40 postnatal examinations", [], [], "", "40 postnatal examinations", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 13⟩, [⟨.procedure, "applicant", "submit application to Health Licensing Office", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Health Licensing Office", "issue annual direct entry midwife license", ["meets standards", "not disqualified"], [], "", "", "", [], ""⟩,
        ⟨.power, "Health Licensing Office", "impose application licensure and examination fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 14⟩, [⟨.right, "licensed direct entry midwife", "payment under medical assistance program rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s687_425 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "renew direct entry midwife license", ["statutory conditions and fee satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x22, "2", some 5⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "prescribe license renewal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "require 10 hours additional continuing education", ["attended fewer than five births"], [], "", "10 hours", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s687_430 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.power, "Health Licensing Office", "waive written examination for out-of-state licensee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_445 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "State Board of Direct Entry Midwifery", "impose discipline against person practicing midwifery", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_460 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "licensed direct entry midwife", "report prohibited conduct by another licensee", [], ["confidentiality or health information laws prohibit"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_470 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.establishment, "State Board of Direct Entry Midwifery", "established within Health Licensing Office", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Governor", "appoint seven board members with Senate confirmation", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.effect, "board membership", "four members must be direct entry midwives", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.effect, "board membership", "one member must be nurse midwife", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.effect, "board membership", "one member must be licensed physician", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.effect, "board membership", "one member must be public member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 6⟩, [⟨.power, "Governor", "select midwife members from nominee list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 7⟩, [⟨.duty, "Governor", "strive to balance geographic and ethnic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b/A", some 8⟩, [], true⟩,
    ⟨⟨x26, "2/b/B", some 9⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 11⟩, [⟨.effect, "member term of office", "three years staggered; eligible for reappointment", [], [], "3 years", "", "", [], ""⟩,
        ⟨.prohibition, "person", "serve on board", ["served two consecutive terms", "within 3 years"], [], "3 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 12⟩, [⟨.duty, "Governor", "remove board member immediately", ["nonresident, absent, or unqualified midwife"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b/A", some 13⟩, [], true⟩,
    ⟨⟨x26, "3/b/B", some 14⟩, [], true⟩,
    ⟨⟨x26, "3/b/C", some 15⟩, [], true⟩,
    ⟨⟨x26, "4", some 16⟩, [⟨.right, "members of board", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Health Licensing Office", "provide by rule for greater compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s687_475 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "elect chairperson and adopt proceeding rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Direct Entry Midwifery", "hold meetings at determined times and places", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of board members", "constitutes a quorum", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_480 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "adopt administrative rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "State Board of Direct Entry Midwifery", "adopt specified practice standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x28, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x28, "2/e", some 6⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s687_482 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.effect, "peer review of direct entry midwife", "subject to ORS 41.675", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "charts and practice records", "are not data under ORS 41.675", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.prohibition, "Health Licensing Office", "use external peer review to replace investigations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s687_485 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "Health Licensing Office", "determine qualifications and grant licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "Health Licensing Office", "perform acts necessary to carry out duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.power, "Health Licensing Office", "accept and expend donations and grant funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s687_490 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.exemption, "person providing information in good faith", "not subject to civil damages action", [], [], "", "", "investigations of direct entry midwifery", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_493 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "licensed direct entry midwife", "purchase and administer authorized drugs and devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [⟨.effect, "authorized neonatal legend drugs", "limited to ophthalmic medications, vitamin K, oxygen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 3⟩, [⟨.effect, "authorized maternal legend drugs", "limited to specified antibiotics, antihemorrhagics, fluids, oxygen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 4⟩, [⟨.effect, "authorized legend devices", "limited to injection, IV, resuscitation, membrane devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 5⟩, [⟨.exemption, "pharmacist dispensing authorized drugs or devices", "not liable for midwife adverse reactions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s687_495 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "Center for Health Statistics", "collect and report birth and death data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.power, "Oregon Health Authority", "accept gifts, grants, and contributions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s687_895 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.procedure, "State Board of Massage Therapists", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s687_991 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1/a", some 1⟩, [⟨.penalty, "violator of ORS 687.021 or rule", "Class A misdemeanor", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.penalty, "violator of ORS 687.021 or rule", "Class C felony", ["prior conviction under section or rule"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [⟨.penalty, "violator of ORS 687.410", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s687_011, c_s687_021, c_s687_031, c_s687_041, c_s687_051, c_s687_054, c_s687_056, c_s687_059, c_s687_061, c_s687_071, c_s687_081, c_s687_086, c_s687_095, c_s687_115, c_s687_121, c_s687_122, c_s687_123, c_s687_250, c_s687_405, c_s687_410, c_s687_415, c_s687_420, c_s687_425, c_s687_430, c_s687_445, c_s687_460, c_s687_470, c_s687_475, c_s687_480, c_s687_482, c_s687_485, c_s687_490, c_s687_493, c_s687_495, c_s687_895, c_s687_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s687_011, c_s687_021, c_s687_031, c_s687_041, c_s687_051, c_s687_054, c_s687_056, c_s687_059, c_s687_061, c_s687_071, c_s687_081, c_s687_086, c_s687_095, c_s687_115, c_s687_121, c_s687_122, c_s687_123, c_s687_250, c_s687_405, c_s687_410, c_s687_415, c_s687_420, c_s687_425, c_s687_430, c_s687_445, c_s687_460, c_s687_470, c_s687_475, c_s687_480, c_s687_482, c_s687_485, c_s687_490, c_s687_493, c_s687_495, c_s687_895, c_s687_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T687.N0
