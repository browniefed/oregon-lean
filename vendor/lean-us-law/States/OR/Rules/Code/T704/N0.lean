import UsLaw.Kernel.Norm
import States.OR.Code.T704.S0

namespace States.OR.Rules.Code.T704.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T704.«s704.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T704.«s704.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T704.«s704.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T704.«s704.021»
noncomputable abbrev x4 : Sec := States.OR.Code.T704.«s704.023»
noncomputable abbrev x5 : Sec := States.OR.Code.T704.«s704.025»
noncomputable abbrev x6 : Sec := States.OR.Code.T704.«s704.027»
noncomputable abbrev x7 : Sec := States.OR.Code.T704.«s704.030»
noncomputable abbrev x8 : Sec := States.OR.Code.T704.«s704.035»
noncomputable abbrev x9 : Sec := States.OR.Code.T704.«s704.040»
noncomputable abbrev x10 : Sec := States.OR.Code.T704.«s704.045»
noncomputable abbrev x11 : Sec := States.OR.Code.T704.«s704.050»
noncomputable abbrev x12 : Sec := States.OR.Code.T704.«s704.060»
noncomputable abbrev x13 : Sec := States.OR.Code.T704.«s704.065»
noncomputable abbrev x14 : Sec := States.OR.Code.T704.«s704.070»
noncomputable abbrev x15 : Sec := States.OR.Code.T704.«s704.500»
noncomputable abbrev x16 : Sec := States.OR.Code.T704.«s704.510»
noncomputable abbrev x17 : Sec := States.OR.Code.T704.«s704.520»
noncomputable abbrev x18 : Sec := States.OR.Code.T704.«s704.525»
noncomputable abbrev x19 : Sec := States.OR.Code.T704.«s704.900»
noncomputable abbrev x20 : Sec := States.OR.Code.T704.«s704.990»

