import UsLaw.Kernel.Norm
import States.OR.Code.T555.S0

namespace States.OR.Rules.Code.T555.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T555.«s555.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T555.«s555.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T555.«s555.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T555.«s555.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T555.«s555.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T555.«s555.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T555.«s555.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T555.«s555.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T555.«s555.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T555.«s555.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T555.«s555.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T555.«s555.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T555.«s555.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T555.«s555.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T555.«s555.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T555.«s555.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T555.«s555.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T555.«s555.171»
noncomputable abbrev x18 : Sec := States.OR.Code.T555.«s555.180»
noncomputable abbrev x19 : Sec := States.OR.Code.T555.«s555.190»
noncomputable abbrev x20 : Sec := States.OR.Code.T555.«s555.310»
noncomputable abbrev x21 : Sec := States.OR.Code.T555.«s555.320»
noncomputable abbrev x22 : Sec := States.OR.Code.T555.«s555.330»
noncomputable abbrev x23 : Sec := States.OR.Code.T555.«s555.340»
noncomputable abbrev x24 : Sec := States.OR.Code.T555.«s555.350»
noncomputable abbrev x25 : Sec := States.OR.Code.T555.«s555.360»
noncomputable abbrev x26 : Sec := States.OR.Code.T555.«s555.370»
noncomputable abbrev x27 : Sec := States.OR.Code.T555.«s555.380»
noncomputable abbrev x28 : Sec := States.OR.Code.T555.«s555.390»
noncomputable abbrev x29 : Sec := States.OR.Code.T555.«s555.400»
noncomputable abbrev x30 : Sec := States.OR.Code.T555.«s555.410»
noncomputable abbrev x31 : Sec := States.OR.Code.T555.«s555.500»
noncomputable abbrev x32 : Sec := States.OR.Code.T555.«s555.507»
noncomputable abbrev x33 : Sec := States.OR.Code.T555.«s555.514»
noncomputable abbrev x34 : Sec := States.OR.Code.T555.«s555.521»
noncomputable abbrev x35 : Sec := States.OR.Code.T555.«s555.528»
noncomputable abbrev x36 : Sec := States.OR.Code.T555.«s555.535»

