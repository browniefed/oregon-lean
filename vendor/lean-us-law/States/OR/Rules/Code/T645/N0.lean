import UsLaw.Kernel.Norm
import States.OR.Code.T645.S0

namespace States.OR.Rules.Code.T645.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T645.«s645.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T645.«s645.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T645.«s645.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T645.«s645.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T645.«s645.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T645.«s645.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T645.«s645.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T645.«s645.040»
noncomputable abbrev x8 : Sec := States.OR.Code.T645.«s645.200»
noncomputable abbrev x9 : Sec := States.OR.Code.T645.«s645.205»
noncomputable abbrev x10 : Sec := States.OR.Code.T645.«s645.210»
noncomputable abbrev x11 : Sec := States.OR.Code.T645.«s645.215»
noncomputable abbrev x12 : Sec := States.OR.Code.T645.«s645.220»
noncomputable abbrev x13 : Sec := States.OR.Code.T645.«s645.225»
noncomputable abbrev x14 : Sec := States.OR.Code.T645.«s645.230»
noncomputable abbrev x15 : Sec := States.OR.Code.T645.«s645.300»
noncomputable abbrev x16 : Sec := States.OR.Code.T645.«s645.305»
noncomputable abbrev x17 : Sec := States.OR.Code.T645.«s645.310»
noncomputable abbrev x18 : Sec := States.OR.Code.T645.«s645.315»
noncomputable abbrev x19 : Sec := States.OR.Code.T645.«s645.320»
noncomputable abbrev x20 : Sec := States.OR.Code.T645.«s645.950»
noncomputable abbrev x21 : Sec := States.OR.Code.T645.«s645.990»

