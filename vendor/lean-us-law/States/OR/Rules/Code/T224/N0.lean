import UsLaw.Kernel.Norm
import States.OR.Code.T224.S0

namespace States.OR.Rules.Code.T224.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T224.«s224.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T224.«s224.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T224.«s224.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T224.«s224.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T224.«s224.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T224.«s224.065»
noncomputable abbrev x6 : Sec := States.OR.Code.T224.«s224.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T224.«s224.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T224.«s224.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T224.«s224.110»
noncomputable abbrev x10 : Sec := States.OR.Code.T224.«s224.120»
noncomputable abbrev x11 : Sec := States.OR.Code.T224.«s224.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T224.«s224.140»
noncomputable abbrev x13 : Sec := States.OR.Code.T224.«s224.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T224.«s224.160»
noncomputable abbrev x15 : Sec := States.OR.Code.T224.«s224.170»
noncomputable abbrev x16 : Sec := States.OR.Code.T224.«s224.232»
noncomputable abbrev x17 : Sec := States.OR.Code.T224.«s224.270»
noncomputable abbrev x18 : Sec := States.OR.Code.T224.«s224.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T224.«s224.320»
noncomputable abbrev x20 : Sec := States.OR.Code.T224.«s224.330»
noncomputable abbrev x21 : Sec := States.OR.Code.T224.«s224.340»
noncomputable abbrev x22 : Sec := States.OR.Code.T224.«s224.350»
noncomputable abbrev x23 : Sec := States.OR.Code.T224.«s224.370»
noncomputable abbrev x24 : Sec := States.OR.Code.T224.«s224.380»
noncomputable abbrev x25 : Sec := States.OR.Code.T224.«s224.390»
noncomputable abbrev x26 : Sec := States.OR.Code.T224.«s224.400»
noncomputable abbrev x27 : Sec := States.OR.Code.T224.«s224.410»
noncomputable abbrev x28 : Sec := States.OR.Code.T224.«s224.420»
noncomputable abbrev x29 : Sec := States.OR.Code.T224.«s224.450»
noncomputable abbrev x30 : Sec := States.OR.Code.T224.«s224.510»

