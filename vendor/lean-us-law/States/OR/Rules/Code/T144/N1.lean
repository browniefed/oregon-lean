import UsLaw.Kernel.Norm
import States.OR.Code.T144.S0

namespace States.OR.Rules.Code.T144.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T144.«s144.791»

noncomputable def c_s144_791 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "sentencing court", "order presentence report for felony conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "sentencing court", "order presentence report for sexual felony", [], ["convicted of aggravated murder", "mandatory minimum", "presumptive sentence"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x0, "3", some 5⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 6⟩, [⟨.duty, "Department of Corrections", "require presentence report analysis of disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 7⟩, [⟨.duty, "Department of Corrections", "determine additional information in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 8⟩, [⟨.duty, "Department of Corrections", "establish uniform presentence report form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def all : List Coverage := [c_s144_791]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s144_791].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T144.N1
