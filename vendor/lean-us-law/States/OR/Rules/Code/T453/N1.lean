import UsLaw.Kernel.Norm
import States.OR.Code.T453.S0

namespace States.OR.Rules.Code.T453.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T453.«s453.909»
noncomputable abbrev x1 : Sec := States.OR.Code.T453.«s453.912»
noncomputable abbrev x2 : Sec := States.OR.Code.T453.«s453.990»
noncomputable abbrev x3 : Sec := States.OR.Code.T453.«s453.995»

noncomputable def c_s453_909 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "counties and cities", "prohibit occupancy or regulate property by ordinance", ["consistent with state law and rules"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s453_912 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.exemption, "state and local government", "immune from liability for site contamination", [], ["gross negligence or intentional misconduct"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s453_990 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.penalty, "violator of pharmacy statutes", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.penalty, "violator of ORS 453.005 to 453.135", "Class B misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "repeat violator of ORS 453.005-453.135", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.penalty, "violator of ORS 453.605 to 453.800", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.penalty, "knowing user of unfit property", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.penalty, "violator of ORS 453.885 (2)", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s453_995 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.penalty, "Oregon Health Authority", "impose civil penalty on violator", [], [], "", "", "ORS 453.885", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.penalty, "Oregon Health Authority", "=", [], [], "", "", "ORS 453.005 to 453.135", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.penalty, "Oregon Health Authority", "civil penalty not to exceed $2,000", [], [], "", "up to $2,000", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.procedure, "Oregon Health Authority", "apply ORS 183.745 to penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s453_909, c_s453_912, c_s453_990, c_s453_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s453_909, c_s453_912, c_s453_990, c_s453_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T453.N1
