import UsLaw.Kernel.Norm
import States.OR.Code.T714.S0

namespace States.OR.Rules.Code.T714.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T714.«s714.015»
noncomputable abbrev x1 : Sec := States.OR.Code.T714.«s714.025»
noncomputable abbrev x2 : Sec := States.OR.Code.T714.«s714.035»
noncomputable abbrev x3 : Sec := States.OR.Code.T714.«s714.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T714.«s714.049»
noncomputable abbrev x5 : Sec := States.OR.Code.T714.«s714.054»
noncomputable abbrev x6 : Sec := States.OR.Code.T714.«s714.059»
noncomputable abbrev x7 : Sec := States.OR.Code.T714.«s714.064»
noncomputable abbrev x8 : Sec := States.OR.Code.T714.«s714.069»
noncomputable abbrev x9 : Sec := States.OR.Code.T714.«s714.075»
noncomputable abbrev x10 : Sec := States.OR.Code.T714.«s714.079»
noncomputable abbrev x11 : Sec := States.OR.Code.T714.«s714.095»
noncomputable abbrev x12 : Sec := States.OR.Code.T714.«s714.105»
noncomputable abbrev x13 : Sec := States.OR.Code.T714.«s714.205»
noncomputable abbrev x14 : Sec := States.OR.Code.T714.«s714.210»
noncomputable abbrev x15 : Sec := States.OR.Code.T714.«s714.270»
noncomputable abbrev x16 : Sec := States.OR.Code.T714.«s714.280»
noncomputable abbrev x17 : Sec := States.OR.Code.T714.«s714.285»
noncomputable abbrev x18 : Sec := States.OR.Code.T714.«s714.290»
noncomputable abbrev x19 : Sec := States.OR.Code.T714.«s714.295»
noncomputable abbrev x20 : Sec := States.OR.Code.T714.«s714.300»
noncomputable abbrev x21 : Sec := States.OR.Code.T714.«s714.305»
noncomputable abbrev x22 : Sec := States.OR.Code.T714.«s714.310»
noncomputable abbrev x23 : Sec := States.OR.Code.T714.«s714.315»
noncomputable abbrev x24 : Sec := States.OR.Code.T714.«s714.992»
noncomputable abbrev x25 : Sec := States.OR.Code.T714.«s714.995»

