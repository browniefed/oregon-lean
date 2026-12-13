import UsLaw.Kernel.Norm
import States.OR.Code.T115.S0

namespace States.OR.Rules.Code.T115.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T115.«s115.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T115.«s115.003»
noncomputable abbrev x2 : Sec := States.OR.Code.T115.«s115.004»
noncomputable abbrev x3 : Sec := States.OR.Code.T115.«s115.005»
noncomputable abbrev x4 : Sec := States.OR.Code.T115.«s115.008»
noncomputable abbrev x5 : Sec := States.OR.Code.T115.«s115.025»
noncomputable abbrev x6 : Sec := States.OR.Code.T115.«s115.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T115.«s115.045»
noncomputable abbrev x8 : Sec := States.OR.Code.T115.«s115.055»
noncomputable abbrev x9 : Sec := States.OR.Code.T115.«s115.065»
noncomputable abbrev x10 : Sec := States.OR.Code.T115.«s115.070»
noncomputable abbrev x11 : Sec := States.OR.Code.T115.«s115.075»
noncomputable abbrev x12 : Sec := States.OR.Code.T115.«s115.085»
noncomputable abbrev x13 : Sec := States.OR.Code.T115.«s115.095»
noncomputable abbrev x14 : Sec := States.OR.Code.T115.«s115.105»
noncomputable abbrev x15 : Sec := States.OR.Code.T115.«s115.115»
noncomputable abbrev x16 : Sec := States.OR.Code.T115.«s115.125»
noncomputable abbrev x17 : Sec := States.OR.Code.T115.«s115.135»
noncomputable abbrev x18 : Sec := States.OR.Code.T115.«s115.145»
noncomputable abbrev x19 : Sec := States.OR.Code.T115.«s115.155»
noncomputable abbrev x20 : Sec := States.OR.Code.T115.«s115.165»
noncomputable abbrev x21 : Sec := States.OR.Code.T115.«s115.175»
noncomputable abbrev x22 : Sec := States.OR.Code.T115.«s115.185»
noncomputable abbrev x23 : Sec := States.OR.Code.T115.«s115.195»
noncomputable abbrev x24 : Sec := States.OR.Code.T115.«s115.205»
noncomputable abbrev x25 : Sec := States.OR.Code.T115.«s115.215»
noncomputable abbrev x26 : Sec := States.OR.Code.T115.«s115.255»
noncomputable abbrev x27 : Sec := States.OR.Code.T115.«s115.265»
noncomputable abbrev x28 : Sec := States.OR.Code.T115.«s115.275»
noncomputable abbrev x29 : Sec := States.OR.Code.T115.«s115.305»
noncomputable abbrev x30 : Sec := States.OR.Code.T115.«s115.315»
noncomputable abbrev x31 : Sec := States.OR.Code.T115.«s115.325»
noncomputable abbrev x32 : Sec := States.OR.Code.T115.«s115.335»