noncomputable def c_s704_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "charter guide", "outfitter guide carrying six or fewer passengers", [], ["under USCG operator license"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.definition, "crew member", "angling employee supervised aboard registered boat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x0, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x0, "3", some 7⟩, [⟨.definition, "employee", "individual providing compensated services under guide supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 8⟩, [⟨.definition, "outdoor recreational activities", "listed outdoor recreational trips and pursuits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/a", some 10⟩, [⟨.definition, "outfitter and guide", "person providing guiding services or federal permittee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/a/A", some 11⟩, [], true⟩,
    ⟨⟨x0, "5/a/A/i", some 12⟩, [], true⟩,
    ⟨⟨x0, "5/a/A/ii", some 13⟩, [], true⟩,
    ⟨⟨x0, "5/a/B", some 14⟩, [], true⟩,
    ⟨⟨x0, "5/b", some 15⟩, [⟨.definition, "outfitter and guide", "excludes certain private landowners and nonangling employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b/A", some 16⟩, [], true⟩,
    ⟨⟨x0, "5/b/B", some 17⟩, [], true⟩,
    ⟨⟨x0, "6/a", some 19⟩, [⟨.definition, "outfitting and guiding services", "services assisting persons in outdoor recreation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 20⟩, [⟨.definition, "outfitting and guiding services", "excludes rental of equipment alone", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20]⟩

noncomputable def c_s704_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.exemption, "uncompensated outfitting and guiding services", "provisions of ORS chapter 704", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "outfitting and guiding services", "deemed not for compensation or gain", ["no payment or only trip costs shared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x1, "3", some 4⟩, [], true⟩,
    ⟨⟨x1, "3/a/A", some 6⟩, [⟨.definition, "costs or expenses for a trip", "costs for consumable items during trip", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/B", some 7⟩, [⟨.definition, "costs or expenses for a trip", "excludes maintenance insurance moorage leases or fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x1, "3/b/A", some 9⟩, [⟨.definition, "trip for water-based activities", "duration from departure point to watercraft entry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/B", some 10⟩, [⟨.definition, "trip for land-based activities", "duration from trailhead or entry point", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s704_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "outfitter and guide", "register annually with State Marine Board", [], [], "prior to acting or offering", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.procedure, "outfitter and guide", "submit names, addresses and telephone numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.procedure, "outfitter and guide", "submit proof business registered with Secretary State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.procedure, "outfitter and guide", "submit proof outfitter certified in first aid", ["operating under individual business name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.procedure, "outfitter and guide", "submit employee list and first aid affidavit", ["operating under non-individual business name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.procedure, "outfitter and guide", "submit proof valid Coast Guard operator license", ["carrying passengers on USCG navigable waters"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x2, "1/f/A", some 7⟩, [⟨.procedure, "outfitter and guide", "submit description of services, equipment and supplies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f/B", some 8⟩, [⟨.procedure, "outfitter and guide", "submit description of geographic area served", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f/C", some 9⟩, [⟨.procedure, "outfitter and guide", "submit description of experience providing services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g", some 10⟩, [⟨.procedure, "outfitter and guide", "submit proof liability insurance of $500,000", [], [], "", "$500,000", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/h", some 11⟩, [⟨.procedure, "outfitter and guide", "certify liability insurance maintained continuously", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i", some 12⟩, [], true⟩,
    ⟨⟨x2, "1/i/A", some 13⟩, [], true⟩,
    ⟨⟨x2, "1/i/A/i", some 14⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying regulated felony or misdemeanor", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i/A/ii", some 15⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying chapter or wildlife violations", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i/A/iii", some 16⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying hunting or fishing revocations", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i/A/iv", some 17⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying controlled substance crimes", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i/A/v", some 18⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying assault homicide or kidnapping", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i/B", some 19⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying outfitter license revocations", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i/C", some 20⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying outfitter application denials", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i/D", some 21⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying unregistered guiding convictions", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j", some 22⟩, [], true⟩,
    ⟨⟨x2, "1/j/A", some 23⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying firearm-prohibiting convictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j/B", some 24⟩, [⟨.procedure, "outfitter and guide", "submit affidavit denying sex offender convictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 26⟩, [], true⟩,
    ⟨⟨x2, "2/a/A", some 27⟩, [], true⟩,
    ⟨⟨x2, "2/a/A/i", some 28⟩, [⟨.procedure, "outfitter and guide", "submit proof passed board written test", ["operating motorboat carrying passengers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/A/ii", some 29⟩, [⟨.procedure, "outfitter and guide", "submit proof drug and alcohol participation", ["operating motorboat carrying passengers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/A/iii", some 30⟩, [⟨.procedure, "outfitter and guide", "submit proof 5-year physical examination", ["operating motorboat carrying passengers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/B", some 31⟩, [⟨.procedure, "outfitter and guide", "submit proof liability insurance per board rules", ["using boats carrying passengers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 32⟩, [⟨.exemption, "motorboat operator", "requirements of paragraph (a)(A)", ["on USCG navigable waters with license"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 34⟩, [⟨.duty, "outfitter and guide", "submit $5,000 bond to board", ["accepts deposits exceeding $100 per person"], [], "at registration", "$5,000", "", [], ""⟩,
        ⟨.effect, "bond or financial security", "released to client upon failed service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 35⟩, [⟨.duty, "State Marine Board", "release or retain bond under chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 36⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 37⟩, [⟨.duty, "charter guide", "pay $500 annual registration fee", [], [], "", "$500", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 38⟩, [⟨.duty, "non-charter outfitter and guide", "pay $350 annual registration fee", [], [], "", "$350", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 39⟩, [⟨.duty, "State Marine Board", "issue certificate and proof of compliance", [], [], "upon submission of fees and information", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 40⟩, [⟨.exemption, "flight or aircraft operator", "provisions of this section", [], ["conducting outdoor recreational activities"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 41⟩, [⟨.duty, "State Marine Board", "issue identifying registration decal to registrants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 42⟩, [⟨.effect, "certificate of registration", "expires December 31 or per rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42]⟩

noncomputable def c_s704_021 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "registered outfitter and guide", "hold and allow examination of compliance", [], [], "while engaged in providing services", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "employee of outfitter", "hold and allow examination of compliance", [], [], "while engaged in providing services", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s704_023 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "outfitter for youth program", "furnish proof of child-caring agency license", [], [], "prior to registration", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s704_025 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "State Marine Board", "adopt rules exempting Columbia River outfitters", ["boundary waters", "Washington license", "reciprocal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x5, "2", some 5⟩, [⟨.purpose, "State Marine Board", "avoid boundary location conflict on Columbia River", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.power, "State Marine Board", "adopt rules exempting Snake River outfitters", ["boundary waters", "Idaho license", "reciprocal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x5, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x5, "3/c", some 9⟩, [], true⟩,
    ⟨⟨x5, "3/d", some 10⟩, [], true⟩,
    ⟨⟨x5, "4", some 11⟩, [⟨.purpose, "State Marine Board", "avoid boundary location conflict on Snake River", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s704_027 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "person", "act as crew member without registering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.procedure, "applicant", "submit name address date birth and phone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.procedure, "applicant", "submit employer information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.procedure, "applicant", "submit proof certified in CPR first aid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.procedure, "applicant", "submit affidavit of no disqualifying offenses", [], [], "within 24 months prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 5⟩, [⟨.power, "State Marine Board", "issue annual or biennial crew registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 6⟩, [⟨.power, "State Marine Board", "establish crew member registration renewal procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 7⟩, [⟨.duty, "crew member applicant", "pay fee of $50 per year", [], [], "", "$50 per year", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s704_030 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "person", "make false material statement under 704.020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "outfitter and guide", "carry passengers exceeding insured boat capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.prohibition, "outfitter and guide", "carry passengers without required license or decal", [], [], "", "", "USCG navigable waters", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s704_035 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "State Marine Board", "provide hearing opportunity under chapter 183", ["proposing denial revocation or reprimand"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.right, "aggrieved person", "judicial review under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s704_040 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "declare violation of listed laws affects fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "court", "order revocation of registration certificate", ["convicted of specified crimes or violations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "court", "take up and forward revoked certificate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Marine Board", "revoke certificate in accordance with order", [], [], "upon receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.power, "State Marine Board", "reprimand or suspend revoke or deny", [], ["subsection (6) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x9, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x9, "4/c", some 6⟩, [⟨.effect, "certified out-of-state record", "conclusive evidence of suspension or revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/d", some 7⟩, [⟨.effect, "certified out-of-state record", "conclusive evidence of disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/e", some 8⟩, [⟨.effect, "certified Coast Guard record", "conclusive evidence of Coast Guard action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/f", some 9⟩, [], true⟩,
    ⟨⟨x9, "4/g", some 10⟩, [], true⟩,
    ⟨⟨x9, "4/h", some 11⟩, [], true⟩,
    ⟨⟨x9, "5", some 12⟩, [⟨.duty, "State Marine Board", "revoke registration", ["convicted of firearm-prohibiting or sex crime"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/a", some 13⟩, [], true⟩,
    ⟨⟨x9, "5/b", some 14⟩, [], true⟩,
    ⟨⟨x9, "6", some 15⟩, [⟨.power, "State Marine Board", "deny registration for any period", ["revoked for intentional unlawful wildlife taking"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/a", some 16⟩, [], true⟩,
    ⟨⟨x9, "6/b", some 17⟩, [], true⟩,
    ⟨⟨x9, "7", some 18⟩, [⟨.power, "State Marine Board", "adopt rules implementing subsections (4) to (6)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s704_045 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "fishing derby", "multiday multistate fund-raiser angling event held in Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "derby", "fishing derby", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "fishing derby organizer", "register time and location with board", ["intends to use out-of-state guide"], [], "", "$50", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.power, "State Marine Board", "exempt registered fishing derby by permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.penalty, "derby organizer", "revocation of exemption and 1-year ban", ["violation of section"], [], "for one year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s704_050 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "insurance company", "notify board in writing of termination", ["cancels or refuses insurance"], [], "30 days prior to termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "State Marine Board", "send notice of suspension to outfitter", [], [], "upon receipt of termination notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "State Marine Board", "suspend certificate for failure to maintain", ["fails to maintain required insurance"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Marine Board", "reinstate registration without proof of insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s704_060 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "State Marine Board", "establish certification process for deer elk hunting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "State Marine Board", "charge fee for certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "outfitters and guides", "meet certification requirements", [], [], "prior calendar year before hunting season", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s704_065 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "boat-using outfitter and guide", "affix identifying boat decal to boat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "boat decal", "expires December 31 of each year", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s704_070 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "boat-using outfitter and guide", "equip nonmotorized boat with rescue throw bag", [], [], "", "", "waters rated class III or higher", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "boat-using outfitter and guide", "require passengers and guides wear PFD", [], ["Coast Guard inspected motorized boats"], "", "", "waters rated class III or higher", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x14, "1/c/A", some 4⟩, [⟨.duty, "boat-using outfitter and guide", "require guides have completed run in nonmotorized boat", [], [], "", "", "waters rated class III or higher", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c/B", some 5⟩, [⟨.duty, "boat-using outfitter and guide", "require guides have specified river training", [], [], "", "", "waters rated class III or higher", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 6⟩, [⟨.duty, "boat-using outfitter and guide", "ensure vessel complies with charter requirements", ["outfitter is charter guide"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 7⟩, [⟨.duty, "boat-using outfitter and guide", "make approved helmets available to passengers", [], [], "", "", "waters rated class III or higher", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 8⟩, [⟨.exemption, "motorized boats", "subsection (1)(b) personal flotation device requirement", ["inspected by Coast Guard"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s704_500 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "State Marine Board", "promulgate rules to carry out chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s704_510 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.establishment, "General Fund", "Outfitters and Guides Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Marine Board", "pay 704.020 moneys into account", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Outfitters and Guides Account", "appropriated continuously to board to carry out chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s704_520 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "State Marine Board", "submit registration list and information annually", [], [], "annually", "", "to tourism promotion agency", [], ""⟩], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "registration list", "includes names addresses and phone numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "registration list", "includes description of service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.effect, "registration list", "includes geographic area of service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.effect, "registration list", "includes outfitter and guide experience", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s704_525 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "State Marine Board", "appoint advisory committee for chapter advice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.procedure, "State Marine Board", "appoint eight members representing seven organizations", [], [], "", "8 members", "", [], ""⟩,
        ⟨.power, "State Marine Board", "adopt rules implementing paragraph", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.procedure, "State Marine Board", "appoint three public members", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.prohibition, "State Marine Board", "appoint multiple charter boat licensees", [], [], "", "maximum 1 licensee", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 5⟩, [⟨.duty, "advisory committee", "advise on board and industry communication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 6⟩, [⟨.duty, "advisory committee", "advise on competency testing need", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c", some 7⟩, [⟨.duty, "advisory committee", "advise on refining guide outfitter definitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/d", some 8⟩, [⟨.duty, "advisory committee", "advise on liability insurance adequacy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/e", some 9⟩, [⟨.duty, "advisory committee", "advise on identifying decals for motorboats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/f", some 10⟩, [⟨.duty, "advisory committee", "advise on Snake and Columbia reciprocity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s704_900 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "State Marine Board", "impose civil penalty for specified violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.procedure, "State Marine Board", "impose civil penalty under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.right, "person receiving notice", "request hearing within 30 days", [], [], "within 30 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "State Marine Board", "adopt rules including penalty schedule", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "civil penalty up to $1,000 per violation", [], [], "", "maximum $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.power, "State Marine Board", "remit or reduce civil penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/a", some 6⟩, [], true⟩,
    ⟨⟨x19, "6/a/A", some 7⟩, [⟨.duty, "State Marine Board", "consider prior violations in imposing penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/a/B", some 8⟩, [⟨.duty, "State Marine Board", "consider threat to public health safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b", some 9⟩, [⟨.power, "State Marine Board", "remit or mitigate penalty for public benefit", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Marine Board", "consider financial condition on violator request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 10⟩, [⟨.appropriation, "State Treasury", "credit recovered penalties to specified account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s704_990 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.penalty, "violator of specified statutes", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.penalty, "violator of ORS 704.030", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s704_010, c_s704_015, c_s704_020, c_s704_021, c_s704_023, c_s704_025, c_s704_027, c_s704_030, c_s704_035, c_s704_040, c_s704_045, c_s704_050, c_s704_060, c_s704_065, c_s704_070, c_s704_500, c_s704_510, c_s704_520, c_s704_525, c_s704_900, c_s704_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s704_010, c_s704_015, c_s704_020, c_s704_021, c_s704_023, c_s704_025, c_s704_027, c_s704_030, c_s704_035, c_s704_040, c_s704_045, c_s704_050, c_s704_060, c_s704_065, c_s704_070, c_s704_500, c_s704_510, c_s704_520, c_s704_525, c_s704_900, c_s704_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T704.N0
