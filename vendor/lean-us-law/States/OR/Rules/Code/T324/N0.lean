import UsLaw.Kernel.Norm
import States.OR.Code.T324.S0

namespace States.OR.Rules.Code.T324.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T324.«s324.050»
noncomputable abbrev x1 : Sec := States.OR.Code.T324.«s324.070»
noncomputable abbrev x2 : Sec := States.OR.Code.T324.«s324.080»
noncomputable abbrev x3 : Sec := States.OR.Code.T324.«s324.090»
noncomputable abbrev x4 : Sec := States.OR.Code.T324.«s324.110»
noncomputable abbrev x5 : Sec := States.OR.Code.T324.«s324.120»
noncomputable abbrev x6 : Sec := States.OR.Code.T324.«s324.130»
noncomputable abbrev x7 : Sec := States.OR.Code.T324.«s324.140»
noncomputable abbrev x8 : Sec := States.OR.Code.T324.«s324.170»
noncomputable abbrev x9 : Sec := States.OR.Code.T324.«s324.180»
noncomputable abbrev x10 : Sec := States.OR.Code.T324.«s324.190»
noncomputable abbrev x11 : Sec := States.OR.Code.T324.«s324.200»
noncomputable abbrev x12 : Sec := States.OR.Code.T324.«s324.210»
noncomputable abbrev x13 : Sec := States.OR.Code.T324.«s324.240»
noncomputable abbrev x14 : Sec := States.OR.Code.T324.«s324.310»
noncomputable abbrev x15 : Sec := States.OR.Code.T324.«s324.320»
noncomputable abbrev x16 : Sec := States.OR.Code.T324.«s324.340»
noncomputable abbrev x17 : Sec := States.OR.Code.T324.«s324.410»
noncomputable abbrev x18 : Sec := States.OR.Code.T324.«s324.510»
noncomputable abbrev x19 : Sec := States.OR.Code.T324.«s324.520»

