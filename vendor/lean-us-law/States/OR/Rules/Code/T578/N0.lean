import UsLaw.Kernel.Norm
import States.OR.Code.T578.S0

namespace States.OR.Rules.Code.T578.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T578.«s578.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T578.«s578.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T578.«s578.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T578.«s578.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T578.«s578.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T578.«s578.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T578.«s578.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T578.«s578.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T578.«s578.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T578.«s578.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T578.«s578.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T578.«s578.105»
noncomputable abbrev x12 : Sec := States.OR.Code.T578.«s578.110»
noncomputable abbrev x13 : Sec := States.OR.Code.T578.«s578.120»
noncomputable abbrev x14 : Sec := States.OR.Code.T578.«s578.130»
noncomputable abbrev x15 : Sec := States.OR.Code.T578.«s578.135»
noncomputable abbrev x16 : Sec := States.OR.Code.T578.«s578.151»
noncomputable abbrev x17 : Sec := States.OR.Code.T578.«s578.155»
noncomputable abbrev x18 : Sec := States.OR.Code.T578.«s578.160»
noncomputable abbrev x19 : Sec := States.OR.Code.T578.«s578.170»
noncomputable abbrev x20 : Sec := States.OR.Code.T578.«s578.181»
noncomputable abbrev x21 : Sec := States.OR.Code.T578.«s578.190»
noncomputable abbrev x22 : Sec := States.OR.Code.T578.«s578.211»
noncomputable abbrev x23 : Sec := States.OR.Code.T578.«s578.216»
noncomputable abbrev x24 : Sec := States.OR.Code.T578.«s578.221»
noncomputable abbrev x25 : Sec := States.OR.Code.T578.«s578.251»
noncomputable abbrev x26 : Sec := States.OR.Code.T578.«s578.255»
noncomputable abbrev x27 : Sec := States.OR.Code.T578.«s578.260»
noncomputable abbrev x28 : Sec := States.OR.Code.T578.«s578.990»