noncomputable def c_s555_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.other, "State of Oregon", "accepts conditions and grants under Carey Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "selection management and disposal of lands", "vested in Water Resources Commission", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "employ assistance and purchase supplies", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "charge and control specified reclamation work", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Water Resources Commission", "have custody of public records and files", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Water Resources Commission", "receive and file works construction proposals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "Water Resources Commission", "keep maps or plats for public inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.duty, "Water Resources Commission", "receive entries of settlers on lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.duty, "Water Resources Commission", "do necessary work under specified sections", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s555_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "Water Resources Commission", "apply for lands and contract with Secretary", ["application under ORS 555.050"], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "enter contracts and assume reclamation obligations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "create lien on reclaimed lands for expenses", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "State of Oregon", "not liable for lien or liability", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "person desiring to construct works", "file selection application at person's expense", [], [], "", "", "Water Resources Commission", [], ""⟩,
        ⟨.duty, "application", "conform to federal law and include fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "apply for selection and withdrawal of lands", ["plan feasible and best interests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Water Resources Commission", "secure land withdrawal by Secretary of Interior", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "let contract to lowest bidder for reclamation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s555_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "applicant", "deposit minimum sums with commission", [], [], "", "10 cents per acre up to 1000; 2 cents per acre over 1000", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "hold deposit in trust and return upon contract", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "applicant", "deposit forfeited to Oregon Irrigation Fund", ["applicant refuses contract after segregation"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "Water Resources Commission", "enter into reclamation contract with applicant", ["Department of Interior withdraws land"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Water Resources Commission", "execute contract before examining feasibility and reasonableness", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "contract", "provide for sale of water rights", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Water Resources Commission", "enter contract before withdrawal and contractor bond", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "bond", "penal sum at least two percent", [], ["contractor is irrigation district"], "", "at least 2 percent of lien", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "require maintenance deposit at entry application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "return maintenance deposit at transfer time", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "control and management of works", "vested in contractor", [], [], "", "not to exceed 10 years", "", [], ""⟩,
        ⟨.effect, "title control and management of works", "pass to purchasers of water rights", [], [], "at expiration of time", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.prohibition, "Water Resources Commission", "make contract requiring over five years construction", [], [], "", "5 years", "", [], ""⟩,
        ⟨.duty, "contract", "require commencement within six months", [], [], "", "6 months from contract", "", [], ""⟩,
        ⟨.duty, "contract", "require contractor secure water rights and property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "contract", "require diligent and continuous construction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "contract", "state six-month cessation forfeits contract rights", [], [], "", "6 months", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "extend commencement or completion time", ["unavoidable delay"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Water Resources Commission", "give contractors written notice of nonperformance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contract and works", "forfeited to state", ["contractors fail to proceed within 60 days"], [], "within 60 days from notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Water Resources Commission", "declare forfeiture and publish notice of bids", [], [], "at least 60 days before bids", "once per week for 4 weeks", "", [], ""⟩,
        ⟨.appropriation, "money from partially completed works sale", "applied to state expenses then to contractors", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s555_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "ORS 555.010 to 555.160", "does not obligate state for contractor nonperformance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "parties under contract with commission", "open land or sell water rights", [], ["water supply insured", "commission enters opening order"], "", "", "", [], ""⟩,
        ⟨.procedure, "applicants", "apply on forms provided by commission", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "date of reclamation", "date shown water furnished available for tract", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.permission, "qualified citizen or declarant", "apply to enter reclaimed lands", [], [], "", "maximum 160 acres per person", "", [], ""⟩,
        ⟨.procedure, "applicant", "accompany application with reclamation contract", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "contractor", "pay at least $1 per acre fee", [], [], "", "at least $1 per acre", "", [], ""⟩,
        ⟨.duty, "commission", "deposit fee with State Treasurer for fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "return $1 payment if application not approved", [], [], "", "$1 per acre", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "Water Resources Commission", "deed land to applicant upon satisfactory proof", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "deeds", "quitclaim form conveying only state title", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "commission", "record deeds or certified copies without acknowledgment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "preserve copies of deeds with alphabetical index", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "preserved copies", "primary evidence of conveyances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Water Resources Commission", "provide rules for applications, data, and entry", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Water Resources Commission", "issue biennial report and legislative recommendations", [], [], "on or before September 30 even years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.establishment, "state", "Oregon Irrigation Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "handle fund payments and disbursements by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_171 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.appropriation, "State Treasurer", "transfer Oregon Irrigation Fund moneys to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_180 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Water Resources Commission", "notify water user to pay excess acreage", ["request by water company"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "company furnishing water", "exact excess acreage price higher than fixed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_190 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.procedure, "Water Resources Commission", "serve written notice by registered or certified mail", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "cancel landowner right to excess acres", ["user fails to pay within 30 days"], [], "", "", "", [], ""⟩,
        ⟨.permission, "company furnishing water", "sell and deliver canceled water to other lands", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "company furnishing water", "notify commission of lands receiving water transfer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_310 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "Water Resources Commission", "contract for Tumalo Project reclamation completion", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_320 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "Water Resources Commission", "appoint Tumalo Project manager", [], [], "maximum 2 years without reappointment", "salary fixed by commission", "", [], ""⟩,
        ⟨.power, "project manager", "manage project operations, collect fees, make repairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "project manager", "sell unneeded project property under commission direction", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "project manager", "deposit property sale proceeds into Tumalo Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "project manager", "render monthly report to commission", [], [], "monthly", "", "", [], ""⟩,
        ⟨.duty, "project manager", "furnish $5,000 surety bond to state", [], [], "", "$5,000", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s555_330 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "Water Resources Commission", "make rules for Tumalo Project provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_340 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.effect, "water rights prices", "Tumalo Project water rights prices and charges", [], ["lands having complete vested right"], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "prepare and file certified lien list", [], [], "", "", "Crook County records", [], ""⟩,
        ⟨.effect, "valid lien", "exists against tract from date of reclamation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "total amount realized", "insure return to state of expended money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.right, "contract holder", "execute new reclamation contract or surrender contract", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "noncomplying contract", "void and lands revert to state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s555_350 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Water Resources Commission", "increase reclamation lien against unsold Tumalo land", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "reduce amount due state for Tumalo Project", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_360 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "Water Resources Commission", "arrange settlement, make contracts, and issue rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "purchaser contracts", "provide lien payment within 20 years", [], [], "", "maximum 20 years; 5% interest", "", [], ""⟩,
        ⟨.effect, "contracts executed before May 27, 1913", "subject to five percent interest rate", [], [], "from and after December 1, 1916", "5% rate", "", [], ""⟩,
        ⟨.duty, "commission", "require first mortgage on private lands sold", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "purchaser contracts", "provide sale of proportionate interest to purchaser", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_370 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "Water Resources Commission", "notify defaulting purchaser by registered or certified mail", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "cancel contract and forfeit payments after default", [], [], "default continues 6 months after notice", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "reopen canceled lands and resell water rights", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "extend time to make payment due", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_380 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.appropriation, "project manager", "apply maintenance fees to project operation costs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "prescribe rules governing fee collections and disbursements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.establishment, "state", "Tumalo Project Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "disburse from Tumalo Project Fund by law", [], [], "", "at least $5,000 emergency reserve", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "credit fund moneys to General Fund", [], ["$1,000 emergency fund"], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "deposit land and water receipts in General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "deposit receipts into Oregon Irrigation Fund", ["state expenses and interest repaid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.procedure, "Tumalo Project Fund expenditures", "paid as state officers are paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.exemption, "Tumalo Project", "appropriation and permit fees remitted", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s555_390 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "Water Resources Commission", "transfer state interest in Tumalo Project", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_400 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.right, "designated veterans and nurses", "preferred right to purchase Tumalo Project rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_410 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.appropriation, "State Treasurer", "repay $10,000 appropriation loan to General Fund", [], [], "", "$10,000 plus legal interest", "", [], ""⟩,
        ⟨.procedure, "Tumalo Project expenditures", "paid as state officers upon approved vouchers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s555_500 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.permission, "contiguous unincorporated territory", "be formed into sand control district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.purpose, "sand control district", "controlling, moving, or removing drifting sand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.power, "sand control district", "make contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.power, "sand control district", "acquire, hold, receive and dispose of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 4⟩, [⟨.power, "sand control district", "sue and be sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/d", some 5⟩, [⟨.power, "sand control district", "exercise power of eminent domain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/e", some 6⟩, [⟨.power, "sand control district", "raise revenue by levying and collecting taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/f", some 7⟩, [⟨.power, "sand control district", "take action necessary to carry out purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 8⟩, [⟨.duty, "sand control district", "comply with county ordinances", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s555_507 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.establishment, "sand control district", "district board consisting of three members", [], [], "", "3 members", "", [], ""⟩,
        ⟨.duty, "board member", "take and subscribe oath of office", [], [], "upon taking office", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [⟨.duty, "district board", "hold monthly regular meeting and special meetings", [], [], "", "at least 1 regular meeting monthly", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 3⟩, [⟨.duty, "district board", "hold meetings within district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/c", some 4⟩, [⟨.duty, "district board", "choose president, secretary, and treasurer", [], [], "at time of organization", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/d", some 5⟩, [⟨.power, "district board", "call special election at regular meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 6⟩, [⟨.effect, "majority of members", "constitutes quorum to conduct business", [], [], "", "", "", [], ""⟩,
        ⟨.power, "another member", "preside at meeting when president absent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 7⟩, [], true⟩,
    ⟨⟨x32, "4/a", some 8⟩, [⟨.duty, "district secretary", "assign position numbers one to three", [], [], "", "positions 1 to 3", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/b", some 9⟩, [⟨.duty, "district secretary", "certify assigned position numbers to member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/c", some 10⟩, [⟨.duty, "district secretary", "file copy of certification with elections officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 11⟩, [⟨.effect, "board member term of office", "four years", [], ["ORS 555.514"], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 12⟩, [⟨.duty, "district board", "fill vacancy on board", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s555_514 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.right, "electors or property-owning electors", "qualified to serve as board members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 2⟩, [⟨.duty, "district board", "meet and organize", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 3⟩, [⟨.duty, "district board", "determine by lot length of each term", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [⟨.effect, "first board member term", "expires June 30 following first regular election", [], [], "", "1 member", "", [], ""⟩,
        ⟨.effect, "two board members' terms", "expire June 30 following second regular election", [], [], "", "2 members", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s555_521 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "sand control district", "deposit moneys under ORS 295.001-295.108", [], [], "", "", "designated by board", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.permission, "sand control district", "withdraw moneys upon signed check", ["pursuant to board order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.duty, "district board", "keep receipts vouchers for checks drawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [], true⟩,
    ⟨⟨x34, "4/a", some 4⟩, [⟨.duty, "district board", "enter board proceedings in record book", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/b", some 5⟩, [⟨.duty, "district board", "preserve make available public records", [], [], "", "", "under ORS 192.311 to 192.478", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s555_528 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "sand control district", "issue general obligation bonds", ["approved by electors", "under ORS 287A.300-287A.380"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.prohibition, "sand control district", "issue exceed 5 percent real market value", ["population under 100"], [], "", "5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.prohibition, "sand control district", "issue exceed 10 percent real market value", ["population 100 or more"], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [⟨.duty, "sand control district", "mature bonds within 30 years", [], [], "", "30 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s555_535 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.effect, "ORS chapter 255", "governs nomination election of board members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.effect, "ORS chapter 255", "governs conduct of district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.power, "electors of district", "exercise initiative and referendum powers", [], [], "", "", "ORS 255.135 to 255.205", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s555_010, c_s555_020, c_s555_030, c_s555_040, c_s555_050, c_s555_060, c_s555_070, c_s555_080, c_s555_090, c_s555_100, c_s555_110, c_s555_120, c_s555_130, c_s555_140, c_s555_150, c_s555_160, c_s555_170, c_s555_171, c_s555_180, c_s555_190, c_s555_310, c_s555_320, c_s555_330, c_s555_340, c_s555_350, c_s555_360, c_s555_370, c_s555_380, c_s555_390, c_s555_400, c_s555_410, c_s555_500, c_s555_507, c_s555_514, c_s555_521, c_s555_528, c_s555_535]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s555_010, c_s555_020, c_s555_030, c_s555_040, c_s555_050, c_s555_060, c_s555_070, c_s555_080, c_s555_090, c_s555_100, c_s555_110, c_s555_120, c_s555_130, c_s555_140, c_s555_150, c_s555_160, c_s555_170, c_s555_171, c_s555_180, c_s555_190, c_s555_310, c_s555_320, c_s555_330, c_s555_340, c_s555_350, c_s555_360, c_s555_370, c_s555_380, c_s555_390, c_s555_400, c_s555_410, c_s555_500, c_s555_507, c_s555_514, c_s555_521, c_s555_528, c_s555_535].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T555.N0
