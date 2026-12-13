import UsLaw.Kernel.Norm
import States.OR.Code.T83.S0

namespace States.OR.Rules.Code.T83.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T83.«s83.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T83.«s83.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T83.«s83.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T83.«s83.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T83.«s83.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T83.«s83.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T83.«s83.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T83.«s83.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T83.«s83.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T83.«s83.095»
noncomputable abbrev x10 : Sec := States.OR.Code.T83.«s83.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T83.«s83.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T83.«s83.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T83.«s83.130»
noncomputable abbrev x14 : Sec := States.OR.Code.T83.«s83.140»
noncomputable abbrev x15 : Sec := States.OR.Code.T83.«s83.150»
noncomputable abbrev x16 : Sec := States.OR.Code.T83.«s83.160»
noncomputable abbrev x17 : Sec := States.OR.Code.T83.«s83.170»
noncomputable abbrev x18 : Sec := States.OR.Code.T83.«s83.180»
noncomputable abbrev x19 : Sec := States.OR.Code.T83.«s83.190»
noncomputable abbrev x20 : Sec := States.OR.Code.T83.«s83.510»
noncomputable abbrev x21 : Sec := States.OR.Code.T83.«s83.520»
noncomputable abbrev x22 : Sec := States.OR.Code.T83.«s83.530»
noncomputable abbrev x23 : Sec := States.OR.Code.T83.«s83.540»
noncomputable abbrev x24 : Sec := States.OR.Code.T83.«s83.560»
noncomputable abbrev x25 : Sec := States.OR.Code.T83.«s83.565»
noncomputable abbrev x26 : Sec := States.OR.Code.T83.«s83.580»
noncomputable abbrev x27 : Sec := States.OR.Code.T83.«s83.590»
noncomputable abbrev x28 : Sec := States.OR.Code.T83.«s83.600»
noncomputable abbrev x29 : Sec := States.OR.Code.T83.«s83.610»
noncomputable abbrev x30 : Sec := States.OR.Code.T83.«s83.620»
noncomputable abbrev x31 : Sec := States.OR.Code.T83.«s83.630»
noncomputable abbrev x32 : Sec := States.OR.Code.T83.«s83.635»
noncomputable abbrev x33 : Sec := States.OR.Code.T83.«s83.650»
noncomputable abbrev x34 : Sec := States.OR.Code.T83.«s83.660»
noncomputable abbrev x35 : Sec := States.OR.Code.T83.«s83.670»
noncomputable abbrev x36 : Sec := States.OR.Code.T83.«s83.680»
noncomputable abbrev x37 : Sec := States.OR.Code.T83.«s83.710»
noncomputable abbrev x38 : Sec := States.OR.Code.T83.«s83.715»
noncomputable abbrev x39 : Sec := States.OR.Code.T83.«s83.720»
noncomputable abbrev x40 : Sec := States.OR.Code.T83.«s83.730»
noncomputable abbrev x41 : Sec := States.OR.Code.T83.«s83.740»
noncomputable abbrev x42 : Sec := States.OR.Code.T83.«s83.750»
noncomputable abbrev x43 : Sec := States.OR.Code.T83.«s83.811»
noncomputable abbrev x44 : Sec := States.OR.Code.T83.«s83.813»
noncomputable abbrev x45 : Sec := States.OR.Code.T83.«s83.820»
noncomputable abbrev x46 : Sec := States.OR.Code.T83.«s83.850»
noncomputable abbrev x47 : Sec := States.OR.Code.T83.«s83.860»
noncomputable abbrev x48 : Sec := States.OR.Code.T83.«s83.875»
noncomputable abbrev x49 : Sec := States.OR.Code.T83.«s83.880»
noncomputable abbrev x50 : Sec := States.OR.Code.T83.«s83.885»
noncomputable abbrev x51 : Sec := States.OR.Code.T83.«s83.890»
noncomputable abbrev x52 : Sec := States.OR.Code.T83.«s83.895»
noncomputable abbrev x53 : Sec := States.OR.Code.T83.«s83.990»