noncomputable def c_s578_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "commercial channels", "sale of grain for specified uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "commission", "Oregon Wheat Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "director", "Director of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "first purchaser", "buyer of grain in first instance or lienholder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "grain", "specified grains and standard cereal grains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [], true⟩,
    ⟨⟨x0, "6/a", some 6⟩, [⟨.definition, "producer", "landowner personally engaged in growing grain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 7⟩, [⟨.definition, "producer", "tenant personally engaged in growing grain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/c", some 8⟩, [⟨.definition, "producer", "owner and tenant jointly growing grain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/d", some 9⟩, [⟨.definition, "producer", "any other person or entity growing grain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 10⟩, [⟨.definition, "sale", "includes post-harvest pledge or mortgage of grain", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s578_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "Oregon natural resources be protected and developed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "growing grain contributes to Oregon economic welfare", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "additional grain markets necessary for surplus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.purpose, "Legislative Assembly", "promote public health and welfare through industry", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s578_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "State Department of Agriculture", "monitor practices used by commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "State Department of Agriculture", "promote cooperation among agricultural commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "State Department of Agriculture", "carry out assigned organizational procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.duty, "State Department of Agriculture", "review budgets submitted to director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.power, "State Department of Agriculture", "adopt rules to carry out chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 6⟩, [⟨.duty, "State Department of Agriculture", "review plans and projects recommended by commission", [], ["ORS 578.216"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 7⟩, [⟨.effect, "plan or project information", "must be factual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 8⟩, [⟨.effect, "plan or project information", "must not be disparaging to commodities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 9⟩, [⟨.effect, "plan or project information", "must be consistent with chapter purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s578_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "creates Oregon Wheat Commission", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of Agriculture", "appoint 6 to 8 voting commission members", [], [], "", "6 to 8 members; 4-year term", "", [], ""⟩,
        ⟨.duty, "Director of Agriculture", "appoint one member from public", [], ["ORS 578.216"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Oregon Wheat Commission", "create up to two additional voting positions", [], [], "", "up to 2 positions", "", [], ""⟩,
        ⟨.duty, "Director of Agriculture", "appoint representative of wheat industry", [], [], "", "2-year term", "", [], ""⟩,
        ⟨.prohibition, "member appointed under subsection (2)", "serve more than four terms", [], [], "", "maximum 4 terms", "", [], ""⟩,
        ⟨.power, "Oregon Wheat Commission", "eliminate created member position by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.duty, "Director of Agriculture", "make applications available to wheat grower organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.duty, "Director of Agriculture", "consider rankings and recommendations of organizations", [], [], "prior to making appointments", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.effect, "Director of Agriculture and Dean", "nonvoting members of commission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s578_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Director of Agriculture", "select voting members based on qualification criteria", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "voting members under ORS 578.030(1)", "be US citizens residing in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "nonpublic members under ORS 578.030(1)", "engaged in growing wheat for five years", [], [], "5 years prior to appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.duty, "Columbia Basin members", "reside and farm in specified Columbia Basin", [], [], "", "at least 3 members", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.duty, "eastern member", "reside and farm east of Cascade summit", [], [], "", "at least 1 member", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [⟨.duty, "western member", "reside and farm west of Cascade summit", [], [], "", "at least 1 member", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.duty, "public member", "not associated with production or handling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 6⟩, [⟨.duty, "member added under ORS 578.030(2)", "be owner or employee of handling business", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s578_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Director of Agriculture", "immediately declare member position vacant", ["appointed member ceases to qualify"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s578_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1/a", some 1⟩, [⟨.power, "Director of Agriculture", "remove member for neglect or misconduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.power, "Director of Agriculture", "remove member only after charges and hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Agriculture", "serve charges and notice 10 days before", [], [], "at least 10 days before hearing", "", "", [], ""⟩,
        ⟨.right, "member", "be represented by counsel and present evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.duty, "Director of Agriculture", "send removal notice under ORS 183.415", ["cause found after public hearing"], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of Agriculture", "issue order removing member", ["no contested hearing requested or cause found"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Agriculture", "file charges, records, and order with Secretary", [], [], "when order becomes final", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 4⟩, [⟨.power, "Oregon Wheat Commission", "adopt rules establishing member daily payment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "payment amount", "may exceed but not be less than statute", [], [], "", "", "ORS 292.495 (1)", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 5⟩, [⟨.right, "members, officers, employees", "receive actual and necessary expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Wheat Commission", "adopt uniform and reasonable expense rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s578_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "Oregon Wheat Commission", "elect chairperson, vice chairperson and secretary-treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s578_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Oregon Wheat Commission", "meet regularly at least four times yearly", [], [], "", "4 times yearly", "", [], ""⟩,
        ⟨.power, "chairperson", "call special meetings at any time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.permission, "Oregon Wheat Commission", "participate in meetings outside state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s578_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Oregon Wheat Commission", "establish policies accomplishing chapter purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.power, "Oregon Wheat Commission", "conduct research, education and publicity campaign", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.power, "Oregon Wheat Commission", "lease, purchase or own property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.power, "Oregon Wheat Commission", "adopt per diem and expense rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.power, "Oregon Wheat Commission", "find new grain and product markets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [⟨.power, "Oregon Wheat Commission", "publicize information on value of grains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f", some 7⟩, [⟨.power, "Oregon Wheat Commission", "encourage widespread use of Oregon grains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/g", some 8⟩, [⟨.power, "Oregon Wheat Commission", "investigate problems of Oregon grain producers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/h", some 9⟩, [⟨.power, "Oregon Wheat Commission", "stabilize and protect grain industry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/i", some 10⟩, [⟨.power, "Oregon Wheat Commission", "levy assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 11⟩, [⟨.power, "Oregon Wheat Commission", "exercise commodity commission powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s578_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.permission, "Oregon Wheat Commission", "accept grants, donations and gifts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s578_105 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "intellectual property", "patents, copyrights, trademarks, inventions, discoveries, processes, ideas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Oregon Wheat Commission", "develop intellectual property relating to grain", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Wheat Commission", "contract, own, manage, dispose intellectual property", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Wheat Commission", "adopt intellectual property rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "Oregon Wheat Commission", "deposit intellectual property moneys into account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s578_110 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "administrator and authorized persons", "file fidelity bond or letter of credit", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Wheat Commission", "pay cost of bond or letter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s578_120 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Oregon Wheat Commission", "appoint administrator", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "administrator", "unclassified employee serving at commission pleasure", ["administrator is commission employee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "administrator", "nonvoting member of commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "administrator", "prepare plans and general program immediately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.duty, "Oregon Wheat Commission", "compensate administrator in fixed amount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s578_130 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Oregon Wheat Commission", "establish and maintain office within state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s578_135 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.exemption, "Oregon Wheat Commission employees", "state personnel compensation plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.exemption, "Oregon Wheat Commission", "using DAS-furnished office space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "charge supervisory assessment or fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "establish assessment or fee by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s578_151 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Oregon Wheat Commission", "adopt budget and submit financial statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "Oregon Wheat Commission", "expend moneys under statutory provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s578_155 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "collector of assessment moneys", "pay to authorized agent; deposit promptly", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Oregon Wheat Commission", "invest collected moneys", ["approved by Director", "u:subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.effect, "investments", "limited to ORS 294.035 investments", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.effect, "investments", "subject to maturity limitations", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.effect, "investments", "subject to conduct prohibitions", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 5⟩, [⟨.power, "Oregon Wheat Commission", "invest in ORS 294.805 investment pool", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "commission", "public corporation under ORS 294.805-294.895", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "secretary-treasurer", "local government official under ORS 294.805-294.895", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 6⟩, [⟨.effect, "earned interest", "available to commission per budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 7⟩, [⟨.prohibition, "any person", "withdraw moneys without commission order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "secretary-treasurer", "keep written records for each check", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s578_160 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "ORS 576.307", "applicable to Oregon Wheat Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.permission, "Oregon Wheat Commission", "furnish services, facilities and materials", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s578_170 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.exemption, "Oregon Wheat Commission", "specified financial administration laws", [], ["otherwise provided in this chapter"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s578_181 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "Oregon Wheat Commission", "cancel uncollectible assessment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subsequent debt collection", "governed by ORS 293.245", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s578_190 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "Oregon Wheat Commission", "keep books, records and accounts open", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s578_211 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "Oregon Wheat Commission", "assess, levy and collect grain assessment", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon Wheat Commission", "apply assessment to prior transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.power, "Oregon Wheat Commission", "assess, levy and collect differential assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.exemption, "casual sales directly to consumer", "assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.power, "Oregon Wheat Commission", "define and regulate handling, processing, sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 5⟩, [⟨.duty, "Oregon Wheat Commission", "assess and levy assessment to producer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Oregon Wheat Commission", "owner of collected assessment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessment collector", "hold in trust and remit assessment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assessment", "deducted regardless of grain storage state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [⟨.duty, "lienholder possessing grain", "deduct assessment from claim proceeds", ["grain pledged or mortgaged"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 7⟩, [⟨.power, "Oregon Wheat Commission", "assess, levy and collect from first-purchaser", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 8⟩, [⟨.right, "person paying incorrect assessment", "apply for refund within 60 days", [], [], "within 60 days after payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 9⟩, [⟨.effect, "assessment", "lien on grain with specified priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 10⟩, [⟨.power, "Oregon Wheat Commission", "establish exemptions from assessment by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7/a", some 11⟩, [], true⟩,
    ⟨⟨x22, "7/b", some 12⟩, [], true⟩,
    ⟨⟨x22, "7/c", some 13⟩, [], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s578_216 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Oregon Wheat Commission", "adopt rules authorizing assessment refunds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.exemption, "recommended plans and projects", "Department review under ORS 578.025 (2)", ["refund covers promotion assessment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.power, "Oregon Wheat Commission", "vote to eliminate public member position", ["refund covers promotion assessment"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s578_221 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "producer", "report sales and pay assessment directly", ["first purchaser out-of-state or government", "u:first purchaser remits voluntarily"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "producer", "report sales and pay assessment directly", ["producer handles or processes grain", "u:first purchaser remits voluntarily"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s578_251 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "person paying assessment", "keep records under ORS 576.351", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "commission or authorized person", "inspect, audit, subpoena and charge costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s578_255 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.penalty, "person delaying transmittal", "ten percent penalty plus monthly interest", [], [], "", "10% plus 1.5% monthly", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "Oregon Wheat Commission", "waive penalty and interest for cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "Oregon Wheat Commission", "establish penalty or interest rate", ["collected under federal marketing order"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s578_260 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.penalty, "person failing to relinquish moneys", "twice amount of unrelinquished moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.power, "Oregon Wheat Commission", "commence civil action or seek remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.penalty, "directors and officers", "personally liable for unremitted corporate moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.duty, "court", "award commission costs and attorney fees", ["commission obtains favorable judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.prohibition, "Oregon Wheat Commission", "collect deducted amounts from assessed person", [], ["payer and collector related businesses"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s578_990 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.penalty, "violator of chapter", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s578_010, c_s578_020, c_s578_025, c_s578_030, c_s578_040, c_s578_045, c_s578_060, c_s578_070, c_s578_080, c_s578_090, c_s578_100, c_s578_105, c_s578_110, c_s578_120, c_s578_130, c_s578_135, c_s578_151, c_s578_155, c_s578_160, c_s578_170, c_s578_181, c_s578_190, c_s578_211, c_s578_216, c_s578_221, c_s578_251, c_s578_255, c_s578_260, c_s578_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s578_010, c_s578_020, c_s578_025, c_s578_030, c_s578_040, c_s578_045, c_s578_060, c_s578_070, c_s578_080, c_s578_090, c_s578_100, c_s578_105, c_s578_110, c_s578_120, c_s578_130, c_s578_135, c_s578_151, c_s578_155, c_s578_160, c_s578_170, c_s578_181, c_s578_190, c_s578_211, c_s578_216, c_s578_221, c_s578_251, c_s578_255, c_s578_260, c_s578_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T578.N0
