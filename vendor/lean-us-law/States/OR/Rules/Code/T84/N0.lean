import UsLaw.Kernel.Norm
import States.OR.Code.T84.S0

namespace States.OR.Rules.Code.T84.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T84.«s84.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T84.«s84.004»
noncomputable abbrev x2 : Sec := States.OR.Code.T84.«s84.007»
noncomputable abbrev x3 : Sec := States.OR.Code.T84.«s84.010»
noncomputable abbrev x4 : Sec := States.OR.Code.T84.«s84.013»
noncomputable abbrev x5 : Sec := States.OR.Code.T84.«s84.014»
noncomputable abbrev x6 : Sec := States.OR.Code.T84.«s84.016»
noncomputable abbrev x7 : Sec := States.OR.Code.T84.«s84.019»
noncomputable abbrev x8 : Sec := States.OR.Code.T84.«s84.022»
noncomputable abbrev x9 : Sec := States.OR.Code.T84.«s84.025»
noncomputable abbrev x10 : Sec := States.OR.Code.T84.«s84.028»
noncomputable abbrev x11 : Sec := States.OR.Code.T84.«s84.031»
noncomputable abbrev x12 : Sec := States.OR.Code.T84.«s84.034»
noncomputable abbrev x13 : Sec := States.OR.Code.T84.«s84.037»
noncomputable abbrev x14 : Sec := States.OR.Code.T84.«s84.040»
noncomputable abbrev x15 : Sec := States.OR.Code.T84.«s84.043»
noncomputable abbrev x16 : Sec := States.OR.Code.T84.«s84.046»
noncomputable abbrev x17 : Sec := States.OR.Code.T84.«s84.049»
noncomputable abbrev x18 : Sec := States.OR.Code.T84.«s84.052»
noncomputable abbrev x19 : Sec := States.OR.Code.T84.«s84.055»
noncomputable abbrev x20 : Sec := States.OR.Code.T84.«s84.058»
noncomputable abbrev x21 : Sec := States.OR.Code.T84.«s84.061»
noncomputable abbrev x22 : Sec := States.OR.Code.T84.«s84.063»
noncomputable abbrev x23 : Sec := States.OR.Code.T84.«s84.064»
noncomputable abbrev x24 : Sec := States.OR.Code.T84.«s84.067»
noncomputable abbrev x25 : Sec := States.OR.Code.T84.«s84.070»
noncomputable abbrev x26 : Sec := States.OR.Code.T84.«s84.072»