noncomputable def c_s324_050 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Gas", "natural gas and casinghead gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Gross value", "actual prevailing cash price at production", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Gross production", "total volume of oil or gas extracted", [], ["reinjected oil or gas"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Produced and saved", "extracted and sold, used, or retained", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Oil", "petroleum, crude, mineral oil, casinghead gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Person", "partnership, corporation, association, fiduciary, or combination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "Quarter and quarterly", "calendar quarters", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s324_070 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "privilege tax", "six percent of gross value at well", [], [], "", "6 percent", "production within Oregon", [], ""⟩,
        ⟨.effect, "gross value at well", "reduced by value of exempt ownership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "privilege tax", "measured by value of whole production", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s324_080 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.exemption, "gross production each quarter", "first $3,000 in gross sales value", [], [], "", "$3,000 per well per quarter", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s324_090 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "government royalty or interest", "exempt from gross production tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.right, "taxpayer", "credit ad valorem taxes against chapter taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s324_110 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "taxpayer", "pay gross production tax quarterly", [], [], "due 45th day following quarter", "", "", [], ""⟩,
        ⟨.effect, "unpaid tax", "becomes delinquent and collected under chapter", [], [], "after 45th day", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "grant extension of time up to 30 days", [], [], "up to 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "purchaser", "pay gross production tax on sold production", [], [], "", "", "", [], ""⟩,
        ⟨.right, "purchaser", "deduct tax paid when settling with producer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "producer", "pay tax on unsold retained oil", [], [], "", "", "", [], ""⟩,
        ⟨.right, "producer", "deduct tax or equivalent oil from royalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.exemption, "gas used on premises", "not considered actually produced and saved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.power, "Department of Revenue", "require tax based on field cash price", ["sale price below prevailing cash price"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s324_120 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "taxpayer", "pay tax and file sworn statement", [], [], "at time tax required paid", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "taxpayer", "report full property description on statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "taxpayer", "report producer name on statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "taxpayer", "report gross amount purchased on statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.duty, "taxpayer", "report total value at price paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [⟨.duty, "taxpayer", "report producing formation on statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/f", some 6⟩, [⟨.duty, "taxpayer", "report prevailing market price on statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 7⟩, [⟨.duty, "producer", "make required information available to purchaser", ["purchaser pays tax"], [], "", "", "", [], ""⟩,
        ⟨.permission, "purchaser", "furnish verified settlement sheet in lieu", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s324_130 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "oil or gas producer", "file sworn quarterly statement with department", [], [], "on or before 45th day", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "oil or gas producer", "report property name and description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "oil or gas producer", "report gross amount produced and saved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.duty, "oil or gas producer", "report purchaser name and price paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.duty, "oil or gas producer", "report producing formation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 5⟩, [⟨.procedure, "producer", "file report on separate forms by county", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s324_140 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.penalty, "delinquent reporter", "penalty of $25 per day per property", [], [], "after filing deadline", "$25 per day", "", [], ""⟩,
        ⟨.effect, "report penalties", "constitute lien against assets of violator", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Revenue", "collect penalties and deposit into suspense account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "reporting person", "furnish facts supporting exempt royalty claims", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s324_170 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "ORS chapters 305 and 314", "apply to audits, assessments, and appeals", [], ["context requires otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "delinquent tax or deficiency", "bears interest under ORS 305.220", [], [], "from time tax due", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s324_180 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Department of Revenue", "determine tax due upon failure to return", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "give written notice of tax and charges", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax and delinquency charges", "lien from time of production", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "collect tax under ORS 324.190", ["not paid within 30 days"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s324_190 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Department of Revenue", "issue warrant for unpaid tax and costs", ["unpaid 30 days after notice"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "mail or deliver warrant copy to taxpayer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "Department of Revenue", "record warrant in County Clerk Lien Record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "recorded warrant", "has effect described in ORS 205.125", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "direct sheriff to levy and sell property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "sheriff", "execute warrant as execution upon judgment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sheriff fees", "added to warrant liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.power, "Department of Revenue", "direct warrant to authorized collection agent", [], [], "", "", "", [], ""⟩,
        ⟨.power, "authorized agent", "exercises powers of sheriff without fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.power, "Department of Revenue", "enforce remedies as recorded judgment holder", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s324_200 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.right, "lienholder or real property owner", "request release of real estate from lien", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "execute release if sale will not satisfy", ["request made"], [], "", "", "", [], ""⟩,
        ⟨.right, "lienholder or real property owner", "make department party to property proceeding", ["department fails to act in 60 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.power, "Department of Revenue", "execute release of satisfied tax liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.power, "Department of Revenue", "execute release if remaining property double liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.power, "Department of Revenue", "execute release upon sufficient bond or credit", [], [], "conditioned on payment within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [⟨.power, "Department of Revenue", "execute release on partial payment of interest", [], [], "", "not less than interest value", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s324_210 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "unpaid taxes interest penalties", "debt due State of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "collect debt and costs judicially", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State of Oregon", "institute collection proceeding within six years", [], [], "within six years from due", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s324_240 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.procedure, "purchaser of oil or gas", "pay gross production tax from proceeds", ["oil or gas in litigation"], [], "", "", "", [], ""⟩,
        ⟨.effect, "Department of Revenue receipt", "accepted in lieu of money", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "assignee of oil or gas", "pay gross production tax", ["assigned as security or otherwise"], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax on assigned interest", "paramount lien on interest assigned", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "delinquent taxpayer", "usual penalty applies", ["tax becomes delinquent"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s324_310 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Department of Revenue", "require additional oil or gas information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "Department of Revenue", "examine books records files", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "Department of Revenue", "administer oaths and subpoena witnesses records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.power, "Department of Revenue", "investigate oil or gas production taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s324_320 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "Department of Revenue", "adopt necessary rules for chapter enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "Department of Revenue", "require bond from reporting paying persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "Department of Revenue", "institute proceedings to enjoin operations", ["reports not filed or insufficient"], [], "", "", "", [], ""⟩,
        ⟨.effect, "injunction", "issues without bond from state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.duty, "court", "appoint receiver at suit of state", ["danger of loss mismanagement dissipation concealment"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s324_340 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Department of Revenue", "deposit chapter revenues into suspense account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "pay remaining revenues into Common School Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Common School Fund revenues", "continuously appropriated to Department State Lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.appropriation, "moneys for refunds expenses", "continuously appropriated to Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s324_410 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.prohibition, "person officer employee member", "fail to pay tax or report", ["with intent to evade"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.prohibition, "person officer employee member", "make false return or statement", ["with intent to evade"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.prohibition, "person officer employee member", "supply false or fraudulent information", ["with intent to evade"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.penalty, "violator of subsection 1", "civil penalty up to $10,000", [], [], "", "maximum $10,000", "", [], ""⟩,
        ⟨.procedure, "Attorney General", "recover penalty in court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s324_510 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "person issuing statement", "stamp or write required statutory text", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s324_520 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "oil and gas producers", "furnish required production information to department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "require installation of measuring devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "refinery operators", "furnish quarterly oil gas processing information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "oil purchasers or storers", "furnish quarterly oil storage report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.procedure, "reporting person", "file reports quarterly", [], [], "on or before 45th day", "", "", [], ""⟩,
        ⟨.penalty, "person failing to comply", "penalty of $25 per day", [], [], "", "$25 per day", "", [], ""⟩,
        ⟨.power, "State of Oregon", "recover penalty at suit on relation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "deposit penalty into suspense account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s324_050, c_s324_070, c_s324_080, c_s324_090, c_s324_110, c_s324_120, c_s324_130, c_s324_140, c_s324_170, c_s324_180, c_s324_190, c_s324_200, c_s324_210, c_s324_240, c_s324_310, c_s324_320, c_s324_340, c_s324_410, c_s324_510, c_s324_520]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s324_050, c_s324_070, c_s324_080, c_s324_090, c_s324_110, c_s324_120, c_s324_130, c_s324_140, c_s324_170, c_s324_180, c_s324_190, c_s324_200, c_s324_210, c_s324_240, c_s324_310, c_s324_320, c_s324_340, c_s324_410, c_s324_510, c_s324_520].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T324.N0
