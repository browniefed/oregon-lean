import UsLaw.Kernel.Norm
import States.OR.Code.T450.S0

namespace States.OR.Rules.Code.T450.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T450.«s450.990»

noncomputable def c_s450_990 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.penalty, "violator of ORS 450.085 rule", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s450_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s450_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T450.N1
