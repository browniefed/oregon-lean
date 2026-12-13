import UsLaw.Kernel.Norm
import States.OR.Code.T835.S0

namespace States.OR.Rules.Code.T835.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T835.«s835.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T835.«s835.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T835.«s835.017»
noncomputable abbrev x3 : Sec := States.OR.Code.T835.«s835.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T835.«s835.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T835.«s835.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T835.«s835.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T835.«s835.040»
noncomputable abbrev x8 : Sec := States.OR.Code.T835.«s835.060»
noncomputable abbrev x9 : Sec := States.OR.Code.T835.«s835.065»
noncomputable abbrev x10 : Sec := States.OR.Code.T835.«s835.070»
noncomputable abbrev x11 : Sec := States.OR.Code.T835.«s835.100»
noncomputable abbrev x12 : Sec := States.OR.Code.T835.«s835.102»
noncomputable abbrev x13 : Sec := States.OR.Code.T835.«s835.104»
noncomputable abbrev x14 : Sec := States.OR.Code.T835.«s835.106»
noncomputable abbrev x15 : Sec := States.OR.Code.T835.«s835.108»
noncomputable abbrev x16 : Sec := States.OR.Code.T835.«s835.110»
noncomputable abbrev x17 : Sec := States.OR.Code.T835.«s835.112»
noncomputable abbrev x18 : Sec := States.OR.Code.T835.«s835.114»
noncomputable abbrev x19 : Sec := States.OR.Code.T835.«s835.200»
noncomputable abbrev x20 : Sec := States.OR.Code.T835.«s835.205»
noncomputable abbrev x21 : Sec := States.OR.Code.T835.«s835.210»

