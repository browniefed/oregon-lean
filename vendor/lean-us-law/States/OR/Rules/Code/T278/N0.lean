import UsLaw.Kernel.Norm
import States.OR.Code.T278.S0

namespace States.OR.Rules.Code.T278.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T278.«s278.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T278.«s278.011»
noncomputable abbrev x2 : Sec := States.OR.Code.T278.«s278.022»
noncomputable abbrev x3 : Sec := States.OR.Code.T278.«s278.050»
noncomputable abbrev x4 : Sec := States.OR.Code.T278.«s278.052»
noncomputable abbrev x5 : Sec := States.OR.Code.T278.«s278.075»
noncomputable abbrev x6 : Sec := States.OR.Code.T278.«s278.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T278.«s278.125»
noncomputable abbrev x8 : Sec := States.OR.Code.T278.«s278.130»
noncomputable abbrev x9 : Sec := States.OR.Code.T278.«s278.150»
noncomputable abbrev x10 : Sec := States.OR.Code.T278.«s278.200»
noncomputable abbrev x11 : Sec := States.OR.Code.T278.«s278.205»
noncomputable abbrev x12 : Sec := States.OR.Code.T278.«s278.210»
noncomputable abbrev x13 : Sec := States.OR.Code.T278.«s278.215»
noncomputable abbrev x14 : Sec := States.OR.Code.T278.«s278.315»
noncomputable abbrev x15 : Sec := States.OR.Code.T278.«s278.320»
noncomputable abbrev x16 : Sec := States.OR.Code.T278.«s278.322»
noncomputable abbrev x17 : Sec := States.OR.Code.T278.«s278.405»
noncomputable abbrev x18 : Sec := States.OR.Code.T278.«s278.415»
noncomputable abbrev x19 : Sec := States.OR.Code.T278.«s278.425»
noncomputable abbrev x20 : Sec := States.OR.Code.T278.«s278.435»
noncomputable abbrev x21 : Sec := States.OR.Code.T278.«s278.440»

