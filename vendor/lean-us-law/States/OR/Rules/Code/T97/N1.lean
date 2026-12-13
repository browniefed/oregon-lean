import UsLaw.Kernel.Norm
import States.OR.Code.T97.S0

namespace States.OR.Rules.Code.T97.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T97.«s97.951»
noncomputable abbrev x1 : Sec := States.OR.Code.T97.«s97.953»
noncomputable abbrev x2 : Sec := States.OR.Code.T97.«s97.955»
noncomputable abbrev x3 : Sec := States.OR.Code.T97.«s97.957»
noncomputable abbrev x4 : Sec := States.OR.Code.T97.«s97.959»
noncomputable abbrev x5 : Sec := States.OR.Code.T97.«s97.961»
noncomputable abbrev x6 : Sec := States.OR.Code.T97.«s97.963»
noncomputable abbrev x7 : Sec := States.OR.Code.T97.«s97.965»
noncomputable abbrev x8 : Sec := States.OR.Code.T97.«s97.967»
noncomputable abbrev x9 : Sec := States.OR.Code.T97.«s97.969»
noncomputable abbrev x10 : Sec := States.OR.Code.T97.«s97.970»
noncomputable abbrev x11 : Sec := States.OR.Code.T97.«s97.971»
noncomputable abbrev x12 : Sec := States.OR.Code.T97.«s97.972»
noncomputable abbrev x13 : Sec := States.OR.Code.T97.«s97.973»
noncomputable abbrev x14 : Sec := States.OR.Code.T97.«s97.974»
noncomputable abbrev x15 : Sec := States.OR.Code.T97.«s97.976»
noncomputable abbrev x16 : Sec := States.OR.Code.T97.«s97.977»
noncomputable abbrev x17 : Sec := States.OR.Code.T97.«s97.978»
noncomputable abbrev x18 : Sec := States.OR.Code.T97.«s97.979»
noncomputable abbrev x19 : Sec := States.OR.Code.T97.«s97.980»
noncomputable abbrev x20 : Sec := States.OR.Code.T97.«s97.981»
noncomputable abbrev x21 : Sec := States.OR.Code.T97.«s97.982»
noncomputable abbrev x22 : Sec := States.OR.Code.T97.«s97.983»
noncomputable abbrev x23 : Sec := States.OR.Code.T97.«s97.984»
noncomputable abbrev x24 : Sec := States.OR.Code.T97.«s97.985»
noncomputable abbrev x25 : Sec := States.OR.Code.T97.«s97.987»
noncomputable abbrev x26 : Sec := States.OR.Code.T97.«s97.990»
noncomputable abbrev x27 : Sec := States.OR.Code.T97.«s97.992»
noncomputable abbrev x28 : Sec := States.OR.Code.T97.«s97.994»

