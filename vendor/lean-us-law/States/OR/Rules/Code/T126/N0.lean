import UsLaw.Kernel.Norm
import States.OR.Code.T126.S0
import States.OR.Code.T126.S1

namespace States.OR.Rules.Code.T126.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T126.«s126.700»
noncomputable abbrev x1 : Sec := States.OR.Code.T126.«s126.725»
noncomputable abbrev x2 : Sec := States.OR.Code.T126.«s126.730»
noncomputable abbrev x3 : Sec := States.OR.Code.T126.«s126.735»
noncomputable abbrev x4 : Sec := States.OR.Code.T126.«s126.805»
noncomputable abbrev x5 : Sec := States.OR.Code.T126.«s126.809»
noncomputable abbrev x6 : Sec := States.OR.Code.T126.«s126.812»
noncomputable abbrev x7 : Sec := States.OR.Code.T126.«s126.816»
noncomputable abbrev x8 : Sec := States.OR.Code.T126.«s126.819»
noncomputable abbrev x9 : Sec := States.OR.Code.T126.«s126.822»
noncomputable abbrev x10 : Sec := States.OR.Code.T126.«s126.826»
noncomputable abbrev x11 : Sec := States.OR.Code.T126.«s126.829»
noncomputable abbrev x12 : Sec := States.OR.Code.T126.«s126.832»
noncomputable abbrev x13 : Sec := States.OR.Code.T126.«s126.836»
noncomputable abbrev x14 : Sec := States.OR.Code.T126.«s126.839»
noncomputable abbrev x15 : Sec := States.OR.Code.T126.«s126.842»
noncomputable abbrev x16 : Sec := States.OR.Code.T126.«s126.846»
noncomputable abbrev x17 : Sec := States.OR.Code.T126.«s126.849»
noncomputable abbrev x18 : Sec := States.OR.Code.T126.«s126.852»
noncomputable abbrev x19 : Sec := States.OR.Code.T126.«s126.857»
noncomputable abbrev x20 : Sec := States.OR.Code.T126.«s126.859»
noncomputable abbrev x21 : Sec := States.OR.Code.T126.«s126.862»
noncomputable abbrev x22 : Sec := States.OR.Code.T126.«s126.866»
noncomputable abbrev x23 : Sec := States.OR.Code.T126.«s126.869»
noncomputable abbrev x24 : Sec := States.OR.Code.T126.«s126.872»
noncomputable abbrev x25 : Sec := States.OR.Code.T126.«s126.875»
noncomputable abbrev x26 : Sec := States.OR.Code.T126.«s126.877»
noncomputable abbrev x27 : Sec := States.OR.Code.T126.«s126.879»
noncomputable abbrev x28 : Sec := States.OR.Code.T126.«s126.882»
noncomputable abbrev x29 : Sec := States.OR.Code.T126.«s126.886»

