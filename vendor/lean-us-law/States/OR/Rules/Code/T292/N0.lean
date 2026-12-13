import UsLaw.Kernel.Norm
import States.OR.Code.T292.S0

namespace States.OR.Rules.Code.T292.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T292.«s292.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T292.«s292.014»
noncomputable abbrev x2 : Sec := States.OR.Code.T292.«s292.016»
noncomputable abbrev x3 : Sec := States.OR.Code.T292.«s292.018»
noncomputable abbrev x4 : Sec := States.OR.Code.T292.«s292.022»
noncomputable abbrev x5 : Sec := States.OR.Code.T292.«s292.024»
noncomputable abbrev x6 : Sec := States.OR.Code.T292.«s292.026»
noncomputable abbrev x7 : Sec := States.OR.Code.T292.«s292.032»
noncomputable abbrev x8 : Sec := States.OR.Code.T292.«s292.033»
noncomputable abbrev x9 : Sec := States.OR.Code.T292.«s292.034»
noncomputable abbrev x10 : Sec := States.OR.Code.T292.«s292.036»
noncomputable abbrev x11 : Sec := States.OR.Code.T292.«s292.039»
noncomputable abbrev x12 : Sec := States.OR.Code.T292.«s292.040»
noncomputable abbrev x13 : Sec := States.OR.Code.T292.«s292.042»
noncomputable abbrev x14 : Sec := States.OR.Code.T292.«s292.043»
noncomputable abbrev x15 : Sec := States.OR.Code.T292.«s292.044»
noncomputable abbrev x16 : Sec := States.OR.Code.T292.«s292.045»
noncomputable abbrev x17 : Sec := States.OR.Code.T292.«s292.047»
noncomputable abbrev x18 : Sec := States.OR.Code.T292.«s292.051»
noncomputable abbrev x19 : Sec := States.OR.Code.T292.«s292.057»
noncomputable abbrev x20 : Sec := States.OR.Code.T292.«s292.061»
noncomputable abbrev x21 : Sec := States.OR.Code.T292.«s292.065»
noncomputable abbrev x22 : Sec := States.OR.Code.T292.«s292.067»
noncomputable abbrev x23 : Sec := States.OR.Code.T292.«s292.070»
noncomputable abbrev x24 : Sec := States.OR.Code.T292.«s292.080»
noncomputable abbrev x25 : Sec := States.OR.Code.T292.«s292.090»
noncomputable abbrev x26 : Sec := States.OR.Code.T292.«s292.100»
noncomputable abbrev x27 : Sec := States.OR.Code.T292.«s292.110»
noncomputable abbrev x28 : Sec := States.OR.Code.T292.«s292.150»
noncomputable abbrev x29 : Sec := States.OR.Code.T292.«s292.160»
noncomputable abbrev x30 : Sec := States.OR.Code.T292.«s292.170»
noncomputable abbrev x31 : Sec := States.OR.Code.T292.«s292.180»
noncomputable abbrev x32 : Sec := States.OR.Code.T292.«s292.210»
noncomputable abbrev x33 : Sec := States.OR.Code.T292.«s292.220»
noncomputable abbrev x34 : Sec := States.OR.Code.T292.«s292.230»
noncomputable abbrev x35 : Sec := States.OR.Code.T292.«s292.250»
noncomputable abbrev x36 : Sec := States.OR.Code.T292.«s292.280»
noncomputable abbrev x37 : Sec := States.OR.Code.T292.«s292.286»
noncomputable abbrev x38 : Sec := States.OR.Code.T292.«s292.288»
noncomputable abbrev x39 : Sec := States.OR.Code.T292.«s292.311»
noncomputable abbrev x40 : Sec := States.OR.Code.T292.«s292.316»
noncomputable abbrev x41 : Sec := States.OR.Code.T292.«s292.406»
noncomputable abbrev x42 : Sec := States.OR.Code.T292.«s292.411»
noncomputable abbrev x43 : Sec := States.OR.Code.T292.«s292.416»
noncomputable abbrev x44 : Sec := States.OR.Code.T292.«s292.426»
noncomputable abbrev x45 : Sec := States.OR.Code.T292.«s292.428»
noncomputable abbrev x46 : Sec := States.OR.Code.T292.«s292.430»
noncomputable abbrev x47 : Sec := States.OR.Code.T292.«s292.495»
noncomputable abbrev x48 : Sec := States.OR.Code.T292.«s292.500»
noncomputable abbrev x49 : Sec := States.OR.Code.T292.«s292.930»
noncomputable abbrev x50 : Sec := States.OR.Code.T292.«s292.951»
noncomputable abbrev x51 : Sec := States.OR.Code.T292.«s292.956»
noncomputable abbrev x52 : Sec := States.OR.Code.T292.«s292.961»
noncomputable abbrev x53 : Sec := States.OR.Code.T292.«s292.971»
noncomputable abbrev x54 : Sec := States.OR.Code.T292.«s292.990»

