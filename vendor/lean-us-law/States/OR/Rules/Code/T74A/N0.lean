import UsLaw.Kernel.Norm
import States.OR.Code.T74A.S0

namespace States.OR.Rules.Code.T74A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T74A.«s74A.1010»
noncomputable abbrev x1 : Sec := States.OR.Code.T74A.«s74A.1020»
noncomputable abbrev x2 : Sec := States.OR.Code.T74A.«s74A.1030»
noncomputable abbrev x3 : Sec := States.OR.Code.T74A.«s74A.1040»
noncomputable abbrev x4 : Sec := States.OR.Code.T74A.«s74A.1050»
noncomputable abbrev x5 : Sec := States.OR.Code.T74A.«s74A.1060»
noncomputable abbrev x6 : Sec := States.OR.Code.T74A.«s74A.1070»
noncomputable abbrev x7 : Sec := States.OR.Code.T74A.«s74A.1080»
noncomputable abbrev x8 : Sec := States.OR.Code.T74A.«s74A.2010»
noncomputable abbrev x9 : Sec := States.OR.Code.T74A.«s74A.2020»
noncomputable abbrev x10 : Sec := States.OR.Code.T74A.«s74A.2030»
noncomputable abbrev x11 : Sec := States.OR.Code.T74A.«s74A.2040»
noncomputable abbrev x12 : Sec := States.OR.Code.T74A.«s74A.2050»
noncomputable abbrev x13 : Sec := States.OR.Code.T74A.«s74A.2060»
noncomputable abbrev x14 : Sec := States.OR.Code.T74A.«s74A.2070»
noncomputable abbrev x15 : Sec := States.OR.Code.T74A.«s74A.2080»
noncomputable abbrev x16 : Sec := States.OR.Code.T74A.«s74A.2090»
noncomputable abbrev x17 : Sec := States.OR.Code.T74A.«s74A.2100»
noncomputable abbrev x18 : Sec := States.OR.Code.T74A.«s74A.2110»
noncomputable abbrev x19 : Sec := States.OR.Code.T74A.«s74A.2120»
noncomputable abbrev x20 : Sec := States.OR.Code.T74A.«s74A.3010»
noncomputable abbrev x21 : Sec := States.OR.Code.T74A.«s74A.3020»
noncomputable abbrev x22 : Sec := States.OR.Code.T74A.«s74A.3030»
noncomputable abbrev x23 : Sec := States.OR.Code.T74A.«s74A.3040»
noncomputable abbrev x24 : Sec := States.OR.Code.T74A.«s74A.3050»
noncomputable abbrev x25 : Sec := States.OR.Code.T74A.«s74A.4010»
noncomputable abbrev x26 : Sec := States.OR.Code.T74A.«s74A.4020»
noncomputable abbrev x27 : Sec := States.OR.Code.T74A.«s74A.4030»
noncomputable abbrev x28 : Sec := States.OR.Code.T74A.«s74A.4040»
noncomputable abbrev x29 : Sec := States.OR.Code.T74A.«s74A.4050»
noncomputable abbrev x30 : Sec := States.OR.Code.T74A.«s74A.4060»
noncomputable abbrev x31 : Sec := States.OR.Code.T74A.«s74A.5010»
noncomputable abbrev x32 : Sec := States.OR.Code.T74A.«s74A.5020»
noncomputable abbrev x33 : Sec := States.OR.Code.T74A.«s74A.5030»
noncomputable abbrev x34 : Sec := States.OR.Code.T74A.«s74A.5040»
noncomputable abbrev x35 : Sec := States.OR.Code.T74A.«s74A.5050»
noncomputable abbrev x36 : Sec := States.OR.Code.T74A.«s74A.5060»
noncomputable abbrev x37 : Sec := States.OR.Code.T74A.«s74A.5070»

