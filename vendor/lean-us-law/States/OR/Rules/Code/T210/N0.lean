import UsLaw.Kernel.Norm
import States.OR.Code.T210.S0

namespace States.OR.Rules.Code.T210.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T210.«s210.100»
noncomputable abbrev x1 : Sec := States.OR.Code.T210.«s210.120»
noncomputable abbrev x2 : Sec := States.OR.Code.T210.«s210.130»
noncomputable abbrev x3 : Sec := States.OR.Code.T210.«s210.140»
noncomputable abbrev x4 : Sec := States.OR.Code.T210.«s210.150»
noncomputable abbrev x5 : Sec := States.OR.Code.T210.«s210.160»
noncomputable abbrev x6 : Sec := States.OR.Code.T210.«s210.170»
noncomputable abbrev x7 : Sec := States.OR.Code.T210.«s210.180»
noncomputable abbrev x8 : Sec := States.OR.Code.T210.«s210.190»
noncomputable abbrev x9 : Sec := States.OR.Code.T210.«s210.200»
noncomputable abbrev x10 : Sec := States.OR.Code.T210.«s210.210»
noncomputable abbrev x11 : Sec := States.OR.Code.T210.«s210.220»
noncomputable abbrev x12 : Sec := States.OR.Code.T210.«s210.230»

noncomputable def c_s210_100 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "county governing body", "create office of county accountant by ordinance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_120 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "county accountant appointee", "qualify with clerk by oath and bond", [], [], "within 30 days of appointment", "$20,000 bond or letter of credit", "", [], ""⟩,
        ⟨.duty, "bond or letter of credit", "contain condition of faithful performance and surrender", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sureties or issuers", "justify in required amount or double aggregate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surety other than company", "indorse affidavit of county residence and worth", [], [], "", "", "", [], ""⟩,
        ⟨.power, "bond approving officers", "examine offered sureties under oath", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_130 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "board of county commissioners", "require additional bond or letter of credit", ["security insufficient, surety dies or moves"], [], "", "", "", [], ""⟩,
        ⟨.power, "county accountant or deputies", "present authorized surety company", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of county commissioners", "pay premium on authorized surety company bond", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_140 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "county accountant", "liable on official bond for subordinates' acts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "official bond", "contain condition of liability for subordinates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_150 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "county accountant", "require subordinates to give bonds or letters", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_160 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "board of county commissioners", "audit, allow and order paid accountant's salary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county accountant", "approve other demands before payment ordered", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_170 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "county accountant", "is accounting officer of county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "claimants", "present demands with supporting evidence to accountant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county accountant", "examine, audit, and indorse approved claims", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county accountant", "draw order on treasurer for approved claim", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay order or indorse not paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "county accountant", "indorse rejected claims and report to board", ["evidence insufficient to satisfy validity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "county accountant", "receive and preserve all county financial records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "county accountant", "give condition of treasury info upon demand", ["demanded by commissioners"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.duty, "county accountant", "number approved claims; designate payable fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s210_180 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "demand payment laws", "require accountant auditing and board payment order", [], ["salary of county accountant"], "", "", "", [], ""⟩,
        ⟨.effect, "order or warrant", "invalid unless demand duly audited and approved", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_190 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "county accountant", "allow demand of debtor without deducting debt", [], ["taxes not delinquent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "county accountant", "allow demand of fund custodian without approved account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.prohibition, "county accountant", "allow demand of officer neglecting official returns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.prohibition, "county accountant", "allow demand of officer neglecting legal duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.prohibition, "county accountant", "allow demand for unauthorized absence during hours", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county accountant", "examine salaried person on oath regarding absence", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s210_200 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "county accountant", "administer oaths", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county accountant", "require claimant to be sworn and answer", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county accountant", "approve demand not specifying item, date, amount", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_210 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "county accountant", "keep register of claims and mark examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "county accountant", "keep account with each department and official", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "county accountant", "check deposits made with county treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "county accountant", "establish and maintain department accounting systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.right, "county accountant", "have access to all county public books", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.duty, "county accountant", "ensure proper deposits and report defaulting officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 6⟩, [⟨.duty, "county accountant", "examine tax and financial reports and report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 7⟩, [⟨.duty, "county accountant", "prepare and publish annual contracts and financial statements", [], [], "close of business June 30", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "9", some 8⟩, [⟨.duty, "county accountant", "prepare annual exhibit of receipts and disbursements", [], [], "at least once each calendar year", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s210_220 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "county accountant", "establish standard account system and uniform statements", [], [], "", "", "", [], ""⟩,
        ⟨.right, "commissioners, grand jury, and appointees", "inspect books of accountant at all times", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s210_230 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "county accountant", "prepare and deliver receipt forms to officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "officer", "file and keep record of receipts", ["books or rolls are exhausted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "officer", "include required payment and service details", [], [], "", "", "on receipt and record", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.duty, "officer", "give receipt to payer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "officer", "file daily record with accountant", [], [], "close of each day", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "officer receiving fees", "pay amounts to treasurer; take receipt", [], [], "on or before fourth monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.duty, "treasurer", "file duplicate receipts with accountant", [], [], "on or before fifth monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 6⟩, [⟨.duty, "officer paying treasurer", "accompany payment with itemized statement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "officer paying treasurer", "file duplicate statement with accountant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 7⟩, [⟨.duty, "officer receiving blank receipts", "exhibit unused receipts to accountant", [], [], "on or before fifth monthly", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s210_100, c_s210_120, c_s210_130, c_s210_140, c_s210_150, c_s210_160, c_s210_170, c_s210_180, c_s210_190, c_s210_200, c_s210_210, c_s210_220, c_s210_230]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s210_100, c_s210_120, c_s210_130, c_s210_140, c_s210_150, c_s210_160, c_s210_170, c_s210_180, c_s210_190, c_s210_200, c_s210_210, c_s210_220, c_s210_230].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T210.N0