noncomputable def c_s224_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "City", "incorporated city or town", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Council", "council or municipal authority of city", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s224_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "city", "acquire extraterritorial rights for sewer construction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "provide for proper construction and disposal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "city", "divert waterways, alter water flow, dam channels", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city", "take vested rights without agreement or condemnation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "council", "make and collect benefit assessments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.right, "owners of property outside city", "have like notices, remonstrances and rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_065 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.right, "owners of assessed property", "seek review under ORS 34.010-34.100", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "judgment transcript", "filed with official and entered in records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment transcript", "constitutes assessment and bears interest", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "official", "need not enter transcript", ["judgment equals assessment"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "assessment against extraterritorial property", "be a lien before certified transcript filed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filed assessment", "superior lien against property except general taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "clerk or officer", "record and index transcript in mortgage records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "issuance of writ of review", "does not prevent recording and indexing", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county officer", "record and index second transcript after review", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "second transcript", "has force of first transcript", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "city", "enforce liens by property sale or foreclosure", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.procedure, "city official", "make and record duplicate certificate of sale", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "city official", "record certificate of redemption or deed issuance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "city", "assess property in organized drainage district", [], ["owner or district officers consent"], "", "", "", [], ""⟩,
        ⟨.power, "city", "assess connected property especially benefited", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_140 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "city", "enact and enforce extraterritorial sewer ordinances", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "construct extensions, laterals and branches", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "city", "obtain federal financial aid for construction", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_160 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "city", "make temporary loans or advances from fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "refund loan from collected local assessment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "borrow funds and issue certificates of indebtedness", ["city lacks adequate funds"], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "pay certificates only from local assessments", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rate of interest on certificates", "maximum six percent per annum", [], [], "", "6 percent", "", [], ""⟩,
        ⟨.prohibition, "city", "borrow more than necessary for construction", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_170 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "city charter curative provisions", "apply to property without city limits", [], [], "", "", "", [], ""⟩,
        ⟨.right, "owners of extraterritorial property", "like rights of objection, remonstrance, hearing", [], [], "", "", "", [], ""⟩,
        ⟨.right, "owners of extraterritorial property", "circuit court review of reassessment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_232 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "governing body of municipality", "refer sewer facilities question to electors", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body of municipality", "issue bonds for authorized facilities", ["majority approval of electors"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "governing body of municipality", "set aside service charges for sinking fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "governing body of municipality", "refer bond issue question to electors", ["Environmental Quality Commission order entered"], [], "within one year of final order", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.power, "Environmental Quality Commission", "apply to circuit court to compel election", [], [], "if election not called within 8 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [⟨.power, "Environmental Quality Commission", "apply for court order to issue bonds", ["electors do not approve bond issue"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a/A", some 5⟩, [], true⟩,
    ⟨⟨x16, "4/a/B", some 6⟩, [], true⟩,
    ⟨⟨x16, "4/b", some 7⟩, [⟨.duty, "court", "order bonds issued without elector approval", ["court finds facilities necessary to health"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b/A", some 8⟩, [], true⟩,
    ⟨⟨x16, "4/b/B", some 9⟩, [], true⟩,
    ⟨⟨x16, "5", some 10⟩, [⟨.procedure, "court", "advance proceeding on docket for immediate hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s224_270 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "prior proceedings, elections and bonds", "validated", [], [], "", "", "cities under 100,000 population", [], ""⟩,
        ⟨.power, "governing body of municipality", "adopt sewer plans, specifications and estimates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "Municipality", "incorporated city or town under 3,501 inhabitants", [], [], "", "not more than 3,500", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "Sewerage system", "sewage treatment facilities, mains and appurtenances", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s224_320 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.right, "certified municipalities needing systems", "apply to State Treasurer for financing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Environmental Quality Commission", "furnish list of municipalities needing facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_330 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.prohibition, "municipality", "apply to State Treasurer for financing", [], ["subsections 1 and 2 satisfied"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "municipality", "submit engineer plans, specifications and cost estimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "municipality", "submit proposed plan for liquidating indebtedness", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s224_340 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "State Treasurer", "determine dates, form, terms and prices of bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_350 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "State Treasurer", "judge investment in project and priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "State Treasurer", "enlist technical services of state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.power, "State Treasurer", "purchase municipal sewerage or water system bonds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "agree with municipality on net revenue allocation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "purchase sanitary district sewerage bonds", ["indebtedness within district not exceeding 12-1/2%"], [], "", "12-1/2 percent", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.power, "State Treasurer", "authorize reservation of right to redeem bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.power, "State Treasurer", "authorize three-year deferment of interest payments", [], [], "period not exceeding three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 5⟩, [⟨.power, "State Treasurer", "adopt rules specifying application procedure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s224_370 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "municipality or district", "issue other bonds without State Treasurer approval", ["state owns its sewerage bonds"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_380 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.permission, "State Treasurer", "purchase sewerage bonds at private sale", ["no bids or bids unsatisfactory"], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Treasurer", "purchase general obligation sewerage bonds", ["revenues pledged", "tax covenant made", "debt within limit"], [], "", "under 12-1/2 percent real market value", "", [], ""⟩,
        ⟨.permission, "issuing municipality or district", "pledge revenues to additional bond issues", ["approved by State Treasurer"], [], "", "", "", [], ""⟩,
        ⟨.effect, "additional bond issues", "on parity with previous issues", [], [], "", "", "", [], ""⟩,
        ⟨.power, "municipalities", "apply chapter 593 assessment receipts to bonds", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Treasurer", "purchase ad valorem tax sewerage bonds", ["issues do not exceed debt limits"], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Treasurer", "purchase municipal sewerage system bonds", ["water revenues pledged", "tax covenant made", "debt under limit"], [], "", "under 15-3/8 percent real market value", "", [], ""⟩,
        ⟨.effect, "debt limitation", "includes overlapping subdivision debt exceeding 12-1/2 percent", [], [], "", "over 12-1/2 percent real market value", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_390 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.establishment, "State Sewer Bond Revolving Fund", "created for investment and Treasurer costs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "engage assistance and incur expenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revolving fund earnings", "accrue to General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "principal repayments", "credited to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_400 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "municipality", "submit rate schedule and collection method", [], [], "", "", "State Treasurer", [], ""⟩,
        ⟨.duty, "municipality", "rates provide sufficient funds to liquidate debt", [], [], "", "", "period approved by Treasurer", [], ""⟩,
        ⟨.power, "State Treasurer", "direct municipality to increase rates", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "municipality", "establish rates prescribed by State Treasurer", ["directed by State Treasurer"], [], "forthwith", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "municipality", "certify delinquent assessments to county assessor", ["no curtailment collection", "directed by Treasurer"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county assessor", "enter assessments on rolls; collect like city taxes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "delinquent sewerage charges", "constitute liens against assessed person's property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "municipality", "obtain State Treasurer approval of budget/levies", ["required by State Treasurer"], [], "before county certification", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s224_410 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.power, "State Treasurer", "appoint receiver to operate system", ["municipality defaults", "circuit court approves"], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiver", "act while circuit court deems necessary", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "withhold and apply municipal state moneys", [], [], "only while state owns sewage bonds", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "repay withheld moneys to municipality", ["municipality pays state default obligations"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_420 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "treasurer of municipality or district", "keep sewerage collections separate and distinct", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer of municipality or district", "withhold proportionate tax amounts for debt service", [], [], "not less often than quarterly", "", "", [], ""⟩,
        ⟨.penalty, "treasurer of municipality or district", "liability on official bond", ["failure to account for revenues/taxes"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_450 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "specified pre-1936 sewer bonds", "validated, ratified, approved and confirmed", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "city or town", "sell obligations to United States", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pre-1936 sewer bonds", "binding and legal obligations of city", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s224_510 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "city", "impose sewage charge on water users", [], ["prohibited by charter"], "", "", "", [], ""⟩,
        ⟨.appropriation, "city", "use sewage charge proceeds for sewage system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "city governing body", "establish sewage charge and fix rate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s224_010, c_s224_020, c_s224_030, c_s224_040, c_s224_050, c_s224_065, c_s224_080, c_s224_090, c_s224_100, c_s224_110, c_s224_120, c_s224_130, c_s224_140, c_s224_150, c_s224_160, c_s224_170, c_s224_232, c_s224_270, c_s224_310, c_s224_320, c_s224_330, c_s224_340, c_s224_350, c_s224_370, c_s224_380, c_s224_390, c_s224_400, c_s224_410, c_s224_420, c_s224_450, c_s224_510]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s224_010, c_s224_020, c_s224_030, c_s224_040, c_s224_050, c_s224_065, c_s224_080, c_s224_090, c_s224_100, c_s224_110, c_s224_120, c_s224_130, c_s224_140, c_s224_150, c_s224_160, c_s224_170, c_s224_232, c_s224_270, c_s224_310, c_s224_320, c_s224_330, c_s224_340, c_s224_350, c_s224_370, c_s224_380, c_s224_390, c_s224_400, c_s224_410, c_s224_420, c_s224_450, c_s224_510].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T224.N0
