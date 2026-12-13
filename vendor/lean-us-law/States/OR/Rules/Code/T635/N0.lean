import UsLaw.Kernel.Norm
import States.OR.Code.T635.S0

namespace States.OR.Rules.Code.T635.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T635.«s635.015»
noncomputable abbrev x1 : Sec := States.OR.Code.T635.«s635.025»
noncomputable abbrev x2 : Sec := States.OR.Code.T635.«s635.027»
noncomputable abbrev x3 : Sec := States.OR.Code.T635.«s635.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T635.«s635.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T635.«s635.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T635.«s635.055»
noncomputable abbrev x7 : Sec := States.OR.Code.T635.«s635.991»
noncomputable abbrev x8 : Sec := States.OR.Code.T635.«s635.995»

noncomputable def c_s635_015 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Nonalcoholic beverage manufacturing business", "operations, business, owner or operator manufacturing soft drinks", [], ["exempt under ORS 635.027 or rules"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s635_025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "State Department of Agriculture", "enforce Oregon Nonalcoholic Beverage Plant Law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s635_027 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person", "operate nonalcoholic beverage business without license", [], ["exempt under paragraphs a to c"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.exemption, "person", "selling beverages in original containers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.exemption, "person", "mixing or selling at soda fountain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.exemption, "person", "manufacturing in licensed fluid milk facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.effect, "subdivision 1 exemptions", "do not exempt from other provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s635_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "nonalcoholic beverage manufacturer", "apply to department for plant license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "department", "adopt rules establishing license fee schedules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "use prior year gross sales in Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "base fee on estimated gross sales", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "adjust renewal fee to actual sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.prohibition, "department", "adopt fee higher than 2025 level", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "increase fee more than once yearly", [], [], "more than once yearly", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.effect, "license", "expires June 30 or per rule", [], [], "June 30 next following", "", "", [], ""⟩,
        ⟨.duty, "department", "collect license fee for each license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "remit fee to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "place moneys in Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "fees continuously appropriated for chapter enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s635_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "State Department of Agriculture", "refuse, suspend or revoke license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s635_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "promulgate rules on beverage definitions and labeling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "promulgate rules on ORS 616.700 matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "promulgate rules on ingredient storage and handling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.power, "State Department of Agriculture", "promulgate rules on sanitary and healthful products", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s635_055 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "State Department of Agriculture", "consider industry needs and federal state laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "conform rules to federal FDA rules", [], ["substantial evidence to contrary"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s635_991 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.penalty, "violator of chapter", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s635_995 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "impose civil penalty for violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "continuing violation", "each day considered separate violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "department", "adopt schedule of civil penalties by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "civil penalty", "may not exceed $10,000 per violation", [], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.procedure, "department", "impose penalty under ORS 183.745", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person", "apply for hearing within 10 days", [], [], "no later than 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "department", "deposit civil penalties in General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s635_015, c_s635_025, c_s635_027, c_s635_030, c_s635_040, c_s635_045, c_s635_055, c_s635_991, c_s635_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s635_015, c_s635_025, c_s635_027, c_s635_030, c_s635_040, c_s635_045, c_s635_055, c_s635_991, c_s635_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T635.N0
