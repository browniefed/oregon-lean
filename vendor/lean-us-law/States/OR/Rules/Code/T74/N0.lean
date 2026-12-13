import UsLaw.Kernel.Norm
import States.OR.Code.T74.S0

namespace States.OR.Rules.Code.T74.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T74.«s74.1010»
noncomputable abbrev x1 : Sec := States.OR.Code.T74.«s74.1020»
noncomputable abbrev x2 : Sec := States.OR.Code.T74.«s74.1030»
noncomputable abbrev x3 : Sec := States.OR.Code.T74.«s74.1040»
noncomputable abbrev x4 : Sec := States.OR.Code.T74.«s74.1050»
noncomputable abbrev x5 : Sec := States.OR.Code.T74.«s74.1060»
noncomputable abbrev x6 : Sec := States.OR.Code.T74.«s74.1070»
noncomputable abbrev x7 : Sec := States.OR.Code.T74.«s74.1080»
noncomputable abbrev x8 : Sec := States.OR.Code.T74.«s74.1090»
noncomputable abbrev x9 : Sec := States.OR.Code.T74.«s74.1110»
noncomputable abbrev x10 : Sec := States.OR.Code.T74.«s74.1120»
noncomputable abbrev x11 : Sec := States.OR.Code.T74.«s74.2010»
noncomputable abbrev x12 : Sec := States.OR.Code.T74.«s74.2020»
noncomputable abbrev x13 : Sec := States.OR.Code.T74.«s74.2030»
noncomputable abbrev x14 : Sec := States.OR.Code.T74.«s74.2040»
noncomputable abbrev x15 : Sec := States.OR.Code.T74.«s74.2050»
noncomputable abbrev x16 : Sec := States.OR.Code.T74.«s74.2060»
noncomputable abbrev x17 : Sec := States.OR.Code.T74.«s74.2070»
noncomputable abbrev x18 : Sec := States.OR.Code.T74.«s74.2080»
noncomputable abbrev x19 : Sec := States.OR.Code.T74.«s74.2090»
noncomputable abbrev x20 : Sec := States.OR.Code.T74.«s74.2100»
noncomputable abbrev x21 : Sec := States.OR.Code.T74.«s74.2110»
noncomputable abbrev x22 : Sec := States.OR.Code.T74.«s74.2120»
noncomputable abbrev x23 : Sec := States.OR.Code.T74.«s74.2130»
noncomputable abbrev x24 : Sec := States.OR.Code.T74.«s74.2140»
noncomputable abbrev x25 : Sec := States.OR.Code.T74.«s74.2150»
noncomputable abbrev x26 : Sec := States.OR.Code.T74.«s74.2160»
noncomputable abbrev x27 : Sec := States.OR.Code.T74.«s74.3010»
noncomputable abbrev x28 : Sec := States.OR.Code.T74.«s74.3020»
noncomputable abbrev x29 : Sec := States.OR.Code.T74.«s74.3030»
noncomputable abbrev x30 : Sec := States.OR.Code.T74.«s74.4010»
noncomputable abbrev x31 : Sec := States.OR.Code.T74.«s74.4020»
noncomputable abbrev x32 : Sec := States.OR.Code.T74.«s74.4030»
noncomputable abbrev x33 : Sec := States.OR.Code.T74.«s74.4040»
noncomputable abbrev x34 : Sec := States.OR.Code.T74.«s74.4050»
noncomputable abbrev x35 : Sec := States.OR.Code.T74.«s74.4060»
noncomputable abbrev x36 : Sec := States.OR.Code.T74.«s74.4070»
noncomputable abbrev x37 : Sec := States.OR.Code.T74.«s74.5010»
noncomputable abbrev x38 : Sec := States.OR.Code.T74.«s74.5020»
noncomputable abbrev x39 : Sec := States.OR.Code.T74.«s74.5030»
noncomputable abbrev x40 : Sec := States.OR.Code.T74.«s74.5040»

