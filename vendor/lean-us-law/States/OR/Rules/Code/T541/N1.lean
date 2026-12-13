import UsLaw.Kernel.Norm
import States.OR.Code.T541.S0

namespace States.OR.Rules.Code.T541.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T541.«s541.949»
noncomputable abbrev x1 : Sec := States.OR.Code.T541.«s541.950»
noncomputable abbrev x2 : Sec := States.OR.Code.T541.«s541.956»
noncomputable abbrev x3 : Sec := States.OR.Code.T541.«s541.958»
noncomputable abbrev x4 : Sec := States.OR.Code.T541.«s541.960»
noncomputable abbrev x5 : Sec := States.OR.Code.T541.«s541.963»
noncomputable abbrev x6 : Sec := States.OR.Code.T541.«s541.967»
noncomputable abbrev x7 : Sec := States.OR.Code.T541.«s541.969»
noncomputable abbrev x8 : Sec := States.OR.Code.T541.«s541.972»
noncomputable abbrev x9 : Sec := States.OR.Code.T541.«s541.973»
noncomputable abbrev x10 : Sec := States.OR.Code.T541.«s541.974»
noncomputable abbrev x11 : Sec := States.OR.Code.T541.«s541.975»
noncomputable abbrev x12 : Sec := States.OR.Code.T541.«s541.977»
noncomputable abbrev x13 : Sec := States.OR.Code.T541.«s541.978»
noncomputable abbrev x14 : Sec := States.OR.Code.T541.«s541.979»
noncomputable abbrev x15 : Sec := States.OR.Code.T541.«s541.981»
noncomputable abbrev x16 : Sec := States.OR.Code.T541.«s541.982»
noncomputable abbrev x17 : Sec := States.OR.Code.T541.«s541.984»
noncomputable abbrev x18 : Sec := States.OR.Code.T541.«s541.986»
noncomputable abbrev x19 : Sec := States.OR.Code.T541.«s541.987»
noncomputable abbrev x20 : Sec := States.OR.Code.T541.«s541.988»
noncomputable abbrev x21 : Sec := States.OR.Code.T541.«s541.989»
noncomputable abbrev x22 : Sec := States.OR.Code.T541.«s541.990»

