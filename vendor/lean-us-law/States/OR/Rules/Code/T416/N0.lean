import UsLaw.Kernel.Norm
import States.OR.Code.T416.S0

namespace States.OR.Rules.Code.T416.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T416.«s416.310»
noncomputable abbrev x1 : Sec := States.OR.Code.T416.«s416.320»
noncomputable abbrev x2 : Sec := States.OR.Code.T416.«s416.340»
noncomputable abbrev x3 : Sec := States.OR.Code.T416.«s416.350»
noncomputable abbrev x4 : Sec := States.OR.Code.T416.«s416.351»
noncomputable abbrev x5 : Sec := States.OR.Code.T416.«s416.510»
noncomputable abbrev x6 : Sec := States.OR.Code.T416.«s416.520»
noncomputable abbrev x7 : Sec := States.OR.Code.T416.«s416.530»
noncomputable abbrev x8 : Sec := States.OR.Code.T416.«s416.540»
noncomputable abbrev x9 : Sec := States.OR.Code.T416.«s416.550»
noncomputable abbrev x10 : Sec := States.OR.Code.T416.«s416.560»
noncomputable abbrev x11 : Sec := States.OR.Code.T416.«s416.570»
noncomputable abbrev x12 : Sec := States.OR.Code.T416.«s416.580»
noncomputable abbrev x13 : Sec := States.OR.Code.T416.«s416.590»
noncomputable abbrev x14 : Sec := States.OR.Code.T416.«s416.600»
noncomputable abbrev x15 : Sec := States.OR.Code.T416.«s416.610»
noncomputable abbrev x16 : Sec := States.OR.Code.T416.«s416.810»
noncomputable abbrev x17 : Sec := States.OR.Code.T416.«s416.820»
noncomputable abbrev x18 : Sec := States.OR.Code.T416.«s416.830»
noncomputable abbrev x19 : Sec := States.OR.Code.T416.«s416.990»

