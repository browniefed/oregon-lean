import UsLaw.Kernel.Norm
import States.OR.Code.T294.S0

namespace States.OR.Rules.Code.T294.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T294.«s294.745»
noncomputable abbrev x1 : Sec := States.OR.Code.T294.«s294.750»
noncomputable abbrev x2 : Sec := States.OR.Code.T294.«s294.755»
noncomputable abbrev x3 : Sec := States.OR.Code.T294.«s294.805»
noncomputable abbrev x4 : Sec := States.OR.Code.T294.«s294.810»
noncomputable abbrev x5 : Sec := States.OR.Code.T294.«s294.815»
noncomputable abbrev x6 : Sec := States.OR.Code.T294.«s294.820»
noncomputable abbrev x7 : Sec := States.OR.Code.T294.«s294.825»
noncomputable abbrev x8 : Sec := States.OR.Code.T294.«s294.831»
noncomputable abbrev x9 : Sec := States.OR.Code.T294.«s294.835»
noncomputable abbrev x10 : Sec := States.OR.Code.T294.«s294.840»
noncomputable abbrev x11 : Sec := States.OR.Code.T294.«s294.845»
noncomputable abbrev x12 : Sec := States.OR.Code.T294.«s294.847»
noncomputable abbrev x13 : Sec := States.OR.Code.T294.«s294.850»
noncomputable abbrev x14 : Sec := States.OR.Code.T294.«s294.855»
noncomputable abbrev x15 : Sec := States.OR.Code.T294.«s294.860»
noncomputable abbrev x16 : Sec := States.OR.Code.T294.«s294.865»
noncomputable abbrev x17 : Sec := States.OR.Code.T294.«s294.870»
noncomputable abbrev x18 : Sec := States.OR.Code.T294.«s294.875»
noncomputable abbrev x19 : Sec := States.OR.Code.T294.«s294.880»
noncomputable abbrev x20 : Sec := States.OR.Code.T294.«s294.882»
noncomputable abbrev x21 : Sec := States.OR.Code.T294.«s294.885»
noncomputable abbrev x22 : Sec := States.OR.Code.T294.«s294.890»
noncomputable abbrev x23 : Sec := States.OR.Code.T294.«s294.895»
noncomputable abbrev x24 : Sec := States.OR.Code.T294.«s294.900»
noncomputable abbrev x25 : Sec := States.OR.Code.T294.«s294.905»
noncomputable abbrev x26 : Sec := States.OR.Code.T294.«s294.910»
noncomputable abbrev x27 : Sec := States.OR.Code.T294.«s294.915»
noncomputable abbrev x28 : Sec := States.OR.Code.T294.«s294.920»
noncomputable abbrev x29 : Sec := States.OR.Code.T294.«s294.925»
noncomputable abbrev x30 : Sec := States.OR.Code.T294.«s294.930»
noncomputable abbrev x31 : Sec := States.OR.Code.T294.«s294.950»
noncomputable abbrev x32 : Sec := States.OR.Code.T294.«s294.960»
noncomputable abbrev x33 : Sec := States.OR.Code.T294.«s294.990»