noncomputable def c_s835_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Board", "State Aviation Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Department", "Oregon Department of Aviation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Director", "Director of the Oregon Department of Aviation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s835_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "State Aviation Board", "plan development of aviation with department advice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Aviation Board", "cooperate with federal government and others", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "municipalities", "cooperate with department in aviation development", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "municipalities", "notify department and allow advisory planning participation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_017 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "Department of Transportation", "provide budget preparation services", ["requested by Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "Department of Transportation", "provide daily processing services", ["requested by Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "Department of Transportation", "provide records and inventory accounting services", ["requested by Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.duty, "Department of Transportation", "provide financial management reports and projections", ["requested by Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.duty, "Department of Transportation", "provide purchasing, leasing and contracting services", ["requested by Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 6⟩, [⟨.duty, "Department of Transportation", "provide internal audit services", ["requested by Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g", some 7⟩, [⟨.duty, "Department of Transportation", "provide computer and information system services", ["requested by Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/h", some 8⟩, [⟨.duty, "Department of Transportation", "provide human resource services", ["requested by Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 9⟩, [⟨.duty, "Oregon Department of Aviation", "comply with Transportation Department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 10⟩, [⟨.power, "Department of Transportation", "charge Oregon Department of Aviation a fee", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Transportation", "calculate fee using central services methodology", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Aviation", "pay fees within 30 days", [], [], "within 30 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 11⟩, [⟨.appropriation, "Department of Transportation Operating Fund", "credit monthly moneys received under section", [], [], "monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 12⟩, [⟨.power, "Department of Transportation", "adopt rules for administration of section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s835_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Director of Department of Aviation", "enter into authorized necessary contracts", [], ["subject to ORS 835.017"], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of Department of Aviation", "make contracts pursuant to state law", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of Department of Aviation", "let contracts under federal procedures", ["project financed with federal money"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Director of Department of Aviation", "accept and disburse moneys for aviation facilities", [], ["as authorized by board"], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Department of Aviation", "accept and expend federal moneys under federal terms", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Treasury", "deposit moneys in designated separate trust funds", [], ["unless authority prescribes otherwise"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Department of Aviation", "moneys continuously appropriated for specified purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Oregon Department of Aviation", "situate employees in same building", [], [], "", "", "so far as is possible", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "State Aviation Board", "perform acts, make rules and minimum standards", [], ["subject to ORS 835.017"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.exemption, "airports owned or operated by US", "rules and orders of board do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "State Aviation Board", "exercise powers to protect public safety and aviation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.procedure, "State Aviation Board", "promulgate rules and issue orders under ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s835_040 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "State Aviation Board", "keep rules in conformity with federal laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_060 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.procedure, "Oregon Department of Aviation", "pay moneys into State Treasury monthly", [], ["ORS 835.025 and 836.070"], "", "", "", [], ""⟩,
        ⟨.procedure, "State Treasurer", "credit payments to State Aviation Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Department of Aviation", "moneys continuously appropriated to department", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Aviation Board", "expend funds without board supervision", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Treasurer", "expend aircraft fees only for designated purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "fiscal officer of department", "keep true account of receipts and vouchers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s835_065 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.right, "Secretary of State", "inspect and audit department expenses", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon Department of Aviation", "pay claims from State Aviation Account", ["approved by Director"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_070 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Director of Department of Aviation", "keep true account of receipts and vouchers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_100 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.establishment, "Oregon Department of Aviation", "established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Director of Department of Aviation", "supervise and control department", [], ["subject to ORS 835.017"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "Director of Department of Aviation", "organize and reorganize department", [], ["subject to board approval"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s835_102 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.establishment, "State Aviation Board", "established with seven Governor-appointed members", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint members considering regions, one east Cascades", [], [], "", "1 east of Cascades", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.prohibition, "Governor", "appoint more than four of same party", [], [], "", "max 4 same party", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.duty, "State Aviation Board", "represent diverse public and private aviation interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.effect, "member term", "four years beginning July 1", [], [], "", "4 years", "", [], ""⟩,
        ⟨.right, "member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint person to fill unexpired vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 5⟩, [⟨.right, "member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s835_104 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Governor", "appoint chairperson and vice chairperson", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Aviation Board", "determine officers' terms, duties and powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "majority of members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "State Aviation Board", "meet at least once a quarter", [], [], "at least once a quarter", "", "", [], ""⟩,
        ⟨.duty, "State Aviation Board", "meet at call of chair or majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.effect, "vacancy", "does not impair board powers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "four members of board", "constitute quorum for conduct of business", [], [], "", "4 members", "", [], ""⟩,
        ⟨.power, "Governor", "vote as member in case of tie", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.power, "State Aviation Board", "provide an official seal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s835_106 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Governor", "appoint Director of Department of Aviation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.effect, "Director of Department of Aviation", "administrative head of department", [], ["subject to ORS 835.017 and board"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.power, "Director of Department of Aviation", "hire, coordinate and fix compensation of personnel", [], ["subject to civil service laws"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.duty, "Director of Department of Aviation", "administer state aviation laws", [], ["subject to ORS 835.017 and board"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/d", some 5⟩, [⟨.power, "Director of Department of Aviation", "intervene in agency proceedings affecting aviation", [], ["as authorized by board"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 6⟩, [⟨.power, "Director of Department of Aviation", "prescribe internal department regulations", [], ["subject to ORS 835.017"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 7⟩, [⟨.power, "Director of Department of Aviation", "delegate duties and powers to department employees", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "act of authorized delegate", "official act of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 8⟩, [⟨.power, "Director of Department of Aviation", "require fidelity bond of officers and employees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Aviation", "pay premiums on fidelity bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 9⟩, [⟨.duty, "Director of Department of Aviation", "submit annual report to board", [], [], "on or about December 31", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s835_108 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.right, "Director of Department of Aviation", "receive salary provided by law or board", [], [], "", "", "", [], ""⟩,
        ⟨.right, "director and assistant directors", "reimbursement for reasonable official expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_110 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "director and authorized representatives", "administer oaths, take depositions, issue subpoenas", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of Department of Aviation", "follow ORS 183.440 to compel obedience", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_112 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "Director of Department of Aviation", "adopt rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_114 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.prohibition, "Oregon Department of Aviation", "adopt rules primarily implementing specified land chapters", [], ["except under ORS 197.180"], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Aviation", "comply with statewide land use planning goals", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Oregon Department of Aviation", "make recommendations to land conservation department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "State Aviation Board", "adopt safety rules for seaplanes on waters", [], ["inconsistent federal laws"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.power, "State Aviation Board", "adopt safety rules for seaplanes on waters", [], ["inconsistent federal laws"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.duty, "State Aviation Board", "adopt seaplane rules in agency consultation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.duty, "State Aviation Board", "include prohibited landing and operating zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 5⟩, [⟨.definition, "seaplane", "aircraft equipped to land on water", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s835_205 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "Oregon Department of Aviation", "regulate seaplane boats with State Marine Board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s835_210 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.right, "governing body of political subdivision", "apply to board for special seaplane regulations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Aviation Board", "act upon application within reasonable time", [], [], "reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.prohibition, "political subdivision of state", "enact or enforce local seaplane regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s835_005, c_s835_015, c_s835_017, c_s835_020, c_s835_025, c_s835_030, c_s835_035, c_s835_040, c_s835_060, c_s835_065, c_s835_070, c_s835_100, c_s835_102, c_s835_104, c_s835_106, c_s835_108, c_s835_110, c_s835_112, c_s835_114, c_s835_200, c_s835_205, c_s835_210]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s835_005, c_s835_015, c_s835_017, c_s835_020, c_s835_025, c_s835_030, c_s835_035, c_s835_040, c_s835_060, c_s835_065, c_s835_070, c_s835_100, c_s835_102, c_s835_104, c_s835_106, c_s835_108, c_s835_110, c_s835_112, c_s835_114, c_s835_200, c_s835_205, c_s835_210].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T835.N0
