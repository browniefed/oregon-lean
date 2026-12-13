import UsLaw.Kernel.Norm
import States.OR.Code.T467.S0

namespace States.OR.Rules.Code.T467.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T467.«s467.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T467.«s467.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T467.«s467.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T467.«s467.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T467.«s467.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T467.«s467.050»
noncomputable abbrev x6 : Sec := States.OR.Code.T467.«s467.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T467.«s467.100»
noncomputable abbrev x8 : Sec := States.OR.Code.T467.«s467.120»
noncomputable abbrev x9 : Sec := States.OR.Code.T467.«s467.131»
noncomputable abbrev x10 : Sec := States.OR.Code.T467.«s467.133»
noncomputable abbrev x11 : Sec := States.OR.Code.T467.«s467.136»
noncomputable abbrev x12 : Sec := States.OR.Code.T467.«s467.138»
noncomputable abbrev x13 : Sec := States.OR.Code.T467.«s467.990»

noncomputable def c_s467_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "Legislative Assembly", "declare state interest in noise pollution control", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s467_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "person", "emit noise exceeding commission levels", [], ["ORS 467.131 and 467.133"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s467_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "Environmental Quality Commission", "adopt rules identifying noise emission source categories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "Environmental Quality Commission", "adopt noise monitoring equipment rules and specifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "Environmental Quality Commission", "adopt noise monitoring data procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.duty, "Environmental Quality Commission", "establish maximum permissible noise levels and measurement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [⟨.duty, "Environmental Quality Commission", "adopt enforceable noise emission control standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 6⟩, [⟨.prohibition, "Environmental Quality Commission", "adopt rule imposing liability on immune activities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s467_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Environmental Quality Commission", "exempt class of activity from noise rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.duty, "Environmental Quality Commission", "consider public health, safety and welfare", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.duty, "Environmental Quality Commission", "consider feasibility and cost of noise abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.duty, "Environmental Quality Commission", "consider land use patterns and applicable laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s467_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Environmental Quality Commission", "investigate excessive noise emission complaints", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Environmental Quality Commission", "hold hearings; issue orders; make rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Environmental Quality Commission", "impose sanctions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Environmental Quality Commission", "act to carry out state noise policies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s467_050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Environmental Quality Commission", "enforce compliance or restrain violations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s467_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Environmental Quality Commission", "grant specific variances by order", [], ["strict compliance is not inappropriate"], "", "", "", [], ""⟩,
        ⟨.permission, "Environmental Quality Commission", "limit duration of specific variance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.effect, "commission", "may find strict compliance inappropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.effect, "commission", "may find strict compliance inappropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.effect, "commission", "may find strict compliance inappropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.effect, "commission", "may find strict compliance inappropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 5⟩, [⟨.power, "commission", "delegate variance powers to department by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 6⟩, [⟨.duty, "commission or department", "consider equities, advantages, and disadvantages", [], [], "", "", "determining variance grant", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 7⟩, [⟨.power, "commission", "revoke or modify variance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/a", some 8⟩, [⟨.effect, "commission", "may revoke or modify variance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 9⟩, [⟨.effect, "commission", "may revoke or modify variance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 10⟩, [⟨.effect, "commission", "may revoke or modify variance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d", some 11⟩, [⟨.effect, "commission", "may revoke or modify variance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 12⟩, [⟨.procedure, "commission or department", "follow ORS chapter 183 contested case", [], [], "", "", "denial, modification, or revocation", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s467_100 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "city or county", "adopt and enforce noise standards", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city or county", "adopt standards for exempted or unregulated sources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "commission", "withdraw rules or standards from local enforcement", ["city or county meets statutory conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.effect, "city or county", "meets standards stringency condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.effect, "city or county", "meets active enforcement condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.power, "commission", "modify or repeal withdrawal rule", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "commission", "comply with ORS chapter 183 rulemaking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [⟨.effect, "this section", "does not preclude state-local enforcement contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s467_120 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.exemption, "agricultural and forestry operations", "exempt from provisions of this chapter", [], ["subsection (3) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.definition, "Agricultural operations", "current profitable employment of farm land/buildings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.definition, "Forestry operations", "growing or harvesting forest tree species", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x8, "3/a/A", some 8⟩, [⟨.exemption, "rock, aggregate, or mineral operations", "not exempt from subsections (1) and (2)", ["within half-mile", "over nine daily hours"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a/B", some 9⟩, [⟨.exemption, "rock, aggregate, or mineral operations", "not exempt from subsections (1) and (2)", ["within half-mile", "over five weekly days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 10⟩, [⟨.exemption, "rock, aggregate, or mineral operations", "not exempt from subsections (1) and (2)", ["within half-mile", "during nighttime standard period"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s467_131 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.exemption, "shooting range owner, operator, lessee", "immune from noise liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "shooting range owner, operator, lessee", "satisfies normal and accepted activity condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "shooting range owner, operator, lessee", "satisfies noise control compliance condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.effect, "shooting range owner, operator, lessee", "satisfies activity timing or training condition", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s467_133 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.exemption, "shooting range owner, operator, lessee", "immune from noise nuisance action", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "enjoin shooting range for noise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "shooting range owner, operator, lessee", "satisfies normal and accepted activity condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "shooting range owner, operator, lessee", "satisfies noise control compliance condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "shooting range owner, operator, lessee", "satisfies activity timing or training condition", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s467_136 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "local ordinance making range nuisance", "invalid as to exempt shooting ranges", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s467_138 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.procedure, "shooting range owner, operator, lessee", "training exemption allowed only under conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "shooting range owner, operator, lessee", "satisfies training limit condition", [], [], "", "up to 4 nights monthly", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "shooting range owner, operator, lessee", "publish notice at least one week prior", [], [], "at least 1 week prior", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s467_990 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.penalty, "violator of chapter, rule, order", "Class B misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "each day of violation", "separate offense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s467_010, c_s467_020, c_s467_030, c_s467_035, c_s467_040, c_s467_050, c_s467_060, c_s467_100, c_s467_120, c_s467_131, c_s467_133, c_s467_136, c_s467_138, c_s467_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s467_010, c_s467_020, c_s467_030, c_s467_035, c_s467_040, c_s467_050, c_s467_060, c_s467_100, c_s467_120, c_s467_131, c_s467_133, c_s467_136, c_s467_138, c_s467_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T467.N0
