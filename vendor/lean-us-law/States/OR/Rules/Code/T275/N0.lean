import UsLaw.Kernel.Norm
import States.OR.Code.T275.S0

namespace States.OR.Rules.Code.T275.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T275.«s275.020»
noncomputable abbrev x1 : Sec := States.OR.Code.T275.«s275.027»
noncomputable abbrev x2 : Sec := States.OR.Code.T275.«s275.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T275.«s275.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T275.«s275.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T275.«s275.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T275.«s275.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T275.«s275.088»
noncomputable abbrev x8 : Sec := States.OR.Code.T275.«s275.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T275.«s275.105»
noncomputable abbrev x10 : Sec := States.OR.Code.T275.«s275.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T275.«s275.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T275.«s275.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T275.«s275.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T275.«s275.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T275.«s275.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T275.«s275.180»
noncomputable abbrev x17 : Sec := States.OR.Code.T275.«s275.188»
noncomputable abbrev x18 : Sec := States.OR.Code.T275.«s275.190»
noncomputable abbrev x19 : Sec := States.OR.Code.T275.«s275.200»
noncomputable abbrev x20 : Sec := States.OR.Code.T275.«s275.210»
noncomputable abbrev x21 : Sec := States.OR.Code.T275.«s275.220»
noncomputable abbrev x22 : Sec := States.OR.Code.T275.«s275.225»
noncomputable abbrev x23 : Sec := States.OR.Code.T275.«s275.240»
noncomputable abbrev x24 : Sec := States.OR.Code.T275.«s275.250»
noncomputable abbrev x25 : Sec := States.OR.Code.T275.«s275.260»
noncomputable abbrev x26 : Sec := States.OR.Code.T275.«s275.275»
noncomputable abbrev x27 : Sec := States.OR.Code.T275.«s275.290»
noncomputable abbrev x28 : Sec := States.OR.Code.T275.«s275.294»
noncomputable abbrev x29 : Sec := States.OR.Code.T275.«s275.296»
noncomputable abbrev x30 : Sec := States.OR.Code.T275.«s275.298»
noncomputable abbrev x31 : Sec := States.OR.Code.T275.«s275.300»
noncomputable abbrev x32 : Sec := States.OR.Code.T275.«s275.310»
noncomputable abbrev x33 : Sec := States.OR.Code.T275.«s275.312»
noncomputable abbrev x34 : Sec := States.OR.Code.T275.«s275.314»
noncomputable abbrev x35 : Sec := States.OR.Code.T275.«s275.316»
noncomputable abbrev x36 : Sec := States.OR.Code.T275.«s275.318»
noncomputable abbrev x37 : Sec := States.OR.Code.T275.«s275.320»
noncomputable abbrev x38 : Sec := States.OR.Code.T275.«s275.330»
noncomputable abbrev x39 : Sec := States.OR.Code.T275.«s275.335»
noncomputable abbrev x40 : Sec := States.OR.Code.T275.«s275.340»
noncomputable abbrev x41 : Sec := States.OR.Code.T275.«s275.360»
noncomputable abbrev x42 : Sec := States.OR.Code.T275.«s275.370»