noncomputable def c_s292_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.procedure, "State of Oregon", "pay salaries monthly or biweekly", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_014 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Authorized employee deductions", "all authorized deductions from salary and wages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Salaries and wages", "payments for services other than fee basis", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s292_016 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "state agency", "pay salaries and wages through payrolls", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_018 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "chief administrative officer of agency", "designate DAS as agent in writing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "designation of agent", "remains in effect until revoked in writing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_022 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "chief administrative officer of agency", "cause payrolls to be prepared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "chief administrative officer or designee", "certify payroll as correct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "state agency", "transmit payroll to DAS", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s292_024 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "DAS", "draw warrant or transfer aggregate amount", [], [], "", "", "Joint Payroll Account", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "DAS", "assess fee equal to STIP interest rate", ["transmitted 45 or more days late"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "DAS", "deposit fee moneys into General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s292_026 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.procedure, "DAS", "deposit aggregate payroll amount into Joint Payroll Account", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "DAS", "issue payment if reimbursement funds unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.procedure, "DAS", "issue payments to entitled officers and employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.procedure, "DAS", "issue payments to entitled deduction recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.procedure, "DAS", "issue preauthorized direct deposits to financial institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 5⟩, [⟨.right, "officer or employee", "receive net pay through direct deposit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 6⟩, [⟨.duty, "DAS", "electronically provide itemized statements of deductions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 7⟩, [], true⟩,
    ⟨⟨x6, "2/c/A", some 8⟩, [⟨.permission, "DAS", "pay net salary by paper check", ["electronic payment not practicable or efficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c/B", some 9⟩, [⟨.permission, "DAS", "credit bank-issued payroll card", ["electronic payment impracticable", "employee consents"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 10⟩, [⟨.duty, "officer or employee", "request paper statements or check under rules", ["desires check or paper statement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 11⟩, [⟨.permission, "DAS", "issue aggregated payments to deduction recipients", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "DAS", "issue deduction payments less frequently than monthly", [], ["monthly payments required"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s292_032 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.procedure, "DAS", "file records of payments with administrative officer", [], [], "after payments have been paid", "", "", [], ""⟩,
        ⟨.effect, "untransferred payments", "treated as unpresented checks under ORS 293.450", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_033 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.definition, "Regular salary advance", "accrued pay payable upon written request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.definition, "State agency", "state agency using ORS 292.010 to 292.036", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.definition, "Terminal salary or wages", "pay payable upon terminating state employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.power, "DAS", "make regular or terminal salary advances", ["agency lacks alternative advance procedure"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 292.032", "applies to salary advance payments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "require officer or employee execute wage assignment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "wage assignment", "has priority over other wage claims", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "withhold assignment amount from next pay", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s292_034 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "state agency", "pay DAS for centralized payroll expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.appropriation, "DAS", "deposit moneys into DAS Operating Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s292_036 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "DAS", "prescribe rules for ORS 292.014 to 292.036", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_039 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.procedure, "Department of Transportation and agencies", "pay salary or compensation monthly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "institution or agency head", "certify and transmit monthly payroll to DAS", [], [], "end of each month", "", "", [], ""⟩,
        ⟨.procedure, "DAS", "draw warrant on State Treasurer for payroll", ["DAS approves payroll"], [], "", "", "", [], ""⟩,
        ⟨.duty, "institution or agency head", "immediately pay over moneys and transmit receipts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s292_040 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "officer of institution board or commission", "file surety bond with DAS", [], [], "before forwarding payroll or receiving warrant", "50% monthly payroll to $50,000", "", [], ""⟩,
        ⟨.effect, "surety bond", "conditioned on faithfully paying over moneys", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bond premium", "payable from appropriated agency funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_042 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "state disbursing official", "pay salaries to designated financial institution", ["upon written request of employee"], [], "", "", "", [], ""⟩,
        ⟨.permission, "state disbursing official", "issue single payment for total amount due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "delivery and acceptance of payment", "constitutes full acquittance for amount due", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s292_043 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x14, "1/a/A", some 2⟩, [⟨.definition, "Foundation", "tax exempt organization designated by agency rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a/B", some 3⟩, [⟨.definition, "Foundation", "tax exempt organization designated by university board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 4⟩, [⟨.definition, "Salary and wages", "meaning given in ORS 292.014", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 5⟩, [⟨.power, "state disbursing official", "deduct monthly amount for foundation", ["upon written request of individual"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 6⟩, [⟨.right, "individual", "withdraw payroll deduction authorization in writing", [], [], "at any time", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 7⟩, [⟨.duty, "state disbursing official", "pay deducted moneys promptly to foundation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state disbursing official", "prescribe procedures to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s292_044 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.definition, "Employee", "officers, faculty and employees of public university", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.definition, "Nonprofit organization", "tax exempt organization under IRC 501(c)(3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.power, "governing board of public university", "approve request for employee charitable deduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.duty, "public university disbursing official", "deduct designated amount for nonprofit organization", ["upon written approval and employee request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 5⟩, [⟨.duty, "public university disbursing official", "promptly pay deducted moneys to nonprofit organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 6⟩, [⟨.power, "governing board of public university", "prescribe procedures for qualifying nonprofit organizations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s292_045 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.definition, "annual charitable fund drive program", "single annual consolidated fund drive effort", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.duty, "Director of DAS", "appoint seven members to committee", [], [], "", "7 members; 2-year terms", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.duty, "charitable fund drive committee", "set policies and implement fund drive program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.power, "charitable fund drive committee", "contract with management organization to administer program", ["written approval of Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [⟨.power, "state disbursing official", "deduct monthly charitable amount from pay", ["upon written request of employee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 6⟩, [⟨.duty, "state disbursing official", "promptly pay deducted moneys to drive program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 7⟩, [⟨.power, "state disbursing official", "prescribe procedures to carry out section", [], ["rules adopted by DAS"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 8⟩, [⟨.duty, "DAS", "disclose maximum administrative cost rate on website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 9⟩, [], true⟩,
    ⟨⟨x16, "7/a", some 10⟩, [⟨.power, "DAS", "adopt rules setting maximum administrative cost rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b", some 11⟩, [⟨.power, "DAS", "adopt rules listing qualifying administrative costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 12⟩, [⟨.power, "DAS", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s292_047 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "state disbursing official", "deduct monthly amount for Capitol Foundation", ["upon written request of employee"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state disbursing official", "promptly pay over deducted moneys as directed", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state disbursing official", "prescribe procedures to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_051 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "state disbursing official", "deduct amount for benefit plans", ["written request of officer or employee"], ["authority vested in PEBB"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.procedure, "state disbursing official", "deduct for group life insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.procedure, "state disbursing official", "deduct for group dental and remedial care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.procedure, "state disbursing official", "deduct for group indemnity insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.procedure, "state disbursing official", "deduct for endorsed automobile casualty insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.procedure, "state disbursing official", "deduct for endorsed legal insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/f", some 6⟩, [⟨.procedure, "state disbursing official", "deduct for PEBB approved self-insurance programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 7⟩, [⟨.power, "Oregon Health Authority", "establish and collect administrative fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 8⟩, [⟨.exemption, "state disbursing official", "need not deduct for multiple same plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 9⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 10⟩, [⟨.duty, "state disbursing official", "promptly pay deducted insurance moneys to payees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 11⟩, [⟨.duty, "state disbursing official", "promptly pay self-insurance moneys under PEBB rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 12⟩, [⟨.definition, "officer or employee", "all persons receiving state-disbursed pay", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s292_057 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "disbursing state official", "deduct monthly amount for Veterans' Home Account", ["upon written request of employee"], [], "", "", "", [], ""⟩,
        ⟨.duty, "disbursing state official", "pay deducted moneys promptly to Veterans' Home Account", [], [], "", "", "", [], ""⟩,
        ⟨.power, "disbursing state official", "prescribe procedures to carry out section", [], ["subject to DAS rules"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_061 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "disbursing state official", "deduct delinquent taxes from salary each pay period", ["written request", "in accordance with agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "disbursing state official", "pay deducted amount monthly to designated agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "disbursing state official", "cease making deductions and payments", ["upon written request of employee"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s292_065 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "Department", "Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.definition, "State agency", "any elected or appointed officer, board, commission, department, institution, branch or other agency of state government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.definition, "State officer or employee", "every person receiving salary disbursed by state official", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.definition, "Payroll officer", "any person authorized to disburse state salaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 5⟩, [⟨.duty, "payroll officer", "deduct parking fees monthly pursuant to agreement", ["upon written authorization"], [], "promptly, not to exceed 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 6⟩, [⟨.duty, "payroll officer", "cease making deductions", ["upon written notice to cancel"], [], "promptly, not to exceed 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 7⟩, [⟨.duty, "state officer or employee", "submit authorization and cancellation in prescribed form", [], [], "", "", "under DAS rules", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 8⟩, [⟨.power, "state agency or municipal government", "enter into agreement with employee for parking", [], [], "", "", "under DAS rules", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 9⟩, [⟨.duty, "payroll officer", "deduct parking fees monthly pursuant to agreement", ["upon written authorization under subsection (5)"], [], "promptly, not to exceed 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 10⟩, [⟨.duty, "payroll officer", "cease making deductions", ["upon written notice to cancel"], [], "promptly, not to exceed 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 11⟩, [⟨.duty, "state officer or employee", "submit authorization and cancellation in prescribed form", [], [], "", "", "under DAS rules", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s292_067 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "disbursing state officer", "deduct monthly indicated amount for financial institution", ["upon written request of employee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "disbursing state officer", "pay deducted amount monthly to designated central depository", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "disbursing state officer", "cease making deductions and payments", ["upon written request of employee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.definition, "financial institution", "financial institution under ORS 706.008 or IRC 408 entity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s292_070 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "Compensation", "salaries and wages", [], [], "", "", "ORS 292.070 to 292.110", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.definition, "State employees", "state officers and employees, including minors", [], [], "", "", "ORS 292.070 to 292.110", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.power, "Oregon Department of Administrative Services", "withhold sums to purchase federal bonds", ["with approval of state employees", "under DAS rules"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "deposit withheld sums into Employes' Bond Savings Account", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Employes' Bond Savings Account", "withdrawable upon check or order of department", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Employes' Bond Savings Account", "exempt from garnishment, attachment or execution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s292_080 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "Oregon Department of Administrative Services", "maintain record of compensation deductions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "issue or procure bond or obligation", ["sufficient funds accumulated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.duty, "Oregon Department of Administrative Services", "forward federal bonds to employee by mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.duty, "Oregon Department of Administrative Services", "deliver federal bonds to employing agency for redelivery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s292_090 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.permission, "Oregon Department of Administrative Services", "use account balances to purchase bonds in advance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_100 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Oregon Department of Administrative Services", "make refunds from account of uninvested deductions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_110 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Oregon Department of Administrative Services", "pay account moneys to co-owner or beneficiary", ["employee dies with account credit"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "pay account moneys to surviving spouse or kin", ["no beneficiary designated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.permission, "parties named in subsection (1)", "be paid uncashed refund checks upon indorsement", ["issued before employee death"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s292_150 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "State Treasurer", "make cash advances on legislative mileage and salaries", ["pursuant to executed assignments", "under treasurer rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.effect, "salary advances for legislative personnel", "allowed only pursuant to certified statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "salary advances for state employees", "allowed only if payable from legislative appropriations; upon approved vouchers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s292_160 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "Oregon Department of Administrative Services", "repay advanced amounts to treasurer through warrants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.power, "State Treasurer", "verify vouchers as assignee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.power, "State Treasurer", "indorse warrants as assignee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.power, "State Treasurer", "reimburse advance funds from warrant proceeds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s292_170 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "overpayment to departing employee", "considered delinquent account subject to Department of Revenue collection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_180 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "Oregon Department of Administrative Services", "invoice state agencies for demonstrated workday tax savings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.purpose, "Oregon Department of Administrative Services", "use savings to pay implementation costs of specified statutes", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Department of Administrative Services", "continuously appropriated workday tax savings moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.duty, "Oregon Department of Administrative Services", "return excess moneys pro rata to agencies", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Department of Administrative Services", "transfer excess under $10,000 to General Fund", [], [], "", "less than $10,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s292_210 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], true⟩,
    ⟨⟨x32, "1", some 0⟩, [⟨.definition, "State agency", "same meaning as ORS 291.002", [], [], "", "", "ORS 292.210 to 292.230", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.definition, "State officer", "any elected or appointed state officer, including board members", [], [], "", "", "ORS 292.210 to 292.230", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s292_220 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "Oregon Department of Administrative Services", "adopt and regulate subsistence and mileage allowances", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Department of Administrative Services", "prescribe rules for private automobile travel allowances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_230 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "state agency", "allow out-of-state travel only when essential", [], ["complying with rules under subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.duty, "state agency", "conduct out-of-state travel only for state business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.duty, "state agency", "relate out-of-state travel to agency responsibilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/c", some 3⟩, [⟨.duty, "state agency", "determine necessity, justification and method of travel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/d", some 4⟩, [⟨.duty, "state agency", "minimize employee time spent on out-of-state travel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 5⟩, [⟨.power, "Oregon Department of Administrative Services", "adopt rules regulating out-of-state travel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a", some 6⟩, [⟨.power, "Oregon Department of Administrative Services", "limit officers and employees attending same meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 7⟩, [⟨.power, "Oregon Department of Administrative Services", "require travel practices consistent with agency resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 8⟩, [⟨.power, "Oregon Department of Administrative Services", "require interagency information sharing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/d", some 9⟩, [⟨.power, "Oregon Department of Administrative Services", "develop telecommunication resources in lieu of travel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/e", some 10⟩, [⟨.power, "Oregon Department of Administrative Services", "require written approval from agency administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 11⟩, [], true⟩,
    ⟨⟨x34, "3/a", some 12⟩, [⟨.definition, "Official state business", "activity authorized by agency supporting approved programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 13⟩, [⟨.definition, "Out-of-state travel", "travel from Oregon to another state and return", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s292_250 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "state agency", "reimburse privately owned vehicle above DAS rates", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agency", "reimburse only for actual distances and trips", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "Oregon Department of Administrative Services", "adopt tiered mileage reimbursement rate schedule policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.duty, "Oregon Department of Administrative Services", "adopt rates equivalent to GSA rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.effect, "tiered mileage reimbursement rates", "deemed full compensation for all vehicle expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 4⟩, [⟨.effect, "pre-1951 expense laws", "cannot authorize reimbursement above rate in subsection (1)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s292_280 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.right, "state agency officer or employee", "receive advance for travel and subsistence expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_286 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "state agency officer or employee", "file written request for advance with agency head", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "state agency administrative head", "forward copy of written advance approval to disbursing official", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "disbursing official", "pay advance from available claims funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.power, "Oregon Department of Administrative Services", "make rules for request and disbursal of advances", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s292_288 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.right, "state", "prior claim and right to withhold advance amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_311 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [], true⟩,
    ⟨⟨x39, "1", some 0⟩, [⟨.effect, "Governor", "annual salary of $98,600 and monthly expense allowance", [], [], "", "$98,600/year; $1,000/month", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.effect, "Secretary of State", "annual salary of $77,000 and monthly expense allowance", [], [], "", "$77,000/year; $250/month", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.effect, "State Treasurer", "annual salary of $77,000 and monthly expense allowance", [], [], "", "$77,000/year; $250/month", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.effect, "Attorney General", "annual salary of $82,200 and monthly expense allowance", [], [], "", "$82,200/year; $250/month", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5", some 4⟩, [⟨.effect, "Commissioner of BOLI", "annual salary of $77,000 and monthly expense allowance", [], [], "", "$77,000/year; $250/month", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s292_316 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "Governor, Secretary of State, Treasurer, Attorney General", "pay fees and commissions into State Treasury", [], [], "by 10th day of following month", "", "", [], ""⟩,
        ⟨.duty, "Governor, Secretary of State, Treasurer, Attorney General", "include statement of fees collected in biennial report", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_406 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1/a", some 1⟩, [⟨.effect, "Chief Judge of Court of Appeals", "annual salary of $154,040", [], [], "January 1, 2019 to June 30, 2020", "$154,040", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.effect, "Chief Judge of Court of Appeals", "annual salary increased by $5,000", [], [], "on July 1, 2020", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/c", some 3⟩, [⟨.effect, "Chief Judge of Court of Appeals", "annual salary of $220,596", [], [], "on July 1, 2025", "$220,596", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/d", some 4⟩, [⟨.effect, "Chief Judge of Court of Appeals", "annual salary 110 percent of paragraph (c) salary", [], [], "on July 1, 2027", "110%", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/a", some 6⟩, [⟨.effect, "other judge of Court of Appeals", "annual salary of $150,980", [], [], "January 1, 2019 to June 30, 2020", "$150,980", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/b", some 7⟩, [⟨.effect, "other judge of Court of Appeals", "annual salary increased by $5,000", [], [], "on July 1, 2020", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/c", some 8⟩, [⟨.effect, "other judge of Court of Appeals", "annual salary of $216,336", [], [], "on July 1, 2025", "$216,336", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/d", some 9⟩, [⟨.effect, "other judge of Court of Appeals", "annual salary 110 percent of paragraph (c) salary", [], [], "on July 1, 2027", "110%", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s292_411 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1/a", some 1⟩, [⟨.effect, "Chief Justice of Supreme Court", "annual salary of $157,076", [], [], "January 1, 2019 to June 30, 2020", "$157,076", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.effect, "Chief Justice of Supreme Court", "annual salary increased by $5,000", [], [], "on July 1, 2020", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.effect, "Chief Justice of Supreme Court", "annual salary of $224,784", [], [], "on July 1, 2025", "$224,784", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/d", some 4⟩, [⟨.effect, "Chief Justice of Supreme Court", "annual salary 110 percent of paragraph (c) salary", [], [], "on July 1, 2027", "110%", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/a", some 6⟩, [⟨.effect, "other judge of Supreme Court", "annual salary of $154,040", [], [], "January 1, 2019 to June 30, 2020", "$154,040", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 7⟩, [⟨.effect, "other judge of Supreme Court", "annual salary increased by $5,000", [], [], "on July 1, 2020", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/c", some 8⟩, [⟨.effect, "other judge of Supreme Court", "annual salary of $220,596", [], [], "on July 1, 2025", "$220,596", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/d", some 9⟩, [⟨.effect, "other judge of Supreme Court", "annual salary 110 percent of paragraph (c) salary", [], [], "on July 1, 2027", "110%", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s292_416 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.effect, "judge of circuit court", "annual salary of $142,136", [], [], "January 1, 2019 to June 30, 2020", "$142,136", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.effect, "judge of circuit court", "annual salary increased by $5,000", [], [], "on July 1, 2020", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.effect, "judge of circuit court", "annual salary of $204,060", [], [], "on July 1, 2025", "$204,060", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 3⟩, [⟨.effect, "judge of circuit court", "annual salary 110 percent of subsection (3) salary", [], [], "on July 1, 2027", "110%", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s292_426 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.effect, "judge of Oregon Tax Court", "annual salary of $146,048", [], [], "January 1, 2019 to June 30, 2020", "$146,048", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.effect, "judge of Oregon Tax Court", "annual salary increased by $5,000", [], [], "on July 1, 2020", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.effect, "judge of Oregon Tax Court", "annual salary of $209,532", [], [], "on July 1, 2025", "$209,532", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4", some 3⟩, [⟨.effect, "judge of Oregon Tax Court", "annual salary 110 percent of subsection (3) salary", [], [], "on July 1, 2027", "110%", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s292_428 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "Oregon Department of Administrative Services", "adjust judicial salaries by executive management COLA percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.procedure, "Oregon Department of Administrative Services", "apply judicial salary adjustment concurrently with executive management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [], true⟩,
    ⟨⟨x45, "3/a", some 3⟩, [⟨.definition, "Executive department", "meaning given in ORS 174.112", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3/b", some 4⟩, [⟨.definition, "Management service", "management service under ORS 240.212", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s292_430 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.power, "Oregon Department of Administrative Services", "pay required retirement contributions for elected officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.power, "Oregon Department of Administrative Services", "provide insurance without cost to specified officers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s292_495 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.right, "board or commission member", "receive daily payment for performing official duties", [], ["employed in full-time public service"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.right, "all members of boards and commissions", "receive actual and necessary incurred expenses", [], [], "", "", "within limits provided by law or department", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.definition, "other expenses", "substitute expenses to perform delayed essential duties", [], [], "", "up to $25 per day", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x47, "4/a/A", some 5⟩, [⟨.definition, "qualified member", "non-full-time member with adjusted gross income under $50,000", [], [], "", "", "reported on non-joint tax return", [], ""⟩], true⟩,
    ⟨⟨x47, "4/a/B", some 6⟩, [⟨.definition, "qualified member", "non-full-time member with adjusted gross income under $100,000", [], [], "", "", "reported on joint tax return", [], ""⟩], true⟩,
    ⟨⟨x47, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x47, "4/b/A", some 8⟩, [⟨.duty, "state board or commission", "provide per diem compensation to qualified member", [], ["declined under subsection (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/b/B", some 9⟩, [⟨.duty, "state board or commission", "reimburse actual and necessary expenses to member", [], ["declined under subsection (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 10⟩, [⟨.effect, "compensation under (1) and (4)(b)(A)", "equals per diem paid under ORS 171.072", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6", some 11⟩, [⟨.right, "board or commission member", "decline compensation or expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s292_500 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.definition, "council", "Oregon Council on Developmental Disabilities under federal Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.right, "council member", "compensation as provided in ORS 292.495 (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 2⟩, [⟨.right, "council member", "receive unreimbursed actual and necessary travel expenses", [], [], "", "", "within limits provided by law or department", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 3⟩, [], true⟩,
    ⟨⟨x48, "4/a", some 4⟩, [⟨.definition, "other expenses", "substitute expenses for delayed essential duties", [], [], "", "not exceeding $25 per day", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/b", some 5⟩, [⟨.definition, "other expenses", "actual cost of necessary personal assistant services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/c", some 6⟩, [⟨.definition, "other expenses", "actual cost of dependent disability care", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s292_930 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.duty, "Legislative Assembly", "pay annual salary monthly to elective officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1", some 0⟩, [], true⟩,
    ⟨⟨x49, "2", some 1⟩, [], true⟩,
    ⟨⟨x49, "3", some 2⟩, [], true⟩,
    ⟨⟨x49, "4", some 3⟩, [], true⟩,
    ⟨⟨x49, "5", some 4⟩, [], true⟩,
    ⟨⟨x49, "6", some 5⟩, [], true⟩,
    ⟨⟨x49, "7", some 6⟩, [], true⟩,
    ⟨⟨x49, "8", some 7⟩, [], true⟩,
    ⟨⟨x49, "9", some 8⟩, [], true⟩,
    ⟨⟨x49, "10", some 9⟩, [], true⟩,
    ⟨⟨x49, "11", some 10⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s292_951 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [], true⟩,
    ⟨⟨x50, "1", some 0⟩, [⟨.definition, "comparability of the value of work", "work value measured by employer needs and requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [⟨.definition, "compensation", "wages or salary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 2⟩, [⟨.definition, "compensation plan", "approved ranges of compensation for branch classifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4", some 3⟩, [⟨.definition, "point factor job evaluation system", "method of assigning points based upon performance factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5", some 4⟩, [⟨.definition, "point value", "numerical score resulting from point factor evaluation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s292_956 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.duty, "DAS, Chief Justice, Legislative Administration Committee", "adopt objective method for work value comparability", [], [], "", "", "by rules pursuant to ORS chapter 183", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_961 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [⟨.establishment, "State of Oregon", "Pay Equity Adjustment Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "apply pay equity appropriations to lowest ranges", [], [], "", "first priority to most undervalued jobs", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 1⟩, [⟨.procedure, "Oregon Department of Administrative Services", "determine equivalent salary ranges for branches", [], [], "biennium beginning July 1, 1987", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3", some 2⟩, [⟨.procedure, "State of Oregon", "determine fund distribution by agreement or plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4", some 3⟩, [⟨.effect, "pay equity wage adjustments", "in addition to general salary adjustments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "5", some 4⟩, [⟨.prohibition, "State of Oregon", "decrease wages from implementation of section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "6", some 5⟩, [⟨.duty, "appropriate legislative body", "review fund distribution process", [], [], "prior to expenditure of appropriated funds", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s292_971 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.duty, "appropriate authority within each branch", "establish procedures for Job Evaluation Teams", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s292_990 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [⟨.penalty, "officer mentioned in ORS 292.316", "guilty of theft and punished accordingly", ["fails to pay moneys to State Treasurer"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s292_010, c_s292_014, c_s292_016, c_s292_018, c_s292_022, c_s292_024, c_s292_026, c_s292_032, c_s292_033, c_s292_034, c_s292_036, c_s292_039, c_s292_040, c_s292_042, c_s292_043, c_s292_044, c_s292_045, c_s292_047, c_s292_051, c_s292_057, c_s292_061, c_s292_065, c_s292_067, c_s292_070, c_s292_080, c_s292_090, c_s292_100, c_s292_110, c_s292_150, c_s292_160, c_s292_170, c_s292_180, c_s292_210, c_s292_220, c_s292_230, c_s292_250, c_s292_280, c_s292_286, c_s292_288, c_s292_311, c_s292_316, c_s292_406, c_s292_411, c_s292_416, c_s292_426, c_s292_428, c_s292_430, c_s292_495, c_s292_500, c_s292_930, c_s292_951, c_s292_956, c_s292_961, c_s292_971, c_s292_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s292_010, c_s292_014, c_s292_016, c_s292_018, c_s292_022, c_s292_024, c_s292_026, c_s292_032, c_s292_033, c_s292_034, c_s292_036, c_s292_039, c_s292_040, c_s292_042, c_s292_043, c_s292_044, c_s292_045, c_s292_047, c_s292_051, c_s292_057, c_s292_061, c_s292_065, c_s292_067, c_s292_070, c_s292_080, c_s292_090, c_s292_100, c_s292_110, c_s292_150, c_s292_160, c_s292_170, c_s292_180, c_s292_210, c_s292_220, c_s292_230, c_s292_250, c_s292_280, c_s292_286, c_s292_288, c_s292_311, c_s292_316, c_s292_406, c_s292_411, c_s292_416, c_s292_426, c_s292_428, c_s292_430, c_s292_495, c_s292_500, c_s292_930, c_s292_951, c_s292_956, c_s292_961, c_s292_971, c_s292_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T292.N0
