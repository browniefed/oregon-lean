import UsLaw.Kernel.Norm
import States.OR.Admin.T198.S0

namespace States.OR.Rules.Admin.T198.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T198.«s198-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T198.«s198-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T198.«s198-001-0010»

noncomputable def c_s198_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x0, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x0, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x0, "3/d", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s198_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s198_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "4", some 5⟩, [], false⟩,
    ⟨⟨x2, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x2, "4/a/A", some 7⟩, [], false⟩,
    ⟨⟨x2, "4/a/B", some 8⟩, [], false⟩,
    ⟨⟨x2, "4/a/C", some 9⟩, [], false⟩,
    ⟨⟨x2, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x2, "4/b/A", some 11⟩, [], false⟩,
    ⟨⟨x2, "4/b/B", some 12⟩, [], false⟩,
    ⟨⟨x2, "4/c", some 13⟩, [], false⟩,
    ⟨⟨x2, "4/c/A", some 14⟩, [], false⟩,
    ⟨⟨x2, "4/c/B", some 15⟩, [], false⟩,
    ⟨⟨x2, "4/c/C", some 16⟩, [], false⟩,
    ⟨⟨x2, "4/d", some 17⟩, [], false⟩,
    ⟨⟨x2, "4/d/A", some 18⟩, [], false⟩,
    ⟨⟨x2, "4/d/B", some 19⟩, [], false⟩,
    ⟨⟨x2, "4/d/C", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def all : List Coverage := [c_s198_001_0000, c_s198_001_0005, c_s198_001_0010]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s198_001_0000, c_s198_001_0005, c_s198_001_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T198.N0