noncomputable def c_s115_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "testamentary direction to pay debts", "not considered direction for exoneration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_003 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "personal representative", "investigate records and ascertain claimants' identities", [], ["subsection (6) of this section"], "within three months following appointment", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "request longer time if unable to complete", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "allow longer time for ascertaining claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "personal representative", "deliver or mail notice to known claimants", [], ["claim presented, accepted, paid or conjectural"], "not later than 30 days post-period", "", "", [], ""⟩,
        ⟨.permission, "personal representative", "deliver or mail notice to later-discovered claimants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.procedure, "personal representative", "include title of court in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.procedure, "personal representative", "include name of decedent in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 5⟩, [⟨.procedure, "personal representative", "include personal representative name and claims address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 6⟩, [⟨.procedure, "personal representative", "include statement that unpresented claims barred", [], [], "", "within 45 days of notice", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/e", some 7⟩, [⟨.procedure, "personal representative", "include date of notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 8⟩, [⟨.duty, "personal representative", "file proof of compliance in proceeding", [], [], "not later than 60 days post-period", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 11⟩, [⟨.effect, "failure to ascertain or give notice", "is breach of duty but validity unaffected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a", some 15⟩, [⟨.exemption, "personal representative", "this section does not apply", ["petition states no known estate assets"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b", some 16⟩, [⟨.duty, "personal representative", "comply with section", ["assets later come into possession/knowledge"], [], "", "", "", [], ""⟩,
        ⟨.effect, "three-month compliance period", "begins on filing date of first asset inventory", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 11, some 15, some 16]⟩

noncomputable def c_s115_004 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.right, "claimant", "recover claim amount under section", ["breach of ORS 115.003", "claim not paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.right, "claimant", "cause of action against personal representative and surety", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "payment under subsection (2)", "satisfies judgment under this subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.right, "claimant", "cause of action against distributed interested persons", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "payment under subsection (1)", "satisfies pro rata portion of judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "interested person receiving payment", "indemnify personal representative and surety on claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.duty, "interested person receiving payment", "indemnify personal representative and surety defense costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 4⟩, [⟨.effect, "defense indemnity proportion", "proportion of full costs", ["personal representative prevails"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 5⟩, [⟨.effect, "defense indemnity proportion", "proportion of costs reasonably incurred upon disallowance", ["claimant prevails"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 6⟩, [⟨.procedure, "claimant", "commence action under section", [], ["subsection (6)"], "within earlier of 2 years or SOL", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 7⟩, [⟨.procedure, "indemnity claimant", "commence indemnity action within subsection (5) time", [], ["paragraphs (a) and (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a", some 8⟩, [⟨.procedure, "indemnity claimant", "give notice of action to indemnitor", [], [], "within 180 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 9⟩, [⟨.procedure, "indemnity claimant", "commence indemnity action", [], [], "within 1 year of final judgment", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s115_005 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "claimant", "present claim to personal representative", [], ["creditor personal representative claims"], "", "", "", [], ""⟩,
        ⟨.effect, "filing claim with court", "does not constitute presentation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "claim", "presented when mailed or personally delivered", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/A", some 2⟩, [⟨.effect, "address for presentation", "address in petition under ORS 113.035", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/B", some 3⟩, [⟨.effect, "address for presentation", "address provided under ORS 115.003", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/C", some 4⟩, [⟨.effect, "address for presentation", "address in published notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 5⟩, [⟨.power, "personal representative", "authorize presentation by email or facsimile", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "claim", "presented when sent to email or fax", ["alternative methods authorized"], ["sender receives non-delivery notice"], "", "", "", [], ""⟩,
        ⟨.duty, "creditor", "prove email or fax properly sent", ["personal representative denies receipt"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 6⟩, [⟨.effect, "claim", "barred from payment from estate", [], ["subsection (3)", "presented within SOL and later date"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 7⟩, [⟨.effect, "presentation deadline", "four months after published notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 8⟩, [⟨.effect, "presentation deadline", "45 days after notice mailed", ["ORS 115.003 (2) notice required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 9⟩, [⟨.duty, "personal representative", "pay claim presented after barred", ["paragraphs (a) to (c) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 10⟩, [⟨.effect, "claim condition", "presented before SOL and final account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 11⟩, [⟨.effect, "claim condition", "claimant did not receive timely notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 12⟩, [⟨.effect, "claim condition", "claim allowable but for presentation time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 13⟩, [⟨.effect, "claim under subsection (3)", "payable only after priority expenses and claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 14⟩, [], false⟩,
    ⟨⟨x3, "5/a", some 15⟩, [⟨.exemption, "lien enforcement or quiet title proceeding", "not affected or prevented by section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 16⟩, [⟨.exemption, "liability proceeding protected by insurance", "not affected or prevented by section", [], [], "", "", "to limits of insurance", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s115_008 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "statutes of limitation under chapter", "apply to state, county, public corporations", [], ["otherwise specifically provided"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_025 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "claimant", "present claim in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "claimant", "describe nature and amount of claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "claimant", "state claimant and attorney names and addresses", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s115_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "personal representative or court", "waive defect of form of timely claim", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_045 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "claimant", "produce written evidence or account for nonproduction", ["demand by personal representative"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_055 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "claim on debt due", "allowed in unpaid amount at allowance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_065 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.permission, "creditor holding security", "present debt due as unsecured claim", [], [], "", "", "", [], ""⟩,
        ⟨.right, "creditor holding security", "retain security interest and recover deficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "creditor", "describe security generally in claim", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "recorded encumbrance description", "sufficient by reference to recording data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.effect, "allowed secured claim", "allowed in unpaid amount at allowance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.effect, "claim payment", "based on amount allowed", ["creditor surrenders security"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [], true⟩,
    ⟨⟨x9, "5/a", some 5⟩, [⟨.effect, "claim payment", "allowed amount less realized security value", ["creditor exhausts security"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/b", some 6⟩, [⟨.effect, "claim payment", "allowed amount less determined security value", ["creditor does not exhaust security"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 7⟩, [⟨.power, "personal representative", "convey secured property in satisfaction of claim", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s115_070 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.procedure, "claimant", "present judgment debt as unadjudicated claim", ["judgment not a lien"], [], "", "", "", [], ""⟩,
        ⟨.duty, "claimant", "attach copy of judgment to claim", ["judgment not a lien"], [], "", "", "", [], ""⟩,
        ⟨.effect, "claim with pre-death judgment", "disallowed only for voidness or untimeliness", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment lien on estate property", "treated as secured debt under ORS 115.065", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "claim reduced to judgment", "retains regular priority under ORS 115.125", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_075 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.permission, "creditor", "present debt not due as debt due", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "allowed debt not due", "allowed at value on allowance date", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "creditor", "withdraw claim without prejudice after allowance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "payment on allowed amount", "discharges debt and security", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_085 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.procedure, "claimant", "present contingent or unliquidated debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "personal representative", "pay claim as liquidated debt", ["debt liquidated before distribution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 3⟩, [⟨.power, "creditor and personal representative", "agree on value of debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 4⟩, [⟨.power, "court", "order distribution but retain funds for claim", [], [], "max 2 years after distribution", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "distribute retained funds to distributees", ["debt not liquidated in time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 5⟩, [⟨.power, "court", "order distribution as though claim absent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/d", some 6⟩, [⟨.effect, "distributees", "liable to creditor to estate received", ["debt liquidates after distribution"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order trust, mortgage, bond for payment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s115_095 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "personal representative", "compromise claim against estate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_105 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "personal representative", "file own claim with court clerk", [], [], "within time for presentation", "", "", [], ""⟩,
        ⟨.power, "court", "consider personal representative claim at hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_115 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "personal representative", "pay allowed claims in priority order", [], [], "after barring of known claims", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "pay claims under ORS 115.005 (3)", [], [], "after paying priority claims", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_125 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "personal representative", "pay support of spouse and children first", ["estate assets insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "personal representative", "pay estate administration expenses second", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "personal representative", "pay funeral expenses third", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.duty, "personal representative", "pay federal debts and taxes fourth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.duty, "personal representative", "pay medical and hospital expenses fifth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 6⟩, [⟨.duty, "personal representative", "pay state taxes sixth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/g", some 7⟩, [⟨.duty, "personal representative", "pay employee labor debts seventh", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/h", some 8⟩, [⟨.duty, "personal representative", "pay child support arrearages eighth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/i", some 9⟩, [⟨.duty, "personal representative", "pay Department of Veterans' Affairs claim ninth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/j", some 10⟩, [⟨.duty, "personal representative", "pay DHS or OHA drug contribution tenth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x16, "1/k/A", some 12⟩, [⟨.duty, "personal representative", "pay General Fund assistance eleventh", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/k/B", some 13⟩, [⟨.duty, "personal representative", "pay state-federal assistance twelfth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/L", some 14⟩, [⟨.duty, "personal representative", "pay DHS or OHA care claim thirteenth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/m", some 15⟩, [⟨.duty, "personal representative", "pay Department of Corrections claim fourteenth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/n", some 16⟩, [⟨.duty, "personal representative", "pay all other claims fifteenth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 17⟩, [⟨.effect, "insufficient assets for class", "claims paid in proportion to amount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s115_135 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "presented claim", "considered allowed as presented", [], ["notice of disallowance within 60 days"], "", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "file claim and notice of disallowance", ["claim disallowed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "personal representative", "state reason for disallowance in notice", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "statement of reason for disallowance", "not an admission and preserves defenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "statement of reason for disallowance", "rescind previous allowance of unpaid claim", ["error, misinformation, or excusable neglect"], [], "", "", "", [], ""⟩,
        ⟨.duty, "statement of reason for disallowance", "give notice of rescission of allowance", [], [], "at least 30 days before final account", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.effect, "allowed claim", "payable only to extent of assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/a", some 5⟩, [⟨.exemption, "allowed claim", "no duty to allow or disallow", ["petition states no known assets"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 6⟩, [⟨.effect, "claim presented before inventory", "considered allowed as presented", [], ["disallowed within 60 days of inventory"], "", "", "", [], ""⟩,
        ⟨.duty, "claim presented before inventory", "file claim and notice of disallowance", ["claim disallowed within 60 days"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6]⟩

noncomputable def c_s115_145 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.permission, "claimant", "file request for summary determination", ["claim disallowed"], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.permission, "claimant", "commence separate action on claim", ["claim disallowed"], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.effect, "disallowed claim", "barred", ["claimant fails to request summary or action"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.duty, "court", "allow claim or enter full judgment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "allowed claim or judgment", "payable only to extent of assets", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s115_155 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "personal representative", "require separate action on claim", [], [], "within 30 days of request", "", "", [], ""⟩,
        ⟨.effect, "disallowed claim", "barred", ["claimant fails to commence separate action"], [], "within 60 days of receipt", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_165 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "personal representative", "move or plead to claim as complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "probate court", "hear matter without jury after notice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "probate court", "determine claim and make summary order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.prohibition, "claimant or personal representative", "appeal from summary determination order", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s115_175 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.right, "interested person", "be heard in summary determination", [], [], "", "", "", [], ""⟩,
        ⟨.right, "interested person", "intervene in separate action on claim", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_185 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.right, "creditor", "apply for payment order", ["claim unpaid six months after notice"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_195 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.prohibition, "court", "allow disallowed claim without corroborating evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.permission, "court", "allow public or medical assistance claim", [], [], "", "", "agency documents", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.effect, "agency document", "prima facie evidence not excluded as hearsay", ["bears agency seal and statement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/A", some 4⟩, [⟨.effect, "agency document", "admissible without extrinsic authenticity evidence", ["microfilm print bears true-copy statement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/B", some 5⟩, [⟨.effect, "agency document", "admissible without extrinsic authenticity evidence", ["printout bears accurate-data statement"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s115_205 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "personal representative or court", "allow claim barred by limitations", [], ["written consent of affected persons"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_215 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "unbarred claim", "not barred until year after death", [], [], "at least 1 year after death", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_255 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.definition, "Voluntary encumbrance", "mortgage, trust deed, lien, or security agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.definition, "Involuntary encumbrance", "any encumbrance other than voluntary encumbrance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 3⟩, [⟨.effect, "devisee", "takes specifically devised property subject to encumbrance", [], ["will, subsection (3) or (4)"], "", "", "", [], ""⟩,
        ⟨.exemption, "personal representative", "need not pay encumbrance obligation", [], ["will, subsection (3) or (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 4⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 5⟩, [⟨.right, "devisee", "require discharge of involuntary encumbrance", [], ["will provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x26, "3/b/A", some 7⟩, [⟨.right, "devisee", "require discharge of voluntary encumbrance", ["will directs discharge", "u:will provides otherwise"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b/B", some 8⟩, [⟨.right, "devisee", "request rents applied to discharge encumbrance", [], ["will provides otherwise"], "", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "apply rents or profits as requested", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b/C", some 9⟩, [⟨.right, "devisee", "request discharge out of devisee property", [], ["will provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 10⟩, [⟨.effect, "personal representative", "has lien on specifically devised property", ["encumbrance paid and no exoneration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 11⟩, [⟨.effect, "devisee", "exoneration rights determined by prior law", ["will executed before section effective date"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s115_265 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.permission, "personal representative", "redeem estate property sold on foreclosure", ["benefits estate, not prejudicial to creditors", "u:will provides otherwise"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_275 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "personal representative", "discharge, renew, extend, or transfer encumbered assets", ["appears for best interest of estate"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "distributee", "receive increased share from discharged encumbrance", [], ["distributee entitled to exoneration"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_305 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "cause of action or suit", "survives to and against personal representative", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_315 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.permission, "plaintiff", "continue pending action without claim presentation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_325 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.prohibition, "claimant", "commence action before claim disallowed", [], ["ORS 115.004, 115.005(5), 115.065"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s115_335 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.exemption, "claims against certain trusts", "chapter provisions do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s115_001, c_s115_003, c_s115_004, c_s115_005, c_s115_008, c_s115_025, c_s115_035, c_s115_045, c_s115_055, c_s115_065, c_s115_070, c_s115_075, c_s115_085, c_s115_095, c_s115_105, c_s115_115, c_s115_125, c_s115_135, c_s115_145, c_s115_155, c_s115_165, c_s115_175, c_s115_185, c_s115_195, c_s115_205, c_s115_215, c_s115_255, c_s115_265, c_s115_275, c_s115_305, c_s115_315, c_s115_325, c_s115_335]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s115_001, c_s115_003, c_s115_004, c_s115_005, c_s115_008, c_s115_025, c_s115_035, c_s115_045, c_s115_055, c_s115_065, c_s115_070, c_s115_075, c_s115_085, c_s115_095, c_s115_105, c_s115_115, c_s115_125, c_s115_135, c_s115_145, c_s115_155, c_s115_165, c_s115_175, c_s115_185, c_s115_195, c_s115_205, c_s115_215, c_s115_255, c_s115_265, c_s115_275, c_s115_305, c_s115_315, c_s115_325, c_s115_335].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T115.N0
