import UsLaw.Kernel.Norm
import States.OR.Code.T684.S0

namespace States.OR.Rules.Code.T684.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T684.«s684.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T684.«s684.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T684.«s684.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T684.«s684.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T684.«s684.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T684.«s684.035»
noncomputable abbrev x6 : Sec := States.OR.Code.T684.«s684.040»
noncomputable abbrev x7 : Sec := States.OR.Code.T684.«s684.050»
noncomputable abbrev x8 : Sec := States.OR.Code.T684.«s684.052»
noncomputable abbrev x9 : Sec := States.OR.Code.T684.«s684.054»
noncomputable abbrev x10 : Sec := States.OR.Code.T684.«s684.060»
noncomputable abbrev x11 : Sec := States.OR.Code.T684.«s684.090»
noncomputable abbrev x12 : Sec := States.OR.Code.T684.«s684.092»
noncomputable abbrev x13 : Sec := States.OR.Code.T684.«s684.094»
noncomputable abbrev x14 : Sec := States.OR.Code.T684.«s684.100»
noncomputable abbrev x15 : Sec := States.OR.Code.T684.«s684.105»
noncomputable abbrev x16 : Sec := States.OR.Code.T684.«s684.107»
noncomputable abbrev x17 : Sec := States.OR.Code.T684.«s684.112»
noncomputable abbrev x18 : Sec := States.OR.Code.T684.«s684.130»
noncomputable abbrev x19 : Sec := States.OR.Code.T684.«s684.140»
noncomputable abbrev x20 : Sec := States.OR.Code.T684.«s684.150»
noncomputable abbrev x21 : Sec := States.OR.Code.T684.«s684.155»
noncomputable abbrev x22 : Sec := States.OR.Code.T684.«s684.156»
noncomputable abbrev x23 : Sec := States.OR.Code.T684.«s684.160»
noncomputable abbrev x24 : Sec := States.OR.Code.T684.«s684.171»
noncomputable abbrev x25 : Sec := States.OR.Code.T684.«s684.185»
noncomputable abbrev x26 : Sec := States.OR.Code.T684.«s684.190»
noncomputable abbrev x27 : Sec := States.OR.Code.T684.«s684.200»
noncomputable abbrev x28 : Sec := States.OR.Code.T684.«s684.990»

