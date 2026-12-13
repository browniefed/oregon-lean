import UsLaw.Kernel.Norm
import States.OR.Code.T648.S0

namespace States.OR.Rules.Code.T648.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T648.«s648.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T648.«s648.007»
noncomputable abbrev x2 : Sec := States.OR.Code.T648.«s648.008»
noncomputable abbrev x3 : Sec := States.OR.Code.T648.«s648.010»
noncomputable abbrev x4 : Sec := States.OR.Code.T648.«s648.012»
noncomputable abbrev x5 : Sec := States.OR.Code.T648.«s648.014»
noncomputable abbrev x6 : Sec := States.OR.Code.T648.«s648.017»
noncomputable abbrev x7 : Sec := States.OR.Code.T648.«s648.018»
noncomputable abbrev x8 : Sec := States.OR.Code.T648.«s648.025»
noncomputable abbrev x9 : Sec := States.OR.Code.T648.«s648.029»
noncomputable abbrev x10 : Sec := States.OR.Code.T648.«s648.051»
noncomputable abbrev x11 : Sec := States.OR.Code.T648.«s648.055»
noncomputable abbrev x12 : Sec := States.OR.Code.T648.«s648.057»
noncomputable abbrev x13 : Sec := States.OR.Code.T648.«s648.061»
noncomputable abbrev x14 : Sec := States.OR.Code.T648.«s648.070»
noncomputable abbrev x15 : Sec := States.OR.Code.T648.«s648.081»
noncomputable abbrev x16 : Sec := States.OR.Code.T648.«s648.115»
noncomputable abbrev x17 : Sec := States.OR.Code.T648.«s648.125»
noncomputable abbrev x18 : Sec := States.OR.Code.T648.«s648.135»
noncomputable abbrev x19 : Sec := States.OR.Code.T648.«s648.990»
noncomputable abbrev x20 : Sec := States.OR.Code.T648.«s648.992»

