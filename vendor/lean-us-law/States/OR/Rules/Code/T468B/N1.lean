import UsLaw.Kernel.Norm
import States.OR.Code.T468B.S0

namespace States.OR.Rules.Code.T468B.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T468B.«s468B.450»
noncomputable abbrev x1 : Sec := States.OR.Code.T468B.«s468B.455»
noncomputable abbrev x2 : Sec := States.OR.Code.T468B.«s468B.460»
noncomputable abbrev x3 : Sec := States.OR.Code.T468B.«s468B.475»
noncomputable abbrev x4 : Sec := States.OR.Code.T468B.«s468B.485»
noncomputable abbrev x5 : Sec := States.OR.Code.T468B.«s468B.495»
noncomputable abbrev x6 : Sec := States.OR.Code.T468B.«s468B.500»
noncomputable abbrev x7 : Sec := States.OR.Code.T468B.«s468B.510»
noncomputable abbrev x8 : Sec := States.OR.Code.T468B.«s468B.513»
noncomputable abbrev x9 : Sec := States.OR.Code.T468B.«s468B.516»
noncomputable abbrev x10 : Sec := States.OR.Code.T468B.«s468B.519»
noncomputable abbrev x11 : Sec := States.OR.Code.T468B.«s468B.522»
noncomputable abbrev x12 : Sec := States.OR.Code.T468B.«s468B.525»
noncomputable abbrev x13 : Sec := States.OR.Code.T468B.«s468B.550»
noncomputable abbrev x14 : Sec := States.OR.Code.T468B.«s468B.555»
noncomputable abbrev x15 : Sec := States.OR.Code.T468B.«s468B.600»
noncomputable abbrev x16 : Sec := States.OR.Code.T468B.«s468B.650»
noncomputable abbrev x17 : Sec := States.OR.Code.T468B.«s468B.653»

