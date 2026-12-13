import UsLaw.Kernel.Norm
import States.OR.Code.T318.S0

namespace States.OR.Rules.Code.T318.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T318.«s318.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T318.«s318.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T318.«s318.031»
noncomputable abbrev x3 : Sec := States.OR.Code.T318.«s318.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T318.«s318.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T318.«s318.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T318.«s318.074»
noncomputable abbrev x7 : Sec := States.OR.Code.T318.«s318.106»
noncomputable abbrev x8 : Sec := States.OR.Code.T318.«s318.130»

noncomputable def c_s318_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "chapter", "cited as Corporation Income Tax Act 1955", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "administer chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s318_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "Oregon taxable income of corporation", "tax imposed at ORS 317.061 rate", [], ["income subject to ORS chapter 317"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "income from sources within state", "property or activity income within state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "net long-term capital gain income", "taxed at rate under ORS 317.063", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s318_031 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "ORS 305.140, 305.150, chapters 314, 317, listed sections", "incorporated into and part of chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s318_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.exemption, "foreign corporation with limited storage activities", "exempt from chapter", [], ["affiliated with corporation doing business in Oregon"], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Revenue", "determine affiliation under IRC section 1504", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s318_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Department of Revenue", "employ personnel; prescribe rules, forms, tables", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s318_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Department of Revenue", "pay net revenue to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "net revenue", "held in General Fund as miscellaneous receipts", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Revenue", "retain working balance for refunds up to $50,000", [], [], "", "$50,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s318_074 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Department of Revenue", "deposit tax above 7.5% into Rainy Day Fund", [], [], "tax years 2013-2016", "> 7.5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Department of Revenue", "deposit tax above 7.2% into Rainy Day Fund", [], [], "tax years on/after January 1, 2017", "> 7.2 percent", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "Department of Revenue", "estimate revenue received during biennium", [], [], "before end of each biennium", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "transfer estimated amount into Rainy Day Fund", [], [], "on or before June 30 odd-year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s318_106 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "ORS 317.151", "incorporated into chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s318_130 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "ORS 317.329", "incorporated into chapter by reference", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s318_010, c_s318_020, c_s318_031, c_s318_040, c_s318_060, c_s318_070, c_s318_074, c_s318_106, c_s318_130]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s318_010, c_s318_020, c_s318_031, c_s318_040, c_s318_060, c_s318_070, c_s318_074, c_s318_106, c_s318_130].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T318.N0