noncomputable def c_s416_310 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "estate of deceased person", "liable for actual aid or burial expenses", [], ["aid under ORS 412.006, 444.120, 444.220"], "", "", "", [], ""⟩,
        ⟨.right, "state or county", "valid claim against estate for aid/expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "this section", "does not relieve relatives of support obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.prohibition, "state or county", "recover aid necessitated by crime against recipient", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s416_320 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "county clerk or accountant", "itemize, verify, and present claims to estate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "administrator or executor", "approve and pay claims in order of preference", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_340 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.power, "Department of Human Services", "secure claim payment by accepting property transfers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.power, "Department of Human Services", "waive claim defeating assistance laws' purpose", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.effect, "crime victim aid claim", "defeats public assistance laws' purpose", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s416_350 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "DHS or OHA", "recover incorrectly paid medical assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "DHS or OHA", "recover assistance paid from individual's estate", [], ["prohibited by ORS 178.380"], "", "", "", [], ""⟩,
        ⟨.power, "DHS or OHA", "recover assistance paid from asset recipients", [], ["prohibited by ORS 178.380"], "", "", "", [], ""⟩,
        ⟨.effect, "assistance claim against estate", "established against estate", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "assistance claim against estate", "adjust or recover claim", [], ["after surviving spouse dies", "no minor/disabled child"], "", "", "", [], ""⟩,
        ⟨.effect, "unsupported property transfers by recipients", "voidable under ORS 411.620 (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.prohibition, "DHS or OHA", "recover aid necessitated by crime against recipient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "asset recipient", "prove legal title and value in recipient's assets", [], [], "", "", "action to recover medical assistance", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.exemption, "qualified long term care benefits", "excluded from recovered amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [], true⟩,
    ⟨⟨x3, "6/a", some 6⟩, [⟨.definition, "Estate", "property and assets held at death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/b", some 7⟩, [⟨.definition, "Medical assistance", "includes Medicare Part D prescription contribution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s416_351 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Director of OHA", "limit estate recovery to assistance after age 65", ["42 USC 1396p repealed or unconstitutional"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Director of OHA", "limit recovery only if no federal violation", ["written AG opinion received"], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of OHA", "condition, limit, modify or terminate recovery limitation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s416_510 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "Action", "action, suit or proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.definition, "Alternative payment methodology", "meaning given in ORS 414.025", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.definition, "Applicant", "applicant for assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.definition, "Assistance", "moneys paid directly or for recipient's benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.definition, "Authority", "Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.definition, "Claim", "claim of recipient for personal injuries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.definition, "Compromise", "compromise between recipient and alleged liable party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 7⟩, [⟨.definition, "Coordinated care organization", "organization meeting ORS 414.572 criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 8⟩, [⟨.definition, "Judgment", "judgment in recipient's personal injury action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 9⟩, [⟨.definition, "Prepaid managed care health services organization", "meaning given in ORS 414.025", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11", some 10⟩, [⟨.definition, "Recipient", "recipient of assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12", some 11⟩, [⟨.definition, "Settlement", "settlement between recipient and alleged liable party", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s416_520 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.prohibition, "DHS or OHA", "deny or discontinue assistance due to claim", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_530 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "applicant, recipient, or attorney", "immediately notify DHS or OHA and CCO", ["recipient makes claim or begins action"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "applicant, recipient, or attorney", "give notice of action if notice given", ["notice of claim already given"], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant, recipient, or attorney", "include name and address of each defendant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "parents, guardian, or foster parents", "give required notice", ["applicant or recipient is minor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.procedure, "applicants or recipients", "provide notice to OHA for OHA assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.procedure, "applicants or recipients", "provide notice to DHS for DHS assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s416_540 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.right, "DHS and OHA", "have lien upon judgment, settlement, or compromise", [], ["ORS 416.540 (2)", "ORS 416.590"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.exemption, "judgment, settlement, or compromise", "exempt to extent of fees, costs, expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "authority", "assign lien to CCO or prepaid organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x8, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.duty, "assigned CCO or prepaid organization", "notify authority of lien filing", [], [], "within 10 days after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.power, "authority", "designate assignee organization as designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 7⟩, [⟨.effect, "authority lien", "satisfied before assigned organization lien", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s416_550 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "DHS or OHA", "file notice of lien with county recording officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "DHS or OHA", "send certified copy of lien notice", [], [], "prior to satisfaction or payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.duty, "recording officer", "enter lien in docket and index", [], [], "upon filing of lien notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s416_560 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.procedure, "DHS or OHA", "use prescribed notice of lien form", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_570 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "person bound by judgment or settlement", "immediately notify DHS or OHA", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DHS or OHA", "send statement of lien amount", [], [], "after notification", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_580 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.penalty, "payer of judgment or settlement", "liable to State for payment amount", [], [], "for 180 days after payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "DHS or OHA", "distribute lien recovery to US and Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.prohibition, "payer or court", "make payments before hearing and court order", ["recipient is minor", "u:ORS 416.540 (2) fees and expenses"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s416_590 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "guardian or conservator of minor", "petition probate court for physical rehabilitation sum", [], [], "after judgment, settlement, or compromise", "", "", [], ""⟩,
        ⟨.permission, "interested person or public body", "file petition", ["guardian or conservator fails to petition"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "judgment, settlement, or compromise", "exempt from lien to extent of rehabilitation", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "include name and address of liable parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "probate court", "conduct hearing on minor's needed sum", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of the court", "notify interested parties of hearing date", [], [], "at least 10 days before hearing", "", "", [], ""⟩,
        ⟨.right, "interested persons and witnesses", "testify at hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "probate court", "issue order setting forth decision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of the court", "enter order and send copies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s416_600 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "DHS or OHA", "release lien portion for anticipated expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_610 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.right, "DHS, OHA, or CCO", "cause of action against nonnotifying recipient", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_810 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.procedure, "DHS", "pay recovered assistance into State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "DHS", "expend recovered funds for public assistance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DHS", "promptly pay US Government its share", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_820 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "Department of Human Services", "accept gifts and funds for needy persons", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "expend accepted funds for designated individuals", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Human Services", "deposit funds with State Treasurer in account", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Human Services", "disburse funds in accordance with specified statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_830 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "Department of Human Services", "accept contributions or gifts", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Human Services", "disburse gifts as appropriated assistance moneys", [], ["donor stipulates different expenditure manner"], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Human Services", "deposit moneys with State Treasurer in account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "DHS", "continuous appropriation of account moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s416_990 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.penalty, "person evading lawful requirement", "guilty of misdemeanor", ["makes false statement or supplies false info"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s416_310, c_s416_320, c_s416_340, c_s416_350, c_s416_351, c_s416_510, c_s416_520, c_s416_530, c_s416_540, c_s416_550, c_s416_560, c_s416_570, c_s416_580, c_s416_590, c_s416_600, c_s416_610, c_s416_810, c_s416_820, c_s416_830, c_s416_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s416_310, c_s416_320, c_s416_340, c_s416_350, c_s416_351, c_s416_510, c_s416_520, c_s416_530, c_s416_540, c_s416_550, c_s416_560, c_s416_570, c_s416_580, c_s416_590, c_s416_600, c_s416_610, c_s416_810, c_s416_820, c_s416_830, c_s416_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T416.N0
