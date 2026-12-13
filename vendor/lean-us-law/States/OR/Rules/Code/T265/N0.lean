import UsLaw.Kernel.Norm
import States.OR.Code.T265.S0

namespace States.OR.Rules.Code.T265.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T265.«s265.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T265.«s265.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T265.«s265.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T265.«s265.050»
noncomputable abbrev x4 : Sec := States.OR.Code.T265.«s265.075»
noncomputable abbrev x5 : Sec := States.OR.Code.T265.«s265.100»
noncomputable abbrev x6 : Sec := States.OR.Code.T265.«s265.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T265.«s265.130»
noncomputable abbrev x8 : Sec := States.OR.Code.T265.«s265.135»
noncomputable abbrev x9 : Sec := States.OR.Code.T265.«s265.140»
noncomputable abbrev x10 : Sec := States.OR.Code.T265.«s265.150»
noncomputable abbrev x11 : Sec := States.OR.Code.T265.«s265.160»
noncomputable abbrev x12 : Sec := States.OR.Code.T265.«s265.200»

noncomputable def c_s265_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "district", "cemetery maintenance district organized under chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s265_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.procedure, "cemetery maintenance district", "formed in manner provided by chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.procedure, "cemetery maintenance district", "file boundary change with assessor and department", [], [], "", "", "for ad valorem taxation", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s265_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "cemetery maintenance district", "formed in area of at least 4000 acres", [], [], "", "at least 4,000 acres", "", [], ""⟩,
        ⟨.procedure, "cemetery maintenance district", "formed in smaller area with minimum valuation", [], [], "", "valuation at least $200,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s265_050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "board of directors", "exercise cemetery maintenance district powers", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "be elector of district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "electors of district", "elect board of three or five directors", [], [], "", "3 or 5 directors", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "each director", "elected for term of four years", [], ["provided by ORS 265.100"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "board of directors", "fill board vacancy under ORS 198.320", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s265_075 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "board of directors", "change number of directors by majority vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "board of directors", "notify county clerk and Secretary of State", [], [], "within 30 days of action; i:board votes to change number", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "electors", "elect two new directors at next election", ["board increases members to five"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "specify term of new directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "board of directors", "determine director positions to eliminate", ["board decreases members to three"], [], "", "", "", [], ""⟩,
        ⟨.right, "director in eliminated position", "complete term", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county clerk or district", "place eliminated positions on subsequent ballot", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s265_100 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "first board directors", "meet, organize, and take oath", [], [], "within 10 days after election certificates", "", "", [], ""⟩,
        ⟨.duty, "first board directors", "determine length of terms by lot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "first three-member board terms", "one expires June 30; two next election", ["board of three directors first elected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "first five-member board terms", "two expire June 30; three next election", ["board of five directors first elected"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s265_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "directors", "call special election of electors", [], [], "", "", "at any regular meeting", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s265_130 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "directors", "hold meetings within district", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "directors", "hold at least one regular monthly meeting", [], [], "", "at least 1 monthly", "", [], ""⟩,
        ⟨.permission, "directors", "hold special meetings under board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "directors", "choose chairperson, secretary, and treasurer", [], [], "at time of organization", "", "", [], ""⟩,
        ⟨.permission, "directors", "appoint same person as secretary and treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "officers", "hold offices until January meeting after election", [], [], "", "", "", [], ""⟩,
        ⟨.power, "officers", "perform duties usual in such cases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "majority of directors", "constitute quorum to do business", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s265_135 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.effect, "ORS chapter 255", "governs nomination and election of directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.effect, "ORS chapter 255", "governs conduct of district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.power, "electors", "exercise initiative and referendum powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s265_140 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "board of directors", "transact all district business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "cemetery maintenance district", "sue and be sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "cemetery maintenance district", "acquire, hold, and operate cemetery land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "cemetery maintenance district", "acquire, maintain, and beautify existing cemeteries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.power, "cemetery maintenance district", "plat and lay out cemetery lots", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.power, "cemetery maintenance district", "make contracts and own personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.power, "cemetery maintenance district", "sell or perpetually lease burial lots", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 6⟩, [⟨.power, "board of directors", "set aside up to half proceeds for fund", [], [], "", "up to 1/2 of proceeds", "", [], ""⟩,
        ⟨.duty, "cemetery maintenance district", "place designated gifts into maintenance fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "cemetery maintenance district", "use fund interest for cemetery upkeep", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "cemetery maintenance district", "invest fund only in authorized securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 7⟩, [⟨.power, "cemetery maintenance district", "do things necessary for district property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 8⟩, [⟨.power, "cemetery maintenance district", "levy tax on taxable district property", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s265_150 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "cemetery maintenance district", "deposit all funds with county treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "cemetery maintenance district", "draw out funds by signed warrant or check", [], ["otherwise provided in subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "county treasurer", "pay over funds to district on request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s265_160 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "unpaid district warrants", "bear interest up to six percent annually", [], [], "", "up to 6 percent per annum", "", [], ""⟩,
        ⟨.duty, "board of directors", "fix interest rate on unpaid warrants", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "cemetery maintenance district", "issue warrants exceeding year's revenue", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s265_200 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.definition, "pioneer cemetery maintenance district", "ORS 265 district in rural county maintaining cemetery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.definition, "rural county", "county with population not greater than 20,000", [], [], "", "population not greater than 20,000", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.permission, "landowner", "annex parcel to pioneer district under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a", some 5⟩, [⟨.duty, "owner of parcel", "submit annexation petition to district governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 6⟩, [⟨.duty, "owner of parcel", "include required declarations and signature on petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 7⟩, [⟨.duty, "governing body of district", "endorse approved annexation petition", ["governing body approves petition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/a", some 9⟩, [⟨.duty, "landowner", "file endorsed annexation petition with county boards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 10⟩, [⟨.duty, "county board", "approve petition", ["petition meets requirements and is sufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c", some 11⟩, [⟨.duty, "county board", "enter order describing boundaries and declaring annexation", ["upon approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/d", some 12⟩, [⟨.duty, "county board", "file boundary change with assessor and department", [], [], "", "", "for ad valorem taxation", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 9, some 10, some 11, some 12]⟩

noncomputable def all : List Coverage := [c_s265_005, c_s265_010, c_s265_020, c_s265_050, c_s265_075, c_s265_100, c_s265_120, c_s265_130, c_s265_135, c_s265_140, c_s265_150, c_s265_160, c_s265_200]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s265_005, c_s265_010, c_s265_020, c_s265_050, c_s265_075, c_s265_100, c_s265_120, c_s265_130, c_s265_135, c_s265_140, c_s265_150, c_s265_160, c_s265_200].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T265.N0
