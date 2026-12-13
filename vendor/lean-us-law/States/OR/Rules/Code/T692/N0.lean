import UsLaw.Kernel.Norm
import States.OR.Code.T692.S0

namespace States.OR.Rules.Code.T692.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T692.«s692.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T692.«s692.025»
noncomputable abbrev x2 : Sec := States.OR.Code.T692.«s692.040»
noncomputable abbrev x3 : Sec := States.OR.Code.T692.«s692.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T692.«s692.070»
noncomputable abbrev x5 : Sec := States.OR.Code.T692.«s692.105»
noncomputable abbrev x6 : Sec := States.OR.Code.T692.«s692.130»
noncomputable abbrev x7 : Sec := States.OR.Code.T692.«s692.140»
noncomputable abbrev x8 : Sec := States.OR.Code.T692.«s692.143»
noncomputable abbrev x9 : Sec := States.OR.Code.T692.«s692.146»
noncomputable abbrev x10 : Sec := States.OR.Code.T692.«s692.148»
noncomputable abbrev x11 : Sec := States.OR.Code.T692.«s692.160»
noncomputable abbrev x12 : Sec := States.OR.Code.T692.«s692.170»
noncomputable abbrev x13 : Sec := States.OR.Code.T692.«s692.180»
noncomputable abbrev x14 : Sec := States.OR.Code.T692.«s692.190»
noncomputable abbrev x15 : Sec := States.OR.Code.T692.«s692.230»
noncomputable abbrev x16 : Sec := States.OR.Code.T692.«s692.265»
noncomputable abbrev x17 : Sec := States.OR.Code.T692.«s692.270»
noncomputable abbrev x18 : Sec := States.OR.Code.T692.«s692.275»
noncomputable abbrev x19 : Sec := States.OR.Code.T692.«s692.280»
noncomputable abbrev x20 : Sec := States.OR.Code.T692.«s692.300»
noncomputable abbrev x21 : Sec := States.OR.Code.T692.«s692.310»
noncomputable abbrev x22 : Sec := States.OR.Code.T692.«s692.320»
noncomputable abbrev x23 : Sec := States.OR.Code.T692.«s692.330»
noncomputable abbrev x24 : Sec := States.OR.Code.T692.«s692.350»
noncomputable abbrev x25 : Sec := States.OR.Code.T692.«s692.375»
noncomputable abbrev x26 : Sec := States.OR.Code.T692.«s692.380»
noncomputable abbrev x27 : Sec := States.OR.Code.T692.«s692.385»
noncomputable abbrev x28 : Sec := States.OR.Code.T692.«s692.400»
noncomputable abbrev x29 : Sec := States.OR.Code.T692.«s692.405»
noncomputable abbrev x30 : Sec := States.OR.Code.T692.«s692.410»
noncomputable abbrev x31 : Sec := States.OR.Code.T692.«s692.415»
noncomputable abbrev x32 : Sec := States.OR.Code.T692.«s692.990»

