import UsLaw.Kernel.Norm
import States.OR.Code.T564.S0

namespace States.OR.Rules.Code.T564.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T564.«s564.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T564.«s564.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T564.«s564.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T564.«s564.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T564.«s564.100»
noncomputable abbrev x5 : Sec := States.OR.Code.T564.«s564.105»
noncomputable abbrev x6 : Sec := States.OR.Code.T564.«s564.110»
noncomputable abbrev x7 : Sec := States.OR.Code.T564.«s564.115»
noncomputable abbrev x8 : Sec := States.OR.Code.T564.«s564.120»
noncomputable abbrev x9 : Sec := States.OR.Code.T564.«s564.125»
noncomputable abbrev x10 : Sec := States.OR.Code.T564.«s564.130»
noncomputable abbrev x11 : Sec := States.OR.Code.T564.«s564.135»
noncomputable abbrev x12 : Sec := States.OR.Code.T564.«s564.991»
noncomputable abbrev x13 : Sec := States.OR.Code.T564.«s564.994»

noncomputable def c_s564_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "department", "State Department of Agriculture", [], [], "", "", "ORS chapter 564", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s564_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "all citizens of state", "protect wildflowers from destruction and waste", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "any person", "injure or remove vegetation along highways", [], ["written permit from owner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.prohibition, "any person", "export, sell or transport Lilium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.prohibition, "any person", "export, sell or transport Calochortus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 5⟩, [⟨.prohibition, "any person", "export, sell or transport Fritillaria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 6⟩, [⟨.prohibition, "any person", "export, sell or transport Erythronium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/e", some 7⟩, [⟨.prohibition, "any person", "export, sell or transport Cypripedium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/f", some 8⟩, [⟨.prohibition, "any person", "export, sell or transport Calypso", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/g", some 9⟩, [⟨.prohibition, "any person", "export, sell or transport Lewisia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/h", some 10⟩, [⟨.prohibition, "any person", "export, sell or transport Douglasia, Rhododendron, azalea", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 11⟩, [⟨.prohibition, "any person", "sell or transport gathered protected plants", [], ["written permission from landowner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 12⟩, [⟨.exemption, "government road employees", "provisions of section", ["performing supervised road work"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 13⟩, [⟨.exemption, "landowner, agents, employees, public nuisances", "provisions of section", [], [], "", "", "owner's land or public nuisances", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 14⟩, [⟨.permission, "any person", "dig or export commercially propagated plants", ["department permission first obtained"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s564_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "State Department of Agriculture and employees", "enforce ORS 564.020 and present evidence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "prosecute violator of ORS 564.020", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district attorney", "prosecute in any justice court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s564_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "State Department of Agriculture", "establish and amend protected plant list | proc:rulemaking after hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.other, "State Department of Agriculture", "may consider US and other state laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.other, "State Department of Agriculture", "may consider scenic beauty effect", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s564_100 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "Director", "Director of Agriculture", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.definition, "Endangered species", "native plant in danger of extinction", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.definition, "Endangered species", "native plant listed under federal ESA", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 5⟩, [⟨.definition, "Plant", "native member of plant kingdom", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 6⟩, [⟨.definition, "Species", "species or first taxonomic subspecific category", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 7⟩, [⟨.definition, "Take", "collect, cut, damage, destroy, kill, disturb", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 8⟩, [], true⟩,
    ⟨⟨x4, "7/a", some 9⟩, [⟨.definition, "Threatened species", "native plant likely to become endangered", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩,
    ⟨⟨x4, "7/b", some 10⟩, [⟨.definition, "Threatened species", "native plant listed as federally threatened", [], [], "", "", "ORS 564.100 to 564.135", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s564_105 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Director of Agriculture", "protect and conserve threatened or endangered plants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Director of Agriculture", "investigate native plant species and determine status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Director of Agriculture", "establish, publish and revise plant species list | proc:by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Director of Agriculture", "establish plant protection and conservation programs | proc:by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "Director of Agriculture", "establish scientific taking permit system | proc:by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.duty, "Director of Agriculture", "cooperate with State Fish and Wildlife Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.duty, "Director of Agriculture", "adopt administrative rules under specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.duty, "Director of Agriculture", "set program priorities considering funds and threats", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s564_110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "initial species lists", "include species federally listed as of 1987-05-15", [], [], "May 15, 1987", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "Director of Agriculture", "add, remove or reclassify plant species | proc:by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.procedure, "Director of Agriculture", "base listing determination on verifiable scientific data", ["reproductive failure and specified factors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 3⟩, [⟨.procedure, "Director of Agriculture", "find imminent or active deterioration of range", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 4⟩, [⟨.procedure, "Director of Agriculture", "find overutilization occurring or likely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 5⟩, [⟨.procedure, "Director of Agriculture", "find existing programs or regulations inadequate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 6⟩, [⟨.procedure, "State Department of Agriculture", "determine status based on best data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/a", some 8⟩, [⟨.right, "any person", "petition department to alter species list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/b", some 9⟩, [⟨.procedure, "petitioner", "indicate action sought and include scientific info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/c", some 10⟩, [⟨.duty, "State Department of Agriculture", "respond in writing to petitioner", [], [], "within 90 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/d", some 11⟩, [⟨.duty, "State Department of Agriculture", "commence rulemaking", ["petition presents substantial scientific information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/e", some 12⟩, [⟨.right, "petitioner", "seek judicial review under ORS 183.484", ["petition denied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/a", some 14⟩, [⟨.duty, "State Department of Agriculture", "take emergency action to add species", ["significant threat to species existence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/b", some 15⟩, [⟨.duty, "State Department of Agriculture", "publish notice in bulletin and mail notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c", some 16⟩, [⟨.effect, "emergency addition", "effective on publication up to one year", [], [], "up to one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/a", some 18⟩, [⟨.duty, "Director of Agriculture", "periodically review status of listed species", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/b", some 19⟩, [⟨.duty, "Director of Agriculture", "review each species at least every 5 years", [], [], "every 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/c", some 20⟩, [⟨.duty, "State Department of Agriculture", "commence rulemaking to change status", ["determination made to change status"], [], "within 90 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 18, some 19, some 20]⟩

noncomputable def c_s564_115 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "consult with other states and state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.duty, "state agency", "determine proposed state-land action matches program", [], [], "before taking or funding activity", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "state agency", "determine whether action reduces survival likelihood", ["no program established"], [], "before taking or funding activity", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.duty, "state agency", "notify department of potential survival reduction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "recommend reasonable and prudent alternatives", [], [], "within 90 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [], true⟩,
    ⟨⟨x7, "4/a", some 6⟩, [⟨.duty, "state agency", "demonstrate public benefits outweigh harm", ["alternatives not adopted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 7⟩, [⟨.duty, "state agency", "take reasonable mitigation and enhancement measures", ["alternatives not adopted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 8⟩, [⟨.duty, "state agency", "approve or deny nonagency initiated action", [], [], "within 120 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 9⟩, [⟨.effect, "nonagency action meeting federal standards", "deemed to meet ORS 564.100 to 564.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 10⟩, [⟨.exemption, "foreclosed Department of Veterans' Affairs lands", "provisions of this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s564_120 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "any person", "take, trade or transport listed species", [], ["provided under ORS 564.105"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "any person", "take listed species without landowner permission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "any person", "obtain permission from Director of Agriculture", ["state land leased for private use"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s564_125 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Director of Agriculture", "acquire habitat for threatened or endangered species", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s564_130 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "agency director", "hold plant or wildlife location confidential", ["unlawful taking likely upon disclosure"], ["ORS 192.311 to 192.478"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.prohibition, "agency director", "refuse disclosure of location to landowner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s564_135 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "ORS 564.100 to 564.130", "does not require private land protection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "listed statutes", "not interpreted to require species protection", [], [], "", "", "private forestland", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "presence of listed species", "does not require habitat protection", [], [], "", "", "privately owned forestland", [], ""⟩,
        ⟨.permission, "appropriate authority", "protect habitat as biological site", ["other qualifying elements exist", "s:private forestland"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.permission, "listed species", "be protected under listed chapters", ["inventory and analysis goal fulfilled"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s564_991 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.penalty, "violator of chapter or regulations", "Class A violation", [], ["subject to ORS 153.022"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s564_994 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.penalty, "violator of ORS 564.120", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s564_010, c_s564_020, c_s564_030, c_s564_040, c_s564_100, c_s564_105, c_s564_110, c_s564_115, c_s564_120, c_s564_125, c_s564_130, c_s564_135, c_s564_991, c_s564_994]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s564_010, c_s564_020, c_s564_030, c_s564_040, c_s564_100, c_s564_105, c_s564_110, c_s564_115, c_s564_120, c_s564_125, c_s564_130, c_s564_135, c_s564_991, c_s564_994].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T564.N0