noncomputable def c_s97_951 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "ORS 97.951 to 97.982", "Revised Uniform Anatomical Gift Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s97_953 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Adult", "individual 18 years of age or older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.definition, "Agent", "appointed health care representative or alternate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.definition, "Agent", "individual authorized in signed record by principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.definition, "Anatomical gift", "post-death donation of human body or part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 5⟩, [⟨.definition, "Body part", "organ, eye or tissue of human being", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 6⟩, [⟨.definition, "Decedent", "deceased individual whose body is gift source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a", some 8⟩, [], true⟩,
    ⟨⟨x1, "6/a/A", some 9⟩, [⟨.definition, "Disinterested witness", "witness not specified family member or guardian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a/B", some 10⟩, [⟨.definition, "Disinterested witness", "witness not adult exhibiting special care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b", some 11⟩, [⟨.definition, "Disinterested witness", "excludes potential recipient under ORS 97.969", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 12⟩, [⟨.definition, "Document of gift", "donor card or record making gift", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 13⟩, [⟨.definition, "Donor", "individual whose body is subject of gift", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 14⟩, [⟨.definition, "Donor registry", "database containing records of anatomical gifts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 15⟩, [⟨.definition, "Driver license", "license or permit under specified sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 16⟩, [⟨.definition, "Eye bank", "licensed or accredited eye recovery organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 17⟩, [⟨.definition, "Guardian", "court-appointed support, care or health decision maker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 18⟩, [⟨.definition, "Hospital", "facility licensed or operated as hospital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14", some 19⟩, [⟨.definition, "Identification card", "card issued under ORS 807.400, 807.730", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15", some 20⟩, [⟨.definition, "Know", "have actual knowledge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16", some 21⟩, [⟨.definition, "Minor", "individual under 18 years of age", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "17", some 22⟩, [⟨.definition, "Organ procurement organization", "federally designated organ procurement organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18", some 23⟩, [⟨.definition, "Parent", "parent whose parental rights not terminated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "19", some 24⟩, [⟨.definition, "Physician", "individual authorized to practice medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "20", some 25⟩, [⟨.definition, "Procurement organization", "eye bank, organ procurement organization, tissue bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "21", some 26⟩, [⟨.definition, "Prospective donor", "individual dead or near death with parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "22", some 27⟩, [⟨.definition, "Reasonably available", "able to be contacted without undue effort", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "23", some 28⟩, [⟨.definition, "Recipient", "individual transplanted with decedent's body part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "24", some 29⟩, [⟨.definition, "Record", "information inscribed on medium or retrievable electronically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "25", some 30⟩, [⟨.definition, "Refusal", "record expressly stating intent to prohibit gifts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "26", some 31⟩, [], true⟩,
    ⟨⟨x1, "26/a", some 32⟩, [⟨.definition, "Sign", "execute or adopt a tangible symbol", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "26/b", some 33⟩, [⟨.definition, "Sign", "associate electronic symbol, sound or process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "27", some 34⟩, [⟨.definition, "State", "state, DC, PR, VI, territory, insular possession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "28", some 35⟩, [⟨.definition, "Technician", "qualified individual to remove or process parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "29", some 36⟩, [⟨.definition, "Tissue", "human body portion other than organ, eye", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "30", some 37⟩, [⟨.definition, "Tissue bank", "licensed entity recovering or distributing tissue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "31", some 38⟩, [⟨.definition, "Transplant hospital", "hospital furnishing organ transplants and specialty care", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38]⟩

noncomputable def c_s97_955 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.right, "donor", "make anatomical gift during life", [], ["subject to ORS 97.963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x2, "2/a/A", some 3⟩, [⟨.right, "donor", "make anatomical gift", ["adult or emancipated minor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/B", some 4⟩, [⟨.right, "donor", "make anatomical gift", ["minor authorized for instruction permit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 5⟩, [⟨.right, "agent of donor", "make anatomical gift", [], ["appointing form or record prohibits"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 6⟩, [⟨.right, "parent of donor", "make anatomical gift", ["donor is unemancipated minor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/d", some 7⟩, [⟨.right, "donor's guardian", "make anatomical gift", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s97_957 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.procedure, "donor", "make anatomical gift on license or card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.procedure, "donor", "make anatomical gift in a will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.procedure, "donor", "make anatomical gift by communication to adults", [], [], "during terminal illness or injury", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.procedure, "donor", "make anatomical gift by signed record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.procedure, "donor", "make anatomical gift via donor registry authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 6⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 7⟩, [⟨.procedure, "authorized person", "have another sign record with two witnesses", ["physically unable to sign"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 8⟩, [⟨.procedure, "authorized person", "state record signed and witnessed under paragraph", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 9⟩, [⟨.effect, "revocation or expiration of license", "does not invalidate anatomical gift", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 10⟩, [⟨.effect, "anatomical gift in will", "takes effect upon death despite invalidation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 11⟩, [⟨.effect, "license or card gift designation", "conclusively presumed valid", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s97_959 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "anatomical gift under ORS 97.957", "amended or revoked only by donor", [], ["subsection (7) or (8)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x4, "2/a/A", some 3⟩, [⟨.procedure, "donor", "amend or revoke gift by signed record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a/B", some 4⟩, [⟨.procedure, "authorized person", "amend or revoke gift by signed record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a/C", some 5⟩, [⟨.procedure, "donor or authorized person", "have another sign amendment or revocation record", ["physically unable to sign"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 6⟩, [⟨.procedure, "donor or authorized person", "amend or revoke gift by later document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 7⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 8⟩, [⟨.procedure, "donor or authorized person", "witness directed record by two adults", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 9⟩, [⟨.procedure, "donor or authorized person", "state record signed and witnessed as required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 10⟩, [⟨.procedure, "donor or authorized person", "revoke gift by destruction or cancellation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 11⟩, [⟨.procedure, "donor", "amend or revoke non-will gift orally", [], [], "during terminal illness or injury", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 12⟩, [⟨.procedure, "donor", "amend or revoke gift in will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 13⟩, [⟨.right, "parent of unemancipated minor", "revoke or amend anatomical gift", ["donor dies", "parent reasonably available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 14⟩, [], true⟩,
    ⟨⟨x4, "8/a", some 15⟩, [⟨.power, "agent or guardian", "amend or revoke anatomical gift", ["agent or guardian made gift"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/b", some 16⟩, [⟨.power, "agent or guardian", "amend or revoke anatomical gift", ["record expressly authorizes"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s97_961 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/a/A", some 2⟩, [⟨.procedure, "individual", "refuse anatomical gift by signed record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/B", some 3⟩, [⟨.procedure, "individual", "refuse gift by directed signed record", ["physically unable to sign"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 4⟩, [⟨.procedure, "individual", "refuse anatomical gift in will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 5⟩, [⟨.procedure, "individual", "refuse gift orally to two adults", [], [], "during terminal illness or injury", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 6⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 7⟩, [⟨.procedure, "individual", "witness directed refusal record by two adults", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 8⟩, [⟨.procedure, "individual", "state refusal signed and witnessed as provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 9⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 10⟩, [⟨.procedure, "individual", "amend or revoke refusal under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 11⟩, [⟨.procedure, "individual", "amend or revoke refusal by inconsistent gift", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 12⟩, [⟨.procedure, "individual", "revoke refusal by destroying or canceling record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 13⟩, [⟨.prohibition, "all persons", "make anatomical gift of individual's body", ["unrevoked refusal", "no contrary indication"], ["subsection (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 14⟩, [⟨.power, "parent of unemancipated minor", "revoke minor's refusal", ["minor died", "parent reasonably available"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s97_963 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "any person", "revoke anatomical gift or amendment", [], ["in accordance with ORS 97.959"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "donor revocation under ORS 97.959", "is not refusal and permits subsequent gifts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.prohibition, "another person", "make amend revoke non-donor gift", ["gift made under ORS 97.957"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.effect, "revocation by non-donor", "does not prohibit another making anatomical gift", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.effect, "gift of body part", "not refusal or limitation on another part", [], ["express contrary indication"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.effect, "gift of part for purpose", "not limitation on gift for other purposes", [], ["express contrary indication"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s97_965 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.right, "agent of decedent", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.right, "spouse of decedent", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.right, "adult child of decedent", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.right, "parent of decedent", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.right, "adult sibling of decedent", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/f", some 6⟩, [⟨.right, "adult grandchild of decedent", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/g", some 7⟩, [⟨.right, "grandparent of decedent", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/h", some 8⟩, [⟨.right, "adult exhibiting special care", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i", some 9⟩, [⟨.right, "guardian of decedent", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/j", some 10⟩, [⟨.right, "person disposing of body", "make anatomical gift of decedent", [], ["subsections (2) and (3)", "ORS 97.961/963"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 11⟩, [⟨.right, "member of class", "make anatomical gift", [], ["class member objection known"], "", "", "", [], ""⟩,
        ⟨.right, "majority of class members", "make anatomical gift", ["objection by class member known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 12⟩, [⟨.prohibition, "person", "make anatomical gift", ["prior class member reasonably available"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s97_967 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.procedure, "authorized person", "make anatomical gift by document or oral", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.procedure, "prior class members", "amend gift if majority agrees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.procedure, "prior class members", "revoke gift if majority agrees or divides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.effect, "revocation of gift", "effective only before incision or recipient procedures", [], ["procurement organization or physician knows"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s97_969 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.permission, "donor", "make anatomical gift to educational/medical entity", [], [], "", "", "research or education", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.permission, "donor", "make anatomical gift to designated individual", ["individual is recipient of body part"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.permission, "donor", "make anatomical gift to eye or tissue bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.effect, "untransplantable gift to individual", "passes in accordance with subsection (7)", [], ["express contrary indication by donor"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 5⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 6⟩, [⟨.effect, "gift of eye without named person", "passes to appropriate eye bank", [], [], "", "", "transplantation or therapy", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 7⟩, [⟨.effect, "gift of tissue without named person", "passes to appropriate tissue bank", [], [], "", "", "transplantation or therapy", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 8⟩, [⟨.effect, "gift of organ without named person", "passes to organ procurement organization", [], [], "", "", "transplantation or therapy", [], ""⟩], true⟩,
    ⟨⟨x9, "3/d", some 9⟩, [⟨.effect, "gift of organ, eye, or tissue", "passes to appropriate procurement organization", [], [], "", "", "research or education", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 10⟩, [⟨.duty, "procurement organization", "use gift for transplantation or therapy", ["purposes not prioritized", "suitable"], [], "", "", "", [], ""⟩,
        ⟨.permission, "procurement organization", "use gift for research or education", ["cannot be used for transplantation/therapy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 11⟩, [⟨.duty, "recipient", "use gift only for transplantation or therapy", ["no named person or purpose"], [], "", "", "", [], ""⟩,
        ⟨.effect, "specific body part gift without purpose", "passes in accordance with subsection (7)", ["no named person or purpose"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 12⟩, [⟨.duty, "recipient", "use gift only for transplantation or therapy", ["only general intent specified"], [], "", "", "", [], ""⟩,
        ⟨.effect, "general intent gift", "passes in accordance with subsection (7)", ["only general intent specified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 13⟩, [], true⟩,
    ⟨⟨x9, "7/a", some 14⟩, [⟨.effect, "gift of eye", "passes to appropriate eye bank", [], [], "", "", "subsections (2), (5), and (6)", [], ""⟩], true⟩,
    ⟨⟨x9, "7/b", some 15⟩, [⟨.effect, "gift of tissue", "passes to appropriate tissue bank", [], [], "", "", "subsections (2), (5), and (6)", [], ""⟩], true⟩,
    ⟨⟨x9, "7/c", some 16⟩, [⟨.effect, "gift of organ", "passes to organ procurement organization", [], [], "", "", "subsections (2), (5), and (6)", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 17⟩, [⟨.effect, "organ gift for transplantation/therapy", "passes to organ procurement organization", [], ["subsection (1)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 18⟩, [⟨.effect, "custody of unused body part", "passes to person obligated to dispose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "10", some 19⟩, [⟨.prohibition, "person", "accept anatomical gift", ["gift ineffective or unrevoked refusal"], [], "", "", "", [], ""⟩,
        ⟨.effect, "person knowing of document of gift", "deemed to know amendment/revocation/refusal on it", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "11", some 20⟩, [⟨.effect, "ORS 97.951 to 97.982", "do not affect organ allocation", [], ["subsection (1)(b)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s97_970 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "emergency rescuer finding individual", "search individual for gift document/refusal", ["reasonably believed dead or near death"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "hospital", "search individual for gift document/refusal", [], [], "as soon as practicable; i:reasonably believed dead or near death", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.duty, "person conducting search", "send found document of gift/refusal", ["individual taken to hospital"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [⟨.exemption, "person failing duty under section", "not subject to criminal/civil liability", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "person failing duty under section", "administrative sanctions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s97_971 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "document of gift", "effective without lifetime delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "person possessing document or refusal", "allow examination and copying", [], [], "upon or after individual's death", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s97_972 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "procurement organization", "search Transportation records and donor registry", ["hospital refers individual"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.right, "procurement organization", "reasonable access to Transportation records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.permission, "procurement organization", "conduct examination to ensure medical suitability", ["individual referred by hospital"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "hospital or procurement organization", "withdraw measures ensuring suitability during examination", [], ["individual expressed contrary intent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/a", some 4⟩, [⟨.permission, "recipient of body part", "conduct examination ensuring medical suitability", [], [], "after donor's death; u:prohibited by law", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 5⟩, [⟨.prohibition, "transplant hospital", "deny anatomical gift based on registry cardholder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 6⟩, [⟨.effect, "examination under subsection (3)/(4)(a)", "may include all medical and dental records", [], ["prohibited by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 7⟩, [⟨.duty, "procurement organization", "search for deceased minor's parents; offer options", [], ["known emancipated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 8⟩, [⟨.duty, "procurement organization", "search for person with priority to gift", ["referral by hospital"], [], "", "", "", [], ""⟩,
        ⟨.duty, "procurement organization", "promptly advise other person of gift info", ["gift made, amended, or revoked"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 9⟩, [⟨.effect, "rights of recipient of body part", "superior to rights of all others", [], ["ORS 97.969 (9) and 97.980"], "", "", "", [], ""⟩,
        ⟨.power, "recipient of body part", "accept or reject anatomical gift in whole/part", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "recipient of entire body", "allow funeral procedures and use of remains", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recipient of body part", "cause part removal without unnecessary mutilation", [], [], "after death, before final disposition", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9", some 10⟩, [⟨.prohibition, "attending/death-determining physician", "participate in removing or transplanting body part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "10", some 11⟩, [⟨.power, "qualified physician or technician", "remove donated body part from donor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s97_973 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "hospital", "enter agreements with procurement organizations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s97_974 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.exemption, "person acting under anatomical gift laws", "not liable in civil, criminal, administrative proceeding", ["acts or attempts in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.exemption, "donor's estate and gift maker", "not liable for injury from gift", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.permission, "person", "rely upon representations of family/guardians", [], ["person knows representation untrue"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s97_976 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.effect, "document of gift", "valid", ["executed under ORS 97.951 to 97.982"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.effect, "document of gift", "valid", ["executed under law where executed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.effect, "document of gift", "valid", ["executed under donor's domicile/residence/nationality law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 4⟩, [⟨.effect, "law of this state", "governs interpretation of valid document of gift", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 5⟩, [⟨.power, "person", "presume validity of gift document/amendment", [], ["known invalid or revoked"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s97_977 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1/a", some 1⟩, [⟨.power, "Oregon Health Authority", "allow organ procurement organization establish donor registry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.effect, "donor registry", "only one established in state", [], [], "", "one registry", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "donor registry", "comply with subsections (3) and (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 5⟩, [⟨.duty, "Department of Transportation", "cooperate with registry administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 6⟩, [⟨.duty, "Department of Transportation", "electronically transfer donor info to procurement organization", ["requested by organ procurement organization"], [], "", "", "", [], ""⟩,
        ⟨.duty, "organ procurement organization", "treat transferred info confidential; use to expedite", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 7⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 8⟩, [⟨.duty, "donor registry", "allow donors include gift status statement/symbol", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 9⟩, [⟨.duty, "donor registry", "be accessible to procurement organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 10⟩, [⟨.duty, "donor registry", "be accessible 24/7", [], [], "", "7 days a week, 24 hours", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 11⟩, [⟨.prohibition, "any person", "disclose donor personally identifiable information", [], ["express consent", "ascertain gift status"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s97_978 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "Advance directive", "ORS 127.505", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.definition, "Declaration", "record specifying when life support withheld/withdrawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.definition, "Health care decision", "any decision regarding donor's health care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.duty, "prospective donor and attending physician", "confer to resolve directive-gift conflict", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 5⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 6⟩, [⟨.duty, "agent under declaration or advance directive", "act for incapable donor to resolve conflict", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 7⟩, [⟨.duty, "person authorized to make decisions", "act for incapable donor to resolve conflict", ["agent not named or available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 8⟩, [⟨.duty, "parties resolving conflict", "resolve conflict as expeditiously as possible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 9⟩, [⟨.permission, "parties resolving conflict", "obtain relevant information from procurement organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 10⟩, [⟨.prohibition, "health care provider", "withhold or withdraw suitability measures", [], ["medically indicated by end-of-life care"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s97_979 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "medical examiner", "cooperate with procurement organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "medical examiner or designee", "conduct post-mortem examination compatible with preservation", [], [], "", "", "gift possible, examination scheduled; u:ORS 97.980", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.prohibition, "any person", "remove body part under medical examiner jurisdiction", [], ["subject of an anatomical gift"], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "deliver body under medical examiner jurisdiction", [], [], "", "", "research or education; u:subject of an anatomical gift", [], ""⟩,
        ⟨.power, "medical examiner", "perform medicolegal investigation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s97_980 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "medical examiner", "release decedent info to procurement organization", ["requested by procurement organization"], [], "", "", "", [], ""⟩,
        ⟨.duty, "medical examiner", "release post-mortem examination results", ["suitable for gift purposes"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "procurement organization", "subsequently disclose post-mortem results or info", [], ["relevant to gift purposes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "medical examiner", "review diagnostic and other information on donor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "person possessing requested information", "provide information to medical examiner expeditiously", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "medical examiner and procurement organization", "cooperate in timely removal of body part", ["examination not required or unhindered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.duty, "medical examiner", "consult with procurement organization on recovery", ["recovery could interfere with investigation"], [], "", "", "", [], ""⟩,
        ⟨.duty, "procurement organization", "provide medical examiner information relating to death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/a", some 6⟩, [⟨.power, "medical examiner and procurement organization", "enter agreement governing relationship", ["gift made", "interference believed possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/a/A", some 7⟩, [], false⟩,
    ⟨⟨x19, "6/a/B", some 8⟩, [], false⟩,
    ⟨⟨x19, "6/b", some 9⟩, [⟨.duty, "parties to agreement", "make body part recovery decision under agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/c", some 10⟩, [⟨.duty, "parties to agreement", "evaluate agreement effectiveness at regular intervals", [], [], "not less than every two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/a", some 12⟩, [⟨.power, "medical examiner", "delay eye or tissue recovery", ["no agreement", "following consultation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/b", some 13⟩, [⟨.duty, "medical examiner", "make every effort to complete timely examination", ["determination to delay recovery made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/c", some 14⟩, [⟨.procedure, "medical examiner", "collect evidence or conduct examination", [], [], "normal business hours; other times practicable", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/d", some 15⟩, [⟨.duty, "procurement organization", "reimburse medical examiner agreed reasonable fee", ["examination occurs outside normal business hours"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 16⟩, [], true⟩,
    ⟨⟨x19, "8/a", some 17⟩, [⟨.duty, "medical examiner", "explain in record reasons for delay/denial", ["denies or delays recovery"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8/b", some 18⟩, [⟨.duty, "medical examiner", "include specific reasons in examiner records", ["denies or delays recovery"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8/c", some 19⟩, [⟨.duty, "medical examiner", "provide record with reasons to organization", ["denies or delays recovery"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "9", some 20⟩, [⟨.duty, "procurement organization", "cooperate in evidence collection and documentation", ["medical examiner allows recovery"], [], "", "", "", [], ""⟩,
        ⟨.duty, "procurement organization", "cause remover provide record, photos, observations", ["requested by medical examiner"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s97_981 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "person buying/selling body part for consideration", "commits crime of purchase or sale", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.penalty, "purchase or sale of body part", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.permission, "person", "charge reasonable amount for processing services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s97_982 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "person intentionally falsifying gift documents", "commits crime of alteration of document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.penalty, "alteration of a document of gift", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s97_983 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "ORS 97.951 to 97.982", "modify Electronic Signatures Act", [], ["15 U.S.C. 7001(a)", "15 U.S.C. 7003(b)"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s97_984 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.exemption, "executor carrying out anatomical gift", "not liable to spouse or kin", ["before letters testamentary", "unadmitted will"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s97_985 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.effect, "human body part transactions", "not sales transaction covered by implied warranty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.definition, "part", "organs, tissues, eyes, bones, fluids, body portions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s97_987 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Department of Transportation", "apply for, expend federal cemetery care moneys", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "administer federal funds per federal conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "Department of Transportation", "contract or consult with cemetery nonprofit corporation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s97_990 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.penalty, "violator of ORS 97.160", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.penalty, "officer, agent or employee", "Class A misdemeanor", ["violates body notification, delivery, preservation duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.penalty, "violator of specified sections", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.penalty, "person operating cemetery unlawfully", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/a", some 5⟩, [⟨.penalty, "violator of ORS 97.745", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/b", some 6⟩, [⟨.penalty, "judge", "impose penalty up to $10,000", [], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 7⟩, [⟨.power, "court", "order forfeiture and disposal of artifacts, equipment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7]⟩

noncomputable def c_s97_992 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.penalty, "violator of ORS 97.937", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s97_994 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.penalty, "violator of specified sections", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s97_951, c_s97_953, c_s97_955, c_s97_957, c_s97_959, c_s97_961, c_s97_963, c_s97_965, c_s97_967, c_s97_969, c_s97_970, c_s97_971, c_s97_972, c_s97_973, c_s97_974, c_s97_976, c_s97_977, c_s97_978, c_s97_979, c_s97_980, c_s97_981, c_s97_982, c_s97_983, c_s97_984, c_s97_985, c_s97_987, c_s97_990, c_s97_992, c_s97_994]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s97_951, c_s97_953, c_s97_955, c_s97_957, c_s97_959, c_s97_961, c_s97_963, c_s97_965, c_s97_967, c_s97_969, c_s97_970, c_s97_971, c_s97_972, c_s97_973, c_s97_974, c_s97_976, c_s97_977, c_s97_978, c_s97_979, c_s97_980, c_s97_981, c_s97_982, c_s97_983, c_s97_984, c_s97_985, c_s97_987, c_s97_990, c_s97_992, c_s97_994].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T97.N1