noncomputable def c_s84_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.other, "ORS 84.001 to 84.061", "cited as Uniform Electronic Transactions Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_004 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Agreement", "bargain of parties in fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Automated transaction", "transaction conducted without individual ordinary review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Computer program", "statements or instructions for information processing system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "Contract", "total legal obligation resulting from parties' agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "Electronic", "technology with electrical, digital, magnetic, wireless capabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.definition, "Electronic agent", "computer program or automated means acting independently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.definition, "Electronic record", "record created or stored by electronic means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.definition, "Electronic signature", "electronic sound, symbol, process executed to sign", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.definition, "Governmental agency", "executive, legislative, judicial agency of federal, state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 9⟩, [⟨.definition, "Information", "data, text, images, sounds, codes, programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 10⟩, [⟨.definition, "Information processing system", "electronic system for processing information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 11⟩, [⟨.definition, "Person", "individual, legal or commercial entity, governmental agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 12⟩, [⟨.definition, "Record", "information inscribed on tangible or retrievable medium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14", some 13⟩, [⟨.definition, "Security procedure", "procedure verifying signature, record, performance or detecting errors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15", some 14⟩, [⟨.definition, "State", "state, territory, possession, DC, Indian tribe", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16", some 15⟩, [⟨.definition, "Transaction", "action between persons relating to business affairs", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s84_007 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "ORS 84.001 to 84.061", "apply to electronic records and signatures", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.exemption, "wills, codicils, testamentary trusts", "exempt from ORS 84.001 to 84.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.exemption, "Uniform Commercial Code", "exempt from Act", [], ["ORS chapters 72 and 72A"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.effect, "ORS 84.001 to 84.061", "apply to records governed by other law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.effect, "electronic transaction", "subject to other substantive law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s84_010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "ORS 84.001 to 84.061", "apply to records or signatures created", [], [], "on or after June 22, 2001", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_013 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.exemption, "record or signature", "not required to be electronic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "ORS 84.001 to 84.061", "apply only when parties agree electronically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.right, "party agreeing to electronic transaction", "refuse other electronic transactions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "parties", "waive right to refuse electronic transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.effect, "provisions of ORS 84.001-84.061", "may be varied by agreement", [], ["otherwise provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.effect, "legal consequences of electronic item", "determined by Act and other law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s84_014 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.exemption, "governmental agency", "does not require agreement for electronic transactions", ["regularly conducts business electronically"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_016 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.purpose, "ORS 84.001 to 84.061", "construed to facilitate electronic transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.purpose, "ORS 84.001 to 84.061", "construed consistent with reasonable electronic practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.purpose, "ORS 84.001 to 84.061", "construed to make uniform law among states", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s84_019 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "court or person", "deny record legal effect solely because electronic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "court or person", "deny contract legal effect solely because electronic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "electronic record", "satisfies statutory writing requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.effect, "electronic signature", "satisfies statutory signature requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s84_022 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "electronic record capable of retention", "satisfies writing requirement", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "electronic record capable of retention", "sender does not inhibit printing or storing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 5⟩, [⟨.duty, "sender", "post or display record as specified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 6⟩, [⟨.duty, "sender", "send record by specified method", [], ["subsection (4)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 7⟩, [⟨.duty, "sender", "format information in specified manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 8⟩, [⟨.effect, "inhibited electronic record", "not enforceable against recipient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 9⟩, [⟨.prohibition, "parties", "vary requirements of section by agreement", [], ["subsection (4)(a)", "subsection (4)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a", some 10⟩, [⟨.permission, "parties", "vary retention requirement by agreement", ["underlying writing requirement allows variance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 11⟩, [⟨.permission, "parties", "vary mail requirement by agreement", ["underlying law permits variance"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s84_025 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "electronic record or signature", "attributable to person if person's act", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party", "show act by any manner including security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "effect of attributed record", "determined from context, circumstances, agreement, law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s84_028 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.permission, "conforming party", "avoid effect of changed or erroneous record", ["parties agreed to security procedure", "other party failed to conform", "would have detected error"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.permission, "individual", "avoid effect of erroneous electronic record", ["automated transaction", "agent provided no correction opportunity", "individual satisfies 2/a to 2/c"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.duty, "individual", "promptly notify other person of error", [], [], "when learning of error", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.duty, "individual", "take reasonable steps to return consideration", [], [], "when learning of error", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.duty, "individual", "not use or receive benefit from consideration", [], [], "when learning of error", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [⟨.effect, "change or error", "has effect under other law or contract", ["subsections 1 and 2 do not apply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 8⟩, [⟨.prohibition, "parties", "vary subsections 2 and 3 by agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 8]⟩

noncomputable def c_s84_031 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "electronic signature of authorized person", "satisfies notarization or oath requirement", ["authorized signature and required info attached"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_034 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.effect, "electronic record", "satisfies record retention requirement", ["accurately reflects final record", "remains accessible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.effect, "electronic record", "satisfies record retention requirement", ["accurately reflects final record", "remains accessible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.exemption, "transmission-enabling information", "record retention requirement does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.permission, "person", "use services of another person", ["subsection 1 requirements satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 5⟩, [⟨.effect, "electronic record retained under subsection 1", "satisfies original form presentation or retention requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 6⟩, [⟨.effect, "electronic record of check front and back", "satisfies check retention requirement", ["retained under subsection 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 7⟩, [⟨.effect, "electronic record retained under subsection 1", "satisfies evidentiary or audit retention law", [], ["later enacted law specifically prohibits"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 8⟩, [⟨.power, "governmental agency", "specify additional record retention requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s84_037 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "proceeding", "exclude record or signature solely because electronic", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_040 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "interaction of electronic agents", "may form contract", ["no individual aware of actions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "interaction of agent and individual", "may form contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "substantive applicable law", "determines contract terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s84_043 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.effect, "electronic record", "is sent", [], ["otherwise agreed", "i:addressed properly", "processable form", "outside sender control"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.effect, "electronic record", "is sent", [], ["otherwise agreed", "i:addressed properly", "processable form", "outside sender control"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.effect, "electronic record", "is sent", [], ["otherwise agreed", "i:addressed properly", "processable form", "outside sender control"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 4⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 5⟩, [⟨.effect, "electronic record", "is received", [], ["otherwise agreed", "i:enters designated processing system", "processable form"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 6⟩, [⟨.effect, "electronic record", "is received", [], ["otherwise agreed", "i:enters designated processing system", "processable form"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 7⟩, [⟨.effect, "subsection 2", "applies regardless of physical system location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 8⟩, [⟨.effect, "electronic record", "deemed sent and received at business places", [], ["otherwise agreed or expressly provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/a", some 9⟩, [⟨.definition, "place of business", "place closest to transaction", ["multiple places of business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 10⟩, [⟨.definition, "place of business", "residence", ["no place of business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 11⟩, [⟨.effect, "electronic record", "is received even if individual unaware", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 12⟩, [⟨.effect, "receipt of electronic acknowledgment", "establishes receipt but not content correspondence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 13⟩, [⟨.effect, "other applicable law", "determines legal effect of defective transmission", ["person aware not sent or received"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "parties", "vary subsection 7 by agreement", [], ["permitted by other law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s84_046 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.definition, "transferable record", "electronic record note or document if written", ["issuer agreed is transferable record"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.definition, "transferable record", "electronic record note or document if written", ["issuer agreed is transferable record"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.effect, "person", "has control of transferable record", ["system reliably establishes person as transferee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [⟨.effect, "person", "deemed to have control of record", ["criteria in paragraphs 3/a-3/f met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 5⟩, [⟨.effect, "authoritative copy", "must be unique identifiable and generally unalterable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x16, "3/b/A", some 7⟩, [⟨.effect, "authoritative copy", "must identify person asserting control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b/B", some 8⟩, [⟨.effect, "authoritative copy", "must identify person asserting control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 9⟩, [⟨.effect, "authoritative copy", "must be communicated to and maintained", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/d", some 10⟩, [⟨.effect, "revisions adding assignee", "can be made only with controller consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/e", some 11⟩, [⟨.effect, "each copy", "must be readily identifiable as copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/f", some 12⟩, [⟨.effect, "any revision", "must be readily identifiable as authorized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 13⟩, [⟨.effect, "person having control", "is holder under UCC with rights", [], ["otherwise agreed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 14⟩, [⟨.effect, "obligor under transferable record", "has same rights as equivalent UCC obligor", [], ["otherwise agreed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 15⟩, [⟨.duty, "person seeking enforcement", "provide reasonable proof of control", ["requested by obligor"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s84_049 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "governmental agency", "determine whether to create or convert records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "authorized person", "approve conversion into electronic record", [], [], "", "", "agency policies", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s84_052 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "governmental agency", "determine whether to send and accept electronic", [], ["ORS 84.034 6"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.power, "governmental agency", "specify format and systems for records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.power, "governmental agency", "specify electronic signature type manner and criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 4⟩, [⟨.power, "governmental agency", "specify control processes for record preservation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/d", some 5⟩, [⟨.power, "governmental agency", "specify other required attributes for records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 6⟩, [⟨.exemption, "governmental agency", "not required to use electronic records", [], ["ORS 84.034 6"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s84_055 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "governmental agency", "promote consistency and specify standard levels", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_058 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "provisions of ORS 84.001 to 84.061", "severable upon invalidity of provision", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_061 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.purpose, "ORS 84.001 to 84.061", "adopts UETA and supersedes federal E-SIGN", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_063 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "governmental agency", "adopt rules to implement provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_064 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "State Chief Information Officer", "make determinations and adopt standards", [], [], "", "", "state agencies", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "State Chief Information Officer", "adopt rules governing agency electronic signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.definition, "state agency", "every state officer board department institution agency", [], ["legislative assembly courts district attorneys"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s84_067 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.other, "State Archivist", "powers and duties not limited by 84.049", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s84_070 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x25, "1/a/A", some 2⟩, [⟨.definition, "consumer", "individual obtaining products or services for personal use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a/B", some 3⟩, [⟨.definition, "consumer", "legal representative of individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 4⟩, [⟨.definition, "electronic record, information, transaction", "meanings given in ORS 84.004", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 5⟩, [⟨.effect, "electronic record", "satisfies writing requirement for consumer information", ["paragraphs 2/a to 2/d satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 6⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["consumer affirmatively consented"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x25, "2/b/A", some 8⟩, [], true⟩,
    ⟨⟨x25, "2/b/A/i", some 9⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["statement informs of nonelectronic right"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b/A/ii", some 10⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["statement informs of withdrawal right and consequences"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b/B", some 11⟩, [], true⟩,
    ⟨⟨x25, "2/b/B/i", some 12⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["statement informs of consent scope"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b/B/ii", some 13⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["statement informs of consent scope"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b/C", some 14⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["statement describes withdrawal and updating procedures"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b/D", some 15⟩, [], true⟩,
    ⟨⟨x25, "2/b/D/i", some 16⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["statement informs how to obtain paper copy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b/D/ii", some 17⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["statement informs whether fee charged"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 18⟩, [], true⟩,
    ⟨⟨x25, "2/c/A", some 19⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["statement of hardware software requirements provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c/B", some 20⟩, [⟨.effect, "electronic record", "satisfies writing requirement", ["consumer consents electronically demonstrating access capability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 21⟩, [], true⟩,
    ⟨⟨x25, "2/d/A", some 22⟩, [], true⟩,
    ⟨⟨x25, "2/d/A/i", some 23⟩, [⟨.duty, "person providing record", "provide statement of revised hardware software", ["hardware or software change creates risk"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d/A/ii", some 24⟩, [⟨.duty, "person providing record", "provide statement of fee-free withdrawal right", ["hardware or software change creates risk"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d/B", some 25⟩, [⟨.duty, "person providing record", "again comply with paragraph 2/c", ["hardware or software change creates risk"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/a", some 27⟩, [⟨.other, "ORS 84.001 to 84.061", "does not affect disclosure content or timing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 28⟩, [⟨.permission, "person", "provide record electronically", ["method provides verification or acknowledgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 29⟩, [⟨.prohibition, "court", "deny contract validity solely for consent defect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 30⟩, [⟨.effect, "withdrawal of consent", "does not affect validity of prior records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "withdrawal of consent", "effective within reasonable period after receipt", [], [], "", "", "", [], ""⟩,
        ⟨.right, "consumer", "treat noncompliance with 2/d as withdrawal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 31⟩, [⟨.effect, "stored reproduciable oral communication", "qualifies as notice or document delivered electronically", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 32⟩, [⟨.exemption, "prior consented records", "subsections 2 to 6 do not apply", ["consented before June 22, 2001"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 33⟩, [⟨.effect, "court", "may deny electronic record validity", ["not capable of retention and reproduction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "9", some 34⟩, [⟨.effect, "electronic insurance record", "satisfies writing requirement", ["subsections 2 and 10/c satisfied"], [], "", "", "", [], ""⟩,
        ⟨.effect, "confirmation of electronic delivery", "sufficient proof of notice", ["proof of mailing sufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10", some 35⟩, [], true⟩,
    ⟨⟨x25, "10/a", some 36⟩, [⟨.prohibition, "person", "use electronic record for utility termination notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/b", some 37⟩, [⟨.prohibition, "person", "use electronic record for residence foreclosure eviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/c", some 38⟩, [⟨.prohibition, "person", "use electronic record for health life cancellation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/d", some 39⟩, [⟨.prohibition, "person", "use electronic record for product recall notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "11", some 40⟩, [⟨.exemption, "hazardous materials transportation documents", "ORS 84.001 to 84.061 does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s84_072 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.definition, "Agreement", "meaning given in ORS 84.004", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.definition, "Public body", "meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 3⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 4⟩, [⟨.permission, "public body", "send required notice by electronic mail", ["law does not prohibit electronic mail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 5⟩, [⟨.permission, "public body", "send required notice by electronic mail", ["person agreed to electronic mail delivery"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x26, "2/c/A", some 7⟩, [⟨.permission, "public body", "send required notice by electronic mail", ["statement given stating email address usage"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c/B", some 8⟩, [⟨.permission, "public body", "send required notice by electronic mail", ["statement given stating withdrawal and regular-mail election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/d", some 9⟩, [⟨.permission, "public body", "send required notice by electronic mail", ["person has not withdrawn agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 10⟩, [⟨.duty, "public body", "describe agreement withdrawal method", [], [], "", "", "statement and each email notice", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 11⟩, [⟨.effect, "conforming electronic notice", "presumed received under ORS 84.043 (2)", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person", "rebut presumption of receipt", [], ["failed entry or wrong form shown"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/a", some 15⟩, [⟨.effect, "ORS 84.001 to 84.061", "apply to electronic notices and agreements", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/b", some 16⟩, [⟨.definition, "notice sent by electronic mail", "electronic record under ORS 84.004", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 15, some 16]⟩

noncomputable def all : List Coverage := [c_s84_001, c_s84_004, c_s84_007, c_s84_010, c_s84_013, c_s84_014, c_s84_016, c_s84_019, c_s84_022, c_s84_025, c_s84_028, c_s84_031, c_s84_034, c_s84_037, c_s84_040, c_s84_043, c_s84_046, c_s84_049, c_s84_052, c_s84_055, c_s84_058, c_s84_061, c_s84_063, c_s84_064, c_s84_067, c_s84_070, c_s84_072]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s84_001, c_s84_004, c_s84_007, c_s84_010, c_s84_013, c_s84_014, c_s84_016, c_s84_019, c_s84_022, c_s84_025, c_s84_028, c_s84_031, c_s84_034, c_s84_037, c_s84_040, c_s84_043, c_s84_046, c_s84_049, c_s84_052, c_s84_055, c_s84_058, c_s84_061, c_s84_063, c_s84_064, c_s84_067, c_s84_070, c_s84_072].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T84.N0