noncomputable def c_s275_020 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "conveyance to county or agents", "deemed property of county", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_027 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "county rights to public lands", "not extinguished by adverse possession", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "acquire public land title through limitations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "county governing body", "sell county real estate not in use", [], ["otherwise provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "county", "sell real estate under ORS chapter 271", ["not tax foreclosed", "county best interest"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s275_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.procedure, "conveyance under ORS 275.030", "contain date and journal page of order", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "conveyance under ORS 275.030", "be signed and acknowledged", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "conveyance so made", "conveys all interest of county", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "county governing body", "exchange unsold county land for equal value", [], ["otherwise provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.permission, "county", "effect exchanges with person or entity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "publish notice of intention to exchange", [], [], "30 days prior; for 2 weeks", "", "", [], ""⟩,
        ⟨.right, "interested person", "file written objection before exchange", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "consider objection and conduct hearings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "proceed with exchange after considering objection", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "county determination to exchange", "final", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "county", "sell, lease or exchange received lands", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s275_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.power, "county governing body", "sell, option, contract or donate to US", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.power, "county governing body", "sell, option, contract or donate to Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.power, "county governing body", "sell, option, contract or donate to federal corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.power, "county governing body", "sell, option, contract or donate to Indian tribe", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 5⟩, [⟨.procedure, "county governing body", "enter resolution in journal", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "conveyance or agreement", "be signed and acknowledged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.power, "county governing body", "receive real property or stumpage as consideration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s275_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "county governing body", "sell watershed lands to water provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "legal title to timber", "remains in county", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "remove timber without forestry consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "legal title to land", "reverts to county upon cessation of use", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s275_088 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.definition, "actual conflict of interest", "meaning given under ORS 244.020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.definition, "bona fide purchaser", "arm's-length fee simple purchaser for value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.definition, "discretionary action", "action committed to sound judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.definition, "ministerial action", "action requiring obedience without discretion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 5⟩, [⟨.prohibition, "county officer, family, intermediary", "purchase tax foreclosed property from county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [⟨.prohibition, "county employee, family, intermediary", "purchase tax foreclosed property with conflict", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "actual conflict of interest", "created by discretionary action not ministerial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [], true⟩,
    ⟨⟨x7, "4/a", some 8⟩, [⟨.duty, "violating officer or employee", "transfer property to county for net price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 9⟩, [⟨.duty, "violating officer or employee", "transfer sale proceeds less cost to county", ["property transferred to bona fide purchaser"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s275_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "county governing body", "protect lands and make cooperative agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "county governing body", "sell, exchange, and lease lands or interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "county governing body", "grant easements and rights of way", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.power, "county governing body", "reforest timberlands and make cooperative agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.power, "county governing body", "make rules for lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.power, "county governing body", "employ assistance and cooperate with counties", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s275_105 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "county governing body", "authorize purchase or exchange of remaining lots", ["county acquired 90 percent of plat"], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "enter order vacating plat", ["title acquired to all plat lots"], [], "", "", "", [], ""⟩,
        ⟨.effect, "purchase price of remaining lots", "not greater than real market value", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "exchanged lots", "accepted in full payment of purchase price", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "county governing body", "enter order directing sheriff sale", ["deemed in best interests of county"], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "amend or revoke order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.exemption, "sale to public body or industrial facility", "subsection (1) and ORS 275.120 to 275.160", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "sell industrial facilities under ORS 271.510 to 271.540", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s275_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "sheriff", "publish notice of sale for 4 weeks", [], [], "prior to sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.duty, "sheriff", "state time and place of sale in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.duty, "sheriff", "state description of property in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.duty, "sheriff", "state real market value in notice", ["available from tax roll"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [⟨.duty, "sheriff", "state minimum price in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/e", some 6⟩, [⟨.duty, "sheriff", "state date of sale order in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/f", some 7⟩, [⟨.duty, "sheriff", "state other pertinent matters in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 8⟩, [⟨.procedure, "sheriff", "make, file and record proof of publication", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s275_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.permission, "municipal corporation", "file notice of local improvement assessment lien", [], [], "prior to date set for sale", "", "", [], ""⟩,
        ⟨.procedure, "county clerk", "forward notice copy to treasurer and employee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "timely notice", "preserves municipal corporation rights under ORS 275.275", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.procedure, "sheriff", "make sales between 10am and 4pm", [], [], "", "", "county where land situated", [], ""⟩,
        ⟨.power, "sheriff", "adjourn sale from day to day", [], [], "not to exceed 30 days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "sheriff", "give purchaser certificate containing sale terms", [], [], "at time of sale", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "sheriff", "make return of sale proceedings to county", [], [], "upon close of sale", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_180 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "county governing body", "sell tax delinquent property to record owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "sale to record owner", "subject to unsatisfied municipal improvement liens", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s275_188 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.definition, "purchase agreement", "written purchase agreement excluding certain earnest money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.definition, "for cash", "includes sale by earnest money agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s275_190 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.procedure, "sheriff", "sell to highest best bidder for cash", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.procedure, "sheriff", "sell on installments with 10 percent cash", [], [], "", "at least 10 percent cash; max 20 years", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.duty, "county", "state cash or agreement terms in advertisement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.right, "purchaser", "possession and income while not in default", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "purchaser", "forfeit rights and payments upon default", [], [], "", "", "", [], ""⟩,
        ⟨.right, "purchaser", "prepayment without penalty", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "incorporate subsection provisions into purchase agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s275_200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "county governing body", "sell unsold land under subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "county governing body", "sell unsold land privately without further notice", [], [], "", "at least largest bid or 15 percent minimum", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.procedure, "county governing body", "make private sale under ORS 275.190 (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.power, "county governing body", "order sheriff sale at any time", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s275_210 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "purchaser or county", "file purchase agreement with county clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "assignment of purchase agreement", "invalid unless written, signed and filed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s275_220 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "county governing body", "declare breach and cancel land sale contract", ["default in contract performance"], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "enter into new written purchase agreement", ["default in contract performance"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "sheriff", "serve certified order copy as summons", ["contract canceled", "holder in county"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county governing body", "mail certified copy of cancellation order", ["contract canceled", "holder outside county"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county governing body", "make return of service on order copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.right, "holder of canceled contract", "appeal order to circuit court", [], [], "within 20 days after service", "", "", [], ""⟩,
        ⟨.procedure, "circuit court", "try appeal without right to jury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "cancellation order", "becomes absolute; property sold without notice", ["no appeal or affirmance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.power, "county", "pursue other lawful breach remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.power, "county", "pursue lawful non-land-sale agreement remedies", ["default in other purchase agreement"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s275_225 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "county governing body", "authorize private sale of county land", ["market value under $15,000", "unsuited for dwelling"], ["ORS 275.110 to 275.220"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.power, "county governing body", "authorize private sale of county land", ["market value under $15,000", "unsuited for dwelling"], ["ORS 275.110 to 275.220"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 3⟩, [⟨.permission, "county governing body", "publish notice of private sale", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "include land description and real market value", ["notice published"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 4⟩, [⟨.power, "authorized county officer or employee", "sell land at private sale", [], [], "not earlier than 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 5⟩, [⟨.duty, "county officer or employee", "make sale per ORS 275.190 (1)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s275_240 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "land sold under purchase agreement", "subject to taxation as private property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "remove property from taxation; cancel unpaid taxes", ["purchase agreement canceled"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_250 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "county governing body", "notify county assessor of sale or resale", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_260 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "taxing district", "claim taxes against county for acquired property", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "taxes on acquired property", "canceled at time of county acquisition", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_275 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "county treasurer", "refund county general fund for state tax advances", [], [], "", "", "first priority", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "county treasurer", "apply proceeds to county general fund", [], [], "", "ORS 312.120 penalty and fee; s:second priority", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "county treasurer", "refund county general fund for property expenses", [], [], "", "", "third priority", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x26, "1/d/A", some 5⟩, [⟨.duty, "county treasurer", "distribute to local government for improvement lien", ["county 650,000+ or electing 200,000+", "s:fourth priority first"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d/B", some 6⟩, [], true⟩,
    ⟨⟨x26, "1/d/B/i", some 7⟩, [⟨.duty, "county treasurer", "apply proceeds to youth/family housing support services", ["tax foreclosure sale", "s:fourth priority second"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d/B/ii", some 8⟩, [⟨.duty, "county treasurer", "apply proceeds to youth/family rental assistance", ["tax foreclosure sale", "s:fourth priority second"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d/B/iii", some 9⟩, [⟨.duty, "county treasurer", "apply proceeds to develop low income housing", ["tax foreclosure sale", "s:fourth priority second"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d/C", some 10⟩, [⟨.duty, "county treasurer", "apply proceeds to county general fund", [], ["subparagraph (B)", "s:fourth priority third"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 11⟩, [⟨.duty, "county treasurer", "apply non-foreclosure proceeds to county general fund", [], ["paragraph (d)", "s:fifth priority"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 12⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 13⟩, [⟨.duty, "county treasurer", "credit biogas proceeds to county general fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 14⟩, [⟨.duty, "county", "segregate other proceeds into separate account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "credit interest earned to separate account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 15⟩, [⟨.permission, "county", "reimburse taxing district for extraordinary service costs", [], [], "", "not exceeding 10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/d", some 16⟩, [], true⟩,
    ⟨⟨x26, "2/d/A", some 17⟩, [⟨.permission, "county", "reimburse actual mineral lease maintenance costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/d/B", some 18⟩, [⟨.permission, "county", "reimburse underground storage lease maintenance costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/d/C", some 19⟩, [⟨.permission, "county", "reimburse mineral/storage lease litigation costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/a", some 21⟩, [], true⟩,
    ⟨⟨x26, "3/a/A", some 24⟩, [⟨.duty, "county treasurer", "distribute balance to municipal corporation for lien", [], [], "", "", "first priority", [], ""⟩], true⟩,
    ⟨⟨x26, "3/a/B", some 25⟩, [⟨.duty, "county treasurer", "distribute balance to governmental units per formula", [], [], "", "", "second priority", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 26⟩, [⟨.definition, "balance of the proceeds", "includes accumulated interest on segregated proceeds", [], ["court of competent jurisdiction rules otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 27⟩, [⟨.duty, "county treasurer", "distribute moneys under subsections (2) and (3)", [], [], "on or before June 30 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 28⟩, [⟨.duty, "county treasurer or auditor", "verify costs and expenses under subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 29⟩, [⟨.duty, "county treasurer", "distribute reimbursements in accordance with county order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 30⟩, [⟨.power, "county with 650,000+ population", "convey acquired property under ORS 271.330", [], ["subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 21, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s275_290 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "county governing body", "provide cutting and slash disposal conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.power, "county governing body", "require purchaser bond for compliance", [], [], "", "not less than full purchase price", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.power, "county governing body", "convey timber for term of years", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "granted rights and interests", "revert to county upon term expiration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s275_294 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "county governing body", "lease or convey mineral or oil rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "county governing body", "grant lease or conveyance to highest bidder", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.procedure, "county governing body", "advertise proposed sale or lease for bidding", [], [], "not less than once weekly for 2 weeks", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.power, "county governing body", "execute non-gas/oil mining leases without bids", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s275_296 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "pre-August 3, 1955 mineral conveyances", "validated and declared legal and enforceable", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_298 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.right, "holder of interest less than fee", "purchase reserved minerals by depositing high bid", [], [], "within 60 days from sale date", "", "", [], ""⟩,
        ⟨.right, "holder of interest less than fee", "purchase reserved minerals at reasonable price", ["no sale made at offering"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "county", "postpone deed execution for 60 days", [], ["purchaser owns interest less than fee"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.exemption, "timberland mineral rights", "exempt from section provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s275_300 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "county governing body", "provide conditions on partial fee conveyance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "require purchaser bond for compliance", [], [], "", "not less than full purchase price", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_310 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.right, "county with undivided interest", "benefit from partition statutes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "purchase real property upon partition", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_312 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "county governing body", "convey reserved mineral rights to surface owner", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_314 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "applicant", "submit ownership evidence and reimbursement deposit", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "cause investigation of probable mineral value", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "order intent to transfer and schedule hearing", ["rights of little or doubtful value"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "set hearing not earlier than six weeks", [], [], "not earlier than six weeks", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_316 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "county clerk", "publish notice of hearing once weekly", [], [], "for four consecutive weeks prior", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "include hearing time, place, applicant, and lands", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county clerk", "post notice in four public places", ["no general circulation newspaper in county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "county governing body", "fix minimum value and enter order", ["rights of little or doubtful value"], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "execute and deliver deeds after receiving payment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s275_318 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.power, "county governing body", "order sale/lease moneys credited to revolving fund", ["property planned and zoned for industrial use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "county treasurer", "disburse revolving fund moneys only upon order", [], [], "", "", "purposes in subsection (3)", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [], true⟩,
    ⟨⟨x36, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x36, "3/a/A", some 4⟩, [⟨.power, "county governing body", "expend fund moneys for manufacturing projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/a/B", some 5⟩, [⟨.power, "county governing body", "expend fund moneys for agricultural projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/a/C", some 6⟩, [⟨.power, "county governing body", "expend fund moneys for aquacultural projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/a/D", some 7⟩, [⟨.power, "county governing body", "expend fund moneys for natural resource projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/a/E", some 8⟩, [⟨.power, "county governing body", "expend fund moneys for convention facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/a/F", some 9⟩, [⟨.power, "county governing body", "expend fund moneys for transportation facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/a/G", some 10⟩, [⟨.power, "county governing body", "expend fund moneys for diversifying economic enterprises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/b", some 11⟩, [⟨.power, "county governing body", "expend fund moneys for off-site infrastructure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 12⟩, [⟨.duty, "county", "distribute uncredited industrial land proceeds under 275.275", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 13⟩, [⟨.power, "county governing body", "sell or lease industrial land at sale", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s275_320 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.power, "county governing body", "designate acquired land as forests or parks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "obtain city consent by resolution or ordinance", ["park situated within city limits"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_330 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.effect, "real property", "set apart for specified county use", ["county governing body enters setting-aside order"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "governing body of county", "alienate set-aside lands", [], ["authorized by electors in election", "subsection exceptions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x38, "1/a/A", some 2⟩, [⟨.power, "governing body of county", "sell and convey lands", ["county population 450000 or over", "considers sale in county best interests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/a/B", some 3⟩, [⟨.power, "governing body of county", "convey lands for park/recreational purposes", ["county population 450000 or over"], ["lands not used for purpose", "recipient dissolves"], "", "", "", [], ""⟩,
        ⟨.effect, "conveyed lands", "automatically revert to county", ["not used for purposes or recipient dissolves"], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body of county", "convey lands without restriction to park nonprofit", ["county population 450000 or over", "prior approval of county governing body"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county", "relieved from accounting for taxes liens assessments", ["lands conveyed under subparagraph"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b", some 4⟩, [⟨.power, "governing body of county", "convey lands for public use", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county", "relieved from accounting for taxes liens assessments", ["conveyance made without compensation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/c", some 5⟩, [⟨.power, "governing body of county", "contract with state or US for timber management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 6⟩, [⟨.power, "public body", "alienate sell or convey lands", ["finding in public interest"], [], "", "", "", [], ""⟩,
        ⟨.power, "public body", "sell at public/private sale or exchange lands", ["determination in public interest"], [], "", "", "", [], ""⟩,
        ⟨.duty, "public body", "hold proceeds for park acquisition maintenance improvement", ["sale alienation or conveyance takes place"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 7⟩, [⟨.procedure, "county governing body", "hold hearing on proposed agreements or alienation", [], [], "before order or agreement without election", "", "", [], ""⟩,
        ⟨.procedure, "county governing body", "publish hearing notice weekly for two weeks", [], [], "", "", "newspaper circulated generally within county", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s275_335 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.power, "governing body of county", "exchange county forest land for equal value", ["exchange in county best interest", "exchange land immediately incorporated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.procedure, "governing body of county", "hold hearing on proposed exchange", [], [], "before making order for exchange", "", "", [], ""⟩,
        ⟨.procedure, "governing body of county", "publish notice weekly for two consecutive weeks", [], [], "", "", "newspaper circulated generally within county", [], ""⟩,
        ⟨.procedure, "governing body of county", "hold hearing not less than five days post-notice", [], [], "not less than five days post-notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.procedure, "governing body of county", "make exchange by order supported by value reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3/a", some 3⟩, [⟨.procedure, "county assessor", "submit report of value of exchanged properties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3/b", some 4⟩, [⟨.procedure, "county forester or qualified agent", "submit report of value of exchanged properties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 5⟩, [⟨.effect, "exchange under section", "may include timber on land involved", ["timber value established under subsection 3"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5", some 6⟩, [⟨.duty, "governing body of county", "reserve all rights of way in exchanged lands", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s275_340 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.power, "county governing body", "sell timber or lease mineral/oil/gas rights", ["sale or lease in county best interests"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county governing body", "conduct competitive bidding by published advertisement", ["sales of products exceeding $5000"], [], "weekly for two successive weeks", "value exceeds $5000", "", [], ""⟩,
        ⟨.effect, "county governing body decision", "final conclusive and nonreviewable", ["multiple bids received or doubt on highest"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "bidder", "accompany bid with certified check or bond", [], [], "", "sum determined by county governing body", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_360 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "governing bodies of several counties", "record certified copies of orders in deed records", [], [], "", "", "county where lands located", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s275_370 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.effect, "pre-1941 county deeds and conveyances", "validated and declared legal and fully effective", [], [], "executed and delivered before January 1 1941", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s275_020, c_s275_027, c_s275_030, c_s275_040, c_s275_060, c_s275_070, c_s275_080, c_s275_088, c_s275_090, c_s275_105, c_s275_110, c_s275_120, c_s275_130, c_s275_140, c_s275_150, c_s275_160, c_s275_180, c_s275_188, c_s275_190, c_s275_200, c_s275_210, c_s275_220, c_s275_225, c_s275_240, c_s275_250, c_s275_260, c_s275_275, c_s275_290, c_s275_294, c_s275_296, c_s275_298, c_s275_300, c_s275_310, c_s275_312, c_s275_314, c_s275_316, c_s275_318, c_s275_320, c_s275_330, c_s275_335, c_s275_340, c_s275_360, c_s275_370]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s275_020, c_s275_027, c_s275_030, c_s275_040, c_s275_060, c_s275_070, c_s275_080, c_s275_088, c_s275_090, c_s275_105, c_s275_110, c_s275_120, c_s275_130, c_s275_140, c_s275_150, c_s275_160, c_s275_180, c_s275_188, c_s275_190, c_s275_200, c_s275_210, c_s275_220, c_s275_225, c_s275_240, c_s275_250, c_s275_260, c_s275_275, c_s275_290, c_s275_294, c_s275_296, c_s275_298, c_s275_300, c_s275_310, c_s275_312, c_s275_314, c_s275_316, c_s275_318, c_s275_320, c_s275_330, c_s275_335, c_s275_340, c_s275_360, c_s275_370].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T275.N0
