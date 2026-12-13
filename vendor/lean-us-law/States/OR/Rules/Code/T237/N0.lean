import UsLaw.Kernel.Norm
import States.OR.Code.T237.S0

namespace States.OR.Rules.Code.T237.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T237.«s237.350»
noncomputable abbrev x1 : Sec := States.OR.Code.T237.«s237.355»
noncomputable abbrev x2 : Sec := States.OR.Code.T237.«s237.360»
noncomputable abbrev x3 : Sec := States.OR.Code.T237.«s237.365»
noncomputable abbrev x4 : Sec := States.OR.Code.T237.«s237.370»
noncomputable abbrev x5 : Sec := States.OR.Code.T237.«s237.375»
noncomputable abbrev x6 : Sec := States.OR.Code.T237.«s237.380»
noncomputable abbrev x7 : Sec := States.OR.Code.T237.«s237.410»
noncomputable abbrev x8 : Sec := States.OR.Code.T237.«s237.411»
noncomputable abbrev x9 : Sec := States.OR.Code.T237.«s237.412»
noncomputable abbrev x10 : Sec := States.OR.Code.T237.«s237.414»
noncomputable abbrev x11 : Sec := States.OR.Code.T237.«s237.418»
noncomputable abbrev x12 : Sec := States.OR.Code.T237.«s237.420»
noncomputable abbrev x13 : Sec := States.OR.Code.T237.«s237.430»
noncomputable abbrev x14 : Sec := States.OR.Code.T237.«s237.440»
noncomputable abbrev x15 : Sec := States.OR.Code.T237.«s237.450»
noncomputable abbrev x16 : Sec := States.OR.Code.T237.«s237.460»
noncomputable abbrev x17 : Sec := States.OR.Code.T237.«s237.465»
noncomputable abbrev x18 : Sec := States.OR.Code.T237.«s237.470»
noncomputable abbrev x19 : Sec := States.OR.Code.T237.«s237.480»
noncomputable abbrev x20 : Sec := States.OR.Code.T237.«s237.490»
noncomputable abbrev x21 : Sec := States.OR.Code.T237.«s237.500»
noncomputable abbrev x22 : Sec := States.OR.Code.T237.«s237.510»
noncomputable abbrev x23 : Sec := States.OR.Code.T237.«s237.600»
noncomputable abbrev x24 : Sec := States.OR.Code.T237.«s237.610»
noncomputable abbrev x25 : Sec := States.OR.Code.T237.«s237.620»
noncomputable abbrev x26 : Sec := States.OR.Code.T237.«s237.635»
noncomputable abbrev x27 : Sec := States.OR.Code.T237.«s237.637»
noncomputable abbrev x28 : Sec := States.OR.Code.T237.«s237.645»
noncomputable abbrev x29 : Sec := States.OR.Code.T237.«s237.650»
noncomputable abbrev x30 : Sec := States.OR.Code.T237.«s237.655»
noncomputable abbrev x31 : Sec := States.OR.Code.T237.«s237.750»
noncomputable abbrev x32 : Sec := States.OR.Code.T237.«s237.950»
noncomputable abbrev x33 : Sec := States.OR.Code.T237.«s237.952»
noncomputable abbrev x34 : Sec := States.OR.Code.T237.«s237.956»
noncomputable abbrev x35 : Sec := States.OR.Code.T237.«s237.960»
noncomputable abbrev x36 : Sec := States.OR.Code.T237.«s237.964»
noncomputable abbrev x37 : Sec := States.OR.Code.T237.«s237.968»
noncomputable abbrev x38 : Sec := States.OR.Code.T237.«s237.972»
noncomputable abbrev x39 : Sec := States.OR.Code.T237.«s237.976»
noncomputable abbrev x40 : Sec := States.OR.Code.T237.«s237.980»