noncomputable def c_s294_745 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Employment Department", "investigate and report on fund participation", [], [], "at least 30 days before session", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_750 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "successor political subdivision", "acquires experience and liabilities of predecessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "forming government units", "liable for unpaid assessments and deficit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s294_755 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "participating political subdivisions", "pay into fund on quarterly basis", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "participating political subdivisions", "subject to ORS chapter 657 collection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_805 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "board", "Oregon Short Term Fund Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "council", "Oregon Investment Council under ORS 293.706", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.definition, "funds", "custodial noncurrent funds of local/tribal official", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.definition, "investment officer", "State Treasurer as investment officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.definition, "investment pool", "aggregate custodial funds placed for investment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [⟨.definition, "local government official", "custodian of funds for state agency/subdivision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 6⟩, [⟨.definition, "Oregon Indian tribe", "specified federally recognized Indian tribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 7⟩, [], true⟩,
    ⟨⟨x3, "8/a", some 8⟩, [⟨.definition, "public body", "public body under ORS 287A.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8/b", some 9⟩, [⟨.definition, "public body", "Oregon Indian tribe", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 10⟩, [⟨.definition, "tribal government", "governing body of Oregon Indian tribe", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "10", some 11⟩, [⟨.definition, "tribal government official", "officer or employee having custody of funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s294_810 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [⟨.permission, "local or tribal official", "place up to $30 million in pool", [], [], "", "up to $30 million", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.power, "investment officer", "require governing body enter investment agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.exemption, "pass-through or other-unit funds", "$30 million limitation does not apply", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local governments", "remove excess pass-through funds from pool", [], [], "within 10 business days", "", "", [], ""⟩,
        ⟨.duty, "county and tribal governments", "remove excess pass-through funds from pool", [], [], "within 20 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.duty, "investment officer", "annually adjust $30 million limitation by CPI", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s294_815 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "investment officer", "prescribe investment periods and withdrawal procedure", [], [], "", "", "by rule", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_820 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "public bodies", "establish investment pools by intergovernmental agreement", ["State Treasurer and OIC terminate pools"], [], "", "", "", [], ""⟩,
        ⟨.power, "participating public bodies", "exercise powers conferred by ORS 293.863", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_825 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "State Treasurer", "act as investment officer for pool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "State Treasurer bond", "extends to functions of investment officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 3⟩, [⟨.power, "investment officer", "employ, direct, and compensate necessary personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 4⟩, [⟨.power, "investment officer", "require fidelity bond of certain employees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "investment officer", "approve sureties; fix bond amounts", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "pay premiums on fidelity bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [⟨.power, "investment officer", "make reasonable administrative rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s294_831 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "investment officer", "seek competitive return consistent with liquidity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "investment officer", "hold investments maturing in three years", [], [], "", "at least aggregate local deposits", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.permission, "investment officer", "purchase federal obligations with repurchase agreement", [], [], "repurchase within 90 days", "", "", [], ""⟩,
        ⟨.prohibition, "investment officer", "exceed prescribed purchase price limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "investment officer", "liquidate nonconforming investments and commitments", [], [], "when market value reaches book", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s294_835 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "investment officer", "exercise prudent investor judgment and care", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "investment officer", "acquire prudent investments for investment pool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "investment officer", "invest pool moneys in corporate stock", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s294_840 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Oregon Investment Council", "formulate investment policies for investment pool", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Investment Council", "periodically review and revise investment policies", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Investment Council", "formulate separate policies for single body", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_845 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "investment officer", "invest, reinvest, and manage pool moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_847 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.prohibition, "investment officer", "commit to transactions over 14 days", [], [], "more than 14 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.prohibition, "investment officer", "agree to future delivery for non-interest fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.prohibition, "investment officer", "lend securities not fully collateralized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.prohibition, "investment officer", "pay for securities before receiving title evidence", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "investment officer", "instruct custodial agent to accept against payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.prohibition, "investment officer", "deliver sold securities prior to full payment", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "investment officer", "deliver securities to custodial agent pending payment", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s294_850 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "Oregon Investment Council", "contract with qualified persons for investment functions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contracted functions", "paid from gross investment income", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Investment Council", "require fidelity bond of contractor", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "contracts and functions", "exempt from personnel and public-contracting laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_855 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "investment officer", "require legal opinion on bond legality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "Oregon Investment Council", "arrange investment counseling services", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "investment counseling services", "exempt from personnel and public-contracting laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "investment officer", "arrange mortgage services with council approval", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "mortgage services", "paid from gross mortgage interest", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "mortgage services", "exempt from personnel and public-contracting laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s294_860 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "investment officer", "retain custody of investment title instruments", [], ["ORS 294.850 and this subsection"], "", "", "", [], ""⟩,
        ⟨.power, "investment officer", "deposit title instruments with custodial agents", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "instruments of title", "secure evidence of title including automated records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "instruments of title", "collect investment principal and income when due", [], ["ORS 294.850", "294.855 (3)", "(1), (3)"], "", "", "", [], ""⟩,
        ⟨.duty, "instruments of title", "pay principal and income to officials", [], [], "within 30 days after quarter", "", "", [], ""⟩,
        ⟨.duty, "instruments of title", "compute fair market value vs purchase price", [], [], "not less often than quarterly", "", "", [], ""⟩,
        ⟨.duty, "instruments of title", "allocate gain or loss exceeding one percent", ["totals more than one percent"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "instruments of title", "allocate distribution adjustments proportional to balances", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "investments maturing under 270 days", "valued at book or purchase price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [], true⟩,
    ⟨⟨x15, "3/a", some 3⟩, [⟨.power, "investment officer", "institute proceedings to collect matured amounts", ["default in payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 4⟩, [⟨.power, "investment officer", "accept refunding bonds or indebtedness for exchange", ["default in payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/c", some 5⟩, [⟨.power, "investment officer", "compromise or adjust matured amounts", ["default in payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/d", some 6⟩, [⟨.power, "investment officer", "compromise or adjust future payments", ["default in payment"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s294_865 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.permission, "State Treasurer", "deduct up to 0.435 basis points", [], [], "", "maximum 0.435 basis points monthly", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "continuously appropriated deductions for officer expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_870 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "investment officer", "keep separate account for each public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "investment officer", "report monthly account changes to officials", [], [], "monthly", "", "", [], ""⟩,
        ⟨.duty, "investment officer", "furnish comparative monthly financial report to investors", [], [], "monthly", "", "", [], ""⟩,
        ⟨.duty, "investment officer", "distribute monthly statement", [], [], "within 30 days after month end", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s294_875 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "investment officer", "submit monthly investment report to council, board", [], [], "within 15 days after month", "", "", [], ""⟩,
        ⟨.duty, "investment officer", "make reports available to participating political subdivisions", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "investment officer", "send report copies to recommended brokers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_880 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "State Treasurer", "examine and audit investment pool annually", [], [], "at least once a year", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "submit audit report to specified recipients", [], [], "within 60 days after fiscal year", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "include investment rules statement in report", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_882 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "recognize potential decrease in pool participation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "transfer pool assets to short term fund", ["pool decreases below $125 million"], [], "", "", "", [], ""⟩,
        ⟨.effect, "participant accounts", "treated as other state funds", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Treasurer", "administer transferred accounts under ORS 293.701-857", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "State Treasurer", "reestablish pool if over $125 million", ["participant accounts exceed $125 million"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "present operating plan to council before reestablishment", [], [], "prior to reestablishing pool", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "publish notice in bulletin 30 days prior", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s294_885 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.establishment, "Oregon Short Term Fund Board", "consisting of seven members", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "Governor and State Treasurer", "appoint Oregon Short Term Fund Board members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.permission, "Governor", "consider Association of Oregon Counties recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.permission, "Governor", "consider League of Oregon Cities recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [⟨.permission, "Governor", "consider Oregon School Boards Association recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 5⟩, [⟨.permission, "Governor", "consider tribal government recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 6⟩, [⟨.effect, "appointed board member", "four-year term serving at pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.procedure, "appointing authority", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s294_890 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Oregon Short Term Fund Board member", "serve without compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "Oregon Short Term Fund Board", "select member as chairperson", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s294_895 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Oregon Short Term Fund Board", "advise council and investment officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "Oregon Short Term Fund Board", "review rules promulgated by investment officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "Oregon Short Term Fund Board", "consult on investment of pool and fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s294_900 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.definition, "council of governments", "entity organized under intergovernmental agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_905 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "council of governments", "establish budget committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.effect, "budget committee", "consists of governing body and service representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "budget committee members", "receive no compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.prohibition, "appointive members", "be officers, agents, employees, or providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.effect, "appointive members", "appointed for staggered three-year terms", [], [], "", "3 years", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.duty, "governing body", "fill appointive vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 6⟩, [⟨.duty, "budget committee", "elect chairperson and secretary at first meeting", [], [], "first meeting after appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 7⟩, [⟨.duty, "budget committee", "comply with public meetings law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s294_910 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "council of governments", "prepare expenditure estimates for ensuing year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "council of governments", "prepare estimates by unit or program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "council of governments", "detail unit estimates by object classifications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "council of governments", "make separate estimates for unallocated items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.duty, "council of governments", "arrange program estimates by activity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "council of governments", "detail activity estimates by object classifications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "council of governments", "make separate estimates for unallocated items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.duty, "council of governments", "list salary for each officer employee", [], ["hourly or part-time personnel"], "", "", "", [], ""⟩,
        ⟨.permission, "council of governments", "list like employees by count and range", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 5⟩, [⟨.duty, "council of governments", "include separate amounts in capital outlay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 6⟩, [⟨.duty, "council of governments", "include principal and interest per bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8", some 7⟩, [⟨.duty, "council of governments", "prepare cross-reference summary to appropriations", ["estimates not prepared by fund"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s294_915 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "council of governments", "publish budget committee meeting notice", [], [], "8 to 14 days prior; s:each represented county", "", "", [], ""⟩,
        ⟨.duty, "council of governments", "include required contents in meeting notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "governing body", "provide means to duplicate or copies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s294_920 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "council of governments", "hold public hearing on budget document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "council of governments", "publish notice of public hearing", [], [], "8 to 14 days prior; s:each represented county", "", "", [], ""⟩,
        ⟨.duty, "council of governments", "include required contents in hearing notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s294_925 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.permission, "council of governments", "make supplemental budget for fiscal year", ["unascertained condition requires financial change"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.permission, "council of governments", "=", ["unforeseen pressing necessity requires prompt action"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.permission, "council of governments", "=", ["unascertained funds made available by government"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/d", some 4⟩, [⟨.permission, "council of governments", "=", ["unascertained request for services or facilities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/e", some 5⟩, [⟨.permission, "council of governments", "=", ["involuntary property loss requires immediate facilities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 6⟩, [⟨.prohibition, "council of governments", "extend supplemental budget beyond fiscal year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 7⟩, [⟨.duty, "council of governments", "publish supplemental budget", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s294_930 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "Department of Revenue", "exercise powers regarding councils of governments", [], [], "", "", "budgets and budget committees", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.duty, "council of governments", "keep copy of adopted budget", [], [], "two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.duty, "council of governments", "keep copies of published notices", [], [], "two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 4⟩, [⟨.duty, "council of governments", "keep copy of adopting resolution", [], [], "two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 5⟩, [⟨.duty, "council of governments", "send requested budget documents to entity", ["requested within two-year period"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s294_950 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.permission, "county", "give uncommitted general funds to city", [], [], "", "", "city within county", [], ""⟩,
        ⟨.permission, "city", "use moneys for general municipal purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.permission, "county", "share constitutional tax proceeds with city", [], [], "", "", "city within county", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.prohibition, "county", "give funds exceeding county revenue raised", [], [], "", "", "boundaries of that city", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.purpose, "Legislature", "revenue sharing declared for public purpose", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s294_960 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.permission, "county", "collect judgment debts under ORS 293.250", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "provide debt and debtor details to Department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s294_990 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.penalty, "officer", "fine up to $25", ["willfully violating ORS 51.340"], [], "", "$25 maximum", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.penalty, "municipal corporation", "forfeit $50 per day to fund", ["failing to timely submit budget"], ["time extended by commission", "a:$50 per day"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.penalty, "levying board", "forfeit $25 per responsible member", ["failing to attend budget hearing", "a:$25 per member"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s294_745, c_s294_750, c_s294_755, c_s294_805, c_s294_810, c_s294_815, c_s294_820, c_s294_825, c_s294_831, c_s294_835, c_s294_840, c_s294_845, c_s294_847, c_s294_850, c_s294_855, c_s294_860, c_s294_865, c_s294_870, c_s294_875, c_s294_880, c_s294_882, c_s294_885, c_s294_890, c_s294_895, c_s294_900, c_s294_905, c_s294_910, c_s294_915, c_s294_920, c_s294_925, c_s294_930, c_s294_950, c_s294_960, c_s294_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s294_745, c_s294_750, c_s294_755, c_s294_805, c_s294_810, c_s294_815, c_s294_820, c_s294_825, c_s294_831, c_s294_835, c_s294_840, c_s294_845, c_s294_847, c_s294_850, c_s294_855, c_s294_860, c_s294_865, c_s294_870, c_s294_875, c_s294_880, c_s294_882, c_s294_885, c_s294_890, c_s294_895, c_s294_900, c_s294_905, c_s294_910, c_s294_915, c_s294_920, c_s294_925, c_s294_930, c_s294_950, c_s294_960, c_s294_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T294.N1