noncomputable def c_s126_700 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.permission, "person with duty to pay", "pay money or property to designated persons", [], ["exceeding $10,000 per year"], "", "max $10,000 per year", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.exemption, "section", "does not apply", ["actual knowledge conservator appointed or pending"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 5⟩, [⟨.duty, "recipient of minor's money", "apply money to minor's support, education", [], ["minor or financial institution"], "", "", "", [], ""⟩,
        ⟨.prohibition, "recipient of minor's money", "pay self except out-of-pocket reimbursement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recipient of minor's money", "preserve excess and turn over at majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 6⟩, [⟨.exemption, "person paying or delivering", "not responsible for proper application", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s126_725 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "person having legal custody", "enter into settlement agreement for minor", ["conditions in 1/a through 1/d met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.effect, "conservator condition", "conservator not appointed for minor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.effect, "amount condition", "claim amount $25,000 or less", [], [], "", "max $25,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.effect, "payment condition", "moneys paid pursuant to subsections 3, 4", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.effect, "statement condition", "custodian completes required affidavit or verified statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d/A", some 5⟩, [], true⟩,
    ⟨⟨x1, "1/d/B", some 6⟩, [], true⟩,
    ⟨⟨x1, "2", some 7⟩, [⟨.duty, "attorney representing custodian", "maintain statement in file for two years", [], [], "two years after minor reaches 21", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 8⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 9⟩, [⟨.duty, "attorney", "deposit cash settlement directly into trust account", ["represented by attorney and cash settlement"], [], "", "", "", [], ""⟩,
        ⟨.duty, "attorney", "deposit moneys into minor's savings account", ["represented by attorney and cash settlement"], [], "", "", "", [], ""⟩,
        ⟨.duty, "attorney", "provide notice of deposit", ["represented by attorney and cash settlement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 10⟩, [⟨.duty, "settling party", "pay cash settlement directly into savings account", ["not represented by attorney and cash"], [], "", "", "", [], ""⟩,
        ⟨.duty, "settling party", "deliver notice of deposit to minor", ["not represented by attorney and cash"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 11⟩, [⟨.duty, "settling party", "pay annuity provider directly with minor beneficiary", ["paid by purchase of annuity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 12⟩, [⟨.duty, "settling party", "pay directly into DHS or OHA trust", ["minor is ward in DHS custody"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 13⟩, [⟨.prohibition, "any person", "withdraw or transfer minor's account funds", [], ["court order", "age 18", "death"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 14⟩, [], true⟩,
    ⟨⟨x1, "4/b", some 15⟩, [], true⟩,
    ⟨⟨x1, "4/c", some 16⟩, [], true⟩,
    ⟨⟨x1, "5", some 17⟩, [⟨.effect, "custodian signature on settlement", "binding on minor without court approval", ["compliance with subsection 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 18⟩, [⟨.exemption, "person acting in good faith", "not liable to minor for settlement moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s126_730 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "person with duty to pay", "pay moneys to legal custodian or guardian", [], ["exceeding $25,000 or subsection 4 applies"], "", "max $25,000", "", [], ""⟩,
        ⟨.duty, "minor", "reside with person having legal custody", [], ["ward in custody of DHS"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.duty, "attorney", "deposit cash judgment into trust account", ["represented by attorney and cash judgment"], [], "", "", "", [], ""⟩,
        ⟨.duty, "attorney", "deposit moneys directly into minor's savings account", ["represented by attorney and cash judgment"], [], "", "", "", [], ""⟩,
        ⟨.duty, "attorney", "provide notice of deposit", ["represented by attorney and cash judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.duty, "person paying", "pay cash directly into minor's savings account", ["not represented by attorney and cash"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person paying", "deliver notice of deposit to minor", ["not represented by attorney and cash"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.duty, "person paying", "pay annuity provider directly with minor beneficiary", ["paid by purchase of annuity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/d", some 5⟩, [⟨.duty, "person paying", "pay directly into DHS or OHA trust", ["minor is ward in DHS custody"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [⟨.prohibition, "any person", "withdraw or transfer minor's account funds", [], ["court order", "age 18", "death"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x2, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x2, "3/c", some 9⟩, [], true⟩,
    ⟨⟨x2, "4", some 10⟩, [⟨.exemption, "section", "does not apply", ["actual knowledge conservator appointed or pending"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s126_735 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "address legal limitations affecting minor bank contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "minor", "unemancipated unmarried person under 18 entitled moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "minor", "contract with bank to establish account", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contract by minor", "binding and cannot be voided or disaffirmed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.exemption, "minor", "parental or guardian consent not necessary", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "parent, guardian, or legal custodian", "not liable under minor's bank contract", [], ["party to minor's contract"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s126_805 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "adult", "person who has attained 21 years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "beneficiary", "person for whose benefit transfer was made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.definition, "broker", "person lawfully effecting securities or commodities transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.definition, "conservator", "person appointed to act as property guardian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.definition, "court", "circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [], true⟩,
    ⟨⟨x4, "6/a", some 6⟩, [⟨.definition, "custodial property", "interest in property transferred under ORS 126.805-126.886", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 7⟩, [⟨.definition, "custodial property", "income from custodial property interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 8⟩, [⟨.definition, "custodian", "person designated as custodian under statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 9⟩, [⟨.definition, "financial institution", "financial institution or trust company under ORS 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9", some 10⟩, [⟨.definition, "legal representative", "personal representative or conservator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "10", some 11⟩, [⟨.definition, "member of the beneficiary's family", "parent, stepparent, spouse, grandparent, sibling, aunt, uncle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "11", some 12⟩, [⟨.definition, "minor", "person who has not attained 21 years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "12", some 13⟩, [⟨.definition, "personal representative", "executor, administrator, or special administrator of estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "13", some 14⟩, [⟨.definition, "state", "state, DC, Puerto Rico, or US territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "14", some 15⟩, [⟨.definition, "transfer", "transaction creating custodial property under ORS 126.832", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "15", some 16⟩, [⟨.definition, "transferor", "person making transfer under ORS 126.805-126.886", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "16", some 17⟩, [⟨.definition, "trust company", "trust company as defined in ORS 706.008", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s126_809 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "ORS 126.805 to 126.886", "apply to transfers referencing them", ["residence or property in Oregon"], [], "", "", "", [], ""⟩,
        ⟨.effect, "custodianship", "remains subject to statutes despite changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "designated custodian", "subject to personal jurisdiction in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "transfer under another state's act", "governed by that state's law", ["residence or property in state"], [], "", "", "", [], ""⟩,
        ⟨.right, "transfer under another state's act", "executed and enforceable in state", ["residence or property in state"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s126_812 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "person with designation right", "revocably nominate custodian for future event", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person with designation right", "name substitute custodians", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person with designation right", "make nomination in designated writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "nominated custodian", "be eligible recipient under ORS 126.832(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "nomination of custodian", "creates no property until irrevocable/completed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "custodianship", "effective upon occurrence of future event", [], ["nomination revoked"], "", "", "", [], ""⟩,
        ⟨.duty, "custodian", "enforce transfer pursuant to ORS 126.832", [], [], "upon occurrence of future event", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s126_816 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.permission, "person", "transfer by irrevocable gift or appointment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s126_819 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.permission, "personal representative or trustee", "make irrevocable transfer to custodian", ["authorized in governing will/trust"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "personal representative or trustee", "transfer to custodian nominated under 126.812", ["testator or settlor nominated custodian"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "personal representative or trustee", "designate custodian under ORS 126.832", ["no nominee or nominee unavailable"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s126_822 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.permission, "personal representative or trustee", "transfer to adult or trust company", ["absence of will or authorization", "subsection 3"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.permission, "conservator", "transfer to adult or trust company", ["subsection 3"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 5⟩, [⟨.duty, "fiduciary", "consider transfer in minor's best interest", [], [], "", "", "transfers under subsection 1 or 2", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 6⟩, [⟨.prohibition, "fiduciary", "transfer if prohibited by governing instrument", [], [], "", "", "transfers under subsection 1 or 2", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 7⟩, [⟨.duty, "fiduciary", "obtain court authorization", ["transfer exceeds $30,000 in value"], [], "", "$30,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6, some 7]⟩

noncomputable def c_s126_826 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.permission, "obligor or holder of property", "transfer to custodian for minor", ["not subject to 126.819/822", "no conservator", "subsections 2, 3"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "obligor or holder of property", "transfer to custodian nominated under 126.812", ["custodian nominated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.permission, "obligor or holder of property", "transfer to adult relative/trust company", ["no nominee or nominee unavailable"], ["property exceeds $5,000 in value"], "", "$5,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s126_829 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "written acknowledgment of delivery", "constitutes sufficient receipt and discharge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s126_832 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/a/A", some 2⟩, [⟨.effect, "security registered as specified", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/B", some 3⟩, [⟨.effect, "security delivered with proper instrument", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 4⟩, [⟨.effect, "money paid or delivered to broker", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 5⟩, [], true⟩,
    ⟨⟨x12, "1/c/A", some 6⟩, [⟨.effect, "insurance policy registered with issuer", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c/B", some 7⟩, [⟨.effect, "insurance policy assigned in writing", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 8⟩, [⟨.effect, "power/right subject to written notification", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 9⟩, [⟨.effect, "real property interest recorded", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 10⟩, [], true⟩,
    ⟨⟨x12, "1/f/A", some 11⟩, [⟨.effect, "certificate of title issued", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f/B", some 12⟩, [⟨.effect, "certificate of title delivered and indorsed", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 13⟩, [⟨.effect, "other property transferred by written instrument", "creates custodial property and transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 14⟩, [⟨.effect, "statutory transfer instrument form", "satisfies subsection (1)(a)(B) and (g)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 15⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 16⟩, [⟨.definition, "words creating custodial property", "phrase designating custodian under Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 17⟩, [⟨.definition, "words creating custodial property", "phrase designating custodian until age specified", ["subject to delayed transfer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 18⟩, [⟨.duty, "transferor", "place custodian in control of property", [], [], "as soon as practicable", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s126_836 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "transferor", "transfer for more than one beneficiary", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "transferor", "designate more than one custodian", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "custodial property by same custodian/beneficiary", "constitutes single custodianship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.permission, "transferor", "transfer before beneficiary attains 25 years", [], [], "", "age 25", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s126_839 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.effect, "transfer validity", "not affected by lack of control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.effect, "transfer validity", "not affected by ineligible custodian", [], ["transferor ineligible for that property"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.effect, "transfer validity", "not affected by nominee death/disclaimer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 4⟩, [⟨.effect, "transfer under ORS 126.832", "irrevocable and indefeasibly vested in beneficiary", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "custodian", "has all statutory rights and authority", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "beneficiary or representative", "exercise property rights except under statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 5⟩, [⟨.effect, "transferor", "incorporates statutory provisions and powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s126_842 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "custodian", "take control of custodial property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "custodian", "register or record title if appropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "custodian", "collect, hold, manage, invest custodial property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 4⟩, [⟨.duty, "custodian", "observe prudent investor standard of care", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "custodian", "use special skill or expertise", ["has or represented special skill"], [], "", "", "", [], ""⟩,
        ⟨.permission, "custodian", "retain property received from transferor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 5⟩, [], true⟩,
    ⟨⟨x15, "3/a", some 6⟩, [⟨.permission, "custodian", "invest in life insurance on beneficiary", ["beneficiary or estate sole beneficiary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 7⟩, [⟨.permission, "custodian", "invest in life insurance on another", ["beneficiary, estate, or custodian irrevocable beneficiary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 8⟩, [⟨.duty, "custodian", "keep custodial property separate and distinct", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "custodian", "manner of identifying custodial property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 9⟩, [⟨.duty, "custodian", "keep records of transactions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "custodian", "make records available for inspection", ["beneficiary 14 or representative"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s126_846 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.right, "custodian", "rights of unmarried adult owners", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "custodian", "exercise rights outside custodial capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "section", "does not relieve liability for breach", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s126_849 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.permission, "custodian", "deliver, pay, or expend custodial property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.exemption, "custodian", "support duty or ability disregarded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.exemption, "custodian", "other income or property disregarded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.power, "court", "order delivery, payment, or expenditure", ["petition by interested person/beneficiary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.effect, "delivery, payment, or expenditure", "additional to and affects no support", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s126_852 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.right, "custodian", "reimbursement for reasonable expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.right, "custodian", "charge reasonable annual compensation", [], ["transferor under ORS 126.816"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.exemption, "custodian", "need not give bond", [], ["ORS 126.862(6)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s126_857 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.permission, "third person", "act on instructions in good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.exemption, "third person", "not responsible for determining designation validity", ["absence of knowledge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.exemption, "third person", "not responsible for determining custodian authority", ["absence of knowledge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.exemption, "third person", "not responsible for determining instrument validity", ["absence of knowledge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.exemption, "third person", "not responsible for determining property application", ["absence of knowledge"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s126_859 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.right, "claimant", "assert claim against custodial property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.exemption, "custodian", "not personally liable on contract", [], ["failed to reveal custodial capacity"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.exemption, "custodian", "not liable for tort or obligation", [], ["personally at fault"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.exemption, "beneficiary", "not liable for tort or obligation", [], ["personally at fault"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s126_862 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.right, "nominee or designated custodian", "decline to serve by disclaimer", [], [], "", "", "", [], ""⟩,
        ⟨.power, "nominator, transferor, or legal representative", "nominate or designate substitute custodian", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "substitute custodian", "has rights of successor custodian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "custodian", "designate successor custodian", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "successor designation", "takes effect upon custodian event", [], ["accompanied by resignation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.power, "successor designation", "resign by delivering notice and property", [], [], "at any time", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.power, "beneficiary", "designate successor custodian", ["beneficiary 14 and custodian unreplaced"], [], "", "", "", [], ""⟩,
        ⟨.effect, "conservator", "becomes successor custodian", ["beneficiary under 14 or inaction"], [], "", "", "", [], ""⟩,
        ⟨.right, "interested person", "petition court for successor custodian", ["no conservator or conservator declines"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.duty, "custodian or legal representative", "put property and records with successor", [], [], "as soon as practicable", "", "", [], ""⟩,
        ⟨.right, "successor custodian", "enforce delivery of property and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 5⟩, [⟨.right, "interested person or beneficiary", "petition court to remove custodian", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s126_866 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.right, "interested person or beneficiary", "petition court for accounting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.right, "interested person or beneficiary", "petition court for determination of responsibility", [], ["responsibility already adjudicated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 3⟩, [⟨.right, "successor custodian", "petition court for predecessor's accounting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 4⟩, [⟨.power, "court", "require or permit accounting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 5⟩, [⟨.duty, "court", "require accounting and order property delivery", ["custodian removed under 126.862(6)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s126_869 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "custodian", "transfer custodial property to beneficiary/estate", [], [], "earlier of specified events; u:ORS 126.872", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.effect, "custodian", "transfers at beneficiary age 21", ["transferred under 126.816 or 126.819"], [], "", "age 21", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "custodian", "transfers at beneficiary age 18", ["transferred under 126.822 or 126.826"], [], "", "age 18", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.effect, "custodian", "transfers upon beneficiary's death", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s126_872 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "person transferring property", "provide delayed transfer to beneficiary", ["ORS 126.816 or 126.819", "21 attained"], ["except as provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.procedure, "person transferring property", "provide delayed transfer before age 25", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.procedure, "person transferring property", "provide delayed transfer on age 25", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 3⟩, [⟨.duty, "custodian", "transfer property on age 21 date", ["no transfer time specified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 4⟩, [⟨.power, "personal representative or trustee", "provide delayed transfer to custodian", ["will or trust directs", "subsection 1"], [], "", "", "", [], ""⟩,
        ⟨.duty, "personal representative or trustee", "provide transfer at will/trust age", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 5⟩, [⟨.effect, "transfer under ORS 126.816/126.819", "not invalid if transfer post-age 25", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "custodian", "transfer custodial property on age 25", ["transfer provides transfer post-age 25"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s126_875 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.exemption, "custodian", "not required to account", [], ["petition filed within two years"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s126_877 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.effect, "ORS 126.805 to 126.886", "apply to post-1986 transfer", ["purports under Uniform Gifts to Minors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "ORS 126.805 to 126.886", "apply to post-1986 transfer", ["uses statutory designation", "necessary to validate"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s126_879 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "transfer of custodial property", "validated", ["transfer made before January 1 1986"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "ORS 126.805 to 126.886", "apply to pre-1986 transfers", [], ["impairs rights", "extends duration"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.exemption, "ORS 126.805 and 126.869", "inapplicable to custodianship terminated at 18", [], [], "", "", "terminated after 1973-10-04, before 1986-01-01", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s126_882 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.purpose, "ORS 126.805 to 126.886", "effectuate uniform law among enacting states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s126_886 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.definition, "Oregon Uniform Transfers to Minors Act", "ORS 126.805 to 126.886 citation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s126_700, c_s126_725, c_s126_730, c_s126_735, c_s126_805, c_s126_809, c_s126_812, c_s126_816, c_s126_819, c_s126_822, c_s126_826, c_s126_829, c_s126_832, c_s126_836, c_s126_839, c_s126_842, c_s126_846, c_s126_849, c_s126_852, c_s126_857, c_s126_859, c_s126_862, c_s126_866, c_s126_869, c_s126_872, c_s126_875, c_s126_877, c_s126_879, c_s126_882, c_s126_886]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s126_700, c_s126_725, c_s126_730, c_s126_735, c_s126_805, c_s126_809, c_s126_812, c_s126_816, c_s126_819, c_s126_822, c_s126_826, c_s126_829, c_s126_832, c_s126_836, c_s126_839, c_s126_842, c_s126_846, c_s126_849, c_s126_852, c_s126_857, c_s126_859, c_s126_862, c_s126_866, c_s126_869, c_s126_872, c_s126_875, c_s126_877, c_s126_879, c_s126_882, c_s126_886].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T126.N0
