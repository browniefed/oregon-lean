import UsLaw.Kernel.Norm
import States.OR.Code.T369.S0

namespace States.OR.Rules.Code.T369.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T369.«s369.020»
noncomputable abbrev x1 : Sec := States.OR.Code.T369.«s369.025»

noncomputable def c_s369_020 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "county courts or city councils", "designate former market roads as public easements", [], [], "on or before January 1, 1974", "", "", [], ""⟩,
        ⟨.effect, "undesignated former market roads", "part of county or city road systems", [], [], "as of January 1, 1974", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s369_025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "market road within city before 1974", "remains on county road system until surrendered", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s369_020, c_s369_025]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s369_020, c_s369_025].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T369.N0
