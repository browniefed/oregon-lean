import UsLaw.Kernel.Norm
import States.OR.Code.T690.S0

namespace States.OR.Rules.Code.T690.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T690.«s690.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T690.«s690.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T690.«s690.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T690.«s690.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T690.«s690.046»
noncomputable abbrev x5 : Sec := States.OR.Code.T690.«s690.047»
noncomputable abbrev x6 : Sec := States.OR.Code.T690.«s690.048»
noncomputable abbrev x7 : Sec := States.OR.Code.T690.«s690.055»
noncomputable abbrev x8 : Sec := States.OR.Code.T690.«s690.057»
noncomputable abbrev x9 : Sec := States.OR.Code.T690.«s690.065»
noncomputable abbrev x10 : Sec := States.OR.Code.T690.«s690.105»
noncomputable abbrev x11 : Sec := States.OR.Code.T690.«s690.107»
noncomputable abbrev x12 : Sec := States.OR.Code.T690.«s690.123»
noncomputable abbrev x13 : Sec := States.OR.Code.T690.«s690.155»
noncomputable abbrev x14 : Sec := States.OR.Code.T690.«s690.161»
noncomputable abbrev x15 : Sec := States.OR.Code.T690.«s690.165»
noncomputable abbrev x16 : Sec := States.OR.Code.T690.«s690.167»
noncomputable abbrev x17 : Sec := States.OR.Code.T690.«s690.175»
noncomputable abbrev x18 : Sec := States.OR.Code.T690.«s690.195»
noncomputable abbrev x19 : Sec := States.OR.Code.T690.«s690.205»
noncomputable abbrev x20 : Sec := States.OR.Code.T690.«s690.207»
noncomputable abbrev x21 : Sec := States.OR.Code.T690.«s690.225»
noncomputable abbrev x22 : Sec := States.OR.Code.T690.«s690.350»
noncomputable abbrev x23 : Sec := States.OR.Code.T690.«s690.360»
noncomputable abbrev x24 : Sec := States.OR.Code.T690.«s690.365»
noncomputable abbrev x25 : Sec := States.OR.Code.T690.«s690.370»
noncomputable abbrev x26 : Sec := States.OR.Code.T690.«s690.380»
noncomputable abbrev x27 : Sec := States.OR.Code.T690.«s690.385»
noncomputable abbrev x28 : Sec := States.OR.Code.T690.«s690.390»
noncomputable abbrev x29 : Sec := States.OR.Code.T690.«s690.401»
noncomputable abbrev x30 : Sec := States.OR.Code.T690.«s690.405»
noncomputable abbrev x31 : Sec := States.OR.Code.T690.«s690.407»
noncomputable abbrev x32 : Sec := States.OR.Code.T690.«s690.410»
noncomputable abbrev x33 : Sec := States.OR.Code.T690.«s690.992»