noncomputable def c_s692_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Alkaline hydrolysis", "dissolution chamber reduction of human remains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Board", "State Mortuary and Cemetery Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Cemetery", "place dedicated for cemetery purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "burial park", "earth interments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "mausoleum", "crypt interments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 5⟩, [⟨.definition, "columbarium", "permanent interments of cremated/reduced remains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d", some 6⟩, [⟨.definition, "scattering garden", "area for memorial of cremated/reduced remains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e", some 7⟩, [⟨.definition, "cenotaph", "area to honor person interred elsewhere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 8⟩, [⟨.definition, "Exempt operating cemetery", "operating cemetery with 10 or fewer interments", [], [], "", "10 or fewer", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 9⟩, [⟨.definition, "Final disposition", "authorized burial, interment, cremation, dissolution, reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 10⟩, [⟨.definition, "Holding room", "licensed facility room for dead body storage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 11⟩, [⟨.definition, "Immediate disposition company", "licensed non-funeral business for immediate final disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 12⟩, [⟨.definition, "Natural organic reduction", "contained accelerated conversion of remains to soil", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 13⟩, [⟨.definition, "Operating cemetery", "cemetery performing interments or with fiduciary duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/a", some 14⟩, [], false⟩,
    ⟨⟨x0, "9/b", some 15⟩, [], false⟩,
    ⟨⟨x0, "9/c", some 16⟩, [], false⟩,
    ⟨⟨x0, "10", some 17⟩, [⟨.definition, "Reduced remains", "remains of human body after reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 18⟩, [⟨.definition, "Reduction", "alkaline hydrolysis, natural organic reduction, or disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 19⟩, [⟨.definition, "Rental cover", "casket-like partial enclosure used for viewing", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s692_025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "individual", "practice as funeral service practitioner", [], ["licensed under ORS 692.045"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "individual", "practice as embalmer", [], ["licensed under ORS 692.105"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.prohibition, "individual", "practice as death care consultant", [], ["licensed under ORS 692.143"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 5⟩, [⟨.prohibition, "person", "operate funeral establishment", [], ["meets subsection 4 requirements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 6⟩, [⟨.duty, "funeral establishment", "be licensed under ORS 692.146", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 7⟩, [⟨.duty, "funeral establishment", "be operated by funeral service practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/c", some 8⟩, [⟨.duty, "funeral establishment", "have embalming or holding room facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/d", some 9⟩, [⟨.duty, "funeral establishment", "have access to refrigeration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 10⟩, [⟨.prohibition, "person", "operate immediate disposition company", [], ["meets subsection 5 requirements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/a", some 11⟩, [⟨.duty, "immediate disposition company", "be licensed at a fixed location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/b", some 12⟩, [⟨.duty, "immediate disposition company", "be operated by licensed practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 13⟩, [⟨.prohibition, "person or municipality", "conduct operating cemetery business", [], ["received certificate under ORS 692.275"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 14⟩, [⟨.prohibition, "person", "operate crematorium", [], ["meets requirements of ORS 692.275"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 15⟩, [⟨.prohibition, "person", "operate alternative disposition facility", [], ["meets requirements of ORS 692.275"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 16⟩, [⟨.duty, "applicant or principal", "consent to background check", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s692_040 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "approved educational or medical institutions", "chapter does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "religious sects' customs or rites", "chapter does not apply", [], ["burial or disposition of dead"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.exemption, "body transporter under agreement", "chapter does not apply", ["not otherwise engaged in practices"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.exemption, "interstate body transporter under agreement", "chapter does not apply", ["not otherwise engaged in practices"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s692_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "issue funeral service practitioner license", ["meets requirements of subsection 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "individual", "apply on board application form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "individual", "pass board examination under ORS 692.070", [], [], "after applying for license", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "individual", "complete trainee training under ORS 692.190", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.prohibition, "individual", "take examination under ORS 692.070", [], ["provided written evidence of associate degree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.effect, "applicant", "satisfies subsection (1)(c) or (2)", ["equivalent military training or experience"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 6⟩, [⟨.effect, "four-year experienced practitioner", "deemed to meet educational requirement", ["in good standing", "4 years experience"], [], "", "4 years experience", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s692_070 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "offer examination for funeral practitioner license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "State Mortuary and Cemetery Board", "test applicants on dead body laws, benefits", [], [], "", "", "minimum exam scope", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "State Mortuary and Cemetery Board", "make examination schedule publicly available", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Mortuary and Cemetery Board", "send examination schedule to each applicant", [], [], "at least 10 days before", "", "", [], ""⟩,
        ⟨.duty, "State Mortuary and Cemetery Board", "denote time and place of examination", [], [], "", "", "examination schedule", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s692_105 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "issue embalmer license to qualified individual", ["applicant 18 or older", "meets qualifications"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "applicant for embalmer license", "apply on application form provided by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 3⟩, [⟨.duty, "applicant for embalmer license", "complete training under ORS 692.190", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 4⟩, [⟨.duty, "applicant for embalmer license", "provide written evidence of accredited graduation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 5⟩, [⟨.duty, "applicant for embalmer license", "pass ORS 692.130 exam or National Exam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/d", some 6⟩, [⟨.duty, "applicant for embalmer license", "demonstrate state law knowledge on exam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 7⟩, [⟨.power, "State Mortuary and Cemetery Board", "examine individual under ORS 692.130", ["graduated", "no evidence National Exam passed"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Mortuary and Cemetery Board", "issue embalmer license", [], ["training under ORS 692.190 completed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 8⟩, [⟨.effect, "military experience equivalent to required experience", "satisfies subsection (3)(a) requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s692_130 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "offer examination for embalmer license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "State Mortuary and Cemetery Board", "make examination schedule publicly available", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Mortuary and Cemetery Board", "send examination schedule to each applicant", [], [], "at least 10 days before", "", "", [], ""⟩,
        ⟨.duty, "State Mortuary and Cemetery Board", "denote time and place on schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "State Mortuary and Cemetery Board", "specify examination material for embalmer license", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Mortuary and Cemetery Board", "require inclusion of questions from Conference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "State Mortuary and Cemetery Board", "adopt rules for minimum performance and reexamination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s692_140 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "issue license or register trainee by reciprocity", ["fulfilled subsection (2)", "demonstrated requisite qualifications"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.duty, "applicant under this section", "apply on board-provided form with attachments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x7, "2/a/A", some 5⟩, [⟨.duty, "applicant under this section", "prove current or prior out-of-state authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/B", some 6⟩, [⟨.duty, "applicant under this section", "prove good standing in authorized state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 7⟩, [⟨.duty, "applicant under this section", "pay initial reciprocity licensing fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s692_143 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "State Mortuary and Cemetery Board", "issue death care consultant license", ["meets paragraphs (1) to (4)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "applicant for death care consultant", "apply on application form provided by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "applicant for death care consultant", "pass examination on dead body laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "applicant for death care consultant", "pay fees required by board rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "applicant for death care consultant", "meet other board requirements established by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s692_146 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "issue license to establishment or company", ["operator applies on board form", "fee paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.duty, "applicant", "disclose name and address of entity", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.duty, "applicant", "disclose establishment operated by licensed practitioner", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.duty, "applicant", "disclose company operated by licensed practitioner", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 5⟩, [⟨.effect, "each branch of establishment or company", "is separate establishment licensed at fixed place", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s692_148 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "funeral establishment or immediate disposition company", "apply to board for new license", ["principals change"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.duty, "licensee, registrant or certificate holder", "apply for reissued license, certificate, registration", ["name of person changes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.duty, "licensee, registrant or certificate holder", "apply for reissued license, certificate, registration", ["location of entity changes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.duty, "licensee, registrant or certificate holder", "apply for reissued license, certificate, registration", ["registered trainee transfers supervisors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/d", some 5⟩, [⟨.duty, "licensee, registrant or certificate holder", "apply for reissued license, certificate, registration", ["original is lost or destroyed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/e", some 6⟩, [⟨.duty, "licensee, registrant or certificate holder", "apply for reissued license, certificate, registration", ["holder obtains another license or certificate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 7⟩, [⟨.duty, "applicant for reissuance", "include payment of established fee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Mortuary and Cemetery Board", "reissue license, certificate or registration", ["application and fee received"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s692_160 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge application fees for licenses and registrations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge license and certificate renewal fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge practitioner, embalmer, consultant renewal fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge combination practitioner and embalmer renewal fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge trainee registration renewal fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/f", some 6⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge examination fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/g", some 7⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge cemetery certificate renewal fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/h", some 8⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge reinstatement fee for lapsed credential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/i", some 9⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge fee for reissuing license or certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/j", some 10⟩, [⟨.power, "State Mortuary and Cemetery Board", "charge fees for copying records and postage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 11⟩, [⟨.effect, "practitioner, embalmer and consultant licenses", "expire January 1 in even-numbered years", [], ["date specified by board rule"], "", "", "", [], ""⟩,
        ⟨.effect, "establishment, disposition, cemetery, crematorium credentials", "expire January 1 in odd-numbered years", [], ["date specified by board rule"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 12⟩, [⟨.duty, "State Mortuary and Cemetery Board", "mail renewal notice to licensee or holder", [], [], "at least 60 days before", "", "", [], ""⟩,
        ⟨.power, "State Mortuary and Cemetery Board", "impose continuing education for relicensure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 13⟩, [⟨.effect, "fees and charges under section", "shall not exceed regulatory administration cost", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s692_170 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "State Mortuary and Cemetery Board", "reinstate lapsed license or reregister trainee", ["timely application", "all fees paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "licensee or trainee", "apply for reinstatement or reregistration", [], [], "within 90 days after lapse", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "licensee or trainee", "pay all fees owing and reinstatement fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.duty, "State Mortuary and Cemetery Board", "send notice of lapse to credential holder", [], [], "", "", "registered or certified mail", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s692_180 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.prohibition, "applicant or regulated person", "misrepresent in business conduct or obtaining license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.prohibition, "applicant or regulated person", "engage in fraudulent or dishonest related conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.prohibition, "applicant or regulated person", "solicit human remains before or after death", [], ["paragraphs (A) or (B)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c/A", some 4⟩, [⟨.exemption, "applicant or regulated person", "solicitation permissible under ORS 97.923 to 97.949", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c/B", some 5⟩, [⟨.exemption, "applicant or regulated person", "funded prearranged funeral or cemetery merchandise sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 6⟩, [⟨.prohibition, "applicant or regulated person", "offensive treatment or unlawful disposal of body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e", some 7⟩, [⟨.prohibition, "applicant or regulated person", "aid or abet nonlicensee regarding body disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f", some 8⟩, [⟨.prohibition, "applicant or regulated person", "sell or reuse used casket or container", [], ["rental cover under ORS 692.010"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/g", some 9⟩, [⟨.prohibition, "applicant or regulated person", "violate ORS chapter 97, 432, 692, rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/h", some 10⟩, [⟨.prohibition, "applicant or regulated person", "violate ORS 97.937 or FTC funeral regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/i", some 11⟩, [⟨.prohibition, "applicant or regulated person", "conviction of related crime", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified copy of conviction", "conclusive evidence of conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/j", some 12⟩, [⟨.prohibition, "applicant or regulated person", "violate ORS chapter 97 disposition and cemetery provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/k", some 13⟩, [⟨.prohibition, "applicant or regulated person", "refuse prompt surrender of body to custodian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/L", some 14⟩, [⟨.prohibition, "applicant or regulated person", "act as deceased's legal representative", [], ["relative or partner deceased licensee"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/m", some 15⟩, [⟨.prohibition, "applicant or regulated person", "fail to pay civil penalty within 10 days", [], [], "within 10 days after order", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/n", some 16⟩, [⟨.prohibition, "applicant or regulated person", "impairment as defined in ORS 676.303", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 17⟩, [⟨.power, "State Mortuary and Cemetery Board", "take contested case disciplinary action", ["person committed prohibited act"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 18⟩, [⟨.power, "State Mortuary and Cemetery Board", "issue reprimand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 19⟩, [⟨.power, "State Mortuary and Cemetery Board", "place limitations on license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 20⟩, [⟨.power, "State Mortuary and Cemetery Board", "place licensee on probation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 21⟩, [⟨.power, "State Mortuary and Cemetery Board", "suspend license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e", some 22⟩, [⟨.power, "State Mortuary and Cemetery Board", "revoke license, including permanently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/f", some 23⟩, [⟨.power, "State Mortuary and Cemetery Board", "refuse to grant or renew license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/g", some 24⟩, [⟨.power, "State Mortuary and Cemetery Board", "assess civil penalty not exceeding $5,000", [], [], "", "maximum $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/a", some 26⟩, [⟨.power, "State Mortuary and Cemetery Board", "issue emergency suspension or cease-and-desist order", ["reasonable cause to believe violation exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 27⟩, [⟨.duty, "State Mortuary and Cemetery Board", "mail order copy with certificate of mailing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 28⟩, [], true⟩,
    ⟨⟨x13, "3/c/A", some 29⟩, [⟨.duty, "State Mortuary and Cemetery Board", "include statement of violation facts in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c/B", some 30⟩, [⟨.duty, "State Mortuary and Cemetery Board", "include effective date in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c/C", some 31⟩, [⟨.duty, "State Mortuary and Cemetery Board", "include notice of hearing request deadline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/d", some 32⟩, [⟨.duty, "State Mortuary and Cemetery Board", "schedule hearing within 30 days after request", ["timely hearing request received"], [], "within 30 days", "", "", [], ""⟩,
        ⟨.duty, "State Mortuary and Cemetery Board", "mail written hearing notice to person", [], [], "at least 7 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/e", some 33⟩, [⟨.effect, "assessed civil penalties in cease-and-desist order", "suspended until final order", ["contested case hearing requested"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Mortuary and Cemetery Board", "enter final order after hearing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "cease-and-desist order", "becomes final", ["no timely hearing request or failure to appear"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/f", some 34⟩, [⟨.right, "aggrieved person", "judicial review of cease and desist order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/g", some 35⟩, [⟨.power, "State Mortuary and Cemetery Board", "vacate, modify, or enter new order", ["cause not decided by reviewing court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/h", some 36⟩, [⟨.power, "State Mortuary and Cemetery Board", "file injunction for noncompliance with order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/i", some 37⟩, [⟨.effect, "emergency suspension order", "is interim order and not final order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/j", some 38⟩, [⟨.procedure, "State Mortuary and Cemetery Board", "issue order under ORS 183.413 to 183.497", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 39⟩, [⟨.appropriation, "State Mortuary and Cemetery Board Account", "credited with all amounts recovered under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 40⟩, [⟨.procedure, "State Mortuary and Cemetery Board", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 41⟩, [⟨.duty, "State Mortuary and Cemetery Board", "conduct investigation under ORS 676.165", ["upon complaint or own motion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 42⟩, [⟨.effect, "information obtained in investigation or contested proceeding", "confidential under ORS 676.175", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42]⟩

noncomputable def c_s692_190 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "individual training for practitioner or embalmer", "apply to board on provided form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "individual training for practitioner or embalmer", "consent to background check", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "individual training for practitioner or embalmer", "pay established application fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "funeral service practitioner trainee", "be supervised by licensed practitioner in good standing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "embalmer trainee", "be under direct supervision of licensed embalmer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.prohibition, "registered trainee", "perform regulated activities", [], ["under licensee supervision", "within training scope"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x14, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x14, "5", some 6⟩, [], true⟩,
    ⟨⟨x14, "5/a", some 7⟩, [⟨.duty, "trainee", "complete and document requisite cases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/b", some 8⟩, [⟨.duty, "trainee", "demonstrate requisite competencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/c", some 9⟩, [⟨.duty, "trainee", "meet other board requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/a", some 11⟩, [⟨.permission, "licensed practitioner or embalmer in good standing", "serve as preceptor for registered interns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/b", some 12⟩, [⟨.duty, "licensed practitioner or embalmer in good standing", "notify board upon beginning or ceasing service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/c", some 13⟩, [⟨.duty, "preceptor", "directly supervise activities of interns", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "intern", "perform regulated activities", [], ["supervised by preceptor", "part of program"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/c/A", some 14⟩, [], true⟩,
    ⟨⟨x14, "6/c/B", some 15⟩, [], true⟩,
    ⟨⟨x14, "7", some 16⟩, [⟨.duty, "State Mortuary and Cemetery Board", "adopt rules conferring training credit", [], [], "", "", "reciprocity applicants or lapsed registrants", [], ""⟩], true⟩,
    ⟨⟨x14, "7/a", some 17⟩, [], true⟩,
    ⟨⟨x14, "7/b", some 18⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s692_230 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "State Mortuary and Cemetery Board", "discipline trainee under ORS 692.180", ["trainee committed prohibited act"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.right, "suspended or revoked trainee", "apply for reregistration within one year", [], [], "within one year after suspension", "", "", [], ""⟩,
        ⟨.prohibition, "State Mortuary and Cemetery Board", "allow more than two reregistrations", [], [], "", "maximum 2 reregistrations", "", [], ""⟩,
        ⟨.power, "State Mortuary and Cemetery Board", "allow trainee credit under reregistration", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Mortuary and Cemetery Board", "credit over 75 percent prior time", ["registration was suspended or revoked"], [], "", "maximum 75 percent", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "State Mortuary and Cemetery Board", "conduct investigation under ORS 676.165", ["upon complaint or own motion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.effect, "information obtained regarding trainee conduct", "confidential under ORS 676.175", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s692_265 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "accord hearing opportunity under ORS chapter 183", ["board proposes disciplinary action"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.procedure, "State Mortuary and Cemetery Board", "adopt rules, conduct hearings, issue orders", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s692_270 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "issue certificate of removal registration", ["applicant meets contiguous state requirements"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "funeral establishment", "submit application fee under ORS 692.160", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certificate of removal registration", "expires upon change of ownership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "registrant's branch establishment", "register as separate fixed place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.permission, "qualifying out-of-state practitioner", "file Oregon report of death", ["employed by registered funeral establishment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.effect, "certificate holder", "directly responsible for employed personnel conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.power, "State Mortuary and Cemetery Board", "impose ORS 692.180 sanctions", ["prohibited acts or out-of-state violations"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s692_275 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "person", "conduct operating cemetery business", [], ["holds certificate of authority"], "", "", "", [], ""⟩,
        ⟨.procedure, "person", "apply for certificate with fee", [], [], "", "", "", [], ""⟩,
        ⟨.right, "exempt operating cemetery", "receive certificate of authority", [], [], "", "initial fee <= $100; principal fee <= $50", "", [], ""⟩,
        ⟨.exemption, "exempt operating cemetery", "renewal fee and non-manager principal changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "non-operating non-historic cemetery", "register with board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "cemetery owner", "register cemetery with board", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board", "require fee of cemetery registrant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.prohibition, "person", "operate crematorium", [], ["holds certificate of authority"], "", "", "", [], ""⟩,
        ⟨.procedure, "person", "apply for crematorium certificate with fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.prohibition, "person", "operate non-cemetery non-crematorium disposition facility", [], ["holds certificate of authority"], "", "", "", [], ""⟩,
        ⟨.procedure, "person", "apply for facility certificate with fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.duty, "each disposition facility location", "be licensed separately", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "subject cemeteries", "register separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [], true⟩,
    ⟨⟨x18, "6/a", some 6⟩, [⟨.power, "board", "consider national associations' cremation recommendations", [], [], "", "", "rules regulating crematoriums", [], ""⟩], true⟩,
    ⟨⟨x18, "6/b", some 7⟩, [⟨.power, "board", "consider alternative final disposition recommendations", [], [], "", "", "rules regulating alternative disposition", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 8⟩, [⟨.effect, "ORS 692.275", "applies to municipally owned cemeteries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 9⟩, [⟨.prohibition, "board", "subject exempt cemetery to random inspections", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s692_280 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "State Mortuary and Cemetery Board", "grant temporary cemetery operating permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "State Mortuary and Cemetery Board", "grant permit", ["death occurred", "prearrangement contract exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "State Mortuary and Cemetery Board", "adopt rules regarding temporary operating permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [⟨.duty, "permit holder", "maintain records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [⟨.duty, "permit holder", "verify plot location before interment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 5⟩, [⟨.prohibition, "board", "charge fee for temporary operating permit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s692_300 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.establishment, "State Mortuary and Cemetery Board", "created to enforce chapter", [], [], "", "11 members", "", [], ""⟩,
        ⟨.procedure, "Governor", "appoint board members subject to Senate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board members", "be residents of state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.effect, "one board member", "be funeral service practitioner", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.effect, "two board members", "represent disposition company or funeral establishment", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.effect, "three board members", "represent cemeteries", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.effect, "one board member", "represent crematorium or disposition facility", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/e", some 5⟩, [⟨.effect, "four board members", "represent public including senior citizen member", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 7⟩, [⟨.power, "Governor", "select member from professional nominee list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 8⟩, [], true⟩,
    ⟨⟨x20, "2/b/A", some 9⟩, [⟨.duty, "Governor", "strive to balance geographic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/B", some 10⟩, [⟨.duty, "Governor", "strive to balance ethnic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 12⟩, [⟨.effect, "board member term", "four years serving at Governor's pleasure", [], [], "", "staggered <= 4 per year", "", [], ""⟩,
        ⟨.effect, "board member", "eligible for max two consecutive terms", [], ["paragraph (c)"], "", "", "", [], ""⟩,
        ⟨.procedure, "Governor", "appoint to fill vacancy immediately", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "vacant position term", "begins on date of appointment", [], [], "", "four years", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 13⟩, [⟨.duty, "board member", "be removed immediately", ["qualifying removal conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/A", some 14⟩, [⟨.effect, "board member", "nonresident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/B", some 15⟩, [⟨.effect, "board member", "absent from three consecutive unexcused meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/C", some 16⟩, [⟨.effect, "practitioner board member", "lacks good standing practitioner license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/D", some 17⟩, [⟨.effect, "facility representative member", "lacks good standing facility representative status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 18⟩, [⟨.permission, "public member", "serve more than two consecutive terms", ["no other public member applies"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s692_310 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "State Mortuary and Cemetery Board", "meet at least semiannually", [], [], "at least semiannually", "", "", [], ""⟩,
        ⟨.duty, "State Mortuary and Cemetery Board", "elect president and secretary", [], [], "term of one year", "", "", [], ""⟩,
        ⟨.duty, "secretary", "act and serve as treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s692_320 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "State Mortuary and Cemetery Board", "adopt rules for facility and practitioner licensing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.power, "State Mortuary and Cemetery Board", "adopt rules for trainee registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.power, "State Mortuary and Cemetery Board", "adopt rules for practice and operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.power, "State Mortuary and Cemetery Board", "adopt rules for sanitary conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e", some 5⟩, [⟨.power, "State Mortuary and Cemetery Board", "adopt rules necessary to carry chapter out", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 7⟩, [], true⟩,
    ⟨⟨x22, "2/a/A", some 8⟩, [⟨.duty, "State Mortuary and Cemetery Board", "inspect premises and records at least biennially", [], [], "at least once every two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/B", some 9⟩, [⟨.power, "State Mortuary and Cemetery Board", "conduct random inspections or self-inspection program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 10⟩, [⟨.duty, "State Mortuary and Cemetery Board", "employ inspectors and enforcement personnel", [], ["board member or regulated practitioner"], "", "", "", [], ""⟩,
        ⟨.permission, "board member or regulated practitioner", "perform inspections under self-inspection program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 11⟩, [⟨.power, "board", "inspect records only to ensure compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 12⟩, [⟨.prohibition, "board", "inspect area used as living quarters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/e", some 13⟩, [⟨.power, "board", "adopt inspection exemption rules for cemeteries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 14⟩, [⟨.power, "board", "hold hearings, subpoena witnesses, administer oaths", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 15⟩, [⟨.duty, "board", "have common seal", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "employ staff, fix compensation, incur expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s692_330 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.right, "board member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s692_350 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "State Mortuary and Cemetery Board", "publish chapter and rules after change", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Mortuary and Cemetery Board", "publish changes in supplementary form", ["rule changes not extensive"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s692_375 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.establishment, "State Mortuary and Cemetery Board Account", "established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys received by board", "continuously appropriated for chapter and education", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest and income on account", "credited to account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s692_380 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "specified courts", "concurrent jurisdiction over chapter prosecutions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "institute chapter prosecutions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s692_385 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "State Mortuary and Cemetery Board", "institute circuit court enforcement proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "section provisions", "additional to other statutory enforcement provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s692_400 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "licensee or registrant", "report prohibited conduct under ORS 676.150", [], ["confidentiality or health laws prohibit"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s692_405 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "funeral service practitioner", "affix approved numbered metal disc to receptacle", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "identifying metal disc", "stay with cremated or reduced remains", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s692_410 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "State Mortuary and Cemetery Board", "adopt rules promoting sound death practices", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s692_415 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "State Mortuary and Cemetery Board", "impose and collect $30 filing fee", [], [], "", "$30 per report of death", "", [], ""⟩,
        ⟨.procedure, "State Mortuary and Cemetery Board", "deposit fee into board account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.appropriation, "filing fee proceeds", "$16 used for ORS 97.170 (5)", [], [], "", "$16", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.appropriation, "filing fee proceeds", "remaining $14 used as board funds", [], [], "", "$14", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.duty, "board", "adopt rules regarding fee use", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board", "expend over 5 percent on fee administration", [], [], "", "<= 5 percent", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s692_990 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.penalty, "violator of ORS 692.025", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s692_010, c_s692_025, c_s692_040, c_s692_045, c_s692_070, c_s692_105, c_s692_130, c_s692_140, c_s692_143, c_s692_146, c_s692_148, c_s692_160, c_s692_170, c_s692_180, c_s692_190, c_s692_230, c_s692_265, c_s692_270, c_s692_275, c_s692_280, c_s692_300, c_s692_310, c_s692_320, c_s692_330, c_s692_350, c_s692_375, c_s692_380, c_s692_385, c_s692_400, c_s692_405, c_s692_410, c_s692_415, c_s692_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s692_010, c_s692_025, c_s692_040, c_s692_045, c_s692_070, c_s692_105, c_s692_130, c_s692_140, c_s692_143, c_s692_146, c_s692_148, c_s692_160, c_s692_170, c_s692_180, c_s692_190, c_s692_230, c_s692_265, c_s692_270, c_s692_275, c_s692_280, c_s692_300, c_s692_310, c_s692_320, c_s692_330, c_s692_350, c_s692_375, c_s692_380, c_s692_385, c_s692_400, c_s692_405, c_s692_410, c_s692_415, c_s692_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T692.N0
