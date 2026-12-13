import UsLaw.Kernel.Norm
import States.OR.Code.T610.S0

namespace States.OR.Rules.Code.T610.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T610.«s610.002»
noncomputable abbrev x1 : Sec := States.OR.Code.T610.«s610.003»
noncomputable abbrev x2 : Sec := States.OR.Code.T610.«s610.005»
noncomputable abbrev x3 : Sec := States.OR.Code.T610.«s610.010»
noncomputable abbrev x4 : Sec := States.OR.Code.T610.«s610.015»
noncomputable abbrev x5 : Sec := States.OR.Code.T610.«s610.020»
noncomputable abbrev x6 : Sec := States.OR.Code.T610.«s610.025»
noncomputable abbrev x7 : Sec := States.OR.Code.T610.«s610.030»
noncomputable abbrev x8 : Sec := States.OR.Code.T610.«s610.032»
noncomputable abbrev x9 : Sec := States.OR.Code.T610.«s610.035»
noncomputable abbrev x10 : Sec := States.OR.Code.T610.«s610.040»
noncomputable abbrev x11 : Sec := States.OR.Code.T610.«s610.045»
noncomputable abbrev x12 : Sec := States.OR.Code.T610.«s610.050»
noncomputable abbrev x13 : Sec := States.OR.Code.T610.«s610.055»
noncomputable abbrev x14 : Sec := States.OR.Code.T610.«s610.060»
noncomputable abbrev x15 : Sec := States.OR.Code.T610.«s610.105»
noncomputable abbrev x16 : Sec := States.OR.Code.T610.«s610.150»
noncomputable abbrev x17 : Sec := States.OR.Code.T610.«s610.155»
noncomputable abbrev x18 : Sec := States.OR.Code.T610.«s610.990»

noncomputable def c_s610_002 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "predatory animal", "feral swine defined by department rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "predatory animal", "coyotes, rabbits, rodents or destructive birds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [⟨.exemption, "game birds", "excluded from predatory animal definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [⟨.exemption, "protected nongame birds", "excluded from predatory animal definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 6⟩, [⟨.exemption, "beavers", "excluded from predatory animal definition", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s610_003 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_005 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_015 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_020 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Commission", "set aside fund amount calendar yearly", [], [], "", "at least $60000", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "expend fund with USDA and ODA", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Predatory Animal Control Fund", "unexpended funds remain in succeeding year", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s610_025 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "county court", "appropriate matching funds for predatory control", ["petition by 100 taxpayers", "state funds"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "forward appropriated money to ODA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "county court or commissioners", "accept gifts for predatory animal control", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court or commissioners", "forward gift moneys to ODA", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s610_030 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "apportion legislative predatory control appropriations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.appropriation, "county and ODA funds", "continuously appropriated for predatory animal control", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s610_032 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_035 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "employ hunters and trappers statewide", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "provide funds for administrative purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "contract with USDA to prevent duplication", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s610_040 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_045 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_050 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.prohibition, "person", "steal take or molest animal control device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.prohibition, "person", "steal take or molest captured animal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s610_055 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s610_060 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_105 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s610_150 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.definition, "area of known wolf activity", "area designated by ODFW", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.definition, "livestock", "specified animals bred and maintained", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.definition, "working dog", "Canis familiaris herding or guarding livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.establishment, "State Department of Agriculture", "establish wolf depredation grant program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 5⟩, [⟨.procedure, "State Department of Agriculture", "provide compensation for loss to wolves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 6⟩, [⟨.procedure, "State Department of Agriculture", "provide financial assistance for wolf deterrence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 7⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 8⟩, [⟨.procedure, "county", "establish county compensation and assistance program", ["to qualify for grant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 9⟩, [⟨.procedure, "county", "contribute 10 percent of program implementation", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 10⟩, [], true⟩,
    ⟨⟨x16, "3/c/A", some 11⟩, [⟨.procedure, "compensation applicant", "provide evidence of wolf depredation loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c/B", some 12⟩, [⟨.procedure, "financial assistance applicant", "provide estimate of potential technique costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/d", some 13⟩, [⟨.establishment, "county", "establish county advisory committee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county advisory committee", "agree upon two business representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 14⟩, [⟨.power, "Director of Agriculture", "adopt rules implementing section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 15⟩, [⟨.duty, "participating counties", "prioritize above-normal wolf depredation loss grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 16⟩, [⟨.duty, "participating counties", "prepare annual reports of program actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 17⟩, [⟨.duty, "participating counties", "distribute minimum 50 percent financial assistance", [], [], "", "at least 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 18⟩, [], true⟩,
    ⟨⟨x16, "4/d/A", some 19⟩, [⟨.procedure, "county advisory committee", "determine compensation up to $25,000 per animal", [], [], "", "max $25000", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d/B", some 20⟩, [⟨.procedure, "county advisory committee", "determine compensation up to fivefold market value", [], [], "", "up to 5x value", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d/C", some 21⟩, [⟨.procedure, "county advisory committee", "determine compensation up to threefold cow value", [], [], "", "up to 3x value", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d/D", some 22⟩, [⟨.procedure, "county advisory committee", "determine compensation at fair market value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e", some 23⟩, [], true⟩,
    ⟨⟨x16, "4/e/A", some 24⟩, [⟨.procedure, "county program", "compensate outside known wolf activity area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e/B", some 25⟩, [⟨.procedure, "county program", "compensate inside area only if deterrence demonstrated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e/C", some 26⟩, [⟨.procedure, "county program", "condition compensation on absence of attracted conflict", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 27⟩, [], true⟩,
    ⟨⟨x16, "5/a", some 28⟩, [⟨.duty, "State Department of Agriculture", "prepare biennial wolf grant program report", [], [], "each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 29⟩, [⟨.duty, "State Department of Agriculture", "submit biennial report to legislative committees", [], [], "each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/c", some 30⟩, [⟨.duty, "State Department of Agriculture", "post biennial report on website", [], [], "each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 31⟩, [⟨.permission, "State Department of Agriculture", "use trust fund for program expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s610_155 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "establishes Wolf Management Trust Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Wolf Management Trust Fund", "interest credited; continuously appropriated to ODA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.appropriation, "Wolf Management Trust Fund", "consists of appropriations, gifts and grants", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "seek out and receive gifts and grants", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "deposit gifts and grants into fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s610_990 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.penalty, "violator of ORS 610.045", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.penalty, "violator of ORS 610.050", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s610_002, c_s610_003, c_s610_005, c_s610_010, c_s610_015, c_s610_020, c_s610_025, c_s610_030, c_s610_032, c_s610_035, c_s610_040, c_s610_045, c_s610_050, c_s610_055, c_s610_060, c_s610_105, c_s610_150, c_s610_155, c_s610_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s610_002, c_s610_003, c_s610_005, c_s610_010, c_s610_015, c_s610_020, c_s610_025, c_s610_030, c_s610_032, c_s610_035, c_s610_040, c_s610_045, c_s610_050, c_s610_055, c_s610_060, c_s610_105, c_s610_150, c_s610_155, c_s610_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T610.N0
