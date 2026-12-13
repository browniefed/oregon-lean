import UsLaw.Kernel.Norm
import States.OR.Code.T45.S0

namespace States.OR.Rules.Code.T45.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T45.«s45.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T45.«s45.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T45.«s45.040»
noncomputable abbrev x3 : Sec := States.OR.Code.T45.«s45.130»
noncomputable abbrev x4 : Sec := States.OR.Code.T45.«s45.132»
noncomputable abbrev x5 : Sec := States.OR.Code.T45.«s45.135»
noncomputable abbrev x6 : Sec := States.OR.Code.T45.«s45.138»
noncomputable abbrev x7 : Sec := States.OR.Code.T45.«s45.142»
noncomputable abbrev x8 : Sec := States.OR.Code.T45.«s45.250»
noncomputable abbrev x9 : Sec := States.OR.Code.T45.«s45.260»
noncomputable abbrev x10 : Sec := States.OR.Code.T45.«s45.270»
noncomputable abbrev x11 : Sec := States.OR.Code.T45.«s45.272»
noncomputable abbrev x12 : Sec := States.OR.Code.T45.«s45.273»
noncomputable abbrev x13 : Sec := States.OR.Code.T45.«s45.275»
noncomputable abbrev x14 : Sec := States.OR.Code.T45.«s45.285»
noncomputable abbrev x15 : Sec := States.OR.Code.T45.«s45.288»
noncomputable abbrev x16 : Sec := States.OR.Code.T45.«s45.291»
noncomputable abbrev x17 : Sec := States.OR.Code.T45.«s45.292»
noncomputable abbrev x18 : Sec := States.OR.Code.T45.«s45.294»
noncomputable abbrev x19 : Sec := States.OR.Code.T45.«s45.297»
noncomputable abbrev x20 : Sec := States.OR.Code.T45.«s45.400»
noncomputable abbrev x21 : Sec := States.OR.Code.T45.«s45.900»