noncomputable def c_s74A_1010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "Uniform Commercial Code–Funds Transfers", "cited as short title", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74A_1020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "chapter", "applies to defined funds transfers", [], ["ORS 74A.1080"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74A_1030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.definition, "beneficiary", "person paid by beneficiary's bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.definition, "beneficiary's bank", "bank identified to credit or pay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.definition, "payment order", "sender instruction to pay fixed amount", ["subsections (1)(c)(A) to (1)(c)(C) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/A", some 4⟩, [], true⟩,
    ⟨⟨x2, "1/c/B", some 5⟩, [], true⟩,
    ⟨⟨x2, "1/c/C", some 6⟩, [], true⟩,
    ⟨⟨x2, "1/d", some 7⟩, [⟨.definition, "receiving bank", "bank to which instruction is addressed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 8⟩, [⟨.definition, "sender", "person giving instruction to receiving bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 9⟩, [⟨.effect, "multi-payment instruction", "separate payment order for each payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 10⟩, [⟨.effect, "payment order", "issued when sent to receiving bank", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s74A_1040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "funds transfer", "series of transactions completing payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "intermediary bank", "receiving bank other than originator/beneficiary bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.definition, "originator", "sender of first payment order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [], true⟩,
    ⟨⟨x3, "4/a", some 4⟩, [⟨.definition, "originator's bank", "receiving bank of nonbank originator order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 5⟩, [⟨.definition, "originator's bank", "originator if originator is a bank", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s74A_1050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.definition, "authorized account", "deposit account designated for payment orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.definition, "bank", "financial institution defined in ORS 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.definition, "customer", "person having account or receiving orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.definition, "funds-transfer business day", "receiving bank open hours for processing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [⟨.definition, "funds-transfer system", "wire transfer network or communication system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 6⟩, [⟨.definition, "prove", "meet burden of establishing the fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 7⟩, [⟨.effect, "other definitions", "apply to this chapter per citations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 8⟩, [⟨.effect, "ORS chapter 74 definitions", "apply to this chapter and 71.1010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 9⟩, [⟨.effect, "ORS chapter 71", "general definitions and principles apply throughout", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s74A_1060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.procedure, "receiving bank", "determine time of receipt under 71.2020", [], [], "", "", "", [], ""⟩,
        ⟨.power, "receiving bank", "fix funds-transfer business day cutoff times", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "receiving bank", "treat late receipt as next opening", ["received after cutoff or close"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "execution or payment date", "treated as next funds-transfer business day", [], ["contrary stated in this chapter"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74A_1070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "Federal Reserve regulations", "supersede inconsistent provisions of this chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74A_1080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.exemption, "chapter", "does not apply to funds transfer", [], ["subsection (2)", "governed by EFTA"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "chapter", "applies to remittance transfers", [], ["remittance transfer is an EFT"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "Electronic Fund Transfer Act", "governs over inconsistent chapter provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s74A_2010 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.definition, "security procedure", "procedure established by agreement verifying orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.permission, "security procedure", "impose obligations and require specified devices", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "signature comparison or known address", "not by itself security procedure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s74A_2020 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "payment order", "authorized order of sender", ["authorized or bound by agency law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "payment order", "effective as order of customer", ["verified under commercially reasonable security procedure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x9, "3", some 4⟩, [⟨.exemption, "bank", "not required to follow violating instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 5⟩, [⟨.effect, "commercial reasonableness", "question of law determined by circumstances", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "security procedure", "deemed commercially reasonable", ["subsections (4)(a) and (4)(b) satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/a", some 6⟩, [], true⟩,
    ⟨⟨x9, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x9, "5", some 8⟩, [⟨.definition, "sender", "customer whose order is authorized or effective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 11⟩, [⟨.effect, "section", "applies to amendments and cancellations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 12⟩, [⟨.prohibition, "parties", "vary rights and obligations by agreement", [], ["this section and ORS 74A.2030"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 11, some 12]⟩

noncomputable def c_s74A_2030 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "receiving bank", "limit enforcement or retention by agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.prohibition, "receiving bank", "enforce or retain payment", ["customer proves order not caused entrusted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x10, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x10, "2", some 5⟩, [⟨.definition, "information", "includes access device, software or like", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 6⟩, [⟨.effect, "section", "applies to payment order amendments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s74A_2040 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "receiving bank", "refund payment and pay interest", ["order unauthorized and unenforceable"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "receiving bank", "not obligated to pay interest", ["customer failed prompt notice of unauthorized"], [], "reasonable time not exceeding 90 days", "", "", [], ""⟩,
        ⟨.prohibition, "receiving bank", "recovery from customer for notice failure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "parties", "fix reasonable time by agreement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "parties", "vary refund obligation by agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74A_2050 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.effect, "subsection (2) rules", "apply to erroneously directed payment order", ["accepted order transmitted under security procedure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.effect, "subsection (2) rules", "apply to payment order with excess amount", ["accepted order transmitted under security procedure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.effect, "subsection (2) rules", "apply to duplicate payment order", ["accepted order transmitted under security procedure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 5⟩, [⟨.exemption, "sender", "not obliged to pay erroneous order", ["sender complied", "bank failure caused undetected error"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 6⟩, [⟨.exemption, "sender", "not obliged to pay order", ["transfer completed", "described in (1)(a) or (c)"], [], "", "", "", [], ""⟩,
        ⟨.right, "receiving bank", "recover amount paid from beneficiary", [], [], "", "", "law governing mistake and restitution", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 7⟩, [⟨.exemption, "sender", "not obliged to pay excess amount", ["transfer completed", "described in (1)(b)"], [], "", "", "", [], ""⟩,
        ⟨.right, "receiving bank", "recover excess amount from beneficiary", [], [], "", "", "law governing mistake and restitution", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 8⟩, [⟨.duty, "sender", "exercise ordinary care to advise bank", [], [], "within reasonable time up to 90 days", "", "", [], ""⟩,
        ⟨.penalty, "sender", "liable for bank's incurred loss", ["bank proves failure of duty"], [], "", "up to order amount", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 9⟩, [⟨.effect, "this section", "applies to payment order amendments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s74A_2060 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "third-party communication system", "deemed agent of sender", [], ["Federal Reserve Banks funds-transfer system"], "", "", "", [], ""⟩,
        ⟨.effect, "terms of sender's order", "are terms transmitted by system", ["discrepancy exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "this section", "applies to cancellations and amendments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74A_2070 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "payment order identifying nonexistent person", "no person has rights as beneficiary", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "payment order identifying nonexistent person", "acceptance cannot occur", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.permission, "beneficiary's bank", "rely on identifying number", ["bank lacks knowledge of name-number conflict"], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.exemption, "beneficiary's bank", "need not determine if name matches number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.effect, "beneficiary's bank", "nobody has rights as beneficiary", ["paid by name or knows of conflict"], ["person entitled from originator"], "", "", "", [], ""⟩,
        ⟨.effect, "beneficiary's bank", "acceptance cannot occur", ["no person has beneficiary rights"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 4⟩, [], true⟩,
    ⟨⟨x14, "3/a", some 5⟩, [⟨.duty, "originator bank", "pay its accepted order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 6⟩, [⟨.exemption, "originator not a bank", "not obliged to pay its order", ["payee not entitled"], ["bank proves originator had notice"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 7⟩, [], true⟩,
    ⟨⟨x14, "4/a", some 8⟩, [⟨.right, "originator", "recover mistaken payment from payee", ["originator obliged to pay under subsection (3)"], [], "", "", "law of mistake and restitution", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b", some 9⟩, [⟨.right, "originator's bank", "recover mistaken payment from payee", ["originator not a bank and not obliged"], [], "", "", "law of mistake and restitution", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s74A_2080 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.permission, "receiving bank", "rely on identifying number", ["order identifies bank by number only"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "receiving bank", "need not verify number identifies bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "sender", "compensate receiving bank for loss and expenses", ["receiving bank relied on number"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 4⟩, [⟨.permission, "receiving bank", "rely on identifying number", ["sender is bank", "receiving bank lacks knowledge"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "receiving bank", "need not verify name-number match or bank", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sender bank", "compensate receiving bank for loss and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 5⟩, [⟨.effect, "rights and obligations", "governed by paragraph (a)", ["sender not bank", "bank proves sender notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 6⟩, [⟨.permission, "receiving bank", "rely on name", ["receiving bank lacks knowledge of discrepancy"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "receiving bank", "need not determine name and number match", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 7⟩, [⟨.effect, "reliance on name or number", "breach of ORS 74A.3020 (1)(a)", ["receiving bank knows of discrepancy"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s74A_2090 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "receiving bank other than beneficiary's", "accepts payment order when executed", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x16, "2/a/A", some 3⟩, [⟨.effect, "beneficiary's bank", "accepts order when paying beneficiary", [], ["subsections (3) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a/B", some 4⟩, [⟨.effect, "beneficiary's bank", "accepts order when notifying beneficiary", [], ["subsections (3) and (4)", "rejection or hold notice"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 5⟩, [⟨.effect, "beneficiary's bank", "accepts order upon receiving full payment", [], ["subsections (3) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 6⟩, [⟨.effect, "beneficiary's bank", "accepts order next funds-transfer business day", ["order covered", "not timely rejected"], ["subsections (3) and (4)", "rejected within 1 hour"], "", "", "", [], ""⟩,
        ⟨.duty, "beneficiary's bank", "pay interest on order amount", ["rejection notice late and account non-interest-bearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 7⟩, [⟨.prohibition, "receiving bank", "accept payment order before receipt", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "beneficiary's bank", "does not accept under (2)(b) or (c)", ["no account, closed, or credits not permitted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 8⟩, [⟨.prohibition, "originator's bank", "accept order before payment or execution date", [], [], "", "", "", [], ""⟩,
        ⟨.right, "originator's bank", "recover premature payment from beneficiary", ["order subsequently canceled under ORS 74A.2110(2)"], [], "", "", "law of mistake and restitution", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s74A_2100 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.procedure, "receiving bank", "reject payment order orally or in record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rejection", "effective when notice given", ["reasonable transmission means"], [], "", "", "", [], ""⟩,
        ⟨.effect, "rejection", "effective when notice received", ["unreasonable transmission means"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.effect, "means complying with agreement", "reasonable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.effect, "means not complying with agreement", "not reasonable", [], ["no significant delay resulted"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.duty, "receiving bank", "pay interest to sender on order", ["non-beneficiary bank failed to execute covered order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.effect, "unaccepted payment orders", "deemed rejected when bank suspends payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 5⟩, [⟨.effect, "acceptance of payment order", "precludes later rejection", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rejection of payment order", "precludes later acceptance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s74A_2110 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.procedure, "sender", "transmit cancellation or amendment orally or record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "cancellation or amendment communication", "not effective", ["security procedure exists"], ["verified under procedure", "bank agrees"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "cancellation or amendment communication", "effective to cancel or amend order", ["timely notice before bank accepts order"], ["subsection (1)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.effect, "accepted payment order", "cancellation or amendment not effective", [], ["receiving bank agrees", "system rule allows"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.effect, "accepted non-beneficiary payment order", "cancellation or amendment not effective", [], ["conforming cancellation of bank's order made"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.effect, "accepted beneficiary bank payment order", "cancellation or amendment not effective", [], ["unauthorized or sender mistake"], "", "", "", [], ""⟩,
        ⟨.right, "beneficiary's bank", "recover amount paid from beneficiary", ["payment order canceled or amended"], [], "", "", "law of mistake and restitution", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 5⟩, [⟨.effect, "unaccepted payment order", "canceled by operation of law", [], [], "close of fifth funds-transfer business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 6⟩, [⟨.prohibition, "receiving bank", "accept canceled payment order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "accepted payment order cancellation", "nullifies acceptance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "amendment of payment order", "deemed cancellation and reissue of order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 7⟩, [⟨.penalty, "sender", "liable for bank's losses and expenses", ["post-acceptance cancellation or amendment agreed or permitted"], ["otherwise agreed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 8⟩, [⟨.effect, "sender death or legal incapacity", "does not revoke payment order", [], ["bank knows and has opportunity to act"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 9⟩, [⟨.effect, "funds-transfer system rule", "not effective to extent of conflict", ["conflicts with subsection (3)(b)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s74A_2120 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.penalty, "receiving bank", "liable for breach of express agreement", ["fails to accept required payment order"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "receiving bank", "no duty to accept or act", [], ["as provided in chapter or express agreement"], "", "", "", [], ""⟩,
        ⟨.effect, "receiving bank liability", "limited to chapter and arises upon acceptance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "receiving bank liability", "not agent of sender, beneficiary, or party", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74A_3010 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "executed", "issuance of order carrying out received order", [], [], "", "", "receiving bank", [], ""⟩,
        ⟨.prohibition, "beneficiary's bank", "execute received payment order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "execution date", "day receiving bank may issue payment order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "execution date", "is day received or stated payment date", [], ["sender instructs otherwise"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74A_3020 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "receiving bank", "issue conforming order on execution date", [], ["subsections (2) to (4)"], "", "", "", [], ""⟩,
        ⟨.duty, "originator's and intermediary bank", "instruct subsequent bank according to sender instructions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "receiving bank", "transmit payment order by most expeditious means", ["expeditious means instructed"], ["subsections (2) to (4)"], "", "", "", [], ""⟩,
        ⟨.duty, "receiving bank", "transmit order timely for payment date", ["payment date instructed"], ["subsections (2) to (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [⟨.permission, "receiving bank", "use any reasonable funds-transfer system", [], ["otherwise instructed"], "", "", "", [], ""⟩,
        ⟨.power, "receiving bank", "disregard funds-transfer system instruction", ["bank determines not feasible or unduly delayed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.permission, "receiving bank", "transmit order by first class mail", [], ["subsection (1)(b)", "otherwise instructed"], "", "", "", [], ""⟩,
        ⟨.permission, "receiving bank", "transmit by instructed or equally expeditious means", ["particular means instructed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 5⟩, [], true⟩,
    ⟨⟨x21, "4/a", some 6⟩, [⟨.prohibition, "receiving bank", "deduct service charges from payment order amount", [], ["instructed by sender"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 7⟩, [⟨.prohibition, "receiving bank", "instruct subsequent bank to deduct service charges", [], ["instructed by sender"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s74A_3030 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.right, "receiving bank", "payment of sender's order under ORS 74A.4020(3)", ["order issued for greater amount or duplicate"], [], "", "", "", [], ""⟩,
        ⟨.right, "receiving bank", "recover excess payment from beneficiary", ["allowed by mistake and restitution law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.right, "receiving bank", "payment of sender's order under ORS 74A.4020(3)", ["issued for less and error corrected"], [], "", "", "", [], ""⟩,
        ⟨.right, "issuer of erroneous order", "receive or retain payment from sender to erroneous amount", ["error not corrected"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "receiving bank", "this subsection does not apply", ["lesser amount covers sender-instructed charges"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.exemption, "sender and previous senders", "not obliged to pay issued payment orders", ["sent to wrong beneficiary", "completed"], [], "", "", "", [], ""⟩,
        ⟨.right, "issuer of erroneous order", "recover payment from beneficiary", ["allowed by mistake and restitution law"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s74A_3040 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "sender of erroneously executed order", "exercise ordinary care to report execution error", [], [], "within reasonable time not exceeding 90 days", "", "", [], ""⟩,
        ⟨.exemption, "receiving bank", "not obliged to pay pre-notice interest", ["sender fails duty to report error"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "receiving bank", "recover from sender for reporting failure", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74A_3050 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "receiving bank", "pay delay interest to originator or beneficiary", ["ORS 74A.3020 breach delays payment"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "claimant", "recover additional damages", [], ["subsection (3) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "receiving bank", "liable for expenses, incidentals and interest losses", ["breach causes noncompletion, misroute, or noncompliance"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "claimant", "recover additional damages", [], ["subsection (3) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.effect, "damages including consequential damages", "recoverable to extent provided in express agreement", ["evidenced by a record"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 5⟩, [⟨.effect, "receiving bank", "liable for expenses, incidentals and interest losses", ["fails to execute obliged payment order"], [], "", "", "", [], ""⟩,
        ⟨.effect, "additional and consequential damages", "recoverable to extent in express agreement", ["evidenced by a record"], ["not otherwise recoverable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 6⟩, [⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 7⟩, [⟨.prohibition, "parties", "vary receiving bank liability by agreement", [], ["as stated in this section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6, some 7]⟩

noncomputable def c_s74A_4010 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.definition, "payment date", "day order payable to beneficiary by beneficiary's bank", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "sender", "determine payment date by instruction", [], ["cannot be earlier than receipt day"], "", "", "", [], ""⟩,
        ⟨.effect, "payment date", "day order received by beneficiary's bank", [], ["unless otherwise determined"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74A_4020 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.effect, "this section", "subject to ORS 74A.2050 and 74A.2070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "sender", "pay beneficiary's bank amount of accepted order", [], [], "due on payment date", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "sender", "pay receiving bank amount of accepted order", [], ["subsection (5)", "ORS 74A.3030"], "due on execution date", "", "", [], ""⟩,
        ⟨.exemption, "sender", "obligation to pay excused", ["funds transfer not completed by acceptance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.duty, "bank receiving payment", "refund payment sender was not obliged to pay", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "bank receiving payment", "pay interest from payment date on refund", [], ["ORS 74A.2040 and 74A.3040"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.right, "compliant sender", "receive or retain payment from its sender", ["funds transfer incomplete and intermediary refund suspended"], [], "", "", "", [], ""⟩,
        ⟨.effect, "first routing sender", "subrogated to refund rights against intermediary bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 5⟩, [⟨.prohibition, "parties", "vary sender excuse or refund rights by agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s74A_4030 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.effect, "payment of sender's obligation", "occurs upon final settlement through Fed or system", ["sender is bank"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.effect, "payment of sender's obligation", "occurs when credit withdrawn or withdrawable midnight", ["sender is bank crediting receiving bank account"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.effect, "payment of sender's obligation", "occurs when receiving bank debits sender's account", ["covered by withdrawable credit balance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 5⟩, [⟨.effect, "receiving bank", "receives final settlement when multilateral net settlement complete", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 6⟩, [⟨.effect, "sender's obligation to pay", "may be satisfied by multilateral setoff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 7⟩, [⟨.effect, "aggregate balance of obligations", "satisfied by setoff against other members' obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/d", some 8⟩, [⟨.procedure, "system", "determine aggregate balance after paragraph (b) setoff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 9⟩, [⟨.effect, "two banks", "set off total transmitted orders at day-end", ["pursuant to settlement agreement"], [], "", "", "", [], ""⟩,
        ⟨.effect, "two banks", "deemed to have made payment to each other", [], [], "", "", "to extent of setoff", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 10⟩, [⟨.procedure, "parties", "time of payment governed by general law", [], ["case covered by subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s74A_4040 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "beneficiary's bank", "pay amount of accepted order to beneficiary", [], ["ORS 74A.2110(5)", "74A.4050(4), (5)"], "due on payment date", "", "", [], ""⟩,
        ⟨.duty, "beneficiary's bank", "pay on next funds-transfer business day", ["accepted after close of business day"], [], "", "", "", [], ""⟩,
        ⟨.right, "beneficiary", "recover consequential damages upon refusal to pay", ["demand and notice given"], ["bank proves reasonable doubt"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "beneficiary's bank", "notify beneficiary of accepted order receipt", ["order instructs payment to account"], [], "before next midnight following payment date", "", "", [], ""⟩,
        ⟨.duty, "beneficiary's bank", "notify beneficiary of receipt", ["notice required by order"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "beneficiary's bank", "give notice by reasonable means", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "beneficiary's bank", "pay interest from required notice day until learned", ["fails to give required notice"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "beneficiary", "recover other damages for notice failure", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.prohibition, "parties", "vary payment and damages rights by agreement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "parties", "vary notification rights by agreement or rule", ["beneficiary notified before transfer initiation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s74A_4050 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.effect, "payment of bank's obligation", "occurs when beneficiary notified of withdrawal right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.effect, "payment of bank's obligation", "occurs when bank applies credit to debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.effect, "payment of bank's obligation", "occurs when funds otherwise made available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 4⟩, [⟨.procedure, "beneficiary's bank", "time of payment governed by general law", ["bank does not credit account"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 5⟩, [⟨.effect, "condition or recovery agreement", "not enforceable", [], ["subsections (4) and (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 6⟩, [⟨.power, "funds-transfer system rule", "make payments to beneficiaries provisional", [], [], "", "", "", [], ""⟩,
        ⟨.right, "beneficiary's bank", "refund from beneficiary of provisional payment", ["rule requires notice", "parties agreed", "unpaid"], [], "", "", "", [], ""⟩,
        ⟨.effect, "acceptance by beneficiary's bank", "nullified and originator payment does not occur", ["beneficiary obliged to refund payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 7⟩, [], true⟩,
    ⟨⟨x29, "5/a", some 8⟩, [⟨.effect, "acceptance by beneficiary's bank", "nullified and gives no rights or obligations", ["multilateral loss-sharing settlement fails"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/b", some 9⟩, [⟨.right, "beneficiary's bank", "recover payment from beneficiary", ["multilateral loss-sharing settlement fails"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/c", some 10⟩, [⟨.effect, "originator payment to beneficiary", "does not occur under ORS 74A.4060", ["multilateral loss-sharing settlement fails"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/d", some 11⟩, [⟨.exemption, "each sender in transfer", "excused from payment obligation under 74A.4020(3)", [], ["ORS 74A.4020(5)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s74A_4060 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.effect, "originator", "pays beneficiary when beneficiary's bank accepts order", [], ["ORS 74A.2110(5)", "74A.4050(4), (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.effect, "originator", "pays accepted order amount capped at order", [], ["ORS 74A.2110(5)", "74A.4050(4), (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 3⟩, [⟨.effect, "underlying obligation", "discharged to extent of payment in money", [], ["paragraphs (a) through (d) met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 4⟩, [⟨.effect, "underlying obligation", "not discharged", ["payment made by contract-prohibited means"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 5⟩, [⟨.effect, "underlying obligation", "not discharged", ["beneficiary notified originator of refusal promptly"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 6⟩, [⟨.effect, "underlying obligation", "not discharged", ["funds not withdrawn or applied to debt"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/d", some 7⟩, [⟨.effect, "underlying obligation", "not discharged", ["beneficiary would suffer avoidable loss"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 8⟩, [⟨.effect, "originator", "subrogated to beneficiary's payment rights against bank", ["payment does not result in discharge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 9⟩, [⟨.effect, "payment to beneficiary", "deemed in amount of originator's order", ["accepted amount reduced by bank charges"], ["originator fails to pay deducted charges"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 10⟩, [⟨.permission, "originator and beneficiary", "vary rights under section by agreement only", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s74A_5010 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.permission, "affected party", "vary transfer rights and obligations by agreement", [], ["otherwise provided in this chapter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.definition, "funds-transfer system rule", "rule governing transmission of payment orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.definition, "funds-transfer system rule", "rule governing rights between banks with Fed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [⟨.effect, "funds-transfer system rule", "effective between participating banks despite chapter conflict", [], ["otherwise provided in this chapter"], "", "", "", [], ""⟩,
        ⟨.effect, "funds-transfer system rule", "governs nonparticipating parties to statutory extent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s74A_5020 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.definition, "creditor process", "levy, attachment, garnishment or similar process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.effect, "sender's authorized account balance", "deemed reduced by accepted payment order amount", [], ["process served with reasonable opportunity before acceptance"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [], true⟩,
    ⟨⟨x32, "3/a", some 3⟩, [⟨.power, "beneficiary's bank", "credit account, set off debt, satisfy process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/b", some 4⟩, [⟨.power, "beneficiary's bank", "credit account and allow withdrawal", [], ["process served with reasonable opportunity to act"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/c", some 5⟩, [⟨.prohibition, "beneficiary's bank", "reject payment order because of process", ["process served with reasonable opportunity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 6⟩, [⟨.procedure, "creditor", "serve creditor process only on beneficiary's bank", [], [], "", "", "debt owed by bank to beneficiary", [], ""⟩,
        ⟨.exemption, "any other bank", "not obliged to act on creditor process", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s74A_5030 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.power, "court", "restrain person from issuing payment order", ["proper cause and applicable law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.power, "court", "restrain originator's bank from executing order", ["proper cause and applicable law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.power, "court", "restrain release or withdrawal of funds", ["proper cause and applicable law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 4⟩, [⟨.prohibition, "court", "otherwise restrain funds transfer actions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s74A_5040 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "receiving bank", "charge sender's account in any sequence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.procedure, "receiving bank", "apply credits in first-in, first-out order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74A_5050 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "customer", "precluded from asserting bank cannot retain payment", ["order accepted", "notice received"], ["customer objects within one year"], "within one year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74A_5060 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.procedure, "parties", "determine interest payable by agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.procedure, "funds-transfer system rule", "determine interest payable on transmitted orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.effect, "amount of interest", "calculated by formula using Federal Funds rate", [], ["determined under subsection (1)"], "", "", "", [], ""⟩,
        ⟨.definition, "applicable Federal Funds rate", "average of NY Fed rates divided by 360", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Federal Funds rate", "next preceding published rate applies when unavailable", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest payable by receiving bank", "reduced by percentage of deposit reserve requirement", ["refund required for noncompletion without bank fault"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s74A_5070 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.effect, "rights of sender and receiving bank", "governed by law of receiving bank's jurisdiction", [], ["parties agree otherwise", "subsection (3) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.effect, "rights of beneficiary's bank and beneficiary", "governed by law of beneficiary's bank jurisdiction", [], ["parties agree otherwise", "subsection (3) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.effect, "time of payment by originator", "governed by law of beneficiary's bank jurisdiction", [], ["parties agree otherwise", "subsection (3) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 4⟩, [⟨.effect, "parties' chosen jurisdiction law", "governs rights and obligations between them", ["parties agree under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 5⟩, [], true⟩,
    ⟨⟨x37, "3/a", some 6⟩, [⟨.power, "funds-transfer system rule", "select governing law for participating banks' rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/b", some 7⟩, [⟨.power, "funds-transfer system rule", "select governing law for transfer parties' rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 8⟩, [⟨.effect, "choice under subsection (3)(a)", "binding on participating banks", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "choice under subsection (3)(b)", "binding on parties having notice of system and choice", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "law selected under this subsection", "may govern without reasonable relation to matter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 9⟩, [⟨.effect, "agreement under subsection (2)", "prevails over rule under subsection (3)", ["inconsistency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6", some 10⟩, [⟨.effect, "matter in issue", "governed by system jurisdiction with most significant relationship", ["multiple systems", "inconsistent choice rules"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s74A_1010, c_s74A_1020, c_s74A_1030, c_s74A_1040, c_s74A_1050, c_s74A_1060, c_s74A_1070, c_s74A_1080, c_s74A_2010, c_s74A_2020, c_s74A_2030, c_s74A_2040, c_s74A_2050, c_s74A_2060, c_s74A_2070, c_s74A_2080, c_s74A_2090, c_s74A_2100, c_s74A_2110, c_s74A_2120, c_s74A_3010, c_s74A_3020, c_s74A_3030, c_s74A_3040, c_s74A_3050, c_s74A_4010, c_s74A_4020, c_s74A_4030, c_s74A_4040, c_s74A_4050, c_s74A_4060, c_s74A_5010, c_s74A_5020, c_s74A_5030, c_s74A_5040, c_s74A_5050, c_s74A_5060, c_s74A_5070]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s74A_1010, c_s74A_1020, c_s74A_1030, c_s74A_1040, c_s74A_1050, c_s74A_1060, c_s74A_1070, c_s74A_1080, c_s74A_2010, c_s74A_2020, c_s74A_2030, c_s74A_2040, c_s74A_2050, c_s74A_2060, c_s74A_2070, c_s74A_2080, c_s74A_2090, c_s74A_2100, c_s74A_2110, c_s74A_2120, c_s74A_3010, c_s74A_3020, c_s74A_3030, c_s74A_3040, c_s74A_3050, c_s74A_4010, c_s74A_4020, c_s74A_4030, c_s74A_4040, c_s74A_4050, c_s74A_4060, c_s74A_5010, c_s74A_5020, c_s74A_5030, c_s74A_5040, c_s74A_5050, c_s74A_5060, c_s74A_5070].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T74A.N0
