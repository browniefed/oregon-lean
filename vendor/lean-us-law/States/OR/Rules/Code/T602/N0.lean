import UsLaw.Kernel.Norm
import States.OR.Code.T602.S0

namespace States.OR.Rules.Code.T602.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T602.«s602.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T602.«s602.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T602.«s602.035»
noncomputable abbrev x3 : Sec := States.OR.Code.T602.«s602.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T602.«s602.090»
noncomputable abbrev x5 : Sec := States.OR.Code.T602.«s602.180»
noncomputable abbrev x6 : Sec := States.OR.Code.T602.«s602.190»
noncomputable abbrev x7 : Sec := States.OR.Code.T602.«s602.990»

noncomputable def c_s602_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Apiary and apiary property", "bees, honey, beeswax, comb, hives, equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Appliances", "implement or device used in manipulating bees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Bees", "genus Apis insects at any life stage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Colony or colonies of bees", "any hive occupied by bees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Disease", "pests, disease, or condition affecting bees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Hive", "receptacle made or taken for bees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "Location", "premises upon which apiary is located", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 8⟩, [⟨.definition, "Nucleus colony", "colony used primarily to produce queens/workers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 9⟩, [⟨.definition, "Person", "individual, partnership, association, or corporation", [], ["common carrier transporting bee commodities"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s602_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "State Department of Agriculture", "appoint Chief and deputy apiary inspectors", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "apiary program administration", "under direction of Director of Agriculture", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "apiary industry", "pay service fees established by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s602_035 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "OSU Extension Service", "establish written policy of beekeeping best practices", [], [], "", "", "residential areas", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.procedure, "OSU Extension Service", "include recommendations on local nuisance ordinances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.procedure, "OSU Extension Service", "include recommendations on conflict mitigation methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.procedure, "OSU Extension Service", "include recommendations on local government oversight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 6⟩, [⟨.duty, "OSU Extension Service", "disseminate best practices to local governments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 7⟩, [⟨.duty, "OSU Extension Service", "make residential beekeeping information publicly available", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s602_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "local government", "adopt ordinances consistent with best practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "local government", "charge reasonable hive registration fee", [], [], "", "", "residential areas", [], ""⟩,
        ⟨.prohibition, "local government", "exceed department registration fee for colonies", [], [], "", "", "residential areas", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s602_090 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "owner or person in charge", "register five or more colonies with department", [], [], "", "five or more colonies", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.procedure, "applicant", "apply on department form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "registrant", "furnish notice address and agree to service", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "registrant", "register before June 1 annually", [], [], "before June 1 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "applicant", "pay fee up to $10 plus $0.50/colony", [], ["subsection (4)"], "", "max $10 plus $0.50/colony", "", [], ""⟩,
        ⟨.duty, "applicant", "pay late fee up to $20 plus $0.50/colony", ["registration after July 1", "subsection (4)"], [], "", "max $20 plus $0.50/colony", "", [], ""⟩,
        ⟨.power, "department", "establish registration fees by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.exemption, "nucleus colony", "application and per-colony registration fees", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "nucleus exemption", "does not reduce fees for other colonies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "department", "transfer registration to new owner without charge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "new owner", "pay registration fee without penalty", ["colony not previously registered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.duty, "department", "maintain records of registered beekeepers and colonies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s602_180 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "deposit fees into Service Fund", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "fees continuously appropriated for chapter administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "department", "spend ORS 602.090 moneys on pollinator research", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s602_190 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "designate threatening bee diseases and conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "establish treatment programs by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "establish rules regulating commercial diseased wax rendering", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s602_990 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.penalty, "violator of ORS 602.090 or 602.190", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s602_010, c_s602_020, c_s602_035, c_s602_045, c_s602_090, c_s602_180, c_s602_190, c_s602_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s602_010, c_s602_020, c_s602_035, c_s602_045, c_s602_090, c_s602_180, c_s602_190, c_s602_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T602.N0