noncomputable def c_s237_350 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "city", "city of 100,000+ where charter permits retirement", [], [], "", "pop. 100,000 or more", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "actuarial reserve basis", "accumulation of reserve in equal annual installments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "retirement plan", "plan or system created under cited statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s237_355 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "city", "establish retirement system pursuant to statutes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city council", "enact, supplement or change implementing ordinances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_360 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "retirement plan", "measure benefits based on prior or future services", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "retirement plan", "provide minimum service years and retirement ages", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_365 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "city", "budget and pay funds into retirement system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.procedure, "city", "provide level premium cost of benefits", [], [], "", "", "on actuarial reserve basis", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "city", "meet actuarially computed costs of benefits", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s237_370 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "city", "collect contribution percentage from employee's salary", [], [], "", "", "funding retirement benefits", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_375 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "city", "budget, pay or collect for nonemployee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_380 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.permission, "city", "make ORS 237.365 payments from revenues", [], [], "", "", "any lawful revenue", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_410 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "Public agency or political subdivision", "Oregon, political subdivision, school district, created agency", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "agency created by political subdivisions", "is legal entity with contracting powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.definition, "Coverage group", "meaning under Social Security Act section 218", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s237_411 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "ORS 237.412 to 237.418", "supplemental to ORS 237.420 to 237.510", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_412 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.purpose, "state", "extend Social Security protection to public employees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_414 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Public Employees Retirement Board", "enter agreement with Federal Security Administrator", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Public Employees Retirement Board", "authorize director to sign agreement modifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "Public Employees Retirement Board", "provide benefits on Social Security Act basis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "duties of state and political subdivisions", "governed by ORS 237.420 to 237.510", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.effect, "agreement or modification", "effective after specified date", [], ["prior to January 1, 1951"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [], true⟩,
    ⟨⟨x10, "5/a", some 5⟩, [], true⟩,
    ⟨⟨x10, "5/b", some 6⟩, [], true⟩,
    ⟨⟨x10, "5/c", some 7⟩, [⟨.effect, "qualifying services", "covered by the agreement", ["services meet paragraphs a, b, c"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 8⟩, [⟨.duty, "Public Employees Retirement Board", "include elective officers in coverage agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s237_418 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.power, "interstate instrumentality", "enter agreement with Federal Security Administrator", ["like authority granted by other states"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.power, "interstate instrumentality", "require employees to pay contributions", ["like authority granted by other states"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.power, "interstate instrumentality", "make payments to Secretary of the Treasury", ["like authority granted by other states"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.duty, "interstate instrumentality", "keep agreement consistent with statutory provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s237_420 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "Public Employees Retirement Board", "succeed to powers; execute coverage agreement", [], [], "after March 27, 1953", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_430 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "Public Employees Retirement Board", "include requesting coverage group in agreement", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Public Employees Retirement Board", "need not include insolvent or defaulting agency", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_440 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.permission, "political subdivision governing body", "apply to board for employee inclusion", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_450 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "included public agency", "pay employer contributions under IRC", [], ["withholding before July 1, 1951"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_460 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "included public agency", "withhold and remit employee contributions to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "remission to retirement board requirement", "applies to wages paid through 1986", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "included public agency", "remit withheld amounts to IRS", ["wages paid after December 31, 1986"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s237_465 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "subject public employees", "make contributions required by ORS 237.460", [], ["employees specifically excluded by agreement"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_470 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Public Employees Retirement Board", "promulgate regulations for application and reporting", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_480 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "retirement board", "send auditor to examine delinquent employer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "delinquent employer", "pay entire cost of audit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_490 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.procedure, "Public Employees Retirement Board", "deposit contributions into Social Security Revolving Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Social Security Revolving Account", "continuously appropriated for ORS 237.410 to 237.510", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.procedure, "State Treasurer", "hold and invest account moneys in trust", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Public Employees Retirement Board", "use investment interest for administrative expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s237_500 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "Public Employees Retirement Board", "pay administrative expenses from Revolving Account", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Public Employees Retirement Board", "withdraw lump sums monthly from Revolving Account", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Public Employees Retirement Board", "collect pro rata share from agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "included public agency", "pay pro rata share of expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Public Employees Retirement Board", "designate fiscal periods and apportion expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_510 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Public Employees Retirement Board", "recover unpaid contributions by court action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.penalty, "delinquent public agency", "interest of one percent per month", [], [], "", "1 percent per month", "", [], ""⟩,
        ⟨.procedure, "board", "deposit interest into Social Security Revolving Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "board", "certify delinquency to Department of Administrative Services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "pay certified claim from apportioned funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.power, "board", "petition circuit court for mandamus", [], [], "", "", "", [], ""⟩,
        ⟨.right, "aggrieved party", "appeal mandamus judgment to Court of Appeals", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "award reasonable attorney fees to board", ["peremptory writ issued"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s237_600 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "public employer retirement plan", "pay benefits to alternate payee under judgment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "benefits payable", "cannot exceed member's actuarial value", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "payment to alternate payee", "bars recovery by any other person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.effect, "judgment, order or settlement", "may allow alternate payee payment commencement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x23, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x23, "2/b", some 5⟩, [⟨.effect, "judgment, order or settlement", "may allow alternate payee benefit election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 6⟩, [⟨.effect, "judgment, order or settlement", "may specify alternate payee's measuring life", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/d", some 7⟩, [⟨.effect, "judgment, order or settlement", "may provide death benefits to alternate payee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 8⟩, [⟨.effect, "subsection (1)", "applies only after administrator receives written notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/a", some 10⟩, [], true⟩,
    ⟨⟨x23, "4/a/A", some 11⟩, [⟨.prohibition, "judgment, order or settlement", "provide disability payments before age 55", [], [], "", "under 55 years of age", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/a/B", some 12⟩, [⟨.prohibition, "judgment, order or settlement", "provide medical or hospital disability benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 13⟩, [⟨.effect, "court", "may consider disability payments in property division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 14⟩, [⟨.duty, "public employer or retirement plan", "charge and collect actual administrative expenses", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public employer or retirement plan", "charge more than $300 administrative expenses", [], [], "", "$300 maximum", "", [], ""⟩,
        ⟨.duty, "public employer or retirement plan", "allocate expenses between member and payee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 15⟩, [], true⟩,
    ⟨⟨x23, "6/a", some 16⟩, [⟨.definition, "Court", "any court of appropriate jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/b", some 17⟩, [⟨.definition, "Member", "person entitled to retirement plan benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/c", some 18⟩, [⟨.definition, "Public employer", "state, political subdivision, or created agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/d", some 19⟩, [⟨.definition, "Public employer retirement plan", "system established by employer providing retirement benefits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s237_610 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.definition, "Firefighter", "employed firefighting personnel excluding volunteers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.definition, "Firefighter", "State Fire Marshal and deputy fire marshals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x24, "2/a/A", some 5⟩, [⟨.definition, "Police officer", "classified city police chiefs and officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/B", some 6⟩, [⟨.definition, "Police officer", "county sheriffs and designated deputy sheriffs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/C", some 7⟩, [⟨.definition, "Police officer", "classified county adult parole and probation officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/D", some 8⟩, [⟨.definition, "Police officer", "corrections officers under ORS 181A.355", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/E", some 9⟩, [⟨.definition, "Police officer", "district employees performing regular police duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/F", some 10⟩, [⟨.definition, "Police officer", "Criminal Justice Division investigators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 11⟩, [⟨.definition, "Police officer", "excludes volunteer, reserve, civil, or clerical personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 12⟩, [⟨.definition, "Public employer", "city, county or district employing police/firefighters", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s237_620 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "public employer of police/firefighters", "provide retirement benefits under PERS", [], ["as provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.exemption, "public employer of police/firefighters", "provide retirement benefits under PERS", ["PERB determines employer benefits equal/better"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x25, "3", some 5⟩, [], true⟩,
    ⟨⟨x25, "3/a", some 6⟩, [⟨.duty, "qualifying public employer", "provide death benefit to former spouse", [], [], "", "", "employee dies before retirement", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 7⟩, [⟨.duty, "qualifying public employer", "provide death benefit to dependent child", ["employee dies before retirement", "child unsupported"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 8⟩, [⟨.exemption, "former spouse or child", "not entitled to death benefit", ["commenced receiving benefit before employee death"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 9⟩, [⟨.duty, "PERB", "review retirement benefits of employer", [], [], "", "", "at employer expense; by board rule", [], ""⟩,
        ⟨.duty, "PERB", "determine compliance with subsection (2)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public employer", "provide adequate benefits to employee class", ["board determines employer noncompliant"], [], "", "", "", [], ""⟩,
        ⟨.right, "employee in class", "bring circuit court action for compliance", ["employer fails to provide benefits"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s237_635 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "qualifying public employer", "provide retirement benefit increases or actuarial equivalent", [], [], "", "equal to 1991 c.796", "", [], ""⟩,
        ⟨.prohibition, "qualifying public employer", "decrease any other benefit due to increases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "increased benefits", "apply only to members before 1995-07-14", [], [], "before July 14, 1995", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "qualifying public employer", "cease paying increases", ["payments not subject to OR income tax"], [], "", "", "", [], ""⟩,
        ⟨.duty, "qualifying public employer", "adopt procedures similar to ORS 238.372-238.384", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "provide tax return info to employer", ["employer deems necessary"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s237_637 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "qualifying public employer", "provide retirement benefit increases or actuarial equivalent", [], [], "", "equal to 1995 c.569", "", [], ""⟩,
        ⟨.effect, "benefit increases", "reduced by ORS 237.635 increases", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "qualifying public employer", "decrease any other benefit due to increases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "qualifying public employer", "cease paying increased retirement benefits", ["payments not subject to OR income tax"], [], "", "", "", [], ""⟩,
        ⟨.duty, "qualifying public employer", "adopt procedures similar to ORS 238.372-238.384", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "provide tax return info to employer", ["employer deems necessary"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s237_645 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.prohibition, "nonmember legislator", "become PERS member for legislative service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.permission, "nonmember legislator", "elect legislator deferred compensation membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [⟨.effect, "election under section", "does not affect standard plan participation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s237_650 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.permission, "PERS member legislator", "make retirement plan election", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "PERS member legislator", "deemed elected under subsection (6)", ["no election under subsections (2)-(5)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.permission, "pre-2003 active/inactive member legislator", "remain PERS member under chapter 238", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.permission, "pre-2003 active/inactive member legislator", "elect legislator deferred compensation membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.permission, "pre-2003 active/inactive member legislator", "decline PERS membership and deferred compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 5⟩, [], true⟩,
    ⟨⟨x29, "3/a", some 6⟩, [⟨.permission, "pre-2003 retired member legislator", "elect active membership under chapter 238", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b", some 7⟩, [⟨.permission, "pre-2003 retired member legislator", "elect legislator deferred compensation membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/c", some 8⟩, [⟨.permission, "pre-2003 retired member legislator", "decline active PERS and deferred compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 9⟩, [], true⟩,
    ⟨⟨x29, "4/a", some 10⟩, [⟨.permission, "post-2003 active/inactive member legislator", "remain PERS member under chapter 238A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 11⟩, [⟨.permission, "post-2003 active/inactive member legislator", "elect legislator deferred compensation membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/c", some 12⟩, [⟨.permission, "post-2003 active/inactive member legislator", "decline PERS membership and deferred compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 13⟩, [], true⟩,
    ⟨⟨x29, "5/a", some 14⟩, [⟨.permission, "post-2003 retired member legislator", "elect active membership under chapter 238A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/b", some 15⟩, [⟨.permission, "post-2003 retired member legislator", "elect legislator deferred compensation membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/c", some 16⟩, [⟨.permission, "post-2003 retired member legislator", "decline active PERS and deferred compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 17⟩, [⟨.procedure, "legislator", "give written notice to PERB", [], [], "within 30 days taking office", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/a", some 18⟩, [⟨.effect, "pre-2003 active/inactive member", "deemed elected chapter 238 membership", ["no timely notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/b", some 19⟩, [⟨.effect, "pre-2003 retired member", "deemed declined active/deferred; remains retired", ["no timely notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/c", some 20⟩, [⟨.effect, "post-2003 active/inactive member", "deemed elected chapter 238A membership", ["no timely notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/d", some 21⟩, [⟨.effect, "post-2003 retired member", "deemed declined active/deferred; remains retired", ["no timely notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 22⟩, [⟨.effect, "election under (3)(b)/(c) or (5)(b)/(c)", "does not affect retired recipient status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8", some 23⟩, [⟨.effect, "election under section", "does not affect standard plan participation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s237_655 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1/a", some 1⟩, [⟨.duty, "Legislative Assembly", "make employer contributions to plan", ["legislator elects deferred compensation plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.prohibition, "Legislative Assembly", "contribute exceeding federal law maximum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 3⟩, [⟨.prohibition, "legislator and employer", "total contributions exceeding federal tax limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.prohibition, "Legislative Assembly", "pick-up, assume or pay member contributions", [], ["contributions required by subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s237_750 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "Harney County Health District", "offer alternative retirement programs to employees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_950 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "pre-1953 PERS", "abolished", [], ["ORS 237.950 to 237.980"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_952 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.establishment, "Public Employees Retirement Board", "created to administer specified provisions", [], [], "", "five persons", "", [], ""⟩,
        ⟨.procedure, "Governor", "appoint board members for four-year terms", [], [], "", "4-year term", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.power, "board", "corporate powers, sue and be sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.duty, "board members", "be US citizens and Oregon residents", [], [], "2 years before appointment", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint non-public employees and covered employees", [], [], "", "2 non-public; 3 public employees", "", [], ""⟩,
        ⟨.procedure, "Governor", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.duty, "Governor", "appoint successor meeting group qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 4⟩, [⟨.duty, "board", "designate chairperson annually at first meeting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "hold meetings as frequently as necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 5⟩, [⟨.power, "board", "establish and enforce rules and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7", some 6⟩, [⟨.prohibition, "board members", "receive compensation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "board members", "reimbursement for necessary expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s237_956 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "board", "employ director and designate temporary substitute", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director and employees", "perform all ministerial administration duties", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "serve at board pleasure; furnish bond", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_960 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.effect, "pre-existing PERS assets", "transferred to board for liquidation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "board", "invest, reinvest, buy and sell securities", [], [], "during liquidation", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.effect, "board", "succeeds to powers of former board", [], [], "", "", "", [], ""⟩,
        ⟨.establishment, "Public Employees Retirement Fund", "trust fund with board as trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.duty, "board", "transfer $60,000 to Social Security Account", [], [], "", "$60,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s237_964 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "pre-1953 participating employer", "remit payments to board", [], [], "", "", "", [], ""⟩,
        ⟨.right, "board", "bring action against employer for enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_968 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "board", "pay retirement benefits to pre-1953 retirees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "determine and pay benefits under former law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_972 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.effect, "1945 c.401 as amended", "remains in effect for non-signing employees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "withdrawn public employer", "deduct, transmit, and match required contributions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "withdrawn public employer", "liable to board for contributions plus interest", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s237_976 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Public Employees Retirement Board", "deduct equivalent of IRC taxes from contributions", [], ["contributions under ORS 237.972"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Public Employees Retirement Fund", "transferred to Social Security Revolving Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Public Employees Retirement Board", "expend transferred amounts for Social Security coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.right, "member of system", "refund of contributions minus Social Security deduction", [], [], "request within 60 days of 1953-03-27", "", "", [], ""⟩,
        ⟨.duty, "Public Employees Retirement Board", "pay refund to requesting member", [], [], "no later than October 1, 1953", "", "", [], ""⟩,
        ⟨.effect, "refund of contributions", "extinguishes all prior membership and service rights", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Public Employees Retirement Board", "purchase retirement benefits with remaining contributions", [], ["employee requested refund within 60 days"], "", "", "", [], ""⟩,
        ⟨.duty, "Public Employees Retirement Board", "pay accumulated contributions per employee's written direction", ["employee dies pending disposition"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Public Employees Retirement Board", "pay accumulated contributions per chapter 401, 1945", ["employee dies without written direction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.prohibition, "participating employer", "receive refund until liabilities fully liquidated", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s237_980 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.exemption, "person's pension rights and benefits", "exempt from all state and local taxes", [], [], "", "", "during liquidation of system", [], ""⟩,
        ⟨.prohibition, "creditor or court", "execute, garnish, attach or subject to insolvency", [], [], "", "", "during liquidation of system", [], ""⟩,
        ⟨.prohibition, "person entitled to benefits", "assign pension rights, refunds, or benefits", [], [], "", "", "during liquidation of system", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s237_350, c_s237_355, c_s237_360, c_s237_365, c_s237_370, c_s237_375, c_s237_380, c_s237_410, c_s237_411, c_s237_412, c_s237_414, c_s237_418, c_s237_420, c_s237_430, c_s237_440, c_s237_450, c_s237_460, c_s237_465, c_s237_470, c_s237_480, c_s237_490, c_s237_500, c_s237_510, c_s237_600, c_s237_610, c_s237_620, c_s237_635, c_s237_637, c_s237_645, c_s237_650, c_s237_655, c_s237_750, c_s237_950, c_s237_952, c_s237_956, c_s237_960, c_s237_964, c_s237_968, c_s237_972, c_s237_976, c_s237_980]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s237_350, c_s237_355, c_s237_360, c_s237_365, c_s237_370, c_s237_375, c_s237_380, c_s237_410, c_s237_411, c_s237_412, c_s237_414, c_s237_418, c_s237_420, c_s237_430, c_s237_440, c_s237_450, c_s237_460, c_s237_465, c_s237_470, c_s237_480, c_s237_490, c_s237_500, c_s237_510, c_s237_600, c_s237_610, c_s237_620, c_s237_635, c_s237_637, c_s237_645, c_s237_650, c_s237_655, c_s237_750, c_s237_950, c_s237_952, c_s237_956, c_s237_960, c_s237_964, c_s237_968, c_s237_972, c_s237_976, c_s237_980].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T237.N0