noncomputable def c_s690_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Authorization", "has meaning in ORS 676.562", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Barbering", "specified hair and scalp practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.definition, "Barbering", "shampooing, styling, cutting and conditioning hair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.definition, "Barbering", "applying hair tonics, dressings and rinses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.definition, "Barbering", "massaging scalp and applying facial preparations", [], ["galvanic or faradic appliances"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 5⟩, [⟨.definition, "Barbering", "shaving, trimming or cutting beard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 6⟩, [⟨.definition, "Certificate", "written authorization to perform field of practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.definition, "Cosmetology", "beautifying skin, nails and hair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 8⟩, [⟨.definition, "Demonstration permit", "authorization to practice, demonstrate and teach temporarily", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 9⟩, [⟨.definition, "Esthetics", "skin care or facial care practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 10⟩, [⟨.definition, "Esthetics", "cleansing, stimulating, manipulating or applying lotions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 11⟩, [⟨.definition, "Esthetics", "temporary removal of hair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/c", some 12⟩, [⟨.definition, "Esthetics", "makeup artistry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/d", some 13⟩, [⟨.definition, "Esthetics", "eyebrow and eyelash services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/e", some 14⟩, [⟨.definition, "Esthetics", "facial and body treatments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 15⟩, [⟨.definition, "Facility", "establishment providing services in field of practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 16⟩, [⟨.definition, "Field of practice", "cosmetology disciplines listed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/a", some 17⟩, [⟨.definition, "Field of practice", "barbering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/b", some 18⟩, [⟨.definition, "Field of practice", "esthetics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/c", some 19⟩, [⟨.definition, "Field of practice", "hair design", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/d", some 20⟩, [⟨.definition, "Field of practice", "nail technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/e", some 21⟩, [⟨.definition, "Field of practice", "natural hair care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 22⟩, [⟨.definition, "Freelance license", "authorization to practice away from facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 23⟩, [⟨.definition, "Hair design", "specified cosmetic hair practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10/a", some 24⟩, [⟨.definition, "Hair design", "shaving, trimming or cutting beard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10/b", some 25⟩, [⟨.definition, "Hair design", "styling, cutting, coloring or treating hair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10/c", some 26⟩, [⟨.definition, "Hair design", "massaging scalp and neck with hairwork", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 29⟩, [⟨.definition, "Independent contractor", "practitioner qualifying under ORS 670.600 independently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 30⟩, [⟨.definition, "License", "authorization to operate facility or freelance business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/a", some 32⟩, [⟨.definition, "Mechanical or electrical apparatus", "includes specified currents, light and microdermabrasion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/b", some 33⟩, [⟨.definition, "Mechanical or electrical apparatus", "excludes lasers, IPL or board-defined devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 34⟩, [⟨.definition, "Nail technology", "manicuring or pedicuring practices for cosmetic purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/a", some 35⟩, [⟨.definition, "Nail technology", "cutting, polishing, coloring or treating nails", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/b", some 36⟩, [⟨.definition, "Nail technology", "massaging or beautifying hands, feet, limbs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/c", some 37⟩, [⟨.definition, "Nail technology", "applying or removing artificial nails", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a", some 39⟩, [⟨.definition, "Natural hair care", "braiding, extending, wigs or conditioning hair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/A", some 40⟩, [⟨.definition, "Natural hair care", "braiding, locking, weaving or wrapping hair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/B", some 41⟩, [⟨.definition, "Natural hair care", "trimming synthetic fibers or weave extensions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/C", some 42⟩, [⟨.definition, "Natural hair care", "making customized wigs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/D", some 43⟩, [⟨.definition, "Natural hair care", "shampooing or conditioning hair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b", some 44⟩, [⟨.definition, "Natural hair care", "excludes chemical hair treatments or scissors", [], ["paragraph (a)(B)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 45⟩, [⟨.definition, "Practitioner", "person certified in field of practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 46⟩, [⟨.definition, "Registration", "authorization to operate as independent contractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 47⟩, [⟨.definition, "School", "educational establishment offering cosmetology study", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19", some 48⟩, [⟨.definition, "Temporary facility permit", "authorization to provide temporary facility services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 29, some 30, some 32, some 33, some 34, some 35, some 36, some 37, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48]⟩

noncomputable def c_s690_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "ORS 690.015", "establishes prohibitions for cosmetological fields", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 690.015", "subject to exemptions under ORS 690.025", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator of section", "penalties under ORS 690.992 and 676.612", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.prohibition, "person", "perform field services without active authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.prohibition, "person", "operate facility without license or permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.prohibition, "person", "perform field services outside facility", [], ["holds freelance license under ORS 690.123"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.prohibition, "person", "practice as independent contractor without authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 6⟩, [⟨.prohibition, "person", "advertise services without authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/f", some 7⟩, [⟨.prohibition, "person", "knowingly make false statement on application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/g", some 8⟩, [⟨.prohibition, "person", "allow unauthorized individual to perform services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/h", some 9⟩, [⟨.prohibition, "person", "sell or barter authorization document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/i", some 10⟩, [⟨.prohibition, "person", "purchase authorization document with practitioner intent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/j", some 11⟩, [⟨.prohibition, "person", "materially alter authorization document with fraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/k", some 12⟩, [⟨.prohibition, "person", "use fraudulently obtained or altered document", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s690_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.exemption, "uncompensated emergency or domestic service", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.exemption, "licensed health professionals within scope", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.exemption, "identified persons under licensed facility authority", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.exemption, "persons rendering emergency medical assistance", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.exemption, "pharmacists merchants demonstrators for sale", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 6⟩, [⟨.exemption, "military personnel on base; correctional personnel", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g", some 7⟩, [⟨.exemption, "persons styling hair or makeup for photograph", "u:product alters hair keratin", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/h", some 8⟩, [⟨.exemption, "persons styling hair or makeup for performance", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i", some 9⟩, [⟨.exemption, "student training under school faculty supervision", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j", some 10⟩, [⟨.exemption, "persons performing contactless airbrush spray tanning", "ORS 690.005 to 690.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 11⟩, [⟨.power, "Health Licensing Office", "exempt practitioners at charitable fundraising events", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Health Licensing Office", "evaluate each request on individual basis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 12⟩, [⟨.power, "Health Licensing Office", "disseminate sanitation hygiene guidelines for exemptions", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Health Licensing Office", "not required to adopt rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s690_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.procedure, "applicant", "apply in writing on approved form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "affirm accuracy of application information", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "include evidence establishing qualifications", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s690_046 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/a/A", some 2⟩, [⟨.duty, "applicant for certain fields", "complete board-adopted curriculum requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a/B", some 3⟩, [⟨.duty, "applicant for certain fields", "submit satisfactory evidence from school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 4⟩, [⟨.duty, "applicant", "pass board-approved certification examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 5⟩, [⟨.duty, "applicant", "pay applicable fees under ORS 676.576", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 6⟩, [⟨.duty, "applicant", "meet additional requirements imposed by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 7⟩, [⟨.power, "Health Licensing Office", "waive requirements and allow examination", ["conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x4, "2/a/A", some 9⟩, [⟨.duty, "Health Licensing Office", "determine applicant education substantially equivalent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a/B", some 10⟩, [⟨.duty, "applicant", "have active out-of-state authorization without discipline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/A", some 12⟩, [], true⟩,
    ⟨⟨x4, "2/b/A/i", some 13⟩, [⟨.duty, "evaluating school", "submit evidence applicant passed evaluation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/A/ii", some 14⟩, [⟨.duty, "evaluating school", "attest on form to prior training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/B", some 15⟩, [⟨.duty, "applicant", "obtain skills evaluation from school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 16⟩, [⟨.right, "certified hair designer or barber", "practice natural hair care", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s690_047 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Health Licensing Office", "issue specialty certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "applicant", "complete approved post-graduate education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "applicant", "pass approved examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "applicant", "pay applicable fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s690_048 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "issue certificate to qualifying applicant", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certificate", "prima facie evidence of practice right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "certificate", "show name number expiration field of practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "certificate", "indicate specialty certification on certificate", [], [], "", "", "", [], ""⟩,
        ⟨.power, "certificate", "define advanced services by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s690_055 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "natural person applicant", "be 18 years or older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "applicant", "comply with board health safety rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "applicant", "comply with applicable health safety laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.duty, "applicant", "pay applicable fees under ORS 676.576", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.duty, "entity applicant", "be formed operated under Oregon law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 6⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 7⟩, [⟨.duty, "temporary facility applicant", "operate facility for 30 days max", [], [], "", "30 consecutive calendar days", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 8⟩, [⟨.duty, "natural person temporary applicant", "be 18 years or older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 9⟩, [⟨.duty, "temporary facility applicant", "apply on prescribed forms prior opening", [], [], "prior to opening for business", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 10⟩, [⟨.duty, "temporary facility applicant", "comply with board health safety rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/e", some 11⟩, [⟨.duty, "temporary facility applicant", "comply with applicable health safety laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/f", some 12⟩, [⟨.duty, "temporary facility applicant", "pay applicable fees under ORS 676.576", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/g", some 13⟩, [⟨.duty, "entity temporary applicant", "be formed operated under Oregon law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 14⟩, [⟨.power, "Health Licensing Office", "adopt rules for section administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 15⟩, [⟨.right, "facility owner", "operate facility and advertise licensed services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s690_057 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "independent contractor applicant", "be 18 years or older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "independent contractor applicant", "comply with board health safety rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.duty, "independent contractor applicant", "comply with applicable health safety laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.duty, "independent contractor applicant", "pay applicable fees under ORS 676.576", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e", some 5⟩, [⟨.duty, "independent contractor applicant", "hold active certificate in good standing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 6⟩, [⟨.right, "registered independent contractor", "advertise and offer services in facility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s690_065 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Board of Cosmetology", "administer examinations at least monthly", [], [], "at least once monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Board of Cosmetology", "give qualified applicant examination notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "Board of Cosmetology", "determine examination subjects score and retaking qualifications", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s690_105 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "noncertified temporary practitioner", "obtain demonstration permit from office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.duty, "Health Licensing Office", "specify purpose on permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.duty, "Health Licensing Office", "specify permitted period not exceeding 30 days", [], [], "", "up to 30 days", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.duty, "Health Licensing Office", "specify time and place on permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 6⟩, [⟨.duty, "permit applicant", "apply to office for permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 7⟩, [⟨.duty, "permit applicant", "present evidence of active out-of-state license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 8⟩, [⟨.duty, "permit applicant", "describe purpose for permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/d", some 9⟩, [⟨.duty, "permit applicant", "pay applicable fees under ORS 676.576", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s690_107 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Board of Cosmetology", "adopt rules allowing provisional certificate performance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "Board of Cosmetology", "adopt provisional certificate issuance process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "Board of Cosmetology", "adopt practitioner supervision process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x11, "1/c/A", some 4⟩, [⟨.duty, "supervising practitioner", "held active certificate for five years", [], [], "", "5 years", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c/B", some 5⟩, [⟨.prohibition, "supervising practitioner", "be subject to pending disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 7⟩, [⟨.duty, "applicant for provisional certificate", "pay fee established under ORS 676.576", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 8⟩, [⟨.power, "Health Licensing Office", "issue provisional certificate", ["no school within 50 miles"], [], "", "50 miles", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 9⟩, [⟨.power, "Board of Cosmetology", "adopt provisional certificate renewal rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provisional certificate holder", "perform only in authorized field", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "provisional certificate holder", "hold provisional certificates in multiple fields", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [⟨.effect, "supervised experience hours", "credited toward certificate educational hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 11⟩, [⟨.prohibition, "Health Licensing Office", "require fee from supervising practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 12⟩, [⟨.power, "Board of Cosmetology", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s690_123 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Health Licensing Office", "issue freelance license to practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "freelance practitioner", "comply with safety infection control requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s690_155 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.establishment, "Board of Cosmetology", "seven members appointed by Governor", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint four active practitioner members", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "Governor", "appoint one hourly-based school representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.duty, "Governor", "appoint one proficiency-based school representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.duty, "Governor", "appoint one non-practitioner public member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 5⟩, [⟨.duty, "Governor", "appoint at least one school practitioner", [], [], "", "at least 1 member", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 6⟩, [⟨.duty, "board member", "serve four-year term at Governor pleasure", [], [], "", "4-year term", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor for unexpired term vacancy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board member", "hold office until successor qualifies", [], [], "", "", "", [], ""⟩,
        ⟨.right, "board member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "two-term member", "wait four years before reappointment", [], [], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [⟨.effect, "Health Licensing Office Director", "serve as nonvoting ex officio member", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s690_161 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "Board of Cosmetology", "convene curriculum requirements advisory committee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "advisory committee", "make recommendations to board on curriculum", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Board of Cosmetology", "consult with advisory committee before rulemaking", [], [], "prior to adopting rules", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s690_165 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "Board of Cosmetology", "determine qualification for certification examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "Board of Cosmetology", "administer approve or recognize certification examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Board of Cosmetology", "contract for examination administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.power, "Board of Cosmetology", "direct office to issue authorizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.power, "Board of Cosmetology", "adopt rules establishing standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.power, "Board of Cosmetology", "direct office to impose discipline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.power, "Board of Cosmetology", "do any act necessary and proper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 7⟩, [⟨.power, "Board of Cosmetology", "adopt rules prescribing professional conduct standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "9", some 8⟩, [⟨.power, "Board of Cosmetology", "consult with office about facility licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "10", some 9⟩, [⟨.power, "Board of Cosmetology", "direct office to approve school curriculum", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s690_167 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Health Licensing Office", "impose discipline at direction of board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s690_175 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Board of Cosmetology", "elect chairperson; prescribe procedural rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Board of Cosmetology", "meet at least once each year", [], [], "at least once annually", "", "", [], ""⟩,
        ⟨.effect, "majority of voting members", "constitutes quorum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.right, "board member", "receive compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s690_195 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "keep records of authorization proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "keep record of all complaints received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.right, "public", "inspect office records at reasonable times", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s690_205 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Board of Cosmetology", "adopt administrative and facility safety rules", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "infection control facility requirements", "subject to Oregon Health Authority approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.prohibition, "Board of Cosmetology", "prohibit domestic facility use meeting conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.procedure, "Board of Cosmetology", "adopt rules in accordance with ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s690_207 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "Health Licensing Office", "adopt rules under ORS 690.005-690.225", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s690_225 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "provide for inspection of facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "determine facility compliance during inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [⟨.prohibition, "Health Licensing Office", "inspect school unless commission requests assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [⟨.prohibition, "Health Licensing Office", "impose disciplinary action on a school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.other, "", "", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def c_s690_350 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.definition, "body piercing", "puncturing live body for permanent ornamentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.definition, "dermal implanting", "insertion of object under skin ornamentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a", some 3⟩, [⟨.definition, "earlobe piercing", "puncturing soft lower external ear ornamentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 4⟩, [⟨.definition, "earlobe piercing", "does not include ear cartilage puncturing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 5⟩, [⟨.definition, "electrolysis", "permanently removing hair using needle-conductor energy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 6⟩, [⟨.definition, "facility", "place of business providing field services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 7⟩, [], true⟩,
    ⟨⟨x22, "6/a", some 8⟩, [⟨.definition, "field of practice", "tattooing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/b", some 9⟩, [⟨.definition, "field of practice", "body piercing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/c", some 10⟩, [⟨.definition, "field of practice", "earlobe piercing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/d", some 11⟩, [⟨.definition, "field of practice", "electrolysis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/e", some 12⟩, [⟨.definition, "field of practice", "dermal implanting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/f", some 13⟩, [⟨.definition, "field of practice", "scarification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 14⟩, [], true⟩,
    ⟨⟨x22, "7/a", some 15⟩, [⟨.definition, "license", "authorization to perform field services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7/b", some 16⟩, [⟨.definition, "license", "authorization to operate facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "8", some 17⟩, [⟨.definition, "scarification", "injuring skin to produce permanent scar", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "9", some 18⟩, [⟨.definition, "tattooing", "marking skin with dyes for ornamentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "10", some 19⟩, [], true⟩,
    ⟨⟨x22, "10/a", some 20⟩, [⟨.definition, "temporary license", "temporary authorization to perform field services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "10/b", some 21⟩, [⟨.definition, "temporary license", "temporary authorization to operate facility", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s690_360 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.prohibition, "person", "perform or attempt services without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.prohibition, "person", "perform services outside licensed facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.prohibition, "person", "advertise services without field license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [⟨.prohibition, "person", "operate facility or advertise without facility license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e", some 5⟩, [⟨.prohibition, "person", "knowingly make false statement on application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/f", some 6⟩, [⟨.prohibition, "person", "allow unlicensed employee to perform services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/g", some 7⟩, [⟨.prohibition, "person", "sell, barter or offer license document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/h", some 8⟩, [⟨.prohibition, "person", "purchase license document with intent to use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/i", some 9⟩, [⟨.prohibition, "person", "materially alter license with fraudulent intent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/j", some 10⟩, [⟨.prohibition, "person", "use fraudulently obtained or altered license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 11⟩, [⟨.exemption, "other licensed persons", "ORS 690.350 to 690.410 do not interfere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 12⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 13⟩, [⟨.exemption, "student", "ORS 690.360(1)(a), (b), or (d)", ["under direct supervision of faculty"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 14⟩, [⟨.exemption, "individual", "ORS 690.360(1)(a), (b), or (d)", ["self-administering body piercing"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s690_365 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x24, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x24, "1/a/A/i", some 3⟩, [⟨.duty, "Health Licensing Office", "issue license to applicant", ["at least 18 years old"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a/A/ii", some 4⟩, [⟨.duty, "Health Licensing Office", "issue license to applicant", ["has high school diploma or equivalent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a/A/iii", some 5⟩, [⟨.duty, "Health Licensing Office", "issue license to applicant", ["completed approved education and training"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a/B", some 6⟩, [⟨.duty, "Health Licensing Office", "issue license to applicant", ["passed approved examination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a/C", some 7⟩, [⟨.duty, "Health Licensing Office", "issue license to applicant", ["pays applicable fees under ORS 676.576"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 8⟩, [⟨.power, "office", "issue temporary license by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 10⟩, [], true⟩,
    ⟨⟨x24, "2/a/A", some 11⟩, [⟨.duty, "office", "issue facility license", ["files prescribed application"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/B", some 12⟩, [⟨.duty, "office", "issue facility license", ["pays applicable fees under ORS 676.576"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/C", some 13⟩, [⟨.duty, "office", "issue facility license", ["complies with rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 14⟩, [⟨.duty, "office", "conduct periodic inspections of facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 15⟩, [⟨.duty, "facility licensee", "post license conspicuously on premises", [], [], "at all times", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/d", some 16⟩, [⟨.power, "office", "issue temporary facility license under rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s690_370 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "Health Licensing Office", "offer licensing examinations", [], [], "at least twice a year", "", "", [], ""⟩,
        ⟨.right, "applicant", "retake failed examination section under rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s690_380 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "licensee", "notify office in writing of address", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "keep license conspicuously posted", [], [], "at all times", "", "in place of business", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "office", "keep record of licensee business places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.permission, "office", "give notice by mail to address", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s690_385 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "licensee", "submit completed renewal application", [], [], "on or before expiration date", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.duty, "licensee", "submit renewal fee under ORS 676.576", [], [], "on or before expiration date", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.duty, "licensee", "submit evidence of required continuing education", [], [], "on or before expiration date", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 4⟩, [⟨.effect, "temporary license", "expires as established by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s690_390 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "require field instruments be sterilized", [], [], "", "", "under office rules", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "require sterilizing equipment, water, waste receptacle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "Health Licensing Office", "require practitioner keep case history cards", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s690_401 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.establishment, "Governor", "appoints Board of Electrologists and Body Art", [], [], "", "7 members", "Health Licensing Office", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.duty, "Governor", "appoint two licensed body art practitioners", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.duty, "Governor", "appoint one licensed electrologist", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.duty, "Governor", "appoint two licensed tattoo practitioners", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/d", some 5⟩, [⟨.duty, "Governor", "appoint one member licensed under 677/678/685", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/e", some 6⟩, [⟨.duty, "Governor", "appoint one public member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 7⟩, [⟨.duty, "board member", "be resident of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "term of office", "four years; serves at Governor's pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.duty, "Governor", "fill vacancies for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "member", "hold office until successor qualifies", [], [], "", "", "", [], ""⟩,
        ⟨.right, "member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "member", "wait four years after two terms", [], [], "after two consecutive full terms", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 8⟩, [⟨.duty, "board", "meet at least once per year", [], [], "at least once per year", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 9⟩, [⟨.right, "members", "compensation and reimbursement under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s690_405 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.duty, "Health Licensing Office", "determine qualifications, training and fitness of applicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.power, "Health Licensing Office", "adopt rules to administer statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.power, "Health Licensing Office", "issue, deny, revoke, suspend, renew licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [⟨.duty, "Health Licensing Office", "maintain public record of licensees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/e", some 5⟩, [⟨.power, "Health Licensing Office", "establish practice and responsibility standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/f", some 6⟩, [⟨.power, "Health Licensing Office", "select licensing examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/g", some 7⟩, [⟨.power, "Health Licensing Office", "provide for waivers of examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/h", some 8⟩, [⟨.power, "Health Licensing Office", "appoint representatives to conduct examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/i", some 9⟩, [⟨.power, "Health Licensing Office", "inspect facilities of service performers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/j", some 10⟩, [⟨.power, "Health Licensing Office", "issue temporary licenses to qualified applicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 11⟩, [⟨.duty, "office", "consult with Oregon Medical Board", [], [], "before adopting genital piercing/implant rules", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 12⟩, [⟨.permission, "office", "consult with Oregon Medical Board", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s690_407 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "Health Licensing Office", "impose discipline under ORS 676.612", [], [], "", "", "manner in ORS chapter 183", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s690_410 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "adopt minimum education and training standards", [], [], "", "", "in consultation with board", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.power, "office", "approve courses in field of practice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "course provider", "submit outline of instruction to departments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.duty, "schools", "comply with safety and infection rules", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "schools", "subject to inspection at office discretion", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s690_992 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.penalty, "violator of ORS 690.015", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.penalty, "violator of ORS 690.360", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s690_005, c_s690_015, c_s690_025, c_s690_035, c_s690_046, c_s690_047, c_s690_048, c_s690_055, c_s690_057, c_s690_065, c_s690_105, c_s690_107, c_s690_123, c_s690_155, c_s690_161, c_s690_165, c_s690_167, c_s690_175, c_s690_195, c_s690_205, c_s690_207, c_s690_225, c_s690_350, c_s690_360, c_s690_365, c_s690_370, c_s690_380, c_s690_385, c_s690_390, c_s690_401, c_s690_405, c_s690_407, c_s690_410, c_s690_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s690_005, c_s690_015, c_s690_025, c_s690_035, c_s690_046, c_s690_047, c_s690_048, c_s690_055, c_s690_057, c_s690_065, c_s690_105, c_s690_107, c_s690_123, c_s690_155, c_s690_161, c_s690_165, c_s690_167, c_s690_175, c_s690_195, c_s690_205, c_s690_207, c_s690_225, c_s690_350, c_s690_360, c_s690_365, c_s690_370, c_s690_380, c_s690_385, c_s690_390, c_s690_401, c_s690_405, c_s690_407, c_s690_410, c_s690_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T690.N0