noncomputable def c_s278_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Actuarially sound", "sufficient funding and insurance to pay losses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Components", "accounts created by department within Insurance Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Data", "information converted into readable language or symbols", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Department", "Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Engineering specifications", "records detailing equipment construction, wiring and arrangement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Media", "active information processing material employed in operations", [], ["property agency elects not cover"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Participating local public body", "nonstate public body participating under ORS 30.282", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "public body", "nonstate public body participating under ORS 30.282", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "Personal property", "tangible personal property owned, leased, controlled", [], ["cash, currency, negotiable papers excluded"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 8⟩, [⟨.definition, "Program material", "stored data directing equipment operations and results", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 9⟩, [⟨.definition, "Property", "real and personal property with insurable interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 10⟩, [⟨.definition, "Real property", "land and fixtures vested or controlled state", [], ["paving, roadways, bridges excluded by policy"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 11⟩, [⟨.definition, "State agency", "each state branch, institution, department, commission, activity", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "agency", "each state branch, institution, department, commission, activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 12⟩, [⟨.definition, "Vessel", "boat, ship, craft, water-floating structure", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s278_011 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "each state agency", "supply property, personnel, budget and activity information", [], [], "times determined by department", "", "", [], ""⟩,
        ⟨.duty, "department", "establish appraised value excluding land value", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s278_022 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "department", "pay vessel or property restoration cost", ["damage from vessel collision or sea perils"], [], "", "not to exceed appraised value", "", [], ""⟩,
        ⟨.duty, "department", "reimburse agency towing costs to nearest port", ["agency vessel disabled at sea"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s278_050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "department", "pay cost of restoring property out of fund", [], ["mysterious disappearance, maintenance, vice"], "", "not to exceed appraised value", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.permission, "agency", "apply amounts for other than restoration", ["approved by department or court administrator"], [], "", "over $50,000 requires legislative approval", "", [], ""⟩,
        ⟨.appropriation, "cost of razing property", "may be paid from Insurance Fund", ["restoration not required"], [], "", "", "", [], ""⟩,
        ⟨.permission, "department", "transfer approved claim amounts to other agencies", [], [], "", "over $50,000 requires legislative approval", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "department", "establish deductibles for covered perils or property", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "payments from fund", "reduced by adopted deductible amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "department", "draw warrants on Treasurer for claims", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s278_052 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "department", "subrogated to agency rights against responsible entity", [], [], "", "", "to extent of Insurance Fund payment", [], ""⟩,
        ⟨.power, "department", "commence action in state court to enforce", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "recovered amounts", "paid into Treasury, credited to Insurance Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "department", "conduct loss investigation; administer oaths; examine witnesses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agencies and officials", "cooperate with department in investigation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s278_075 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "state agency with media", "supply media information to department", [], [], "times determined by department", "", "", [], ""⟩,
        ⟨.duty, "department", "establish media appraised value on replacement costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "department", "pay extraordinary replacement or re-creation expenses", ["media damaged by covered peril"], [], "", "up to appraised value", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.exemption, "Insurance Fund media coverage", "excludes loss of revenue and business interruption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s278_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "department", "exclusive authority to manage claims against state", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "delegate claim management functions to Attorney General", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "delegate claim management to agency head", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "tender claim defense to insurer", ["claim covered by insurance"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "cause investigation to be conducted", ["uncovered claim or tender rejected"], [], "", "", "", [], ""⟩,
        ⟨.permission, "Attorney General", "conduct investigation if requested by department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "negotiate, compromise and settle with claimant", ["state or agent liable"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "settle claim against agency without official's consent", ["declaratory or injunctive relief", "elected head"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "defend lawsuits after settlement cannot be achieved", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "pay judgment or settlement amount from fund", [], ["defense rejected", "malicious or reckless acts"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "department", "pay defense expenditures and indemnify court officers", [], [], "", "", "mandamus proceeding in official capacity", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "department authority", "subject to specified Attorney General authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.definition, "state officer, employee or agent", "includes prosecutorial district attorneys and deputy DAs", [], ["nonprosecutorial employees or county-paid employees"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s278_125 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "department", "negotiate for and purchase insurance and reinsurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.appropriation, "insurance premium", "paid from Insurance Fund or charged back", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.prohibition, "department", "implement self-insurance plan without prior committee approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s278_130 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "department", "employ professional services and personnel except defense", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "employ defense counsel and charge department", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "costs incurred under statutes", "paid out of Insurance Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s278_150 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "department", "draw $75,000 warrant for Revolving Fund", [], [], "", "$75,000", "", [], ""⟩,
        ⟨.establishment, "Special Liability Revolving Fund", "established with State Treasury separate from General", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "use Revolving Fund for immediate claim payments", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to Revolving Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.procedure, "department", "file monthly verified voucher and itemized statement", [], [], "at least once each month", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "department", "draw warrant payable out of Insurance Fund", [], [], "upon receipt of voucher", "sufficient only to replenish fund", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s278_200 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.definition, "motor vehicles", "includes commercial buses under ORS 801.200", [], [], "", "", "ORS 278.205 and 278.322", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s278_205 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Oregon Department of Administrative Services", "issue certificate of liability insurance and assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Oregon Department of Administrative Services", "include uninsured motorist coverage", [], [], "", "", "vehicles owned by local public bodies", [], ""⟩,
        ⟨.permission, "Oregon Department of Administrative Services", "include personal injury protection benefits", [], [], "", "", "vehicles owned by local public bodies", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "provide minimum coverages under ORS 742.500-742.542", [], [], "", "", "vehicles owned by local public bodies", [], ""⟩,
        ⟨.power, "Oregon Department of Administrative Services", "provide greater UM or PIP coverage", ["requested by local public body", "s:vehicles owned by local public bodies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "Oregon Department of Administrative Services", "include UM and PIP coverage", [], [], "", "", "state-owned vehicles for public use", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "provide minimum coverages under ORS 742.500-742.542", [], [], "", "", "state-owned vehicles for public use", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.power, "Oregon Department of Administrative Services", "provide PIP benefits exceeding section by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s278_210 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "State of Oregon", "has rights and obligations of insurer", [], [], "", "", "certificate issued under ORS 278.205", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s278_215 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Insurance Fund insurance or self-insurance", "provide uninsured motorist coverage under ORS 742.500-742.504", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Insurance Fund insurance or self-insurance", "provide PIP benefits under ORS 742.518-742.542", [], ["except as specified in ORS 278.205"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "local public body self-insurance program", "provide uninsured motorist coverage under ORS 742.500-742.504", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "local public body self-insurance program", "provide PIP benefits under ORS 742.518-742.542", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "uninsured motorist coverage under section", "excess over other collateral benefits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s278_315 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "provide tort liability coverage through DAS", [], [], "", "", "contracted county or private community care", [], ""⟩,
        ⟨.effect, "provider officers and employees", "covered for torts from contract services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tort liability coverage under section", "be in writing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "coverage under section", "state self-insurance to ORS 30.260-30.300 limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "contracted providers, officers and employees", "not agents of authority under ORS 30.260-30.300", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s278_320 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.exemption, "claims against private community care providers", "ORS 30.260 to 30.300 do not apply", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "private community care providers", "liable for damages exceeding ORS 278.315 coverage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s278_322 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.permission, "qualifying child-caring agency", "obtain insurance as local public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x16, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x16, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x16, "1/b", some 5⟩, [⟨.permission, "child care facility under ORS 329A.250", "obtain insurance as local public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 6⟩, [⟨.prohibition, "insurance obtained under subsection (1)", "cover vehicle theft, injury or damage by child", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s278_405 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "Oregon Department of Administrative Services", "manage state risk management and insurance programs", [], ["employee benefit programs in ORS chapter 243"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "Oregon Department of Administrative Services", "provide required, requisitioned, or necessary insurance coverages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Oregon Department of Administrative Services", "purchase policies or administer self-insurance programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "Oregon Department of Administrative Services", "consolidate and combine state insurance coverages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.power, "Oregon Department of Administrative Services", "purchase professional risk management and actuarial services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.power, "Oregon Department of Administrative Services", "provide technical risk and insurance services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 5⟩, [⟨.power, "Oregon Department of Administrative Services", "adopt rules and policies governing insurance administration", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Department of Administrative Services", "determine Insurance Fund contribution to defense and settlements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Department of Administrative Services", "condition loss payment on compliance with rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s278_415 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "state agency", "purchase insurance unauthorized by department", [], ["SAIF Corporation workers' compensation and reinsurance"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.exemption, "professional liability insurance under ORS 9.080(2)", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.exemption, "insurance for employee benefits", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 4⟩, [⟨.exemption, "DVA loan cancellation life insurance", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s278_425 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.establishment, "Insurance Fund", "separate fund in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "invest Insurance Fund moneys under ORS 293.701-293.857", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Insurance Fund", "interest earned credited to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "Oregon Department of Administrative Services", "administratively separate Insurance Fund programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "State Treasurer", "credit designated moneys to Insurance Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Insurance Fund moneys", "continuously appropriated to department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s278_435 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "Insurance Fund operate on actuarially sound basis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "Oregon Department of Administrative Services", "apportion and collect contributions for insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "Oregon Department of Administrative Services", "base apportionment on relative risk and loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.power, "Oregon Department of Administrative Services", "assess state entity cost of specific services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.permission, "State Treasury", "advance funds to Insurance Fund", ["fund insufficient", "approval obtained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 5⟩, [⟨.duty, "Insurance Fund", "repay advances in annual installments with interest", [], [], "not more than 10 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 6⟩, [⟨.power, "Oregon Department of Administrative Services", "assess agencies or local bodies to repay advances", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s278_440 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Oregon Department of Administrative Services", "deliver biennial Insurance Fund report to legislature", [], [], "by January 31 of even-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.procedure, "Oregon Department of Administrative Services", "examine purpose, uses and structure of fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.procedure, "Oregon Department of Administrative Services", "report unencumbered fund balance as of December 31", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.procedure, "Oregon Department of Administrative Services", "list closed claims exceeding $1 million", [], [], "", "over $1 million; 2 years", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.procedure, "Oregon Department of Administrative Services", "list assessments and two-year trend line", [], [], "previous two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 5⟩, [⟨.procedure, "Oregon Department of Administrative Services", "report date and results of last audit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/f", some 6⟩, [⟨.procedure, "Oregon Department of Administrative Services", "provide accounting of State Treasury fund advances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g", some 7⟩, [⟨.procedure, "Oregon Department of Administrative Services", "evaluate actuarial soundness of Insurance Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 8⟩, [⟨.duty, "Oregon Department of Administrative Services", "recommend strategies for solvency and actuarial soundness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 9⟩, [⟨.power, "Oregon Department of Administrative Services", "contract with outside entity to prepare report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 10⟩, [⟨.duty, "all state agencies and participants", "cooperate with and assist department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s278_005, c_s278_011, c_s278_022, c_s278_050, c_s278_052, c_s278_075, c_s278_120, c_s278_125, c_s278_130, c_s278_150, c_s278_200, c_s278_205, c_s278_210, c_s278_215, c_s278_315, c_s278_320, c_s278_322, c_s278_405, c_s278_415, c_s278_425, c_s278_435, c_s278_440]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s278_005, c_s278_011, c_s278_022, c_s278_050, c_s278_052, c_s278_075, c_s278_120, c_s278_125, c_s278_130, c_s278_150, c_s278_200, c_s278_205, c_s278_210, c_s278_215, c_s278_315, c_s278_320, c_s278_322, c_s278_405, c_s278_415, c_s278_425, c_s278_435, c_s278_440].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T278.N0
