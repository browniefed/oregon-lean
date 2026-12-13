import UsLaw.Kernel.Norm
import States.OR.Admin.T715.S0

namespace States.OR.Rules.Admin.T715.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T715.«s715-102-0020»
noncomputable abbrev x1 : Sec := States.OR.Admin.T715.«s715-102-0025»

noncomputable def c_s715_102_0020 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s715_102_0025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x1, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s715_102_0020, c_s715_102_0025]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s715_102_0020, c_s715_102_0025].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T715.N1