noncomputable def c_s45_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "testimony", "taken by affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "testimony", "taken by deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.effect, "testimony", "taken by oral examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.effect, "testimony", "taken by remote examination under ORS 45.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.effect, "testimony", "taken by grand jury simultaneous TV transmission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.effect, "testimony", "taken by declaration under penalty of perjury", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s45_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "affidavit", "written declaration under oath without adverse notice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s45_040 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.definition, "oral examination", "examination in presence of deciding tribunal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s45_130 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.permission, "party against whom remedy allowed", "serve notice requiring affiant production", ["remedy allowed upon affidavit or declaration"], [], "", "", "", [], ""⟩,
        ⟨.effect, "party obtaining provisional remedy", "loses benefit of affidavit and proceedings", [], ["produces affiant or declarant for examination"], "within eight days or ordered time", "", "", [], ""⟩,
        ⟨.right, "either party", "examine affiant or declarant", ["affiant or declarant produced"], [], "", "", "", [], ""⟩,
        ⟨.duty, "party obtaining provisional remedy", "produce affiant or declarant", [], [], "", "", "county where remedy allowed", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s45_132 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.definition, "deposition", "taking testimony for discovery, perpetuation, or arbitration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s45_135 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.prohibition, "party in civil action", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.prohibition, "person with financial interest", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.prohibition, "attorney for party", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.prohibition, "attorney for interested person", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [⟨.prohibition, "employee of party", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/f", some 6⟩, [⟨.prohibition, "employee of party's attorney", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/g", some 7⟩, [⟨.prohibition, "employee of interested person", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/h", some 8⟩, [⟨.prohibition, "employee of interested person's attorney", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/i", some 9⟩, [⟨.prohibition, "relative within third degree", "stenographically report deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 10⟩, [⟨.prohibition, "any person", "introduce unlawfully reported deposition in evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 11⟩, [⟨.definition, "attorney", "includes OSB associate licensee within practice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s45_138 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "person recording or reporting deposition", "ensure accurate and complete recording", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person employing deposition reporter", "modify or attempt modifying record", [], ["correction of errors"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "person recording or reporting deposition", "provide equal services and equal rates", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person recording or reporting deposition", "distribute copies at same time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "person recording or reporting deposition", "disclose fee rates to identified counsel", [], ["accounting provided under paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.duty, "person recording or reporting deposition", "provide individual accounting of all fees", [], ["rates disclosed under paragraph (a)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s45_142 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "person recording or reporting deposition", "disclose full-time or part-time contract", [], [], "before recording or reporting", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x7, "2", some 5⟩, [⟨.right, "any party", "object to person recording deposition", ["person has specified contract"], [], "", "", "", [], ""⟩,
        ⟨.duty, "parties", "attempt to agree upon different reporter", ["party objects under subsection (2)"], [], "", "", "", [], ""⟩,
        ⟨.right, "any party", "move court to appoint independent reporter", ["parties cannot reach agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [⟨.exemption, "objecting party", "no penalty, sanction, or fee liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [⟨.exemption, "single deposition, case, or incident", "exempt from section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 8⟩, [⟨.exemption, "public body or federal reporter", "exempt from section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s45_250 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.permission, "any party", "use deposition to contradict or impeach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.permission, "adverse party", "use party or agent's deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 4⟩, [⟨.permission, "any party", "use deposition for any purpose", ["witness is dead"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 5⟩, [⟨.permission, "any party", "use deposition for any purpose", ["witness unable to attend or testify"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 6⟩, [⟨.permission, "any party", "use deposition for any purpose", ["unable to procure witness by subpoena"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 7⟩, [⟨.permission, "any party", "use deposition for any purpose", ["exceptional circumstances exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/e", some 8⟩, [⟨.permission, "any party", "use deposition for any purpose", ["deposition taken under ORCP 39 I"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 9⟩, [⟨.effect, "failure to subpoena at deposition", "insufficient grounds alone to deny use", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s45_260 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.right, "adverse party", "require introduction of relevant deposition parts", ["party offers part of deposition"], [], "", "", "", [], ""⟩,
        ⟨.permission, "any party", "introduce other parts of deposition", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "excluded deposition portion", "excludes related adverse examination", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s45_270 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "substitution of parties", "does not affect deposition use", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "party to subsequent action", "use lawfully taken prior deposition", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "prior deposition used", "deemed evidence of party reading it", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s45_272 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.definition, "adjudicatory proceeding", "contested case hearing under chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.definition, "adjudicatory proceeding", "agency hearing determining specific legal rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.definition, "agency", "meaning given in ORS 183.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.definition, "critical stage of the proceeding", "meaning given in ORS 147.500", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.definition, "victim", "meaning given in ORS 147.500", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s45_273 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.purpose, "state of Oregon", "secure rights through qualified interpreters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "provide qualification and use procedure", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 45.272 to 45.297", "does not abridge other legal rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s45_275 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "court or hearing officer", "appoint qualified interpreter", ["necessary under subparagraphs (A)-(C)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x13, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x13, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x13, "1/b", some 5⟩, [⟨.duty, "court", "appoint qualified interpreter for victim", ["victim exercises constitutional rights"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 6⟩, [⟨.prohibition, "court or agency", "charge fee for appointing interpreter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 7⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 8⟩, [⟨.duty, "county", "pay fair compensation for interpreter", [], [], "", "", "county or justice court", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 9⟩, [⟨.duty, "city", "pay fair compensation for interpreter", [], [], "", "", "municipal court", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 10⟩, [⟨.duty, "state", "pay fair compensation for interpreter", [], [], "", "", "circuit court", [], ""⟩], true⟩,
    ⟨⟨x13, "3/d", some 11⟩, [⟨.duty, "agency", "pay fair compensation for interpreter", [], [], "", "", "adjudicatory proceeding", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 12⟩, [⟨.right, "party, victim or witness", "request appointment of different interpreter", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "requesting person", "show good cause for substitution", ["substitution will delay proceeding"], [], "", "", "", [], ""⟩,
        ⟨.right, "any party", "object to interpreter for good cause", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party using nonappointed interpreter", "bear additional costs beyond original amount", [], ["different interpreter appointed for cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 13⟩, [⟨.power, "judge or hearing officer", "substitute different interpreter on own motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 14⟩, [⟨.power, "court", "allow interpreter expenses as costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 15⟩, [⟨.duty, "court or hearing officer", "require interpreter to state name, certification", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "certified interpreter", "no oath, affirmation, or qualification submission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "uncertified interpreter", "make oath or affirmation; submit qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 16⟩, [], true⟩,
    ⟨⟨x13, "8/a", some 17⟩, [⟨.definition, "hearing officer", "includes administrative law judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8/b", some 18⟩, [⟨.definition, "non-English-speaking person", "person not speaking English adequately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8/c", some 19⟩, [⟨.definition, "qualified interpreter", "person able to interpret meaning accurately", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s45_285 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.definition, "assistive communication device", "equipment facilitating communication by disabled person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.definition, "hearing officer", "includes administrative law judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.definition, "person with a disability", "person unable to understand or communicate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.definition, "qualified interpreter", "person able to interpret for disabled", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 5⟩, [⟨.duty, "court or hearing officer", "appoint interpreter and provide assistive devices", ["necessary for disabled party or witness"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 6⟩, [⟨.duty, "court", "appoint interpreter and provide assistive devices", ["necessary for disabled victim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 7⟩, [⟨.prohibition, "court or agency", "charge fee for interpreter or device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 8⟩, [], false⟩,
    ⟨⟨x14, "5/a", some 9⟩, [⟨.duty, "county", "pay interpreter or device compensation", [], [], "", "", "county or justice court", [], ""⟩], true⟩,
    ⟨⟨x14, "5/b", some 10⟩, [⟨.duty, "city", "pay interpreter or device compensation", [], [], "", "", "municipal court", [], ""⟩], true⟩,
    ⟨⟨x14, "5/c", some 11⟩, [⟨.duty, "state", "pay interpreter or device compensation", [], [], "", "", "circuit court", [], ""⟩], true⟩,
    ⟨⟨x14, "5/d", some 12⟩, [⟨.duty, "agency", "pay interpreter or device compensation", [], [], "", "", "adjudicatory proceeding", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s45_288 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.definition, "hearing officer", "includes administrative law judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.definition, "non-English-speaking person", "meaning given in ORS 45.275", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.definition, "person with a disability", "meaning given in ORS 45.285", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.definition, "qualified interpreter", "interpreter meeting ORS 45.285 or 45.275", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 5⟩, [⟨.duty, "court or hearing officer", "appoint certified qualified interpreter", [], ["certified interpreter unavailable or party requests"], "", "", "", [], ""⟩,
        ⟨.duty, "court or hearing officer", "appoint qualified interpreter", ["no certified interpreter available"], [], "", "", "", [], ""⟩,
        ⟨.power, "court or hearing officer", "appoint qualified interpreter without certification", ["requested by party, victim, witness"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 6⟩, [⟨.effect, "section requirements", "apply to disabled and non-English-speaking persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 7⟩, [⟨.prohibition, "court or hearing officer", "appoint person with conflict of interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/a", some 8⟩, [], true⟩,
    ⟨⟨x15, "4/b", some 9⟩, [⟨.prohibition, "court or hearing officer", "appoint person unable to understand or be understood", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/c", some 10⟩, [⟨.prohibition, "court or hearing officer", "appoint person unable to work cooperatively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 11⟩, [⟨.power, "Supreme Court", "adopt code of professional responsibility", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "interpreters", "comply with code of professional responsibility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s45_291 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "State Court Administrator", "establish interpreter certification program by rule", ["funding is available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.power, "State Court Administrator", "prescribe form and content of applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.power, "State Court Administrator", "prescribe and collect reasonable fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.power, "State Court Administrator", "establish categories of certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.power, "State Court Administrator", "establish minimum competency requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.power, "State Court Administrator", "establish interpreter teaching programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 6⟩, [⟨.power, "State Court Administrator", "prescribe and administer examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/g", some 7⟩, [⟨.power, "State Court Administrator", "establish grounds for certificate actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/h", some 8⟩, [⟨.power, "State Court Administrator", "establish process for program input", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/i", some 9⟩, [⟨.power, "State Court Administrator", "establish process for compliance comments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/j", some 10⟩, [⟨.power, "State Court Administrator", "establish process for code compliance input", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/k", some 11⟩, [⟨.power, "State Court Administrator", "establish process for certificate review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 12⟩, [⟨.power, "State Court Administrator", "certify interpreter certified by federal/state equivalent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s45_292 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "person", "use certified court interpreter designation", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.exemption, "person certified under ORS 45.291", "exempt from title restriction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.exemption, "person certified by federal courts", "exempt from title restriction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.exemption, "person certified by equivalent state", "exempt from title restriction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s45_294 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.establishment, "General Fund of State Treasury", "Court Interpreter and Shorthand Reporter Certification Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "pay interpreter/reporter fees into State Treasury", [], [], "", "", "account", [], ""⟩,
        ⟨.appropriation, "State Court Administrator", "continuously appropriated moneys in certification account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "State Court Administrator", "apply for and receive funds or grants", [], [], "", "", "credited to account", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s45_297 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "State Court Administrator", "enter interpreter service contracts; set uniform policies", [], ["Chief Justice approval"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s45_400 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.right, "party", "move for remote location testimony", [], [], "", "", "civil or 419B proceeding", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "moving party", "give advance written notice to all parties", [], [], "sufficiently in advance of hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.power, "court", "allow remote location testimony on good cause", [], ["prejudice outweighs good cause", "subsection 5"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x20, "3/b/A", some 5⟩, [⟨.effect, "witness unavailability factor", "supports finding of good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/B", some 6⟩, [⟨.effect, "unsecured attendance factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/C", some 7⟩, [⟨.effect, "undue hardship factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/D", some 8⟩, [⟨.effect, "practical deposition alternative factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/E", some 9⟩, [⟨.effect, "other circumstances factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 10⟩, [], true⟩,
    ⟨⟨x20, "3/c/A", some 11⟩, [⟨.effect, "evaluating credibility in person factor", "supports finding of prejudice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c/B", some 12⟩, [⟨.effect, "face-to-face cross-examination factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c/C", some 13⟩, [⟨.effect, "voluminous exhibits factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c/D", some 14⟩, [⟨.effect, "nature of proceeding factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c/E", some 15⟩, [⟨.effect, "reliable technology availability factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c/F", some 16⟩, [⟨.effect, "demonstrated personal appearance factor", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 17⟩, [⟨.power, "court", "authorize nonvisual transmission only if video unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 18⟩, [⟨.prohibition, "court", "allow remote testimony in jury trial", [], ["good cause and compelling need"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 19⟩, [⟨.duty, "moving party", "pay all remote location testimony costs", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "moving party", "recover remote testimony costs as disbursements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 20⟩, [⟨.exemption, "workers' compensation and administrative proceedings", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8", some 21⟩, [], true⟩,
    ⟨⟨x20, "8/a", some 22⟩, [⟨.definition, "remote location testimony", "live testimony outside courtroom via electronic transmission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8/b", some 23⟩, [⟨.definition, "simultaneous electronic transmission", "electronic communication permitting two-way interaction and public access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8/b/A", some 24⟩, [], true⟩,
    ⟨⟨x20, "8/b/B", some 25⟩, [], true⟩,
    ⟨⟨x20, "8/b/C", some 26⟩, [], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s45_900 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.penalty, "violator of ORS 45.135/45.138", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s45_010, c_s45_020, c_s45_040, c_s45_130, c_s45_132, c_s45_135, c_s45_138, c_s45_142, c_s45_250, c_s45_260, c_s45_270, c_s45_272, c_s45_273, c_s45_275, c_s45_285, c_s45_288, c_s45_291, c_s45_292, c_s45_294, c_s45_297, c_s45_400, c_s45_900]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s45_010, c_s45_020, c_s45_040, c_s45_130, c_s45_132, c_s45_135, c_s45_138, c_s45_142, c_s45_250, c_s45_260, c_s45_270, c_s45_272, c_s45_273, c_s45_275, c_s45_285, c_s45_288, c_s45_291, c_s45_292, c_s45_294, c_s45_297, c_s45_400, c_s45_900].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T45.N0