noncomputable def c_s648_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "Assumed business name", "name used without disclosing real names", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "Assumed business name", "name suggesting additional owners without disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.definition, "Business", "commercial gain or nonprofit entity activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 5⟩, [⟨.definition, "Carry on, conduct or transact business", "sell purchase or lease property or services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 6⟩, [⟨.definition, "Carry on, conduct or transact business", "solicit investment or donation to business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 7⟩, [⟨.definition, "Carry on, conduct or transact business", "knowingly permit solicitation of investment or donation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d", some 8⟩, [⟨.definition, "Carry on, conduct or transact business", "apply for extension of credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 9⟩, [⟨.definition, "Entity", "corporations partnerships trusts estates or governments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 10⟩, [⟨.definition, "Person", "individual or entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 11⟩, [], true⟩,
    ⟨⟨x0, "6/a", some 12⟩, [⟨.definition, "Real and true name", "individual's surname with given names or initials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 13⟩, [⟨.definition, "Real and true name", "corporate name stated in Secretary filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/c", some 14⟩, [⟨.definition, "Real and true name", "limited partnership name in Secretary filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/d", some 15⟩, [⟨.definition, "Real and true name", "limited liability company name in Secretary filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/e", some 16⟩, [⟨.definition, "Real and true name", "nonprofit corporation name in Secretary filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/f", some 17⟩, [⟨.definition, "Real and true name", "general partnership name in Secretary filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/g", some 18⟩, [⟨.definition, "Real and true name", "business trust or estate name in filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 19⟩, [⟨.definition, "Registrant", "person with registered application under ORS 648.012", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 20⟩, [⟨.definition, "Service mark", "meaning given in ORS 647.005", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s648_007 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "person", "transact business under unregistered assumed name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "person", "register service mark as assumed name", ["real and true name not disclosed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.exemption, "qualifying grandfathered foreign corporation", "registration requirement under ORS 648.007(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.exemption, "partnership using surnames of licensed partners", "registration requirement under ORS 648.007(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 5⟩, [⟨.exemption, "mutual farmer reservoir irrigation association", "registration requirement under ORS 648.007(1)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "secretary of association", "maintain and furnish member record on request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 6⟩, [⟨.right, "person", "register more than one assumed name", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s648_008 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "person doing business under real name", "apply to register real name", [], [], "", "", "Office of Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "application to register real name", "treated as assumed business name application", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "provisions applicable to assumed names", "apply to registered real and true names", ["real name is registered"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s648_010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "person doing business under assumed name", "sign and submit registration application with fee", [], [], "", "", "Office of Secretary of State", [], ""⟩,
        ⟨.duty, "persons conducting single business", "file consolidated assumed business name application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.procedure, "applicant", "state assumed name in English alphabet", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "applicant", "include numerals and incidental punctuation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.procedure, "applicant", "state real name and street address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.procedure, "applicant", "state principal address and required counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.procedure, "applicant", "state representative's name and mailing address", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "all registrants of single business", "designate same authorized representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/e", some 6⟩, [⟨.procedure, "applicant", "state primary business activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/f", some 7⟩, [⟨.procedure, "applicant", "state other information required by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [⟨.power, "authorized representative", "receive notices and perform registrant duties", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "authorized representative", "not registrant's agent for service of process", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s648_012 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Secretary of State", "register application satisfying ORS 648.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.procedure, "Secretary of State", "indicate filing and registration date on application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "Secretary of State", "return refused application with written explanation", [], [], "within 10 business days after delivery", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.effect, "duty of Secretary of State", "ministerial", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Secretary of State", "not required to verify legality or truth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a", some 4⟩, [⟨.effect, "registering or refusing assumed name", "does not affect validity of application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 5⟩, [⟨.effect, "registering or refusing assumed name", "does not relate to correctness of information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 6⟩, [⟨.effect, "refusal to register assumed name", "creates no presumption of invalidity or incorrectness", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s648_014 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.permission, "Secretary of State", "furnish forms for chapter filings", ["upon request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Secretary of State", "require use of forms by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s648_017 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "registrant", "apply for renewal with fee and information", [], [], "within 30 days before biennial anniversary", "", "", [], ""⟩,
        ⟨.effect, "failure to renew and pay fee", "grounds for administrative cancellation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Secretary of State", "notify representative of renewal requirements and deadline", [], [], "at least 30 days before due", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "include renewal application and cancellation warning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "Secretary of State", "renew registration", ["application conforms and fees paid"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s648_018 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "registrant", "apply to reactivate canceled assumed name", [], [], "within five years after administrative cancellation", "", "", [], ""⟩,
        ⟨.procedure, "registrant", "comply with ORS 648.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.procedure, "application", "state name and administrative cancellation date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.procedure, "application", "state grounds for cancellation eliminated or absent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.duty, "registrant or authorized representative", "sign and deliver reactivation application for filing", [], [], "", "", "Office of the Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [⟨.duty, "Secretary of State", "reactivate assumed business name", ["application conforms, correct, and fees paid"], [], "", "", "", [], ""⟩,
        ⟨.effect, "reactivation", "effective when Secretary of State files application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 8⟩, [⟨.duty, "Secretary of State", "notify registrant in writing explaining denial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 9⟩, [⟨.right, "registrant", "appeal reactivation denial under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 8, some 9]⟩

noncomputable def c_s648_025 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1/a", some 1⟩, [⟨.permission, "registrant or authorized representative", "deliver application to amend assumed business name", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "registrant or authorized representative", "conform to ORS 648.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "1/b/A", some 3⟩, [⟨.duty, "registrant or authorized representative", "deliver amendment application", ["person transacting business changes"], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/B", some 4⟩, [⟨.duty, "registrant or authorized representative", "deliver amendment application", ["authorized representative changes"], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/C", some 5⟩, [⟨.duty, "registrant or authorized representative", "deliver amendment application", ["business commenced in additional counties"], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/D", some 6⟩, [⟨.duty, "registrant or authorized representative", "deliver amendment application", ["principal place of business address changes"], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 7⟩, [⟨.duty, "registrant or appropriate entity officer", "sign application to amend", [], ["authorized representative may sign"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 8⟩, [⟨.permission, "authorized representative", "sign amendment application", ["person's or representative's address changes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 9⟩, [⟨.permission, "authorized representative", "sign amendment application", ["county is added or deleted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 10⟩, [⟨.permission, "authorized representative", "sign amendment application", ["principal place of business address changes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 11⟩, [⟨.duty, "withdrawing person or legal representative", "submit statement of withdrawal, incapacity, or death", [], [], "", "", "Office of Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 12⟩, [⟨.effect, "amending assumed business name registration", "supersedes original on amended matters without renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 13⟩, [⟨.power, "Secretary of State", "designate new authorized representative by rule", ["representative withdraws and none timely appointed"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s648_029 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Secretary of State", "alter registration to reflect corporate change", ["corporation merges, changes name, or amends authority"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s648_051 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Secretary of State", "register assumed business name in application", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.prohibition, "Secretary of State", "register name not distinguishable on records", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "Secretary of State", "register assumed business name", ["applicant submits required affidavit of right"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a", some 3⟩, [⟨.procedure, "affidavit", "state affiant advised of false swearing penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 4⟩, [⟨.procedure, "affidavit", "state facts sworn to from personal knowledge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x10, "3/c/A", some 6⟩, [⟨.procedure, "affidavit", "state facts show vested right from prior use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c/B", some 7⟩, [⟨.procedure, "affidavit", "state facts show business will not cause confusion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 8⟩, [⟨.effect, "registration of assumed business name", "remains in effect until canceled", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s648_055 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Secretary of State", "cancel registration", ["only registrant is dissolved domestic corporation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Secretary of State", "cancel registration", ["foreign corporate registrant's authority withdrawn or revoked"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s648_057 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "registrant", "cancel assumed business name", [], [], "within 60 days after ceasing business", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.procedure, "registrant or authorized representative", "sign and deliver cancellation application for filing", [], [], "", "", "Office of the Secretary of State", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s648_061 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "nonresident or unauthorized foreign person", "deemed to appoint Secretary of State as agent", [], [], "", "", "ORS 648.010 applications", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s648_070 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "person serving process", "deliver copy in person or by certified mail", [], [], "", "", "Office of the Secretary of State", [], ""⟩,
        ⟨.effect, "service on Secretary of State", "valid personal service on nonresident", ["process mailed to defendant and compliance filed"], [], "", "", "", [], ""⟩,
        ⟨.right, "defendant persons", "30 days after mailing to appear and plead", [], [], "30 days after date of mailing", "", "", [], ""⟩,
        ⟨.exemption, "plaintiff", "exempt from mailing copies", ["personal service outside state effected"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s648_081 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.prohibition, "person", "procure or maintain registration by fraudulent means", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "register or use assumed name intending confusion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "non-entity person", "violates subsection (1) by using entity terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.permission, "foreign or domestic corporation", "register corporate name minus entity identifier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.permission, "foreign or domestic LLC", "register LLC name minus entity identifier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.permission, "foreign or domestic LP", "register LP name minus entity identifier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.permission, "foreign or domestic business trust", "register trust name minus entity identifier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.duty, "Secretary of State", "cancel conflicting assumed business name", ["judgment finding superior right submitted"], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "seek civil penalty under ORS 648.990", ["former registrant continues using canceled name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 7⟩, [⟨.right, "any person", "seek remedy under 646.638 or 647.107", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s648_115 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Secretary of State", "collect ORS 56.140 filing and service fees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "collect ORS 56.140 fees for copying or certifying", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s648_125 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "Secretary of State", "adopt rules for administration of chapter", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s648_135 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "person violating ORS 648.007", "lacks standing to maintain business cause of action", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person violating ORS 648.007", "cure standing incapacity by complying with 648.007", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section provisions", "do not extend statute of limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.right, "plaintiff", "recover $500 or actual costs to ascertain name", [], [], "", "greater of $500 or actual costs", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.effect, "chapter provisions", "do not abrogate unfair competition or trade names law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s648_990 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.penalty, "violator of chapter", "civil penalty not exceeding $100", [], [], "", "up to $100", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "penalty under section", "in addition to any other penalty", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s648_992 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.prohibition, "person", "sign false document for filing", ["knowing material falsity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.prohibition, "person", "sign document intending delivery for filing under chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.penalty, "person signing false document", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.effect, "section", "does not limit civil penalties or other remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s648_005, c_s648_007, c_s648_008, c_s648_010, c_s648_012, c_s648_014, c_s648_017, c_s648_018, c_s648_025, c_s648_029, c_s648_051, c_s648_055, c_s648_057, c_s648_061, c_s648_070, c_s648_081, c_s648_115, c_s648_125, c_s648_135, c_s648_990, c_s648_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s648_005, c_s648_007, c_s648_008, c_s648_010, c_s648_012, c_s648_014, c_s648_017, c_s648_018, c_s648_025, c_s648_029, c_s648_051, c_s648_055, c_s648_057, c_s648_061, c_s648_070, c_s648_081, c_s648_115, c_s648_125, c_s648_135, c_s648_990, c_s648_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T648.N0