noncomputable def c_s74_1010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "chapter short title", "Uniform Commercial Code–Bank Deposits and Collections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_1020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "items within chapters 73, 74, 78", "subject to those chapters", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this chapter and chapter 78", "govern ORS chapter 73 if conflict", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "bank liability for handling item", "governed by law where bank located", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bank liability for branch action", "governed by law where branch located", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74_1030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "parties", "vary chapter provisions by agreement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "parties", "disclaim bank good faith, ordinary care, damages", [], [], "", "", "", [], ""⟩,
        ⟨.power, "parties", "determine reasonable standards of bank responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "federal regulations, circulars, clearing house rules", "have effect of agreements under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "approved action or nonaction", "is exercise of ordinary care", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "action consistent with rules or usage", "is prima facie ordinary care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "statutory specification of procedures", "is not disapproval of other procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.effect, "measure of damages for lack of care", "item amount reduced by unrealizable amount", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "measure of damages for lack of care", "includes other proximately caused damages", ["bad faith"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s74_1040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.definition, "Account", "deposit or credit account with bank", [], ["account evidenced by certificate of deposit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.definition, "Afternoon", "period between noon and midnight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.definition, "Banking day", "meaning given in ORS 708A.650", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.definition, "Clearing house", "association of banks or payors clearing items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.definition, "Customer", "person having account or collection agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.definition, "Documentary draft", "draft to be presented with specified documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [⟨.definition, "Draft", "draft under ORS 73.0104 or non-instrument order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h", some 8⟩, [⟨.definition, "Drawee", "person ordered in draft to pay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/i", some 9⟩, [⟨.definition, "Item", "instrument or promise or order to pay", [], ["ORS 74A payment order", "card slip"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/j", some 10⟩, [⟨.definition, "Midnight deadline", "midnight on next banking day following receipt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/k", some 11⟩, [⟨.definition, "Settle", "pay cash, clearing house, charge, or remittance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/L", some 12⟩, [⟨.definition, "Suspends payments", "closed by authorities, taken over, ceases payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 13⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 14⟩, [⟨.definition, "Agreement for electronic presentment", "defined in ORS 74.1120", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 15⟩, [⟨.definition, "Bank", "defined in ORS 74.1050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 16⟩, [⟨.definition, "Collecting bank", "defined in ORS 74.1050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 17⟩, [⟨.definition, "Depositary bank", "defined in ORS 74.1050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/e", some 18⟩, [⟨.definition, "Intermediary bank", "defined in ORS 74.1050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/f", some 19⟩, [⟨.definition, "Payor bank", "defined in ORS 74.1050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/g", some 20⟩, [⟨.definition, "Presenting bank", "defined in ORS 74.1050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/h", some 21⟩, [⟨.definition, "Presentment notice", "defined in ORS 74.1120", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 22⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 23⟩, [⟨.definition, "Acceptance", "defined in ORS 73.0409", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 24⟩, [⟨.definition, "Alteration", "defined in ORS 73.0407", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 25⟩, [⟨.definition, "Cashier’s check", "defined in ORS 73.0104", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/d", some 26⟩, [⟨.definition, "Certificate of deposit", "defined in ORS 73.0104", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/e", some 27⟩, [⟨.definition, "Certified check", "defined in ORS 73.0409", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/f", some 28⟩, [⟨.definition, "Check", "defined in ORS 73.0104", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/g", some 29⟩, [⟨.definition, "Holder in due course", "defined in ORS 73.0302", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/h", some 30⟩, [⟨.definition, "Instrument", "defined in ORS 73.0104", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/i", some 31⟩, [⟨.definition, "Notice of dishonor", "defined in ORS 73.0503", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/j", some 32⟩, [⟨.definition, "Order", "defined in ORS 73.0103", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/k", some 33⟩, [⟨.definition, "Ordinary care", "defined in ORS 73.0103", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/L", some 34⟩, [⟨.definition, "Person entitled to enforce", "defined in ORS 73.0301", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/m", some 35⟩, [⟨.definition, "Presentment", "defined in ORS 73.0501", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/n", some 36⟩, [⟨.definition, "Promise", "defined in ORS 73.0103", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/o", some 37⟩, [⟨.definition, "Prove", "defined in ORS 73.0103", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/p", some 38⟩, [⟨.definition, "Teller’s check", "defined in ORS 73.0104", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/q", some 39⟩, [⟨.definition, "Unauthorized signature", "defined in ORS 73.0403", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 40⟩, [⟨.effect, "ORS chapter 71", "applies throughout this chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s74_1050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "Bank", "financial institution defined in ORS 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "Depositary bank", "first bank to take an item", [], ["immediate payment over counter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.definition, "Payor bank", "bank drawee of draft", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.definition, "Intermediary bank", "bank transferred item in collection", [], ["depositary or payor bank"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.definition, "Collecting bank", "bank handling item for collection", [], ["payor bank"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.definition, "Presenting bank", "bank presenting an item", [], ["payor bank"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s74_1060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.effect, "payable through item", "designates bank collecting bank; does not authorize", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.procedure, "payable through item", "may be presented only through bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [⟨.effect, "payable at item", "designates bank collecting bank; does not authorize", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [⟨.procedure, "payable at item", "may be presented only through bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.effect, "bank named with nonbank drawee", "deemed collecting bank if unclear", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s74_1070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "bank or separate office", "treated as separate bank for time/place", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_1080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "bank", "fix afternoon cutoff hour 2pm or later", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.permission, "bank", "treat after-cutoff receipts as received next day", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74_1090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "collecting bank", "extend time limits up to two days", [], [], "", "2 banking days", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.exemption, "collecting or payor bank", "excused for delay from external circumstances", ["circumstances beyond bank's control"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.duty, "collecting or payor bank", "exercise diligence as circumstances require", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s74_1110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "claimant", "commence action within three years of accrual", [], [], "within three years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_1120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "Agreement for electronic presentment", "agreement for presentment by transmitted notice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "parties to agreement", "provide procedures governing electronic presentment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "electronic presentment", "made when presentment notice received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.definition, "item or check", "means presentment notice in electronic presentment", [], ["context otherwise indicates"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s74_2010 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "collecting bank", "agent or subagent of owner", [], ["settlement final", "contrary intent"], "", "", "", [], ""⟩,
        ⟨.effect, "settlement given by collecting bank", "provisional", [], ["contrary intent"], "", "", "", [], ""⟩,
        ⟨.effect, "item ownership and proceeds rights", "subject to collecting bank rights", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "chapter provisions", "apply even if bank purchased item", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "item indorsed pay any bank", "only bank may acquire holder rights", [], ["returned to customer", "specially indorsed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s74_2020 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "collecting bank", "exercise ordinary care in presenting item", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "collecting bank", "exercise ordinary care in dishonor or return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.duty, "collecting bank", "exercise ordinary care in settling for item", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.duty, "collecting bank", "exercise ordinary care in notifying transit loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 5⟩, [⟨.effect, "proper action before midnight deadline", "constitutes exercise of ordinary care", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "collecting bank", "bears burden of establishing timeliness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [⟨.exemption, "bank", "not liable for default or loss elsewhere", [], ["subsection (1)(a)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s74_2030 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "collecting bank's transferor", "give instructions affecting bank or constituting notice", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "collecting bank", "not liable to prior parties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_2040 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "collecting bank", "send items by reasonably prompt method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.permission, "collecting bank", "send item directly to payor bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.permission, "collecting bank", "send item to nonbank payor", ["authorized by transferor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.permission, "collecting bank", "send non-documentary draft to nonbank payor", ["authorized by regulation or rule"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 5⟩, [⟨.power, "presenting bank", "make presentment where payor requested", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s74_2050 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "depositary bank", "becomes holder of unindorsed item", ["customer was holder at delivery"], [], "", "", "", [], ""⟩,
        ⟨.effect, "depositary bank", "is holder in due course", ["satisfies ORS 73.0302 requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "depositary bank", "warrant item amount paid or deposited", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s74_2060 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "agreed method identifying transferor bank", "sufficient for further transfer to bank", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_2070 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "transferring customer or collecting bank", "warrant entitlement to enforce item", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "transferring customer or collecting bank", "warrant signatures are authentic and authorized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.duty, "transferring customer or collecting bank", "warrant item has not been altered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.duty, "transferring customer or collecting bank", "warrant item free from defense or recoupment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 5⟩, [⟨.duty, "transferring customer or collecting bank", "warrant no knowledge of insolvency proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/f", some 6⟩, [⟨.duty, "transferring customer or collecting bank", "warrant demand draft creation was authorized", ["item is demand draft"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 7⟩, [⟨.duty, "transferring customer or collecting bank", "pay amount due on dishonored item", ["item is dishonored"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "transferring customer or collecting bank", "disclaim obligation by indorsement without recourse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 8⟩, [⟨.right, "good-faith transferee", "recover breach of warranty damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 9⟩, [⟨.prohibition, "warrantor", "disclaim transfer warranties on checks", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrantor", "discharged to extent delay causes loss", [], ["notice of claim given within 30 days"], "30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 10⟩, [⟨.effect, "breach of warranty claim", "accrues when claimant knows of breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 11⟩, [⟨.effect, "transferor as transferee", "does not receive demand draft warranty", ["transferor gave no warranty under conflicts rules"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s74_2080 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "presenter or previous transferor", "warrant entitlement to enforce or obtain payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.duty, "presenter or previous transferor", "warrant draft has not been altered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.duty, "presenter or previous transferor", "warrant no knowledge drawer signature unauthorized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.duty, "presenter or previous transferor", "warrant demand draft creation was authorized", ["draft is demand draft"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 5⟩, [⟨.right, "drawee making payment", "recover damages for breach of warranty", [], [], "", "", "", [], ""⟩,
        ⟨.right, "drawee making payment", "recover expenses and loss of interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 6⟩, [⟨.effect, "breach of warranty", "is defense to obligation of acceptor", ["drawee accepts draft"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 7⟩, [⟨.right, "acceptor making payment", "recover breach of warranty damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 8⟩, [⟨.power, "warrantor", "defend against warranty claim by preclusion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 9⟩, [⟨.duty, "presenter or prior transferor", "warrant entitlement to enforce or obtain payment", ["dishonored draft or item presented and paid"], [], "", "", "", [], ""⟩,
        ⟨.right, "person making payment", "recover amount paid plus expenses and interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 10⟩, [⟨.prohibition, "warrantor", "disclaim presentment warranties on checks", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrantor", "discharged to extent delay causes loss", [], ["notice of claim given within 30 days"], "30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 11⟩, [⟨.effect, "breach of warranty claim", "accrues when claimant knows of breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 12⟩, [⟨.definition, "demand draft", "check as defined in ORS 73.0104(6)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 13⟩, [⟨.effect, "transferor as transferee", "does not receive demand draft warranty", ["transferor gave no warranty under conflicts rules"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s74_2090 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "encoder of item information", "warrant information is correctly encoded", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "depositary bank", "warrant information correctly encoded by customer", ["customer encodes information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "person retaining item", "warrant retention and presentment comply with agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "depositary bank", "warrant customer retention complies with agreement", ["customer undertakes to retain item"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.right, "good-faith holder", "recover damages for breach of warranty", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s74_2100 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.effect, "collecting bank", "has security interest in deposited item", ["credit withdrawn or applied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.effect, "collecting bank", "has security interest in withdrawal-as-of-right item", ["credit given available for withdrawal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.effect, "collecting bank", "has security interest in item", ["advance made on or against item"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 4⟩, [⟨.effect, "security interest", "remains upon all items and proceeds", ["credit for several items partly withdrawn"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "collecting bank", "treat credits first given as first withdrawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 5⟩, [⟨.effect, "final settlement receipt", "is realization on collecting bank security interest", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "collecting bank security interest", "continues and is subject to ORS 79A", [], ["final settlement received or possession surrendered"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 6⟩, [⟨.exemption, "collecting bank", "no security agreement needed for enforceability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 7⟩, [⟨.exemption, "collecting bank", "no filing required to perfect security interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 8⟩, [⟨.effect, "collecting bank security interest", "has priority over conflicting perfected security interests", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s74_2110 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "bank", "has given value to extent of security-interest", ["bank complies with ORS 73.0302"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_2120 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.permission, "collecting bank", "present item by sending written notice", [], ["otherwise instructed"], "", "", "", [], ""⟩,
        ⟨.procedure, "collecting bank", "send notice in time to be received", [], [], "on or before presentment due", "", "", [], ""⟩,
        ⟨.procedure, "collecting bank", "meet party requirements under ORS 73.0501", [], [], "close of next banking day", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.permission, "presenting bank", "treat item as dishonored and charge parties", ["payment, acceptance, or compliance not received"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74_2130 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.effect, "medium of settlement", "cash or Federal Reserve Bank credit", [], ["prescribed by rule, regulation, or agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x23, "1/b/A", some 3⟩, [⟨.effect, "settlement time for cash or check", "when cash or check sent or delivered", [], ["prescribed by rule, regulation, or agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/B", some 4⟩, [⟨.effect, "settlement time for Federal Reserve credit", "when credit is made", [], ["prescribed by rule, regulation, or agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/C", some 5⟩, [⟨.effect, "settlement time for bank account transfer", "when credit or debit made or authority sent", [], ["prescribed by rule, regulation, or agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/D", some 6⟩, [⟨.effect, "settlement time for funds transfer", "when payment made under ORS 74A.4060", [], ["prescribed by rule, regulation, or agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 7⟩, [⟨.effect, "unauthorized settlement tender", "no settlement occurs until tender accepted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 8⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 9⟩, [⟨.effect, "settlement by check", "final when check finally paid", ["presented or forwarded before midnight deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 10⟩, [⟨.effect, "settlement by check", "final at midnight deadline", ["failed to present before midnight deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 11⟩, [⟨.effect, "settlement by charge authority", "final when charge made if funds available", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s74_2140 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "collecting bank", "revoke settlement, charge back, or obtain refund", ["provisional settlement fails to become final"], [], "", "", "", [], ""⟩,
        ⟨.duty, "collecting bank", "pay loss resulting from delayed notice", ["return or notice delayed beyond deadline"], [], "", "", "", [], ""⟩,
        ⟨.effect, "charge-back and refund rights", "terminate when settlement received becomes final", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.procedure, "collecting bank", "return item by sending or delivering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.permission, "depositary bank that is payor", "charge back or obtain refund under 74.3010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [], true⟩,
    ⟨⟨x24, "4/a", some 4⟩, [⟨.effect, "right to charge back", "not affected by previous use of credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/b", some 5⟩, [⟨.effect, "right to charge back", "not affected by failure of ordinary care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 6⟩, [⟨.effect, "failure to charge back", "does not affect other bank rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 7⟩, [⟨.procedure, "person entitled to refund", "calculate foreign money charge-back at spot rate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s74_2150 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.effect, "item", "finally paid when paid in cash", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.effect, "item", "finally paid when settled without revocation right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.effect, "item", "finally paid when unrevoked provisional settlement made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 4⟩, [⟨.effect, "item", "not finally paid if provisional settlement nonfinal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 5⟩, [⟨.effect, "provisional debits and credits", "become final upon final payment of items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 6⟩, [⟨.duty, "collecting bank", "account to customer for amount of item", ["settlement received becomes final"], [], "", "", "", [], ""⟩,
        ⟨.effect, "provisional customer credit", "becomes final when bank settlement becomes final", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 7⟩, [], true⟩,
    ⟨⟨x25, "5/a", some 8⟩, [⟨.right, "customer", "withdraw credit as of right", ["provisional settlement final", "reasonable time elapsed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/b", some 9⟩, [⟨.right, "customer", "withdraw credit as of right", ["bank is depositary and payor", "paid"], [], "opening of second banking day", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 10⟩, [⟨.right, "depositor", "withdraw deposit of money as of right", [], [], "opening of next banking day", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s74_2160 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "receiver, trustee, or agent", "return item not finally paid", ["possessing bank suspends payments"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.right, "owner of item", "preferred claim against payor bank", ["item paid and bank suspends payments"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.effect, "suspension of payments", "does not prevent automatic finality of settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.right, "owner of item", "preferred claim against collecting bank", ["settlement final and bank suspends payments"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s74_3010 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.permission, "payor bank", "revoke settlement and recover settlement", ["settled before midnight of receipt day"], [], "before final payment and midnight deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.procedure, "payor bank", "return item to revoke settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.procedure, "payor bank", "send written notice of dishonor if unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [⟨.permission, "payor bank", "return demand item or send notice", [], [], "within time and manner under subsection (1)", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 4⟩, [⟨.effect, "item", "dishonored when returned or notice sent", [], ["previous notice of dishonor sent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 5⟩, [], true⟩,
    ⟨⟨x27, "4/a", some 6⟩, [⟨.effect, "clearing house item", "returned when delivered to presenting bank or clearing-house", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 7⟩, [⟨.effect, "item in other cases", "returned when sent or delivered to customer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s74_3020 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.effect, "payor bank", "accountable for demand item retained past deadline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.effect, "payor bank", "accountable for properly payable item not processed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [⟨.effect, "payor bank liability", "subject to warranty defenses or fraud proof", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s74_3030 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.effect, "notice, stop order, or process", "comes too late to affect item payment", ["received after bank accepts or certifies item"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.effect, "notice, stop order, or process", "comes too late to affect item payment", ["received after bank pays item in cash"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.effect, "notice, stop order, or process", "comes too late to affect item payment", ["received after irrevocable settlement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/d", some 4⟩, [⟨.effect, "notice, stop order, or process", "comes too late to affect item payment", ["received after accountability under ORS 74.3020"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/e", some 5⟩, [⟨.effect, "notice, stop order, or process", "comes too late to affect item payment", ["received after cutoff hour for checks"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 6⟩, [⟨.power, "payor bank", "charge, pay, or certify items in any-order", [], ["subject to subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s74_4010 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.permission, "bank", "charge properly payable item against account", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "properly payable", "authorized by customer and per agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.exemption, "customer", "not liable for overdraft neither signed nor benefited", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.permission, "bank", "charge postdated check before check date", [], ["timely notice of postdating given"], "", "", "", [], ""⟩,
        ⟨.duty, "bank", "pay damages for charging before postdated date", ["check charged before notice date"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [], true⟩,
    ⟨⟨x30, "4/a", some 4⟩, [⟨.power, "bank", "charge account according to altered item's original-terms", ["bank pays holder in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b", some 5⟩, [⟨.power, "bank", "charge account according to completed item terms", ["bank pays holder in good faith"], ["notice of improper completion"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s74_4020 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.effect, "payor bank", "wrongfully dishonors properly payable item", [], ["otherwise provided in this chapter"], "", "", "", [], ""⟩,
        ⟨.permission, "payor bank", "dishonor item that would create overdraft", [], ["agreed to pay overdraft"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "payor bank", "liable to customer for wrongful dishonor damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.procedure, "payor bank", "determine account balance between receipt and return", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subsequent balance determination", "determinative of whether dishonor wrongful", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s74_4030 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "customer or authorized person", "stop payment or close account", ["order describes item with certainty", "reasonable opportunity to act"], [], "", "", "", [], ""⟩,
        ⟨.power, "any authorized signer", "stop payment or close account", ["multiple signatures required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.effect, "stop payment order", "effective for six months", [], [], "", "6 months", "", [], ""⟩,
        ⟨.effect, "stop payment order", "lapses after 14 days", ["oral order not written confirmed", "oral order"], [], "after 14 calendar days", "", "", [], ""⟩,
        ⟨.power, "customer", "renew stop payment order", [], [], "within effective period; for 6-month periods", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.effect, "burden of establishing loss", "on customer", [], [], "", "", "payment contrary to order", [], ""⟩,
        ⟨.effect, "loss from payment", "may include dishonor damages under 74.4020", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s74_4040 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.duty, "bank", "no obligation to pay stale check", [], ["certified check"], "presented over 6 months postdate", "", "", [], ""⟩,
        ⟨.permission, "bank", "charge customer account for payment", ["payment made thereafter in good faith"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_4050 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.effect, "bank authority to handle item", "not ineffective by customer incompetence", ["bank lacks knowledge of adjudication"], [], "", "", "", [], ""⟩,
        ⟨.effect, "death or incompetence", "does not revoke authority", [], [], "until bank knows and has opportunity", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.permission, "bank", "pay or certify checks", [], ["stop payment ordered by interested person"], "for 10 days after death", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s74_4060 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "bank providing statement", "return items or provide sufficient information", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "statement of account", "provides sufficient information", ["describes item number, amount, date"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "person retaining items", "retain items or maintain legible copy", [], [], "until 7 years after receipt", "", "", [], ""⟩,
        ⟨.right, "customer", "request item from paying bank", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "paying bank", "provide item or legible copy", [], [], "in reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.duty, "customer", "examine statement with reasonable promptness", ["statement or items provided"], [], "", "", "", [], ""⟩,
        ⟨.duty, "customer", "promptly notify bank of facts", ["reasonably should discover unauthorized payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [], true⟩,
    ⟨⟨x35, "4/a", some 4⟩, [⟨.effect, "customer", "precluded from asserting alteration or signature", ["bank proves loss from failure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4/b", some 5⟩, [⟨.effect, "customer", "precluded from asserting repeated wrongdoer items", ["good faith payment before notice"], [], "not exceeding 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 6⟩, [⟨.effect, "loss", "allocated according to comparative contribution", ["bank failed ordinary care"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "customer", "preclusion under subsection (4) inapplicable", ["bank did not pay in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "6", some 7⟩, [⟨.effect, "customer", "precluded from asserting signature or alteration", [], [], "not reported within 180 days", "", "", [], ""⟩,
        ⟨.effect, "customer", "precluded from asserting unauthorized indorsement", [], [], "not reported within 18 months", "", "", [], ""⟩,
        ⟨.prohibition, "payor bank", "recover under ORS 74.2080 warranty", ["preclusion applies under subsection"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s74_4070 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.effect, "payor bank", "subrogated to prevent unjust enrichment", ["improper payment over stop order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.effect, "payor bank", "subrogated to holder in due course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.effect, "payor bank", "subrogated to payee or holder rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.effect, "payor bank", "subrogated to drawer or maker rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s74_5010 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "bank taking documentary draft", "present or send draft and documents", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "bank taking documentary draft", "seasonably notify customer of dishonor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_5020 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.exemption, "collecting bank", "need not present until arrival time", ["presentment required on arrival"], [], "", "", "", [], ""⟩,
        ⟨.effect, "refusal to pay before arrival", "is not dishonor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "collecting bank", "notify transferor of refusal", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "collecting bank", "need not present again", [], ["instructed or learns of arrival"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s74_5030 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [], true⟩,
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "presenting bank", "deliver documents on acceptance or payment", [], ["otherwise instructed or ORS chapter 75"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.permission, "presenting bank", "seek and follow referee instructions", ["upon dishonor"], [], "", "", "", [], ""⟩,
        ⟨.duty, "presenting bank", "ascertain reason, notify transferor, request instructions", ["referee services not utilized"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "presenting bank", "no obligation regarding goods", [], ["follow reasonable seasonable instructions"], "", "", "", [], ""⟩,
        ⟨.right, "presenting bank", "reimbursement, prepayment or indemnity for expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s74_5040 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.power, "presenting bank", "store, sell or deal with goods", ["instructions not received reasonably"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.effect, "presenting bank", "lien on goods or proceeds", [], [], "", "", "reasonable expenses under subsection (1)", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s74_1010, c_s74_1020, c_s74_1030, c_s74_1040, c_s74_1050, c_s74_1060, c_s74_1070, c_s74_1080, c_s74_1090, c_s74_1110, c_s74_1120, c_s74_2010, c_s74_2020, c_s74_2030, c_s74_2040, c_s74_2050, c_s74_2060, c_s74_2070, c_s74_2080, c_s74_2090, c_s74_2100, c_s74_2110, c_s74_2120, c_s74_2130, c_s74_2140, c_s74_2150, c_s74_2160, c_s74_3010, c_s74_3020, c_s74_3030, c_s74_4010, c_s74_4020, c_s74_4030, c_s74_4040, c_s74_4050, c_s74_4060, c_s74_4070, c_s74_5010, c_s74_5020, c_s74_5030, c_s74_5040]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s74_1010, c_s74_1020, c_s74_1030, c_s74_1040, c_s74_1050, c_s74_1060, c_s74_1070, c_s74_1080, c_s74_1090, c_s74_1110, c_s74_1120, c_s74_2010, c_s74_2020, c_s74_2030, c_s74_2040, c_s74_2050, c_s74_2060, c_s74_2070, c_s74_2080, c_s74_2090, c_s74_2100, c_s74_2110, c_s74_2120, c_s74_2130, c_s74_2140, c_s74_2150, c_s74_2160, c_s74_3010, c_s74_3020, c_s74_3030, c_s74_4010, c_s74_4020, c_s74_4030, c_s74_4040, c_s74_4050, c_s74_4060, c_s74_4070, c_s74_5010, c_s74_5020, c_s74_5030, c_s74_5040].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T74.N0
