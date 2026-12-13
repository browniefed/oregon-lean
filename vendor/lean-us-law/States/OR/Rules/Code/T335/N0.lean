import UsLaw.Kernel.Norm
import States.OR.Code.T335.S0

namespace States.OR.Rules.Code.T335.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T335.«s335.090»
noncomputable abbrev x1 : Sec := States.OR.Code.T335.«s335.095»
noncomputable abbrev x2 : Sec := States.OR.Code.T335.«s335.210»
noncomputable abbrev x3 : Sec := States.OR.Code.T335.«s335.290»
noncomputable abbrev x4 : Sec := States.OR.Code.T335.«s335.465»
noncomputable abbrev x5 : Sec := States.OR.Code.T335.«s335.482»
noncomputable abbrev x6 : Sec := States.OR.Code.T335.«s335.490»
noncomputable abbrev x7 : Sec := States.OR.Code.T335.«s335.495»
noncomputable abbrev x8 : Sec := States.OR.Code.T335.«s335.500»
noncomputable abbrev x9 : Sec := States.OR.Code.T335.«s335.502»
noncomputable abbrev x10 : Sec := States.OR.Code.T335.«s335.505»
noncomputable abbrev x11 : Sec := States.OR.Code.T335.«s335.525»

noncomputable def c_s335_090 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "non-high school district", "responsible for resident children's high school education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "non-high school district", "pay high school tuition of resident pupils", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.duty, "non-high school district", "provide transportation to nearest high school", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "non-high school district", "furnish board and room instead of transportation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "non-high school district", "provide transportation to chosen non-nearest school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.duty, "non-high school district", "include estimated tuition and transportation in budget", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s335_095 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "school district", "certify high school expenses separately to assessor", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county assessor", "levy 335.090 taxes on union high school district", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s335_210 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "laws governing common school districts", "apply to union high school districts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s335_290 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "common district creation or boundary change", "does not affect union high school district", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s335_465 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "union high school board", "contract for or buy common district property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s335_482 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "component school district", "common school district wholly or partly in UHS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.definition, "split school district", "district partly outside UHS or attending multiple UHSs", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s335_490 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "union high school district", "extend course of study when authorized by electors", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.procedure, "electors or school board", "decide whether to increase board to seven", ["voting course down to kindergarten"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "union high school district", "extend course unless including K through 12", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "extension of course of study", "applies to all wholly enclosed component districts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s335_495 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "union high school board", "submit course lengthening question to electors", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "union high school board", "submit course lengthening question to electors", ["petition of 100 electors"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "lengthening election", "held at next ORS 255.345 date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "ORS chapter 255", "governs course lengthening election", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "electors from split district", "participate in course lengthening election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "union high school board", "include merger statement and district list in ballot", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "district listing", "excluded from ballot title word limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.power, "union high school board", "submit bonded debt distribution question to electors", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s335_500 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "union high school board", "certify carry to boundary board", ["majority vote favors lengthening"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "union high school board", "submit course of study to Education Department", ["majority vote favors lengthening"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.effect, "lengthened course of study", "effective July 1 following state board approval", [], [], "July 1 following approval", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s335_502 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "union high school district", "provide elementary education and budget costs", ["course extended below ninth grade"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "component common school districts", "excluded from budgeting elementary education costs", ["course extended below ninth grade"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s335_505 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "union high school and components", "merged into K-12 common school district", [], ["split school districts"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "union high school board", "continues as district board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "union high school board", "appoint two additional board members", ["board increased to seven members"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "component school board members", "terms terminate when UHS board takes over", [], ["split school districts"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.effect, "property and obligations of components", "become property and obligations of new district", [], ["split school districts", "formation terms"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.effect, "split school district", "continues to exist and provide K-12 education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.right, "school district employee", "retain seniority and sick leave upon transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 6⟩, [⟨.definition, "property and obligations", "contracts, bargaining agreements, assets, and liabilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s335_525 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "district boundary board", "declare proposition carried for prevailing districts", ["proposition carried in high school and common districts"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district boundary board", "change union high school district boundaries", [], [], "immediately; i:proposition carried in high school and common districts", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s335_090, c_s335_095, c_s335_210, c_s335_290, c_s335_465, c_s335_482, c_s335_490, c_s335_495, c_s335_500, c_s335_502, c_s335_505, c_s335_525]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s335_090, c_s335_095, c_s335_210, c_s335_290, c_s335_465, c_s335_482, c_s335_490, c_s335_495, c_s335_500, c_s335_502, c_s335_505, c_s335_525].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T335.N0
