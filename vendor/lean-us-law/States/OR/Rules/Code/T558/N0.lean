import UsLaw.Kernel.Norm
import States.OR.Code.T558.S0

namespace States.OR.Rules.Code.T558.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T558.«s558.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T558.«s558.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T558.«s558.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T558.«s558.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T558.«s558.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T558.«s558.052»
noncomputable abbrev x6 : Sec := States.OR.Code.T558.«s558.053»
noncomputable abbrev x7 : Sec := States.OR.Code.T558.«s558.054»
noncomputable abbrev x8 : Sec := States.OR.Code.T558.«s558.055»
noncomputable abbrev x9 : Sec := States.OR.Code.T558.«s558.060»
noncomputable abbrev x10 : Sec := States.OR.Code.T558.«s558.066»
noncomputable abbrev x11 : Sec := States.OR.Code.T558.«s558.080»
noncomputable abbrev x12 : Sec := States.OR.Code.T558.«s558.090»
noncomputable abbrev x13 : Sec := States.OR.Code.T558.«s558.100»
noncomputable abbrev x14 : Sec := States.OR.Code.T558.«s558.110»
noncomputable abbrev x15 : Sec := States.OR.Code.T558.«s558.120»
noncomputable abbrev x16 : Sec := States.OR.Code.T558.«s558.135»
noncomputable abbrev x17 : Sec := States.OR.Code.T558.«s558.140»
noncomputable abbrev x18 : Sec := States.OR.Code.T558.«s558.200»
noncomputable abbrev x19 : Sec := States.OR.Code.T558.«s558.203»
noncomputable abbrev x20 : Sec := States.OR.Code.T558.«s558.210»
noncomputable abbrev x21 : Sec := States.OR.Code.T558.«s558.235»
noncomputable abbrev x22 : Sec := States.OR.Code.T558.«s558.300»
noncomputable abbrev x23 : Sec := States.OR.Code.T558.«s558.310»
noncomputable abbrev x24 : Sec := States.OR.Code.T558.«s558.315»
noncomputable abbrev x25 : Sec := States.OR.Code.T558.«s558.320»
noncomputable abbrev x26 : Sec := States.OR.Code.T558.«s558.325»
noncomputable abbrev x27 : Sec := States.OR.Code.T558.«s558.340»
noncomputable abbrev x28 : Sec := States.OR.Code.T558.«s558.345»
noncomputable abbrev x29 : Sec := States.OR.Code.T558.«s558.350»
noncomputable abbrev x30 : Sec := States.OR.Code.T558.«s558.355»
noncomputable abbrev x31 : Sec := States.OR.Code.T558.«s558.360»
noncomputable abbrev x32 : Sec := States.OR.Code.T558.«s558.365»
noncomputable abbrev x33 : Sec := States.OR.Code.T558.«s558.400»
noncomputable abbrev x34 : Sec := States.OR.Code.T558.«s558.410»
noncomputable abbrev x35 : Sec := States.OR.Code.T558.«s558.415»
noncomputable abbrev x36 : Sec := States.OR.Code.T558.«s558.430»
noncomputable abbrev x37 : Sec := States.OR.Code.T558.«s558.440»
noncomputable abbrev x38 : Sec := States.OR.Code.T558.«s558.990»