noncomputable def c_s83_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Cash sale price", "cash price for goods or services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Goods", "personal chattels primarily for personal use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Official fees", "fees prescribed by law for security interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Principal balance", "cash price less down payment plus fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Rate", "percentage multiplied times outstanding balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Retail buyer or buyer", "person buying goods or obtaining services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Retail charge agreement", "agreement prescribing retail installment terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "Retail installment contract or contract", "contract for retail installment transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 8⟩, [⟨.definition, "Retail installment transaction", "goods or services installment purchase transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 9⟩, [⟨.definition, "Retail seller or seller", "person selling goods or services to buyers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 10⟩, [⟨.definition, "Service charge", "amount payable for installment payment privilege", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 11⟩, [⟨.definition, "Services", "work, labor or services primarily personal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 12⟩, [⟨.definition, "Time balance", "principal balance plus service charge", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s83_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "retail installment contract", "be contained in single document", [], ["subsections (2) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.permission, "promissory note", "be in separate instrument", ["note secured by chattel mortgage"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.permission, "contract mortgage", "be contained in separate document", ["real property repair or improvement"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "FHA-financed home improvement transactions", "not subject to ORS 83.010-83.190", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.duty, "contract", "be dated, signed, completed in 8-point", [], ["ORS 83.050 and 83.060"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s83_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "retail installment contract", "contain seller, buyer, goods and sequence items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "contract", "state cash sale price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "contract", "state buyer down payment amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "contract", "state difference between (1) and (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.duty, "contract", "state insurance amount, types and coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 6⟩, [⟨.duty, "contract", "state aggregate amount of official fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 7⟩, [⟨.duty, "contract", "state principal balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 8⟩, [⟨.duty, "contract", "state service charge amount or rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 9⟩, [⟨.duty, "contract", "state time balance owed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 10⟩, [⟨.duty, "contract", "state installments count, amounts and due dates", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s83_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.permission, "retail installment contract", "be contained in multiple documents", ["original document signed by buyer"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.permission, "retail installment contracts", "be entered into by mail", ["based on catalog or printed solicitation"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "contract completed by buyer", "need not contain ORS 83.030 items", ["entered into by mail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "seller", "deliver written memorandum of ORS 83.030 items", [], [], "prior to first installment due date", "", "", [], ""⟩,
        ⟨.duty, "seller", "deliver memorandum before delivery of goods", ["catalog omits other terms of sales"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s83_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "seller", "obtain buyer signature when blank spaces exist", [], ["ORS 83.050"], "", "", "", [], ""⟩,
        ⟨.permission, "seller", "insert identifying marks or due date later", ["delivery not made at contract execution"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "retail seller", "deliver or mail accepted contract to buyer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "buyer", "obligated to pay only cash price", [], [], "until seller delivers copy", "", "", [], ""⟩,
        ⟨.duty, "acknowledgment of delivery", "be at least 10-point bold type", [], [], "", "", "directly above buyer signature", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "seller", "advise buyer of service charge terms", [], [], "at or prior to agreement", "", "", [], ""⟩,
        ⟨.duty, "seller", "deliver or mail memorandum of terms", ["information given orally"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.duty, "seller or holder", "state beginning and ending unpaid balance", [], [], "end of each period", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "seller or holder", "state goods, cash price, purchase date", [], [], "end of each period; u:otherwise furnished", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.duty, "seller or holder", "state payments and credits during period", [], [], "end of each period", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 5⟩, [⟨.duty, "seller or holder", "state service charge amount for period", [], [], "end of each period", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/e", some 6⟩, [⟨.duty, "seller or holder", "state legend allowing payment of total balance", [], [], "end of each period", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s83_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "service charge", "inclusive of all transaction-related charges", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "seller", "take other fee, expense or charge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_095 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.permission, "retail seller", "contract for actuarial method service charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.permission, "retail installment contract", "provide for other statutory charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.procedure, "seller", "disclose actuarial charge assuming agreed payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.exemption, "actuarial retail installment contract", "exempt from ORS 83.130 refund credit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s83_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.prohibition, "holder", "collect delinquency charges or attorney fees", [], ["contract provides", "ORS 20.082"], "", "", "", [], ""⟩,
        ⟨.duty, "holder", "charges reasonable, attorney not salaried employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.permission, "contract or charge agreement", "contain other consistent provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s83_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "contract or agreement", "state nature, purpose, term, insurance amount", ["insurance cost included"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "contract or agreement", "state whether buyer or seller procures", ["insurance cost included"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.prohibition, "contract or agreement", "charge amount exceeding insurer fixed rate", [], ["amount is less than $1"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.duty, "seller or holder", "deliver insurance notice, policy or certificate", [], ["ORS 743.377", "t:within 45 days after delivery"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s83_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "holder", "give written receipt for cash payment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "holder", "give free statement of payments and balance", [], [], "upon written request; a:once free", "", "", [], ""⟩,
        ⟨.permission, "holder", "charge maximum $1 for additional statement", [], [], "", "maximum $1", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_130 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.permission, "buyer", "prepay in full unpaid time balance", [], ["contract rights terminated or forfeited"], "before final due date", "", "", [], ""⟩,
        ⟨.right, "buyer", "receive refund credit of unearned service charge", ["prepaid in full", "default 2 months or less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.effect, "refund credit minimum deduction option", "10 percent of amount financed or $75", [], [], "", "min(10%, $75)", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x13, "1/b/A", some 3⟩, [⟨.effect, "refund credit alternative deduction option", "service charge earned to prepayment date", [], [], "", "", "at seller or holder discretion", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/B", some 4⟩, [⟨.effect, "refund credit alternative deduction option", "service charge earned to nearest installment date", [], [], "", "", "at seller or holder discretion", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 5⟩, [⟨.exemption, "seller or holder", "refund credit need not be made", ["refund credit less than $2"], [], "", "< $2", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s83_140 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "retail seller", "consolidate subsequent purchases with previous contracts", ["amounts under previous contracts not paid"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 83.010 to 83.190", "apply to subsequent purchases", [], ["otherwise provided in this subsection"], "", "", "", [], ""⟩,
        ⟨.procedure, "retail seller", "prepare written memorandum of subsequent purchase", ["purchases consolidated"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "retail seller", "ORS 83.020, 83.030, 83.070 inapplicable to consolidation", ["written memorandum prepared"], [], "", "", "", [], ""⟩,
        ⟨.duty, "retail seller", "deliver copy of memorandum to buyer", [], [], "prior to due date of first installment", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.effect, "all prior payments", "deemed applied on previous purchases", ["seller retained title or security interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.duty, "seller", "allocate subsequent down payment entirely thereto", ["seller retained title or security interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 4⟩, [⟨.exemption, "consolidated purchases", "subsection (2) does not apply", ["goods affixed to previously purchased goods"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s83_150 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.prohibition, "retail contract or charge agreement", "buyer waive claims or defenses against seller", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.prohibition, "retail contract or charge agreement", "provide for wage assignment", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s83_160 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "retail buyer act or agreement", "not a valid waiver of ORS provisions", [], [], "before or at contract making", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_170 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.penalty, "noncompliant seller", "barred from recovering service, official, collection charges", [], ["accidental or bona fide error"], "", "", "", [], ""⟩,
        ⟨.right, "noncompliant seller", "recover cash price and insurance cost", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_180 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "Attorney General or district attorney", "bring action to restrain ORS violations", [], [], "", "", "in name of state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_190 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.penalty, "violator of order or injunction", "civil penalty not more than $1,000", [], [], "", "up to $1,000", "", [], ""⟩,
        ⟨.power, "circuit court", "retain jurisdiction and continue cause", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "petition for recovery of civil penalties", [], [], "", "", "in name of state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_510 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "cash sale price", "price for cash sale from vehicle dealer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "finance charge", "time sale price exceeding cash price and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.definition, "financing agency", "person acquiring retail contracts or lease agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.exemption, "pledgee or collateral holder", "not a financing agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 5⟩, [⟨.definition, "holder", "dealer, lessor, financing agency, or assignee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 6⟩, [⟨.definition, "mobile home", "transportable dwelling structure at least 8x32 feet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/a", some 8⟩, [], true⟩,
    ⟨⟨x20, "6/a/A", some 9⟩, [⟨.definition, "motor vehicle or vehicle", "self-propelled highway transportation device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/a/B", some 10⟩, [⟨.definition, "motor vehicle or vehicle", "trailer, semitrailer, mobile home, or trailer home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/b", some 11⟩, [⟨.exemption, "machinery or track/air devices", "not a motor vehicle or vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 12⟩, [⟨.definition, "motor vehicle dealer", "person selling, leasing, or brokering vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8", some 13⟩, [⟨.definition, "official fees", "statutory fees to perfect or release liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "9", some 14⟩, [⟨.definition, "person", "individual, partnership, corporation, association, or group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10", some 15⟩, [⟨.definition, "retail buyer or buyer", "person buying motor vehicle via retail contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "11", some 16⟩, [⟨.definition, "retail installment contract or contract", "agreement retaining vehicle security interest or bailment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "12/a", some 18⟩, [⟨.definition, "retail installment sale or sale", "sale of motor vehicle for time price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "12/b", some 19⟩, [⟨.exemption, "sale for resale", "not a retail installment sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "13", some 20⟩, [⟨.definition, "retail lease", "vehicle lease secured by retail lease agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "14", some 21⟩, [⟨.definition, "retail lease agreement", "agreement for personal or household vehicle lease", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "15", some 22⟩, [⟨.definition, "retail lessee", "person leasing motor vehicle under retail agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "16", some 23⟩, [⟨.definition, "retail lessor", "dealer transferring vehicle interest to retail lessee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "17", some 24⟩, [⟨.definition, "time sale price", "aggregate of cash price, insurance, fees, charge", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s83_520 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "motor vehicle dealer and buyer", "retail installment contract written, detailed, signed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "motor vehicle dealer", "printed portion in at least 8-point type", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.duty, "motor vehicle dealer", "contain bold RETAIL INSTALLMENT CONTRACT legend", [], [], "", "at least 10-point bold", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.duty, "motor vehicle dealer", "state liability insurance coverage excluded", ["liability insurance not included"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [⟨.duty, "motor vehicle dealer", "include statutory notice to buyer", [], [], "", "at least 10-point bold", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1", some 5⟩, [], true⟩,
    ⟨⟨x21, "2/_1/1", some 6⟩, [⟨.permission, "parties", "fill vehicle details and first installment at delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/2", some 7⟩, [⟨.permission, "parties", "insert financing agency name when known", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3", some 8⟩, [], true⟩,
    ⟨⟨x21, "2/_1/3/a", some 9⟩, [⟨.duty, "motor vehicle dealer", "contract must contain cash sale price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/b", some 10⟩, [⟨.duty, "motor vehicle dealer", "contract must contain down payment details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/c", some 11⟩, [⟨.duty, "motor vehicle dealer", "contract must contain difference between price and down payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/d", some 14⟩, [⟨.duty, "motor vehicle dealer", "contract must contain insurance and benefit amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/e", some 15⟩, [⟨.duty, "motor vehicle dealer", "contract must contain official fees amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/f", some 16⟩, [⟨.duty, "motor vehicle dealer", "contract must contain principal balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/g", some 17⟩, [⟨.duty, "motor vehicle dealer", "contract must contain finance charge amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/h", some 18⟩, [⟨.duty, "motor vehicle dealer", "contract must contain time balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/i", some 19⟩, [⟨.duty, "motor vehicle dealer", "contract must contain time sale price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/3/j", some 20⟩, [⟨.duty, "motor vehicle dealer", "contract must contain installment amounts, counts, dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/_1/4", some 21⟩, [⟨.permission, "motor vehicle dealer", "include additional items explaining calculations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s83_530 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.prohibition, "any party", "sign contract containing blank spaces", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.permission, "parties", "insert vehicle info and due date at delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.permission, "parties", "insert financing agency name when known", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s83_540 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "motor vehicle dealer", "deliver or mail signed contract to buyer", [], [], "", "", "", [], ""⟩,
        ⟨.right, "buyer", "cancel contract and receive full refund", [], ["contract copy delivered or vehicle received"], "", "", "", [], ""⟩,
        ⟨.procedure, "motor vehicle dealer", "buyer delivery acknowledgment in 10-point bold", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_560 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.permission, "motor vehicle dealer", "charge agreed finance charge in contract", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_565 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.permission, "motor vehicle dealer", "charge finance charge computed by actuarial method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.permission, "motor vehicle dealer", "provide for other allowed charges or fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.duty, "motor vehicle dealer", "disclose finance charge assuming agreed payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.permission, "contract for mobile home", "allow holder to refuse partial prepayments", ["untimely or unequal to unmatured installments"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c/A", some 5⟩, [], false⟩,
    ⟨⟨x25, "2/c/B", some 6⟩, [], false⟩,
    ⟨⟨x25, "2/d", some 7⟩, [⟨.duty, "motor vehicle dealer", "include required bold notice to buyer", [], [], "", "at least 10-point bold", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/_1", some 8⟩, [], true⟩,
    ⟨⟨x25, "2/_1/1", some 9⟩, [⟨.permission, "parties", "fill vehicle details and first installment at delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/_1/2", some 10⟩, [⟨.permission, "parties", "insert financing agency name when known", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/e", some 11⟩, [⟨.exemption, "retail installment contract", "ORS 83.620 refund credit provisions do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s83_580 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.prohibition, "motor vehicle dealer", "charge automobile insurance exceeding filed rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.prohibition, "motor vehicle dealer", "charge other insurance exceeding insurer rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "dealer or financing agency", "send insurance policy or certificate within 30 days", [], ["ORS 743.377", "buyer selects producer"], "within 30 days of execution", "", "", [], ""⟩,
        ⟨.right, "buyer", "purchase insurance from producer of choice", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "dealer or financing agency", "sending policy optional if buyer selects producer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.duty, "holder of contract", "credit unearned insurance premium refund to last installments", [], ["applied toward similar replacement insurance"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s83_590 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.permission, "holder of contract", "collect delinquency charge on late installment", ["default 10 days or longer", "contract provides"], [], "", "", "", [], ""⟩,
        ⟨.effect, "delinquency charge", "maximum five percent of delinquent installment", [], [], "", "max 5% of delinquent installment", "", [], ""⟩,
        ⟨.permission, "retail installment contract", "provide for reasonable collection costs", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "collection costs", "may include attorney fees, court costs, disbursements", ["referred to non-employee attorney"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_600 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "holder", "provide written statement of payments", ["written request from buyer"], [], "", "", "", [], ""⟩,
        ⟨.duty, "holder", "give written receipt for cash payment", ["payment made in cash"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_610 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "holder", "mail instruments of payment and release", ["full payment", "written demand"], [], "", "", "motor vehicle", [], ""⟩,
        ⟨.effect, "section", "supplements other lien and motor statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_620 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.right, "buyer", "prepay retail installment obligation in full", [], [], "before maturity", "", "", [], ""⟩,
        ⟨.right, "buyer", "receive refund credit upon premature payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.effect, "refund credit amount", "finance charge less min of 10% or $75", [], [], "", "$75", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x30, "1/b/A", some 3⟩, [⟨.effect, "refund credit amount", "finance charge less earned finance charge", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "holder", "apply actuarial method to scheduled payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b/B", some 4⟩, [⟨.effect, "holder", "finance charge less charge to nearest date", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "holder", "apply actuarial method to scheduled payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 5⟩, [⟨.exemption, "holder", "refund credit under $2 need not refund", ["credit less than $2"], [], "", "$2", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 6⟩, [⟨.permission, "holder", "collect charges under ORS 83.590", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s83_630 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.permission, "holder", "extend due date or defer payment", ["agreement with buyer"], [], "", "", "", [], ""⟩,
        ⟨.permission, "holder", "restate installments and collect refinance charges", ["extension or deferment agreed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_635 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "lender", "accept qualifying installment contract for consideration", [], ["ORS chapter 725 lenders"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_650 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.prohibition, "retail installment contract", "require note cutting off defenses against dealer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.effect, "holder in due course rights", "not impaired by violation of subsection 1", [], [], "", "", "", [], ""⟩,
        ⟨.right, "buyer", "sue dealer for loss from violation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "buyer", "join action with other installment claims", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s83_660 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.prohibition, "holder", "enforce arbitrary acceleration without default", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section", "does not prohibit acceleration upon transfer/removal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_670 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "holder", "enforce confession of judgment or wage assignment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.prohibition, "holder", "enforce entry on premises or breach of peace", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.prohibition, "holder", "enforce waiver of illegal repossession/collection acts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.prohibition, "holder", "enforce power of attorney appointing dealer agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 4⟩, [⟨.prohibition, "holder", "enforce dealer liability relief for buyer remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s83_680 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.effect, "waiver of ORS 83.510-83.680", "unenforceable and void", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_710 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x37, "1/a/A", some 2⟩, [⟨.definition, "home solicitation sale", "sale, lease or rental of goods/services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a/B", some 3⟩, [⟨.definition, "home solicitation sale", "seller personally solicits transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a/C", some 4⟩, [⟨.definition, "home solicitation sale", "buyer agreement made away from seller place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 5⟩, [], true⟩,
    ⟨⟨x37, "1/b/A", some 6⟩, [⟨.definition, "telephone solicitation sale", "solicitation conducted by telephone to residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b/B", some 7⟩, [⟨.definition, "telephone solicitation sale", "transaction initiated entirely by seller", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b/C", some 8⟩, [⟨.definition, "telephone solicitation sale", "buyer agreement given over telephone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b/D", some 9⟩, [⟨.definition, "telephone solicitation sale", "no personal contact prior to delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 10⟩, [⟨.definition, "business day", "excludes Saturday, Sunday or legal holiday", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 11⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 12⟩, [⟨.exemption, "revolving charge sale", "home solicitation sale provisions not applicable", [], ["made at residence of buyer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 13⟩, [⟨.exemption, "financial institution activities", "home solicitation sale provisions not applicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/c", some 14⟩, [⟨.exemption, "real property contracts", "home solicitation sale provisions not applicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/d", some 15⟩, [⟨.exemption, "negotiated business establishment sales", "home solicitation sale provisions not applicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/e", some 16⟩, [⟨.exemption, "sales under $25", "home solicitation sale provisions not applicable", [], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/f", some 17⟩, [⟨.exemption, "insurance, farm or vehicle sales", "home solicitation sale provisions not applicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/g", some 18⟩, [⟨.exemption, "fair arts and crafts sales", "home solicitation sale provisions not applicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/h", some 19⟩, [⟨.exemption, "ORS chapter 565 events", "home solicitation sale provisions not applicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/i", some 20⟩, [⟨.exemption, "buyer-requested repair or maintenance home visits", "home solicitation sale provisions not applicable", [], ["subsection 3 applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 21⟩, [⟨.effect, "home solicitation sale provisions", "apply to non-repair goods/services sold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 22⟩, [⟨.effect, "telephone solicitation provisions", "apply only to periodicals at intervals", [], ["newspapers, advertising, free previews"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s83_715 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.prohibition, "buyer and seller", "form enforceable telephone solicitation agreement", [], ["except as provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "seller", "receive signed written contract from buyer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seller", "provide copy of completed contract to buyer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.effect, "nonconforming term or agreement", "void and unenforceable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 3⟩, [⟨.duty, "seller", "include required notice on separate sheet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "_1", some 4⟩, [], true⟩,
    ⟨⟨x38, "_1/1", some 5⟩, [⟨.definition, "required notice terms", "no binding agreement formed by discussions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "_1/2", some 6⟩, [⟨.definition, "required notice terms", "binding agreement requires signed contract received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "_1/3", some 7⟩, [⟨.definition, "required notice terms", "all terms contained in written contract", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s83_720 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.right, "buyer", "cancel home solicitation sale", [], ["subsection 5"], "midnight of third business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.procedure, "buyer", "cancel by written notice to seller", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.effect, "mailed notice of cancellation", "given when deposited in mailbox properly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.procedure, "buyer", "give notice without particular form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5", some 4⟩, [⟨.prohibition, "buyer", "cancel home solicitation emergency sale", ["emergency written waiver", "performance", "non-returnable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/a", some 5⟩, [⟨.procedure, "seller", "make substantial beginning of performance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/b", some 6⟩, [⟨.procedure, "buyer", "be unable to return goods undamaged", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s83_730 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "buyer and seller", "evidence home solicitation by signed writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.duty, "seller", "furnish fully completed copy to buyer", [], [], "at execution", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x40, "1/b/A", some 3⟩, [⟨.duty, "seller", "designate actual signing date as transaction date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b/B", some 4⟩, [⟨.duty, "seller", "include seller name and place of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b/C", some 5⟩, [⟨.duty, "seller", "use sales presentation principal language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b/D", some 6⟩, [⟨.duty, "seller", "include 10-point bold cancellation statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 7⟩, [⟨.duty, "seller", "provide duplicate copy of cancellation notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c/A", some 8⟩, [⟨.duty, "seller", "include seller name in duplicate notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c/B", some 9⟩, [⟨.duty, "seller", "include seller address in duplicate notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c/C", some 10⟩, [⟨.duty, "seller", "include transaction date in duplicate notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c/D", some 11⟩, [⟨.duty, "seller", "include cancellation deadline date in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/d", some 12⟩, [⟨.duty, "seller", "orally inform buyer of right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 13⟩, [⟨.duty, "seller", "provide conspicuous 10-point statutory notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/a", some 16⟩, [], false⟩,
    ⟨⟨x40, "2/b", some 17⟩, [], false⟩,
    ⟨⟨x40, "2/c", some 18⟩, [], false⟩,
    ⟨⟨x40, "2/d", some 19⟩, [], false⟩,
    ⟨⟨x40, "3", some 20⟩, [⟨.permission, "seller", "provide federal rule notice in lieu", ["complies with federal rules and (1)(c)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 22⟩, [⟨.right, "buyer", "cancel by any manner until complied", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 16, some 17, some 18, some 19, some 20, some 22]⟩

noncomputable def c_s83_740 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.duty, "seller", "tender payments and notes to buyer", [], [], "within 10 days of cancellation", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "seller", "tender traded-in goods in good condition", [], [], "", "", "", [], ""⟩,
        ⟨.right, "buyer", "recover trade-in allowance amount", ["seller fails to tender goods"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.right, "buyer", "retain possession of goods and hold lien", [], [], "until seller complies with section", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s83_750 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.duty, "buyer", "tender delivered goods at residence", [], ["ORS 83.740(3)"], "reasonable time upon demand", "", "", [], ""⟩,
        ⟨.right, "buyer", "retain goods without payment", ["seller fails to demand within reasonable time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.duty, "buyer", "take reasonable care of goods", [], [], "before cancellation and reasonable time after", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.prohibition, "seller", "receive compensation for services performed before cancellation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s83_811 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.exemption, "dealer or retail seller", "disclosure provisions do not apply", ["regular transactions", "finance charge or >4 installments"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x43, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x43, "2", some 3⟩, [⟨.definition, "regularly enters into retail transactions", "over 25 transactions, or 5 if dwelling", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "dealer or retail seller", "apply numerical standard to current year", ["standards not met in preceding year"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s83_813 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.exemption, "assignee of retail contract", "disclosure provisions do not apply", ["dealer assignor", "regular credit", "form used"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x44, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x44, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x44, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x44, "2", some 5⟩, [⟨.definition, "regularly extends credit", "over 25 credit extensions, or 5 if dwelling", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "assignee", "apply numerical standard to current year", ["standards not met in preceding year"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s83_820 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "motor vehicle dealer, seller, lessor", "print \"consumer paper\" on face of instrument", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "consumer paper instrument", "not a negotiable instrument under ORS 73", [], ["owned, guaranteed or insured by government"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.effect, "assignee of seller or lessor", "subject to buyer's claims and defenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contrary agreement", "has no force or effect", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assignee liability", "limited to amount owing at assertion", [], ["owned, guaranteed or insured by government"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.exemption, "assignee of consumer paper", "not liable for punitive wrongful repossession damages", ["good faith enforcement of security interest"], [], "", "", "", [], ""⟩,
        ⟨.effect, "dealer's warranty breach", "does not of itself make repossession wrongful", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "4", some 3⟩, [⟨.effect, "assignee lending payoff money", "subject to buyer's claims and defenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assignee payoff liability", "capped at amount that would be owing", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "assignee", "includes similarly related entities and note holders", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s83_850 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], true⟩,
    ⟨⟨x46, "1", some 0⟩, [⟨.definition, "Financing agency, motor vehicle dealer, retail lease, retail lessee and retail lessor", "meanings given in ORS 83.510", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.definition, "Goods", "meaning provided in ORS 83.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [⟨.definition, "Motor vehicle", "ORS 83.510 vehicle for personal, family, household", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 3⟩, [], true⟩,
    ⟨⟨x46, "4/a", some 4⟩, [⟨.definition, "in close connection with sale", "lender controls, is controlled by, under common control", [], ["remote relationship not a factor"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/b", some 5⟩, [⟨.definition, "in close connection with sale", "lender gives commission, rebate or credit", [], ["joint proceeds payment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/c", some 6⟩, [⟨.definition, "in close connection with sale", "lender related by blood or marriage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/d", some 7⟩, [⟨.definition, "in close connection with sale", "seller or dealer directly, materially assists buyer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/e", some 8⟩, [⟨.definition, "in close connection with sale", "seller or dealer prepares loan documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/f", some 9⟩, [⟨.definition, "in close connection with sale", "lender supplies loan documents to seller", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5", some 10⟩, [], true⟩,
    ⟨⟨x46, "5/a", some 11⟩, [⟨.definition, "in close connection with lease", "lessor or agency affiliate of dealer", [], ["remote relationship not a factor"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/b", some 12⟩, [⟨.definition, "in close connection with lease", "lessor or agency gives commission or credit", [], ["payment of lease proceeds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/c", some 13⟩, [⟨.definition, "in close connection with lease", "lessor or agency related by blood, marriage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/d", some 14⟩, [⟨.definition, "in close connection with lease", "dealer directly or materially assists lessee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/e", some 15⟩, [⟨.definition, "in close connection with lease", "dealer prepares documents for lessor or agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/f", some 16⟩, [⟨.definition, "in close connection with lease", "lessor or agency supplies documents to dealer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6", some 17⟩, [⟨.definition, "credit card extension", "not close connection loan", [], ["card issued contemporaneously with credit"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s83_860 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.effect, "lender in close connection", "subject to buyer claims and defenses against seller", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lender liability", "capped at amount owing exclusive unearned interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.effect, "holder of note from lender", "subject to borrower claims and defenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "holder liability", "capped at amount owing exclusive unearned interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.effect, "financing agency funding lease", "subject to lessee claims and defenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "financing agency liability", "capped at amount owing exclusive unearned interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 3⟩, [⟨.effect, "holder of lease obligation", "subject to retail lessee claims and defenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "holder liability", "capped at amount owing exclusive unearned interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s83_875 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [], true⟩,
    ⟨⟨x48, "1", some 0⟩, [⟨.definition, "Goods", "meaning provided in ORS 83.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.definition, "Motor vehicles", "ORS 83.510 vehicle for personal, family, household", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 2⟩, [⟨.definition, "Retail charge agreement", "meaning in ORS 83.010 including revolving charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 3⟩, [⟨.definition, "Retail installment contract or contract", "retail installment contract for vehicles, goods, services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5", some 4⟩, [⟨.definition, "Seller", "includes motor vehicle dealer under ORS 83.510", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6", some 5⟩, [⟨.definition, "Services", "meaning given in ORS 83.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s83_880 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.effect, "retail contract or charge agreement", "constitutes bona fide time sale not loan", ["discloses cash and deferred price", "ORS 83.080"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1", some 0⟩, [], true⟩,
    ⟨⟨x49, "2", some 1⟩, [], true⟩,
    ⟨⟨x49, "3", some 2⟩, [], true⟩,
    ⟨⟨x49, "4", some 3⟩, [], true⟩,
    ⟨⟨x49, "5", some 4⟩, [], true⟩,
    ⟨⟨x49, "6", some 5⟩, [], true⟩,
    ⟨⟨x49, "7", some 6⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s83_885 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.effect, "commercial retail installment contract", "constitutes bona fide time sale not loan", ["discloses cash price and deferred price"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_890 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.duty, "seller intending to transfer contract", "include required transfer notice in contract", [], [], "", "", "at least 8-point on signature side", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [⟨.duty, "seller", "deliver written notice of actual holder", ["transferred to other holder or retained"], [], "within 10 days of decision", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s83_895 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.penalty, "seller violating ORS 83.890", "subject to provisions in ORS 83.170", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s83_990 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [⟨.penalty, "violator of ORS 83.510-83.680", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 1⟩, [⟨.penalty, "willful violator of specified sections", "barred from recovering charges on contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 2⟩, [⟨.exemption, "seller or holder", "not subject to penalty", ["failure corrected within 10 days of notice"], [], "within 10 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "4", some 5⟩, [⟨.penalty, "willful violator of ORS 83.010-83.190", "Class B misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "order or injunction violation", "prima facie proof of willful violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "5", some 6⟩, [⟨.penalty, "violator of ORS 83.710-83.750", "unlawful practice under ORS 646.608", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s83_010, c_s83_020, c_s83_030, c_s83_040, c_s83_050, c_s83_060, c_s83_070, c_s83_080, c_s83_090, c_s83_095, c_s83_100, c_s83_110, c_s83_120, c_s83_130, c_s83_140, c_s83_150, c_s83_160, c_s83_170, c_s83_180, c_s83_190, c_s83_510, c_s83_520, c_s83_530, c_s83_540, c_s83_560, c_s83_565, c_s83_580, c_s83_590, c_s83_600, c_s83_610, c_s83_620, c_s83_630, c_s83_635, c_s83_650, c_s83_660, c_s83_670, c_s83_680, c_s83_710, c_s83_715, c_s83_720, c_s83_730, c_s83_740, c_s83_750, c_s83_811, c_s83_813, c_s83_820, c_s83_850, c_s83_860, c_s83_875, c_s83_880, c_s83_885, c_s83_890, c_s83_895, c_s83_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s83_010, c_s83_020, c_s83_030, c_s83_040, c_s83_050, c_s83_060, c_s83_070, c_s83_080, c_s83_090, c_s83_095, c_s83_100, c_s83_110, c_s83_120, c_s83_130, c_s83_140, c_s83_150, c_s83_160, c_s83_170, c_s83_180, c_s83_190, c_s83_510, c_s83_520, c_s83_530, c_s83_540, c_s83_560, c_s83_565, c_s83_580, c_s83_590, c_s83_600, c_s83_610, c_s83_620, c_s83_630, c_s83_635, c_s83_650, c_s83_660, c_s83_670, c_s83_680, c_s83_710, c_s83_715, c_s83_720, c_s83_730, c_s83_740, c_s83_750, c_s83_811, c_s83_813, c_s83_820, c_s83_850, c_s83_860, c_s83_875, c_s83_880, c_s83_885, c_s83_890, c_s83_895, c_s83_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T83.N0