noncomputable def c_s645_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Board of trade", "person buying selling or receiving commodity for consignment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Commodity", "all goods articles products foreign currency or items", [], ["rule of director", "real property or farm timber products"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "Commodity contract", "account agreement or contract for speculation or investment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contract for commodities", "presumed offered or sold for speculation investment", [], ["evidence to the contrary"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "Commodity contract", "excludes contracts requiring delivery within 28 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 5⟩, [⟨.definition, "Commodity merchant", "person required to register with CFTC", [], ["futures association"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 6⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 7⟩, [⟨.definition, "Commodity option", "account agreement or contract giving right without obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 8⟩, [⟨.definition, "Commodity option", "excludes option traded on registered securities exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 9⟩, [⟨.definition, "Director", "Director of DCBS or authorized agent employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 10⟩, [⟨.definition, "Financial institution", "insured institution or trust company under ORS 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 11⟩, [⟨.definition, "Fraud, deceit and defraud", "not limited to common-law deceit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 12⟩, [⟨.definition, "Offer", "every offer regarding commodity contract or option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 13⟩, [⟨.definition, "Person", "individual entity trust organization or government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 14⟩, [⟨.definition, "Sale or sell", "sale contract of sale or disposition for value", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s645_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "person", "sell purchase or offer commodity contract or option", [], ["ORS 645.015", "ORS 645.020"], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "enter into commodity contract or option", [], ["ORS 645.015", "ORS 645.020"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "person", "participate or materially aid prohibited commodity transaction", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s645_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.exemption, "CFTC registered futures or leverage transaction merchant", "prohibitions in ORS 645.010", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.exemption, "person affiliated with and guaranteed by merchant", "prohibitions in ORS 645.010", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.exemption, "member of CFTC designated contract market", "prohibitions in ORS 645.010", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.exemption, "financial institution", "prohibitions in ORS 645.010", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.exemption, "registered broker-dealer under Oregon Securities Law", "prohibitions in ORS 645.010", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 6⟩, [⟨.exemption, "CFTC designated contract market or registered exchange", "prohibitions in ORS 645.010", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 7⟩, [⟨.prohibition, "any person", "claim exemption for transaction prohibited by CFTC", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s645_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "account agreement or transaction", "prohibitions in ORS 645.010", [], [], "", "", "exclusive CFTC jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x3, "2/a/A", some 3⟩, [⟨.exemption, "precious metal contract meeting delivery and depository conditions", "prohibitions in ORS 645.010", [], [], "within seven days from payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a/B", some 4⟩, [⟨.exemption, "precious metal contract meeting delivery and depository conditions", "prohibitions in ORS 645.010", [], [], "within seven days from payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a/C", some 5⟩, [⟨.exemption, "precious metal contract meeting delivery and depository conditions", "prohibitions in ORS 645.010", [], [], "within seven days from payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a/D", some 6⟩, [⟨.exemption, "precious metal contract meeting delivery and depository conditions", "prohibitions in ORS 645.010", [], [], "within seven days from payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 7⟩, [⟨.duty, "depository", "issue instrument evidencing delivery to purchaser", [], ["rule of director"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [⟨.exemption, "commodity contract involving exempt person or investment company", "prohibitions in ORS 645.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s645_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.effect, "ORS 645.010, 645.035 and 645.040", "apply to sellers when offer made in state", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.effect, "ORS 645.010, 645.035 and 645.040", "apply to sellers when offer accepted in state", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 4⟩, [⟨.effect, "ORS 645.010, 645.035 and 645.040", "apply to buyers when offer made in state", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 5⟩, [⟨.effect, "ORS 645.010, 645.035 and 645.040", "apply to buyers when offer accepted in state", [], [], "", "", "in this state", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s645_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.effect, "offer to sell or buy", "deemed made in state when originating here", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.effect, "offer to sell or buy", "deemed made in state when directed here", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x5, "2/a/A", some 5⟩, [⟨.effect, "offer to buy or sell", "deemed accepted in state when communicated here", ["not previously communicated outside state", "s:in this state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a/B", some 6⟩, [⟨.effect, "offer to buy or sell", "deemed accepted in state when communicated here", ["not previously communicated outside state", "s:in this state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 7⟩, [⟨.effect, "acceptance", "communicated in state when directed and received", [], [], "", "", "in this state", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s645_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.prohibition, "person", "act as commodity merchant without CFTC registration", [], ["1/b"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.exemption, "person", "exempt from registration under federal law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.prohibition, "board of trade", "trade contract or option without CFTC designation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s645_040 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.prohibition, "person", "employ device scheme or artifice to defraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.prohibition, "person", "make false statement or omit material fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.prohibition, "person", "engage in fraudulent transaction practice or business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.prohibition, "person", "misappropriate or convert funds security or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 5⟩, [⟨.effect, "act or omission of representative", "deemed act omission or failure of principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [⟨.exemption, "exclusive CFTC jurisdiction transactions", "provisions of this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s645_200 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "director", "make public or private investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "director", "require or permit written statement under oath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "director", "publish information concerning chapter or rule violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.power, "director", "issue cease and desist order", ["reason to believe violation occurring"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s645_205 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "director", "adopt rules to carry out chapter", [], [], "", "", "under ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.power, "director", "prescribe terms and conditions of covered transactions", [], ["exclusive CFTC jurisdiction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.power, "director", "exempt person or transaction conditionally or unconditionally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [⟨.prohibition, "director", "adopt rule without required statutory findings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s645_210 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "director", "administer oaths, subpoena witnesses, compel document production", [], [], "", "", "", [], ""⟩,
        ⟨.right, "subpoenaed witness", "receive witness fees and mileage under ORS 44.415", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "circuit court judge", "compel obedience by contempt proceedings", ["director applies", "person disobeys subpoena"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s645_215 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "director", "give interested persons notice of order and hearing", [], ["ORS 183.745"], "", "", "", [], ""⟩,
        ⟨.procedure, "interested person", "file written demand for hearing", [], [], "within 20 days after service", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "director", "hold hearing under ORS chapter 183", ["timely demand filed"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "obtain judicial review without timely hearing demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "director", "enter final order vacating modifying or affirming", [], [], "after hearing", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s645_220 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.right, "aggrieved person", "judicial review under ORS chapter 183", ["timely hearing application filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "director", "vacate modify or enter new order", ["proper cause not decided by court"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s645_225 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "director", "bring circuit court action to enjoin violations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "grant injunction or writ of mandamus", ["proper showing made"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "appoint receiver for defendant or defendant assets", ["violation found"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "require director to post bond", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.power, "director", "include restitution claim on behalf of injured persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.power, "director", "include claim for disgorgement of illegal gains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 4⟩, [⟨.duty, "court", "turn over recovery to General Fund", [], ["court requires other disposition"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s645_230 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "party bringing proceeding", "need not negate exemptions or classifications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party claiming exemption or classification", "bear burden of proof", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s645_300 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.exemption, "person acting in good faith", "civil or criminal liability under chapter", ["conformed with director rule or order"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s645_305 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "courts of this state", "have jurisdiction over violators including nonresidents", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s645_310 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.purpose, "chapter", "protect investors, prosecute fraud, coordinate laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s645_315 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.other, "Oregon Commodity Code", "short title", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s645_320 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "chapter", "does not affect powers under Securities Law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s645_950 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "director or court", "assess penalty up to $5,000 per violation", [], [], "", "maximum $5,000", "", [], ""⟩,
        ⟨.duty, "violator", "pay penalty to General Fund of State Treasury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "continuing violation", "separate violation daily, capped at $20,000", [], [], "", "maximum $20,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.procedure, "director or court", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s645_990 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.penalty, "violator of chapter or rule", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s645_005, c_s645_010, c_s645_015, c_s645_020, c_s645_025, c_s645_030, c_s645_035, c_s645_040, c_s645_200, c_s645_205, c_s645_210, c_s645_215, c_s645_220, c_s645_225, c_s645_230, c_s645_300, c_s645_305, c_s645_310, c_s645_315, c_s645_320, c_s645_950, c_s645_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s645_005, c_s645_010, c_s645_015, c_s645_020, c_s645_025, c_s645_030, c_s645_035, c_s645_040, c_s645_200, c_s645_205, c_s645_210, c_s645_215, c_s645_220, c_s645_225, c_s645_230, c_s645_300, c_s645_305, c_s645_310, c_s645_315, c_s645_320, c_s645_950, c_s645_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T645.N0