noncomputable def c_s541_949 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "Oregon Watershed Enhancement Board", "accept public or private moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "State Treasury", "keep moneys in separate General Fund accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.appropriation, "Oregon Watershed Enhancement Board", "moneys continuously appropriated for specified purpose", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Watershed Enhancement Board", "expend moneys according to terms and conditions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s541_950 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "Governor", "receive gifts, grants, bequests and donations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "Governor", "deposit moneys in grant fund", ["requested by source"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "deposit other moneys in operating fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s541_956 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.purpose, "Watershed Conservation Grant Fund", "fund grants for ORS 541.942 purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.appropriation, "Watershed Conservation Grant Fund moneys", "acquire interests in land or water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.appropriation, "Watershed Conservation Grant Fund moneys", "fund projects protecting fish/wildlife habitat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.appropriation, "Watershed Conservation Grant Fund moneys", "fund projects restoring watershed functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.appropriation, "Watershed Conservation Grant Fund moneys", "fund assessment, planning, design and outreach", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s541_958 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Oregon Watershed Enhancement Board", "award funds only for ORS 541.956 activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.procedure, "funded project", "have matching contribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "funded project", "be approved by technical committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.procedure, "funded project", "provide public benefit through water quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.procedure, "funded project", "provide public benefit through habitat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 5⟩, [⟨.procedure, "funded project", "provide public benefit through watershed function", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s541_960 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "purchased land", "subject to conservation title restrictions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Watershed Enhancement Board", "approve, condition or deny land transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.power, "Oregon Watershed Enhancement Board", "require conditions ensuring consistency with grant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.power, "Oregon Watershed Enhancement Board", "require conditions ensuring grantee ability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.power, "Oregon Watershed Enhancement Board", "require conditions addressing proceeds disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.prohibition, "Oregon Watershed Enhancement Board", "allow transfer resulting in profit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.power, "Oregon Watershed Enhancement Board", "define profit and transfer criteria by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s541_963 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "report biennially to Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "explain partnership process effectiveness in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "describe process modifications in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "recommend future legislative action in report", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s541_967 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "state agency", "submit report to legislative committee first", ["agency requires additional funding or adjustment"], [], "during interim", "", "", [], ""⟩,
        ⟨.duty, "legislative committee", "review request and recommend to Emergency Board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s541_969 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "state agency receiving subaccount moneys", "report biennially to Legislative Assembly", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agency receiving subaccount moneys", "include results of activities in report", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reports", "are in addition to audit reports", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s541_972 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "submit biennial report on Oregon Plan", [], [], "by January 15 even-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "include critical data/information needs in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "include overview of state programs in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "include overview of voluntary activities in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "include summary of investments in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e", some 5⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "include recommendations in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 6⟩, [⟨.duty, "natural resources agency", "provide requested information to board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "natural resources agency", "provide information in board-determined format and times", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 7⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 8⟩, [⟨.definition, "natural resources agency", "Department of Environmental Quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 9⟩, [⟨.definition, "natural resources agency", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/c", some 10⟩, [⟨.definition, "natural resources agency", "State Department of Fish and Wildlife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/d", some 11⟩, [⟨.definition, "natural resources agency", "State Forestry Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/e", some 12⟩, [⟨.definition, "natural resources agency", "Department of State Lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/f", some 13⟩, [⟨.definition, "natural resources agency", "Water Resources Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/g", some 14⟩, [⟨.definition, "natural resources agency", "Department of Land Conservation and Development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/h", some 15⟩, [⟨.definition, "natural resources agency", "Department of Geology and Mineral Industries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/i", some 16⟩, [⟨.definition, "natural resources agency", "Oregon Watershed Enhancement Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/j", some 17⟩, [⟨.definition, "natural resources agency", "Fish and Wildlife Division, State Police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/k", some 18⟩, [⟨.definition, "natural resources agency", "Department of Transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/L", some 19⟩, [⟨.definition, "natural resources agency", "State Parks and Recreation Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/m", some 20⟩, [⟨.definition, "natural resources agency", "Oregon Business Development Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/n", some 21⟩, [⟨.definition, "natural resources agency", "State Marine Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/o", some 22⟩, [⟨.definition, "natural resources agency", "other agency managing natural resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 23⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "report regularly during interim to committee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s541_973 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.definition, "stewardship agreement", "voluntary self-regulation agreement with agriculture/forestry department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "State Department of Agriculture/Forestry Board", "enter into stewardship agreements with landowners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.purpose, "stewardship agreement", "provide incentive for conservation and restoration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.purpose, "stewardship agreement", "provide mechanism to coordinate regulatory compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 5⟩, [⟨.purpose, "stewardship agreement", "combine or coordinate multiple incentive programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c/A", some 6⟩, [], true⟩,
    ⟨⟨x9, "3/c/B", some 7⟩, [], true⟩,
    ⟨⟨x9, "3/c/C", some 8⟩, [], true⟩,
    ⟨⟨x9, "3/c/D", some 9⟩, [], true⟩,
    ⟨⟨x9, "3/c/E", some 10⟩, [], true⟩,
    ⟨⟨x9, "3/c/F", some 11⟩, [], true⟩,
    ⟨⟨x9, "3/c/G", some 12⟩, [], true⟩,
    ⟨⟨x9, "3/c/H", some 13⟩, [], true⟩,
    ⟨⟨x9, "3/c/I", some 14⟩, [], true⟩,
    ⟨⟨x9, "3/c/J", some 15⟩, [], true⟩,
    ⟨⟨x9, "4", some 16⟩, [⟨.power, "State Forestry Board/Agriculture Department", "adopt rules for stewardship agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/a", some 17⟩, [], true⟩,
    ⟨⟨x9, "4/a/A", some 18⟩, [⟨.procedure, "land management plan", "include comprehensive description and inventory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/a/B", some 19⟩, [⟨.procedure, "land management plan", "include prescription exceeding legal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 20⟩, [⟨.duty, "landowner", "demonstrate capability and past good compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 21⟩, [⟨.duty, "government agency party", "conduct periodic audits on subject lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 22⟩, [], true⟩,
    ⟨⟨x9, "6/a", some 23⟩, [⟨.effect, "stewardship agreement", "may provide expedited permit processing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/b", some 24⟩, [⟨.effect, "stewardship agreement", "may provide regulatory certainty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/c", some 25⟩, [⟨.effect, "stewardship agreement", "may provide priority financial/technical assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/d", some 26⟩, [⟨.effect, "stewardship agreement", "may provide government practice certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 27⟩, [⟨.power, "State Department of Agriculture/Forestry Board", "provide landowner increased regulatory certainty", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture/Forestry Board", "agree to exempt from rule changes", ["specific voluntary actions exceed requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 28⟩, [⟨.power, "State Department of Agriculture/Forestry Board", "determine activities consistent with federal agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s541_974 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.establishment, "State Treasury", "establish Stewardship Agreement Grant Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Stewardship Agreement Grant Fund", "consists of moneys placed by law", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Stewardship Agreement Grant Fund", "continuously appropriated to State Forestry Board", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Stewardship Agreement Grant Fund", "interest credited to fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Stewardship Agreement Grant Fund", "unexpended biennial funds remain in fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "State Board of Forestry", "administer fund and provide grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.power, "State Board of Forestry", "accept gifts and grants for fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s541_975 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "State Board of Forestry", "award funds only for ORS 541.974", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.procedure, "funded project", "have matching contribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.procedure, "funded project", "provide public benefit through habitat/water quality", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s541_977 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.definition, "agricultural owner or operator", "person responsible for farm or ranch operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.definition, "working land", "land actively used for agricultural operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.definition, "working land conservation covenant", "nonpossessory interest imposing obligations supporting agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.definition, "working land conservation easement", "permanent nonpossessory interest supporting agricultural production", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s541_978 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.establishment, "Oregon Agricultural Heritage Fund", "established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in fund", "continuously appropriated to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "board", "accept contributions from public or private sources", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "agree to expenditure conditions consistent with purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s541_979 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.power, "Oregon Watershed Enhancement Board", "expend moneys to carry out grant programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.power, "Oregon Watershed Enhancement Board", "expend moneys for commission reimbursements and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.power, "Oregon Watershed Enhancement Board", "expend moneys for succession planning programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.power, "Oregon Watershed Enhancement Board", "expend moneys for board administrative expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 5⟩, [⟨.prohibition, "Oregon Watershed Enhancement Board", "expend over 12 percent for administrative expenses", [], [], "during a biennium", "maximum 12 percent", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s541_981 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.permission, "agricultural owner or operator", "enter into conservation management plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.purpose, "conservation management plan", "develop and implement natural resource conservation measures", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "conservation management plan", "include natural resource value priorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [], true⟩,
    ⟨⟨x15, "3/a", some 3⟩, [⟨.duty, "conservation management plan", "meet board rule standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 4⟩, [⟨.duty, "conservation management plan", "state duration or terminating event", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/c", some 5⟩, [⟨.duty, "conservation management plan", "be specific to land and account needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/d", some 6⟩, [⟨.duty, "conservation management plan", "provide regular reviews by parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/e", some 7⟩, [⟨.duty, "conservation management plan", "provide flexibility and mutual modification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/f", some 8⟩, [⟨.duty, "conservation management plan", "provide regular monitoring by organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/g", some 9⟩, [⟨.duty, "conservation management plan", "condition annual payments on adherence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/h", some 10⟩, [⟨.duty, "conservation management plan", "limit annual payments to 20-50 years", [], [], "", "20 to 50 years", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 11⟩, [], true⟩,
    ⟨⟨x15, "4/a", some 12⟩, [⟨.permission, "holder other than state agency", "apply to board for grant", [], [], "", "", "ORS 271.715", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 13⟩, [⟨.permission, "watershed council", "apply to board for grant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/c", some 14⟩, [⟨.permission, "501(c)(3) exempt organization", "apply to board for grant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s541_982 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.permission, "owner of working land", "enter covenant with or grant easement to holder", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "working land conservation covenant", "ensure continued agricultural use and natural resources", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "working land conservation covenant", "be for permissible term under commission rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.permission, "working land conservation covenant or easement", "carry out conservation easement purposes", [], [], "", "", "ORS 271.715 to 271.795", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.duty, "working land conservation covenant or easement", "provide regular monitoring by accepting organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.duty, "working land conservation covenant or easement", "refer to identical-duration conservation management plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.permission, "organization entering covenant or easement", "apply to board for grant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 6⟩, [⟨.permission, "applicant", "combine applications for grant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s541_984 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "establish succession planning grant programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "establish grant programs for plans, covenants, easements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "establish development and technical assistance grant programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.power, "board", "adopt grant application rules", ["after consultation with commission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 5⟩, [⟨.duty, "board", "design process to allow flexibility and responsiveness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 6⟩, [⟨.duty, "board", "design process to ensure program compatibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 7⟩, [⟨.duty, "board and commission", "jointly appoint technical committees to rank applications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "technical committee", "rank plans separately from covenants and easements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 8⟩, [⟨.effect, "ranking criteria", "include protecting farming or ranching on land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 9⟩, [⟨.effect, "ranking criteria", "include protecting habitat, water, or natural resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 10⟩, [⟨.effect, "ranking criteria", "include protecting agricultural outcomes and investment gains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/d", some 11⟩, [⟨.effect, "ranking criteria", "include capacity and competence of organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/e", some 12⟩, [⟨.effect, "ranking criteria", "include maximizing benefit to state through leverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/f", some 13⟩, [⟨.effect, "ranking criteria", "include impacts on neighboring lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 14⟩, [⟨.prohibition, "technical committee", "consider type of agricultural operation in ranking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 15⟩, [⟨.duty, "applicant", "demonstrate participants understand and agree to roles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 16⟩, [], true⟩,
    ⟨⟨x17, "6/a", some 17⟩, [⟨.power, "board", "issue grant", ["non-fund cash, in-kind, or investment contributed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 18⟩, [⟨.power, "board", "issue grant", ["reviewed by relevant technical committee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/c", some 19⟩, [⟨.power, "board", "issue grant", ["commission reviews and recommends funding"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 20⟩, [⟨.permission, "grantee or agricultural owner or operator", "receive external contributions, services, or benefits", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board or organization grant", "duplicate external payments for same measures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 21⟩, [⟨.permission, "grantee or working land owner", "receive external contributions, services, or investments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s541_986 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.establishment, "Oregon Agricultural Heritage Commission", "established consisting of 12 members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Watershed Enhancement Board", "appoint one board member as nonvoting member", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Watershed Enhancement Board", "appoint 11 voting members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "appoint four farming or ranching members", [], [], "", "", "State Board of Agriculture recommendations", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "appoint member recommended by OSU Extension Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 4⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "appoint two habitat experts", [], [], "", "", "State Fish and Wildlife Commission recommendations", [], ""⟩], true⟩,
    ⟨⟨x18, "2/d", some 5⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "appoint water quality expert", [], [], "", "", "State Board of Agriculture recommendation", [], ""⟩], true⟩,
    ⟨⟨x18, "2/e", some 6⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "appoint easement expert", [], [], "", "", "Land Conservation and Development Commission recommendation", [], ""⟩], true⟩,
    ⟨⟨x18, "2/f", some 7⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "appoint natural resource value interests representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/g", some 8⟩, [⟨.duty, "Oregon Watershed Enhancement Board", "appoint Indian tribal interests representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 9⟩, [⟨.effect, "voting member", "serves four-year term", [], [], "", "4 years", "", [], ""⟩,
        ⟨.power, "board", "remove member upon recommending authority request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recommending authority", "make recommendations before member term expires", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "voting member", "serve more than two consecutive terms", [], [], "", "2 consecutive terms", "", [], ""⟩,
        ⟨.duty, "recommending authority", "recommend successor for unexpired term upon vacancy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s541_987 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Oregon Agricultural Heritage Commission", "select chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "majority of voting members", "constitutes quorum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "commission", "meet at least once every 12 months", [], [], "at least once every 12 months", "", "", [], ""⟩,
        ⟨.permission, "commission", "meet at times called by chair or majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.exemption, "commission members", "no compensation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "reimburse member actual and necessary expenses", [], [], "", "", "ORS 292.495", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.duty, "board", "provide staff support for commission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s541_988 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Oregon Agricultural Heritage Commission", "adopt administrative rules", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "Oregon Agricultural Heritage Commission", "establish advisory or technical committees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Agricultural Heritage Commission", "determine committee membership, terms, and organization", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Agricultural Heritage Commission", "appoint committee members", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "commission chairperson", "nonvoting member of each committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.exemption, "advisory or technical committee members", "no compensation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "commission", "reimburse member expenses with board consent", [], [], "", "", "ORS 292.495", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s541_989 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "Oregon Agricultural Heritage Commission", "assist board with rule development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.power, "Oregon Agricultural Heritage Commission", "adopt rules establishing covenant terms of years", [], [], "", "20 to 50 years", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "Oregon Agricultural Heritage Commission", "recommend policies and priorities to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.duty, "Oregon Agricultural Heritage Commission", "review and consider technical committee recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 5⟩, [⟨.duty, "Oregon Agricultural Heritage Commission", "consult with board concerning grant applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/f", some 6⟩, [⟨.duty, "Oregon Agricultural Heritage Commission", "provide funding recommendations to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g", some 7⟩, [⟨.duty, "Oregon Agricultural Heritage Commission", "provide succession planning funding recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 8⟩, [⟨.power, "Oregon Agricultural Heritage Commission", "recommend funding OSU Extension Service programs", ["university presented program proposal"], [], "", "", "", [], ""⟩,
        ⟨.duty, "university", "provide annual report regarding each funded program", ["recommendation for funding is adopted"], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s541_990 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.penalty, "person or corporate officer", "Class A misdemeanor for constructing splash dam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.penalty, "violator of ORS 541.510", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.penalty, "violator of ORS 541.545 (1)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s541_949, c_s541_950, c_s541_956, c_s541_958, c_s541_960, c_s541_963, c_s541_967, c_s541_969, c_s541_972, c_s541_973, c_s541_974, c_s541_975, c_s541_977, c_s541_978, c_s541_979, c_s541_981, c_s541_982, c_s541_984, c_s541_986, c_s541_987, c_s541_988, c_s541_989, c_s541_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s541_949, c_s541_950, c_s541_956, c_s541_958, c_s541_960, c_s541_963, c_s541_967, c_s541_969, c_s541_972, c_s541_973, c_s541_974, c_s541_975, c_s541_977, c_s541_978, c_s541_979, c_s541_981, c_s541_982, c_s541_984, c_s541_986, c_s541_987, c_s541_988, c_s541_989, c_s541_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T541.N1