noncomputable def c_s558_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Person", "includes public or private corporation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s558_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "ORS 558.010 to 558.140", "promote public health safety and welfare", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "person", "cause or prevent precipitation artificially", [], ["license secured from department"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "applicant", "file license application with department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "applicant", "set forth applicant name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "applicant", "set forth applicant qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "applicant", "set forth beneficiary name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "applicant", "set forth nature object benefit of operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "applicant", "set forth equipment materials to use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.duty, "applicant", "set forth required pertinent information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 7⟩, [⟨.duty, "applicant", "accompany application with fee and proof", [], [], "", "$100 fee", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s558_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "department", "issue license without proof of responsibility", [], [], "", "$100000; $300000; $300000", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.permission, "applicant", "give proof by insurance bond letter deposit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s558_052 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "bond", "be in amount required by 558.050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "bond", "be approved by court judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "bond", "require 10 days notice for cancellation", [], [], "", "10 days", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 4⟩, [⟨.permission, "applicant", "provide bond by surety company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 5⟩, [⟨.permission, "applicant", "provide bond by two resident owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [⟨.duty, "bond", "contain schedule of sureties real property", ["provided by real property owners"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 7⟩, [⟨.duty, "bond", "condition payment of limits under 558.050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 8⟩, [⟨.duty, "bond", "condition payment of judgments under 558.050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 9⟩, [⟨.duty, "bond", "satisfy departmental rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s558_053 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.right, "judgment creditor", "bring action against bond surety", ["judgment unsettled after 60 days"], [], "60 days after final judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.effect, "judgment", "satisfied by payments credited up to limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.effect, "judgment", "satisfied when rendered for less and paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.effect, "judgment", "satisfied upon compromise settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 5⟩, [⟨.effect, "judgment", "satisfied when discharged in bankruptcy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s558_054 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.permission, "person", "deposit cash to meet responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.permission, "person", "deposit US or state general obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.permission, "person", "deposit insured certificates of deposit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.permission, "person", "deposit combination of authorized cash instruments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 5⟩, [⟨.duty, "department", "hold deposit under designated rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "deliver deposit to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "receive and hold deposit subject to order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "depositor", "reimburse State Treasurer expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 7⟩, [⟨.power, "department", "authorize treasurer use to satisfy execution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 8⟩, [⟨.power, "department", "authorize treasurer release to depositor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 9⟩, [⟨.exemption, "deposited cash or instruments", "not subject to attachment or execution", [], ["qualifying judgment against depositor"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 10⟩, [⟨.duty, "department", "issue certificate evidencing deposit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s558_055 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "department", "fix time place for hearing on application", [], [], "", "", "in county seat", [], ""⟩,
        ⟨.duty, "department", "notify applicant of hearing in sufficient time", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_060 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "department", "act within 30 days", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "department", "find applicant is qualified before issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "department", "find operation could benefit resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "department", "find operation not injurious to health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.right, "licensee", "conduct described operations for one year", [], [], "", "1 year", "", [], ""⟩,
        ⟨.effect, "unauthorized operation", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 5⟩, [⟨.permission, "licensee", "renew license annually for fee", [], [], "", "$50 fee", "", [], ""⟩,
        ⟨.duty, "department", "conduct hearing on renewal application", ["proposed change or adverse effect found"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s558_066 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.exemption, "governmental entities and agents", "exempt from ORS 558.010 to 558.140", [], [], "", "", "weather modification at airport only", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_080 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "hearing notice", "set forth applicant name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "hearing notice", "set forth beneficiary name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "hearing notice", "set forth nature object description of operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.duty, "hearing notice", "set forth equipment and materials used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.duty, "hearing notice", "set forth area and approximate time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.duty, "hearing notice", "set forth advance affected area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.duty, "hearing notice", "set forth time and place of hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s558_090 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "applicant", "publish hearing notice weekly for two weeks", [], [], "", "", "in county newspaper", [], ""⟩,
        ⟨.procedure, "applicant", "publish last notice 3 to 10 days", [], [], "3 to 10 days before hearing", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_100 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "applicant", "file proof of publication at hearing", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "applicant", "file copy of notice with publisher affidavit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_110 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "licensee", "keep and maintain record of operations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "report operations record to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.right, "public", "examine department records and licensee reports", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s558_120 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "department", "grant emergency license without hearing notice", ["aid in fire fog or emergency"], ["ORS 558.055 and 558.080 to 558.100"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_135 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "department", "accord hearing opportunity under ORS chapter 183", ["refusal revocation or suspension proposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.procedure, "department", "rulemake conduct hearings issue orders under 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s558_140 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.appropriation, "State Department of Agriculture", "continuously appropriates moneys received under 558.010-558.140", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_200 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.definition, "county court", "includes board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_203 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.effect, "ORS chapter 255", "governs nomination and election of commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.effect, "ORS chapter 255", "governs conduct of district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.power, "electors of district", "exercise initiative and referendum powers", [], [], "", "", "ORS 255.135 to 255.205", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s558_210 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.establishment, "designated area", "incorporate as weather modification district", ["bordering Columbia River", "population under 21000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.establishment, "designated area", "incorporate to prevent natural precipitation", ["bordering Columbia River", "population under 21000"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s558_235 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "county court", "treat forestlands as benefited or include", [], ["owner petitions for inclusion"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_300 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "district", "contract, hold property, sue and be sued", [], [], "after date of formation", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_310 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "weather modification district", "own or operate weather modification equipment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "weather modification district", "hire licensed person for weather modification", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_315 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "weather modification district", "adopt rules concerning district property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_320 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "weather modification district", "obtain liability insurance coverage", [], [], "within 60 days after formation election", "at least $500000 each", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_325 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "weather modification districts", "enter cooperative agreements for joint facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_340 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "district", "assess levy and collect taxes yearly", [], [], "", "up to 0.25 percent real market value", "", [], ""⟩,
        ⟨.duty, "district", "apply proceeds to statutory purposes and retirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "district", "levy and return taxes yearly by deadline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "county officer", "collect and turn over district taxes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officer", "extend levy as city taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.effect, "property", "subject to sale for unpaid district taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.duty, "district", "file boundary change with assessor and department", [], [], "", "", "under ORS 308.225", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s558_345 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "custodian of taxes", "turn taxes over to subsequent organization", ["area embraced in subsequent organization"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "custodian of taxes", "refund taxes collected from non-embraced territory", ["subsequent organization embraces partial territory"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "custodian of taxes", "refund taxes collected to taxpayers", ["no subsequent organization created within two years"], [], "within two years of judgment", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s558_350 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "weather modification district", "establish employees retirement system", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commissioners", "enter and modify retirement agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.permission, "retirement plan", "measure benefits by rendered services", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "retirement plan", "provide minimum service and age limits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s558_355 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "district", "budget payment for level premium costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "district", "budget payment for computed service costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s558_360 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "district", "collect necessary salary percentage from employee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_365 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.prohibition, "district", "fund retirement benefits for non-employees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_400 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "board of commissioners", "exercise power and authority of district", [], ["otherwise provided"], "", "up to 5 commissioners", "", [], ""⟩,
        ⟨.duty, "commissioner", "be elector registered in district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "commissioner term", "serve for four-year terms", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.procedure, "highest-voted commissioners", "meet, organize, and subscribe oath", [], [], "within 10 days after order", "", "", [], ""⟩,
        ⟨.duty, "highest-voted commissioners", "determine term lengths by lot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/a", some 2⟩, [⟨.effect, "odd number of commissioners", "majority term expires June 30 post-first; minority post-second", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 3⟩, [⟨.effect, "even number of commissioners", "equal groups expiring June 30 post-first and post-second", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [⟨.duty, "board of commissioners", "fill board vacancy under ORS 198.320", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s558_410 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "commissioners", "hold meetings at determined time/place", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioners", "meetings must be open to public", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioners", "hold at least one monthly meeting", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commissioners", "hold special meetings under made rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "commissioners", "choose chairperson, secretary, and treasurer", [], [], "at organization", "", "", [], ""⟩,
        ⟨.effect, "officers", "hold office until July regular meeting", [], [], "", "", "", [], ""⟩,
        ⟨.power, "officers", "exercise usual powers of positions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of commissioners", "constitute a quorum", [], [], "", "", "", [], ""⟩,
        ⟨.power, "any other commissioner", "preside at meeting if chairperson absent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.power, "commissioners", "employ personnel at just remuneration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.power, "commissioners", "provide employee life insurance and retirement", ["insurer licensed in Oregon"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s558_415 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.purpose, "this section", "establishes procedure to increase commissioners", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "electors", "decide increase proposition by election", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "submit proposition at next election", ["petition filed under section"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "prepare, circulate, file petition under ORS 255.135-255.205", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.right, "electors", "be nominated for additional positions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "electors", "vote for candidates for additional positions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 3⟩, [⟨.effect, "one additional commissioner", "term expires June 30 under formula", ["proposition approved by electors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 4⟩, [⟨.duty, "newly elected commissioners", "determine term lengths by lot", ["proposition approved", "multiple elected"], [], "at first regular board meeting", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s558_430 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "commissioners", "deposit district moneys in designated banks", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "bank or commissioners", "withdraw moneys without vote and checks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer and chairperson", "sign and countersign withdrawal checks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "keep check receipts or vouchers on file", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "chairperson, secretary, and treasurer", "make and file annual reports", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "publish annual itemized statement in newspaper", [], [], "", "at least once yearly", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.duty, "commissioners", "enter proceedings at large in record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "preserve papers; keep open for inspection", [], [], "", "", "office of county clerk", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s558_440 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.power, "commissioners", "call special election of district electors", [], [], "at any regular board meeting", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s558_990 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.penalty, "violator of ORS 558.010-558.140", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s558_010, c_s558_020, c_s558_030, c_s558_040, c_s558_050, c_s558_052, c_s558_053, c_s558_054, c_s558_055, c_s558_060, c_s558_066, c_s558_080, c_s558_090, c_s558_100, c_s558_110, c_s558_120, c_s558_135, c_s558_140, c_s558_200, c_s558_203, c_s558_210, c_s558_235, c_s558_300, c_s558_310, c_s558_315, c_s558_320, c_s558_325, c_s558_340, c_s558_345, c_s558_350, c_s558_355, c_s558_360, c_s558_365, c_s558_400, c_s558_410, c_s558_415, c_s558_430, c_s558_440, c_s558_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s558_010, c_s558_020, c_s558_030, c_s558_040, c_s558_050, c_s558_052, c_s558_053, c_s558_054, c_s558_055, c_s558_060, c_s558_066, c_s558_080, c_s558_090, c_s558_100, c_s558_110, c_s558_120, c_s558_135, c_s558_140, c_s558_200, c_s558_203, c_s558_210, c_s558_235, c_s558_300, c_s558_310, c_s558_315, c_s558_320, c_s558_325, c_s558_340, c_s558_345, c_s558_350, c_s558_355, c_s558_360, c_s558_365, c_s558_400, c_s558_410, c_s558_415, c_s558_430, c_s558_440, c_s558_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T558.N0