noncomputable def c_s468B_450 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.penalty, "discharger of oil into waters", "civil penalty commensurate with damage", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DEQ", "determine penalty with Fish and Wildlife Director", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of DEQ", "impose penalty under ORS 468.135", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "director", "remit, mitigate penalty or discontinue prosecution", [], [], "within 15 days of notice receipt", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s468B_455 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.establishment, "State Treasury", "Oil Spillage Control Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "credit interest to Oil Spillage Control Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.appropriation, "State Treasury", "pay ORS 468B.450 (1) penalties into fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.appropriation, "DEQ", "use fund for cleanup costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.appropriation, "DEQ", "use fund for reviewing contingency plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.appropriation, "DEQ", "use fund for training and verifying preparedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.appropriation, "DEQ", "use fund for verifying financial responsibility proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 6⟩, [⟨.appropriation, "DEQ", "use fund for reviewing and revising plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/f", some 7⟩, [⟨.appropriation, "DEQ", "use fund for restoring fish and wildlife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 8⟩, [⟨.power, "Environmental Quality Commission", "approve investment of fund moneys", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "credit investment earnings to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 9⟩, [⟨.prohibition, "DEQ", "use fund for unauthorized purpose", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s468B_460 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Environmental Quality Commission", "adopt rules for ORS 468B.450 and 468B.455", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468B_475 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.purpose, "Legislative Assembly", "establish financial assurance for ships transporting oil", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468B_485 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.permission, "person", "establish financial assurance by insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.permission, "person", "establish financial assurance by surety bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.permission, "person", "establish financial assurance by self-insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.permission, "person", "establish financial assurance by commission-approved evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 5⟩, [⟨.duty, "bonding company", "be authorized in United States", ["bond filed under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.duty, "owner or operator of ship", "keep documentation on ship or file DEQ", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner or operator other ship", "maintain Coast Guard certificate on ship", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s468B_495 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "DEQ", "develop interagency spill response plan", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "DEQ", "work with agencies, railroads, and volunteers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "DEQ", "make plan consistent with hazardous material system", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s468B_500 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "plan", "include maps and information about waters", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DEQ", "use and expand Energy mapping system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "plan", "include index of response personnel and equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "plan", "include spill response strategy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 4⟩, [⟨.duty, "plan", "coordinate coastal and ocean information systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 5⟩, [⟨.duty, "plan", "coordinate interstate spill response and recovery", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s468B_510 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "bulk oils or liquid fuels terminal", "facility in specified counties with storage capacity", [], [], "", "", "Columbia, Multnomah, Lane County", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x7, "2", some 4⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x7, "2/a/A", some 6⟩, [⟨.duty, "owner or operator of terminal", "assess seismic risk to buildings and components", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/B", some 7⟩, [⟨.duty, "owner or operator of terminal", "assess seismic risk to bulk storage tanks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/C", some 8⟩, [⟨.duty, "owner or operator of terminal", "assess seismic risk to containment structures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/D", some 9⟩, [⟨.duty, "owner or operator of terminal", "assess seismic risk to transloading facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/E", some 10⟩, [⟨.duty, "owner or operator of terminal", "assess seismic risk to loading racks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/F", some 11⟩, [⟨.duty, "owner or operator of terminal", "assess seismic risk to control equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/G", some 12⟩, [⟨.duty, "owner or operator of terminal", "assess seismic risk to other structures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 13⟩, [⟨.duty, "owner or operator of terminal", "determine vulnerability to liquefaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 14⟩, [⟨.duty, "owner or operator of terminal", "determine if designed for Cascadia magnitude 9.0", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 15⟩, [⟨.duty, "owner or operator of terminal", "determine vulnerable structures and safe operating procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 16⟩, [⟨.duty, "DEQ", "review and approve qualifying assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 18⟩, [⟨.power, "Environmental Quality Commission", "adopt seismic vulnerability assessment rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 19⟩, [], true⟩,
    ⟨⟨x7, "4/b/A", some 20⟩, [⟨.power, "Environmental Quality Commission", "require updates upon retrofit or reconstruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b/B", some 21⟩, [⟨.power, "Environmental Quality Commission", "require updates based on scientific findings", [], [], "no more than once every 3 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/c", some 22⟩, [⟨.power, "Environmental Quality Commission", "adopt revised liquefaction standards by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s468B_513 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "owner or operator of terminal", "implement DEQ-approved mitigation plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.duty, "Environmental Quality Commission", "adopt plan content and approval rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.duty, "Environmental Quality Commission", "adopt training, exercise, and inspection rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.duty, "Environmental Quality Commission", "adopt rules minimizing community and resource impacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 5⟩, [⟨.duty, "Environmental Quality Commission", "adopt storage tank inspection rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/e", some 6⟩, [⟨.duty, "Environmental Quality Commission", "adopt new storage tank construction standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/f", some 7⟩, [⟨.duty, "Environmental Quality Commission", "adopt existing storage tank seismic standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/g", some 8⟩, [⟨.duty, "Environmental Quality Commission", "adopt generator and electrical hookup rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/h", some 9⟩, [⟨.duty, "Environmental Quality Commission", "adopt interagency review provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/i", some 10⟩, [], true⟩,
    ⟨⟨x8, "2/i/A", some 11⟩, [⟨.duty, "Environmental Quality Commission", "adopt update rules according to schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/i/B", some 12⟩, [⟨.duty, "Environmental Quality Commission", "adopt update rules upon retrofit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/i/C", some 13⟩, [⟨.duty, "Environmental Quality Commission", "adopt update rules upon technical findings", [], [], "no more than once every 3 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/j", some 14⟩, [⟨.duty, "Environmental Quality Commission", "adopt fees covering review costs", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "DEQ", "deposit review fees in Mitigation Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/k", some 15⟩, [⟨.power, "Environmental Quality Commission", "adopt financial assistance rules for terminal improvements", ["federal funds made available"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s468B_516 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "confidential business information", "exempt from public disclosure", [], [], "", "", "", [], ""⟩,
        ⟨.power, "DEQ", "disclose summarized or aggregated data", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468B_519 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.prohibition, "owner or operator of terminal", "retaliate against employee reporting legal violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.prohibition, "owner or operator of terminal", "retaliate against employee reporting safety risk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.effect, "section", "enforceable under ORS chapter 659A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [⟨.right, "employee", "pursue additional common law or other remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s468B_522 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.exemption, "bulk oils or liquid fuels terminal", "requirements preempted by 49 U.S.C. 60101 et seq.", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468B_525 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.establishment, "State Treasury", "Seismic Risk Mitigation Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "credit interest to Seismic Risk Mitigation Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.appropriation, "fund", "consists of legislative appropriations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.appropriation, "fund", "consists of deposited fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.appropriation, "fund", "consists of federal or state transfers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 5⟩, [⟨.appropriation, "fund", "consists of gifts, grants, and donations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 7⟩, [⟨.appropriation, "DEQ", "use fund for reviewing plans and assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 8⟩, [⟨.appropriation, "DEQ", "use fund for grants and financial assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s468B_550 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.purpose, "section and ORS 468B.555", "known as Willamette Watershed Improvement Trading Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468B_555 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "DEQ", "develop pollutant reduction trading program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "DEQ", "prioritize Willamette River and listed pollutants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x14, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x14, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x14, "3", some 7⟩, [], true⟩,
    ⟨⟨x14, "3/a", some 8⟩, [⟨.duty, "DEQ", "develop trade agreement assistance procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 9⟩, [⟨.duty, "DEQ", "provide oversight of trading agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/c", some 10⟩, [⟨.duty, "DEQ", "minimize administrative and technical requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/d", some 11⟩, [⟨.duty, "DEQ", "emphasize practical trading procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 13⟩, [⟨.power, "DEQ", "assess reasonable fees to trading parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b", some 14⟩, [⟨.duty, "DEQ", "make every effort to minimize fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c", some 15⟩, [⟨.appropriation, "DEQ account", "deposit fees; continuously appropriated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 16⟩, [⟨.duty, "DEQ", "seek necessary EPA approvals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 17⟩, [⟨.duty, "DEQ", "seek minimum $200,000 federal funding", [], [], "", "$200,000", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 18⟩, [⟨.prohibition, "any person", "engage in federally prohibited activity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s468B_600 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "Department of Environmental Quality", "develop and maintain bloom monitoring strategy", [], [], "", "", "with Oregon Health Authority", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "Department of Environmental Quality", "develop monitoring system for susceptible waters", [], [], "", "", "with Oregon Health Authority", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "Department of Environmental Quality", "produce data for health risk determinations", [], [], "", "", "with Oregon Health Authority", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.duty, "Department of Environmental Quality", "maintain clearinghouse of water quality samples", [], [], "", "", "with Oregon Health Authority", [], ""⟩], true⟩,
    ⟨⟨x15, "1/e", some 5⟩, [⟨.duty, "Department of Environmental Quality", "identify pollutant sources contributing to blooms", [], [], "", "", "with Oregon Health Authority", [], ""⟩], true⟩,
    ⟨⟨x15, "1/f", some 6⟩, [⟨.duty, "Department of Environmental Quality", "develop and implement pollutant reduction strategies", [], [], "", "", "with Oregon Health Authority", [], ""⟩], true⟩,
    ⟨⟨x15, "1/g", some 7⟩, [⟨.duty, "Department of Environmental Quality", "evaluate effectiveness of pollutant reduction strategies", [], [], "", "", "with Oregon Health Authority", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 9⟩, [⟨.duty, "Department of Environmental Quality", "make efforts to determine bloom causes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 10⟩, [⟨.duty, "Department of Environmental Quality", "develop pollution reduction plans with persons", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10]⟩

noncomputable def c_s468B_650 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "encourage and expand water reuse opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "state agencies work together on reuse", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s468B_653 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.establishment, "Department of Environmental Quality", "establish and lead water reuse team", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "named state agencies", "participate in water reuse team", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "other state agencies", "participate in water reuse team", ["requested by DEQ"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Environmental Quality", "enter into interagency agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.duty, "Department of Environmental Quality", "provide water reuse training and education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.duty, "Department of Environmental Quality", "identify and resolve internal reuse barriers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.duty, "Department of Environmental Quality", "evaluate other states' protective reuse approaches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [⟨.duty, "Department of Environmental Quality", "identify and propose needed regulatory changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/e", some 6⟩, [⟨.duty, "Department of Environmental Quality", "improve interagency collaboration and resolve conflicts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/f", some 7⟩, [⟨.duty, "Department of Environmental Quality", "ensure reuse information is publicly accessible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/g", some 8⟩, [⟨.duty, "Department of Environmental Quality", "promote responsiveness to reuse information requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/h", some 9⟩, [⟨.duty, "Department of Environmental Quality", "develop reuse technical assistance guidance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/i", some 10⟩, [⟨.duty, "Department of Environmental Quality", "establish water reuse goals and metrics", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s468B_450, c_s468B_455, c_s468B_460, c_s468B_475, c_s468B_485, c_s468B_495, c_s468B_500, c_s468B_510, c_s468B_513, c_s468B_516, c_s468B_519, c_s468B_522, c_s468B_525, c_s468B_550, c_s468B_555, c_s468B_600, c_s468B_650, c_s468B_653]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s468B_450, c_s468B_455, c_s468B_460, c_s468B_475, c_s468B_485, c_s468B_495, c_s468B_500, c_s468B_510, c_s468B_513, c_s468B_516, c_s468B_519, c_s468B_522, c_s468B_525, c_s468B_550, c_s468B_555, c_s468B_600, c_s468B_650, c_s468B_653].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T468B.N1