noncomputable def c_s714_015 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.prohibition, "banking institutions", "establish branches not authorized in cited statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1/a", some 1⟩, [⟨.permission, "banking institution", "establish and operate branches", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "banking institution", "file notice with director", [], [], "not later than 30 days before establishing", "", "", [], ""⟩,
        ⟨.duty, "director", "promptly advise if notice incomplete", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.power, "director", "limit or restrict establishing additional branch", ["establishment adversely affects safety and soundness"], [], "", "", "", [], ""⟩,
        ⟨.right, "banking institution", "appeal director decision in contested case", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.definition, "temporary branch", "branch operating up to 60 days", [], [], "", "up to 60 days", "", [], ""⟩,
        ⟨.effect, "temporary branch duration", "may not be extended", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "pay $100 temporary branch application fee", [], [], "", "$100", "", [], ""⟩,
        ⟨.power, "director", "establish rules regarding temporary branches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.effect, "foreign, insular, or dependency branches", "subject to ORS 714.025 and 714.045", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s714_035 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "banking institution", "establish mobile banking or trust facilities", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "mobile banking facilities", "operate within Oregon and other states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.permission, "banking institution", "establish foreign or insular branches", ["stockholder equity of at least $1 million"], [], "", "$1,000,000", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "operating banking institution", "furnish condition information to director upon demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "director", "order special examinations of foreign branches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "director", "promulgate rules regarding foreign branches", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s714_049 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "director", "investigate each notice filed under ORS 714.025", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "provide non-Oregon notice to local regulator", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "director", "not bound by local regulator comments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_054 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "director", "limit or restrict establishing interstate branch", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "director inaction within 30 days", "deemed decision not to limit interstate branch", [], [], "within 30 days after complete notice", "", "", [], ""⟩,
        ⟨.power, "director", "limit or restrict foreign or insular branch", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "director inaction within 90 days", "deemed decision not to limit foreign branch", [], [], "within 90 days after complete notice", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_059 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "director", "issue certificate authorizing branch to conduct business", ["requested by banking institution"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_064 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "branch", "commence business within one year after notice", [], [], "within 1 year after filing notice", "", "", [], ""⟩,
        ⟨.power, "director", "extend period to commence business for 1 year", [], [], "", "1 additional year", "", [], ""⟩,
        ⟨.effect, "director", "notice deemed withdrawn if business not commenced", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "branch", "open or operate after deemed withdrawal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_069 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "banking institution", "exercise same powers at other-state branches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "banking institution", "exercise same powers and federal powers abroad", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "banking institution", "engage in unauthorized activities within this state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s714_075 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Oregon commercial or savings bank", "report branch deposits upon director call", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "non-Oregon or federal bank holding state deposits", "report Oregon branch deposits upon call", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s714_079 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.permission, "banking institution", "close and relocate branches", ["provides director required federal closure notice"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_095 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.permission, "out-of-state bank", "occupy initial branches in state", ["acquired in accordance with chapters 711 and 713"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.permission, "out-of-state bank", "open, occupy, and maintain additional branches", ["properly occupying branches under state law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.right, "out-of-state bank", "exercise powers at branches under applicable law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s714_105 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.permission, "extranational banking institution", "occupy and maintain branches in Oregon", [], [], "", "", "permitted by law", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.permission, "extranational banking institution", "exercise powers and activities at branches", [], [], "", "", "permitted by law", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s714_205 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "operator of ATM", "disclose fee to ATM users", ["operator charges fee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.procedure, "operator of ATM", "make fee disclosure electronically during transaction", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.procedure, "operator of ATM", "allow person to cancel without fee", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.duty, "operator of ATM", "print fee disclosure on transaction receipt", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 3⟩, [⟨.power, "Director of DCBS", "adopt rules conforming disclosures to federal law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 4⟩, [⟨.power, "Director of DCBS", "adopt rules conforming disclosures to federal regulation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s714_210 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.permission, "banking institution", "make available ATMs for customers and others", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ATM transaction", "subject to verification by banking institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.exemption, "establishment and maintenance of ATMs", "ORS 714.025 does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s714_270 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.prohibition, "any person", "use ATM to obtain third-party account info", [], ["prior approval of authorized signer"], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "use approval to obtain unnecessary information", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_280 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "enhance safety of ATM and night deposit users", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Legislative Assembly", "preempt local safety rules on ATMs and depots", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "provide evaluation means without mandatory relocation duty", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s714_285 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "operator", "adopt safety evaluation procedures before installing ATM", [], [], "before installation", "", "", [], ""⟩,
        ⟨.duty, "operator", "adopt safety procedures for existing ATMs", [], [], "not later than July 1 1994", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.procedure, "procedures", "include consideration of lighting standards compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.procedure, "procedures", "include consideration of obstructions and vegetation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.procedure, "procedures", "include consideration of known violent crime incidence", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s714_290 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "operator", "comply with ORS 714.295", ["installed after July 1 1994", "operator controls area"], [], "", "", "", [], ""⟩,
        ⟨.duty, "operator", "comply with ORS 714.295", ["operator controls area", "existing on July 1 1994"], [], "optional until July 1 1996; mandatory after", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "site lessor controlling area", "comply with ORS 714.295", ["installed after July 1 1994", "operator lacks control"], [], "", "", "", [], ""⟩,
        ⟨.duty, "site lessor controlling area", "comply with ORS 714.295", ["existing on July 1 1994", "operator lacks control"], [], "no later than July 1 1996", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s714_295 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "person responsible for facility", "provide lighting during darkness per standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "person responsible for facility", "minimum 10 candlefoot power at face", [], [], "", "10 candlefoot; 5 feet", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "person responsible for facility", "minimum 2 candlefoot power within 50 feet", [], [], "", "2 candlefoot; 50 feet", "", [], ""⟩,
        ⟨.duty, "person responsible for facility", "minimum 2 candlefoot power along adjacent side", ["within 10 feet of corner"], [], "", "2 candlefoot; 40 feet", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "person responsible for facility", "minimum 2 candlefoot power in parking area", [], [], "", "2 candlefoot; 60 feet", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s714_300 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "issuer of access device", "furnish notices of basic safety precautions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "issuer of access device", "personally deliver or mail to in-state address", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "issuer of access device", "furnish notice at or before issuing device", ["issued after July 1 1994"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "issuer of access device", "deliver or mail notice to customer", ["issued on or before July 1 1994"], [], "on or before December 31 1994", "", "", [], ""⟩,
        ⟨.effect, "one safety notice per household", "satisfies notification responsibilities", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "issuer of access device", "include safety information with other disclosures", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_305 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.exemption, "ATM or night deposit facility", "ORS 714.280(2) and 714.285 to 714.295", ["inside building", "not freestanding enclosure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.exemption, "ATM or night deposit facility", "ORS 714.280(2) and 714.285 to 714.295", ["inside building and transaction conducted inside"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.exemption, "ATM or night deposit facility", "ORS 714.280(2) and 714.285 to 714.295", ["located in area not controlled by operator"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s714_310 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "ORS 714.210 to 714.315", "preempt local safety rules for ATMs and depots", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_315 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "compliance with safety statutes", "creates rebuttable presumption of adequate safety measures", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_992 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.penalty, "knowing violator of ORS 714.270", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s714_995 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.penalty, "banking institution", "penalty up to $1000 per day", ["operating branch without filed notice"], [], "", "up to $1,000 per day", "", [], ""⟩,
        ⟨.procedure, "Director of DCBS", "assess and collect penalty under ORS 706.570(3)", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s714_015, c_s714_025, c_s714_035, c_s714_045, c_s714_049, c_s714_054, c_s714_059, c_s714_064, c_s714_069, c_s714_075, c_s714_079, c_s714_095, c_s714_105, c_s714_205, c_s714_210, c_s714_270, c_s714_280, c_s714_285, c_s714_290, c_s714_295, c_s714_300, c_s714_305, c_s714_310, c_s714_315, c_s714_992, c_s714_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s714_015, c_s714_025, c_s714_035, c_s714_045, c_s714_049, c_s714_054, c_s714_059, c_s714_064, c_s714_069, c_s714_075, c_s714_079, c_s714_095, c_s714_105, c_s714_205, c_s714_210, c_s714_270, c_s714_280, c_s714_285, c_s714_290, c_s714_295, c_s714_300, c_s714_305, c_s714_310, c_s714_315, c_s714_992, c_s714_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T714.N0
