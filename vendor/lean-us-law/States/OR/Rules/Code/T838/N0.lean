import UsLaw.Kernel.Norm
import States.OR.Code.T838.S0

namespace States.OR.Rules.Code.T838.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T838.«s838.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T838.«s838.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T838.«s838.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T838.«s838.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T838.«s838.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T838.«s838.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T838.«s838.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T838.«s838.040»
noncomputable abbrev x8 : Sec := States.OR.Code.T838.«s838.045»
noncomputable abbrev x9 : Sec := States.OR.Code.T838.«s838.050»
noncomputable abbrev x10 : Sec := States.OR.Code.T838.«s838.055»
noncomputable abbrev x11 : Sec := States.OR.Code.T838.«s838.060»
noncomputable abbrev x12 : Sec := States.OR.Code.T838.«s838.065»
noncomputable abbrev x13 : Sec := States.OR.Code.T838.«s838.070»
noncomputable abbrev x14 : Sec := States.OR.Code.T838.«s838.075»

noncomputable def c_s838_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "District", "airport district established under this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "District board", "governing body of the district", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s838_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.procedure, "most populous county board", "initiate district formation by resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.procedure, "airport-owning city board", "initiate district formation by resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.permission, "petition or resolution", "request permanent rate limit election", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "election authority", "hold rate limit election with formation", ["requested by petition or resolution"], [], "", "", "", [], ""⟩,
        ⟨.duty, "election authority", "include proposed permanent rate limit", ["requested by petition or resolution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.procedure, "district", "conduct formation under ORS chapter 198", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "district", "elect board members after formation election", ["multi-county district proposed"], [], "", "", "", [], ""⟩,
        ⟨.permission, "district", "propose permanent rate limit at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 5⟩, [⟨.prohibition, "district", "include county without elector approval", [], ["majority electors approve inclusion"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 6⟩, [⟨.prohibition, "district", "include city airport without city approval", [], ["city council approves", "city electors approve"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s838_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "district", "establish permanent rate limit at election", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "confer with territory entities on limit", ["petition makes both authorized requests"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "determine rate limit to propose", ["petition makes both authorized requests"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "propose specified limit on ballot", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proposed rate limit", "becomes initial permanent rate limit", ["district established at election"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s838_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "district", "district board of 5 or 7 members", [], [], "", "5 or 7 members", "", [], ""⟩,
        ⟨.effect, "district board member", "four-year term of office", [], ["subsection 2 of this section"], "", "4 years", "", [], ""⟩,
        ⟨.procedure, "candidates for board", "nominated and elected under statutory procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "first board members", "meet, organize, and take oath", [], [], "within 40 days after election", "", "", [], ""⟩,
        ⟨.procedure, "district board", "determine member terms by lot", [], [], "at first meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x3, "2/a/A", some 3⟩, [⟨.effect, "four members of seven-member board", "terms expire June 30 after election", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a/B", some 4⟩, [⟨.effect, "three members of seven-member board", "terms expire second June 30", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x3, "2/b/A", some 6⟩, [⟨.effect, "three members of five-member board", "terms expire June 30 after election", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b/B", some 7⟩, [⟨.effect, "two members of five-member board", "terms expire second June 30", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [⟨.duty, "chairperson of county body", "convene first board meeting and preside", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s838_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.effect, "ORS chapter 255", "governs nomination and election of members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.effect, "ORS chapter 255", "governs conduct of district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.right, "electors of district", "exercise initiative and referendum powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s838_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "district board", "choose chairperson for ensuing year", [], [], "first meeting after July 1", "", "", [], ""⟩,
        ⟨.duty, "chairperson", "preside and perform prescribed functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "district board", "fill vacancies under ORS 198.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "district board", "adopt and enforce procedural rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s838_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "airport district", "exercise powers to carry out objectives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "district powers", "vested in district board", [], ["contrary chapter provisions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "airport district", "considered district under ORS chapter 198", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s838_040 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "district", "operate airports and acquire property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s838_045 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "district board", "enact regulations for airport policing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s838_050 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "district board", "employ necessary assistance on board terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s838_055 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "district", "contract for facility operation or functions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district", "assume functions of local governments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s838_060 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "district", "levy annual ad valorem tax", [], [], "", "not to exceed 0.5 percent", "", [], ""⟩,
        ⟨.power, "district", "levy special tax to pay bonds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "apply special tax only to bonds", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "district", "apply available funds to bond debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "district", "levy taxes annually under ORS 310.060", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county officer", "collect and turn over district taxes", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county officer", "extend district levy like city taxes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "property", "subject to tax sale for nonpayment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "district", "classify property and prescribe different rates", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s838_065 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "district", "borrow money through general obligation bonds", ["authorized at election"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district", "exceed 10 percent real market value", [], [], "", "10 percent maximum", "", [], ""⟩,
        ⟨.duty, "district", "condition bonds to pay bearer semiannually", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "general obligation bonds", "mature serially up to 30 years", [], [], "", "up to 30 years", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "district", "issue revenue bonds without election", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "pay revenue bonds solely from revenues", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "revenue bonds", "exempt from general obligation percentage limit", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "include payment limitation in revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.procedure, "district", "issue all bonds under chapter 287A", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s838_070 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "district board", "call general obligation bond elections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s838_075 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "district board", "issue refunding bonds by resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s838_005, c_s838_010, c_s838_015, c_s838_020, c_s838_025, c_s838_030, c_s838_035, c_s838_040, c_s838_045, c_s838_050, c_s838_055, c_s838_060, c_s838_065, c_s838_070, c_s838_075]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s838_005, c_s838_010, c_s838_015, c_s838_020, c_s838_025, c_s838_030, c_s838_035, c_s838_040, c_s838_045, c_s838_050, c_s838_055, c_s838_060, c_s838_065, c_s838_070, c_s838_075].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T838.N0