noncomputable def c_s684_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Active senior", "licensee aged 60 with 25 years practice", [], [], "", "60 years; 25 years", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x0, "2", some 4⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 5⟩, [⟨.definition, "Chiropractic", "manual adjustment of articulations and physical therapies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 6⟩, [⟨.definition, "Chiropractic", "diagnosis, treatment, and structural functional maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 7⟩, [⟨.definition, "Chiropractic physician", "person licensed as attending physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 8⟩, [⟨.definition, "Drugs", "substances for disease diagnosis, cure, or prevention", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 9⟩, [⟨.definition, "Minor surgery", "repair of superficial lacerations and superficial removals", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s684_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.prohibition, "unlicensed person", "practice or attempt chiropractic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.prohibition, "unlicensed person", "buy sell or fraudulently obtain diploma", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.prohibition, "unlicensed person", "use chiropractic titles without compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.prohibition, "unlicensed person", "place door sign displaying chiropractic titles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 5⟩, [⟨.effect, "fraudulently obtained title display", "prima facie evidence of fraudulent practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.prohibition, "chiropractic practitioner", "prescribe drugs, practice optometry or major surgery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s684_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "person practicing chiropractic", "obtain and maintain active license", [], ["ORS 684.107"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "chiropractic student", "exempt from active license requirement", ["authorized clinical studies under supervision"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s684_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "licensed chiropractic physician", "administer authorized anesthetics, antiseptics, and Roentgen substances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.prohibition, "chiropractic physician", "administer substance by skin penetration therapeutically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.permission, "licensed chiropractic physician", "accept referral from ORS chapter 686 practitioner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensed chiropractic physician", "render care in writing under chapter 686", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a", some 4⟩, [⟨.exemption, "licensed chiropractic physician", "provide emergency first aid and oxygen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 5⟩, [⟨.prohibition, "person", "administer emergency oxygen without training", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Chiropractic Examiners", "adopt oxygen training rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/c", some 6⟩, [⟨.definition, "emergency oxygen", "oxygen delivered at FDA regulated flow rate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6]⟩

noncomputable def c_s684_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "chiropractic physician", "observe contagious disease regulations; sign vital reports", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s684_035 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "ORS chapter 684", "does not interfere with other healing methods", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s684_040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "applicant for chiropractic license", "apply on form prescribed by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "applicant for chiropractic license", "pay nonrefundable application fee set by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "applicant for chiropractic license", "pay criminal records check fee by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 4⟩, [⟨.duty, "applicant", "furnish satisfactory evidence of good character", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 5⟩, [⟨.duty, "applicant", "furnish certificate of proficiency in fundamental sciences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 6⟩, [⟨.duty, "applicant", "furnish evidence of two years liberal arts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 7⟩, [⟨.duty, "applicant", "furnish diploma, transcript, or graduation documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/e", some 8⟩, [⟨.duty, "applicant", "furnish statement of other healthcare provider licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 9⟩, [⟨.effect, "applicant", "meets educational requirements via equivalent military training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 10⟩, [⟨.power, "State Board of Chiropractic Examiners", "waive two-year liberal arts study requirement", ["applicant licensed and practiced in another state"], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "pass examination under 684.050 or 684.052", ["two-year study requirement waived"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s684_050 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "State Board of Chiropractic Examiners", "conduct examinations by most practicable method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "State Board of Chiropractic Examiners", "give examination on subsection 3 subjects", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Chiropractic Examiners", "determine passing score", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Chiropractic Examiners", "give credit for passed sections", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Chiropractic Examiners", "authorize retake upon fee payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 3⟩, [⟨.effect, "minimum educational requirements", "include specified basic science subjects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 4⟩, [⟨.effect, "minimum educational requirements", "include specified clinical subjects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 5⟩, [⟨.power, "board", "require other subjects", [], ["internal medicine and major surgery"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 6⟩, [⟨.prohibition, "approved chiropractic college", "offer fewer than 4,200 academic hours", [], [], "", "4,200 hours", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 7⟩, [⟨.power, "board", "recognize national chiropractic testing agency grades", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s684_052 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "State Board of Chiropractic Examiners", "accept passing grade on national test", ["test no less strict than 684.050"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s684_054 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "State Board of Chiropractic Examiners", "license applicant upon compliance and fee payment", [], ["grounds specified in ORS 684.100"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "chiropractic physician", "promptly notify board of address change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "board", "certify chiropractic assistant upon fee payment", ["standards met under ORS 684.155"], [], "", "", "", [], ""⟩,
        ⟨.permission, "chiropractic assistant certificate", "be renewed annually upon fee payment", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s684_060 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "State Board of Chiropractic Examiners", "issue reciprocal license without examination", ["qualifications equal", "requirements met", "fee paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "board", "fix minimum years of out-of-state practice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s684_090 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "person practicing chiropractic", "pay annual registration fee", [], [], "on or before annual renewal date", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "annual registration fee", "capped at 75% for active seniors", [], [], "", "75 percent", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "board", "mail notice of renewal requirements to licensees", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.effect, "annual registration fee", "payable only by specified payment methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.effect, "license or certificate", "expires 30 days after renewal date", ["failure to pay fee or show compliance"], [], "30 days after renewal date", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/a", some 6⟩, [], true⟩,
    ⟨⟨x11, "6/a/A", some 7⟩, [⟨.duty, "licensee", "apply in writing and pay late fee", ["late renewal of license or certificate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/a/B", some 8⟩, [⟨.duty, "licensee", "show compliance with or exemption from 684.092", ["late renewal of license or certificate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/b", some 9⟩, [⟨.exemption, "licensee", "examination for reissuance of license", ["pays fee and complies within 12 months"], [], "within 12 months of expiration", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s684_092 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "chiropractic physician", "verify approved continuing education and pain program", [], ["subsection 3", "documentation within previous 36 months"], "when submitting annual fee", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.effect, "pain management program", "one-hour approved program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.effect, "pain management program", "equivalent program determined by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 4⟩, [⟨.duty, "active chiropractic physician", "verify at least 20 hours continuing education", [], [], "previous 12-month period", "at least 20 hours", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 5⟩, [⟨.duty, "active senior", "verify at least six hours continuing education", [], [], "previous 12-month period", "at least 6 hours", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [⟨.power, "State Board of Chiropractic Examiners", "exempt physician from continuing education requirements", ["unusual circumstances or no approved program"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s684_094 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "State Board of Chiropractic Examiners", "require applicant proof of course compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "board", "approve qualifying continuing education programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "board", "periodically review and withdraw noncompliant program approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s684_100 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "State Board of Chiropractic Examiners", "refuse license or discipline person", ["grounds under 1/a to 1/u"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.other, "board", "ground: fraud or misrepresentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.other, "board", "ground: practice under false or assumed name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.other, "board", "ground: impersonation of another practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.other, "board", "ground: conviction of moral turpitude offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 5⟩, [⟨.other, "board", "ground: impairment under ORS 676.303", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x14, "1/f/A", some 7⟩, [⟨.other, "board", "ground: unethical conduct or danger to health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/f/B", some 8⟩, [⟨.other, "board", "ground: unnecessary tests, treatments, or substandard care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/f/C", some 9⟩, [⟨.other, "board", "ground: gross or repeated malpractice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/g", some 10⟩, [⟨.other, "board", "ground: failure to notify practice location change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/h", some 11⟩, [⟨.other, "board", "ground: claiming permanent cure of incurable condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/i", some 12⟩, [⟨.other, "board", "ground: untruthful or misleading advertising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/j", some 13⟩, [⟨.other, "board", "ground: unproven superiority advertising for modalities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/k", some 14⟩, [⟨.other, "board", "ground: allowing another to use license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/L", some 15⟩, [⟨.other, "board", "ground: unproven advertising claiming superior skill", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/m", some 16⟩, [⟨.other, "board", "ground: aiding unlicensed practice of healing arts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/n", some 17⟩, [⟨.other, "board", "ground: commercial exploitation using professional titles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/o", some 18⟩, [⟨.other, "board", "ground: advertising treatment by secret formula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/p", some 19⟩, [⟨.other, "board", "ground: violation of chapter or rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/q", some 20⟩, [⟨.other, "board", "ground: gross incompetency or gross negligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/r", some 21⟩, [⟨.other, "board", "ground: out-of-state license suspension or revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/s", some 22⟩, [⟨.other, "board", "ground: failure to give closure notice or access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/t", some 23⟩, [⟨.other, "board", "ground: other healthcare license suspension or revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/u", some 24⟩, [⟨.other, "board", "ground: court or administrative finding of wrongdoing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 25⟩, [⟨.power, "board", "restore license by majority vote", [], [], "two years or more after refusal", "", "", [], ""⟩,
        ⟨.duty, "restored licensee", "pay annual fee plus one-half thereof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 26⟩, [⟨.power, "board", "suspend license without hearing", ["continuation poses serious public danger"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "institute hearing proceedings simultaneously with suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 27⟩, [⟨.power, "board", "suspend or revoke license", ["physician refuses informal interview"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 28⟩, [⟨.power, "board", "request licensed chiropractor to assist with examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 29⟩, [⟨.power, "board", "order competency examination and investigate complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 30⟩, [], true⟩,
    ⟨⟨x14, "7/a", some 31⟩, [], true⟩,
    ⟨⟨x14, "7/a/A", some 32⟩, [⟨.power, "board", "cause competency examination of chiropractic physician", ["reasonable cause regarding skill and safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/a/B", some 33⟩, [⟨.power, "board", "require fingerprints and data for background check", ["reasonable cause regarding skill and safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b", some 34⟩, [], true⟩,
    ⟨⟨x14, "7/b/A", some 35⟩, [⟨.power, "board", "cause competency examination of therapy provider", ["reasonable cause regarding skill and safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b/B", some 36⟩, [⟨.power, "board", "require fingerprints and data for background check", ["reasonable cause regarding skill and safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 37⟩, [⟨.effect, "refusal to take exam or submit data", "grounds for disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 38⟩, [], true⟩,
    ⟨⟨x14, "9/a", some 39⟩, [⟨.power, "board", "suspend judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/b", some 40⟩, [⟨.power, "board", "place person on probation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/c", some 41⟩, [⟨.power, "board", "suspend chiropractic license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/d", some 42⟩, [⟨.power, "board", "revoke chiropractic license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/e", some 43⟩, [⟨.power, "board", "place limitations on chiropractic license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/f", some 44⟩, [⟨.penalty, "board", "civil penalty not to exceed $10,000", [], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/g", some 45⟩, [⟨.power, "board", "take other disciplinary action including costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10/a", some 47⟩, [⟨.effect, "obtained information", "confidential under ORS 676.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10/b", some 48⟩, [⟨.exemption, "reporting person", "civil damages liability", ["reports provided in good faith"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 47, some 48]⟩

noncomputable def c_s684_105 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "State Board of Chiropractic Examiners", "accord opportunity for hearing under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "board orders", "subject to judicial review under ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s684_107 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.exemption, "out-of-state licensed chiropractor", "licensure requirement under ORS 684.020", ["temporary assignment 15 days or less", "actively practicing in home state"], [], "not to exceed 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s684_112 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "dual-licensed licensee", "maintain specified records and procedures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "dual-licensed licensee", "submit complaint records to board on request", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s684_130 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.establishment, "State Board of Chiropractic Examiners", "seven members appointed by Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "all board members", "be residents of Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.effect, "five board members", "must be chiropractors", [], [], "", "5 members", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.effect, "two board members", "must be public non-chiropractors", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 4⟩, [⟨.power, "Governor", "select chiropractor members from nominee list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 5⟩, [⟨.duty, "chiropractor board members", "have practiced in state for five years", [], [], "5 years prior to appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x18, "2/c/A", some 7⟩, [⟨.duty, "Governor", "strive to balance geographic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c/B", some 8⟩, [⟨.duty, "Governor", "strive to balance ethnic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 10⟩, [⟨.power, "Governor", "appoint board members to three-year terms", [], [], "three-year term", "", "", [], ""⟩,
        ⟨.duty, "Governor", "stagger terms so maximum three end yearly", [], [], "", "no more than 3 terms", "", [], ""⟩,
        ⟨.power, "Governor", "appoint immediate replacement for unexpired vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 11⟩, [], true⟩,
    ⟨⟨x18, "3/b/A", some 12⟩, [⟨.duty, "board member", "be removed immediately if nonresident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b/B", some 13⟩, [⟨.duty, "board member", "be removed immediately for three unexcused absences", [], [], "", "3 consecutive meetings", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b/C", some 14⟩, [⟨.duty, "board member", "be removed immediately if no longer licensed", ["appointed to serve as chiropractor"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s684_140 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "State Board of Chiropractic Examiners", "annually elect officers from membership", [], [], "annually", "", "", [], ""⟩,
        ⟨.duty, "executive director of board", "keep public record of proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s684_150 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "State Board of Chiropractic Examiners", "adopt seal for licenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Chiropractic Examiners", "adopt rules for administration", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Chiropractic Examiners", "investigate complaints, administer oaths, and subpoena", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Chiropractic Examiners", "take testimony regarding duties and administration", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of board", "constitutes quorum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "board", "meet as board of examiners", [], [], "January and July each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "board", "adopt schedule of minimum educational requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s684_155 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.power, "State Board of Chiropractic Examiners", "adopt rules for qualification standards and tests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.power, "State Board of Chiropractic Examiners", "adopt rules to enforce chapter and supervise practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.power, "State Board of Chiropractic Examiners", "adopt rules for certifying chiropractic assistants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.power, "State Board of Chiropractic Examiners", "adopt rules for use of ancillary personnel", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "ancillary personnel", "personnel directed to carry out physician orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 5⟩, [⟨.power, "State Board of Chiropractic Examiners", "issue, deny, suspend, revoke licenses, assess costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 6⟩, [⟨.power, "State Board of Chiropractic Examiners", "institute injunction proceedings against unlawful practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 7⟩, [⟨.power, "State Board of Chiropractic Examiners", "make personnel and facilities available to other bodies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 8⟩, [⟨.power, "State Board of Chiropractic Examiners", "determine acceptable chiropractic schools and approve training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 9⟩, [⟨.power, "State Board of Chiropractic Examiners", "prescribe time, place, method, scope of examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 10⟩, [⟨.power, "State Board of Chiropractic Examiners", "prescribe forms, require photographs and personal history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 11⟩, [⟨.power, "State Board of Chiropractic Examiners", "require fingerprinting for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "9", some 12⟩, [⟨.power, "State Board of Chiropractic Examiners", "administer oaths, issue subpoenas, hold hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "10", some 13⟩, [⟨.power, "State Board of Chiropractic Examiners", "establish specialty certificate requirements and adopt rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s684_156 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "State Board of Chiropractic Examiners", "retains jurisdiction despite license lapse or surrender", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s684_160 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.right, "board member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Chiropractic Examiners", "provide by rule for greater compensation rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.appropriation, "State Board of Chiropractic Examiners Account", "pay board per diem, mileage, incidental expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s684_171 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.establishment, "General Fund in State Treasury", "State Board of Chiropractic Examiners Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys received by board", "continuously appropriated for chapter, ORS 676.850, 676.860", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s684_185 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "State Board of Chiropractic Examiners", "appoint and form peer review committees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "peer review committee", "evaluate complaints and report to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "State Board of Chiropractic Examiners", "appoint active practitioners with 5+ years practice", [], [], "", "at least 4 votes", "", [], ""⟩,
        ⟨.duty, "State Board of Chiropractic Examiners", "appoint representative members for 3-year terms", [], [], "", "max 2 consecutive terms", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.procedure, "peer review process", "governed by board rules under ORS chapter 183", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Chiropractic Examiners", "provide appropriate training for committee members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.effect, "peer review committee members", "agents of state board under ORS 30.260-30.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.prohibition, "peer review committee", "replace independent medical examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.duty, "peer review committee", "conduct investigation upon receipt of complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 6⟩, [⟨.effect, "information provided to committee", "confidential and inadmissible in judicial proceedings", [], ["peer review report disclosure", "ORS 676.175"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 7⟩, [⟨.exemption, "person reporting in good faith", "civil damages action for providing information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s684_190 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "district attorneys", "prosecute persons charged with violating chapter", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "executive director of board", "aid district attorneys in chapter enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "justice courts", "concurrent jurisdiction with circuit courts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s684_200 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "licensee", "report suspected violation or prohibited conduct", [], ["confidentiality or health information laws prohibit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.permission, "any person", "report suspected violation to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [⟨.effect, "report information", "confidential and exempt from public disclosure", [], ["board considers necessary for enforcement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 4⟩, [⟨.exemption, "person reporting in good faith", "civil damages action for providing information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s684_990 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.penalty, "violator of ORS 684.020 (1)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s684_010, c_s684_015, c_s684_020, c_s684_025, c_s684_030, c_s684_035, c_s684_040, c_s684_050, c_s684_052, c_s684_054, c_s684_060, c_s684_090, c_s684_092, c_s684_094, c_s684_100, c_s684_105, c_s684_107, c_s684_112, c_s684_130, c_s684_140, c_s684_150, c_s684_155, c_s684_156, c_s684_160, c_s684_171, c_s684_185, c_s684_190, c_s684_200, c_s684_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s684_010, c_s684_015, c_s684_020, c_s684_025, c_s684_030, c_s684_035, c_s684_040, c_s684_050, c_s684_052, c_s684_054, c_s684_060, c_s684_090, c_s684_092, c_s684_094, c_s684_100, c_s684_105, c_s684_107, c_s684_112, c_s684_130, c_s684_140, c_s684_150, c_s684_155, c_s684_156, c_s684_160, c_s684_171, c_s684_185, c_s684_190, c_s684_200, c_s684_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T684.N0
