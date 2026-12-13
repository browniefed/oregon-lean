import UsLaw.Kernel.Norm
import States.OR.Admin.T124.S0

namespace States.OR.Rules.Admin.T124.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T124.«s124-001-0010»
noncomputable abbrev x1 : Sec := States.OR.Admin.T124.«s124-001-0020»
noncomputable abbrev x2 : Sec := States.OR.Admin.T124.«s124-005-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T124.«s124-010-0010»
noncomputable abbrev x4 : Sec := States.OR.Admin.T124.«s124-010-0020»
noncomputable abbrev x5 : Sec := States.OR.Admin.T124.«s124-010-0030»
noncomputable abbrev x6 : Sec := States.OR.Admin.T124.«s124-010-0040»
noncomputable abbrev x7 : Sec := States.OR.Admin.T124.«s124-010-0050»

noncomputable def c_s124_001_0010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s124_001_0020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x1, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x1, "2/d", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s124_005_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x2, "3/a/A", some 4⟩, [], false⟩,
    ⟨⟨x2, "3/a/B", some 5⟩, [], false⟩,
    ⟨⟨x2, "3/a/C", some 6⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x2, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x2, "5", some 9⟩, [], false⟩,
    ⟨⟨x2, "6", some 10⟩, [], false⟩,
    ⟨⟨x2, "7", some 11⟩, [], false⟩,
    ⟨⟨x2, "8", some 12⟩, [], false⟩,
    ⟨⟨x2, "9", some 13⟩, [], false⟩,
    ⟨⟨x2, "10", some 14⟩, [], false⟩,
    ⟨⟨x2, "10/a", some 15⟩, [], false⟩,
    ⟨⟨x2, "10/b", some 16⟩, [], false⟩,
    ⟨⟨x2, "10/c", some 17⟩, [], false⟩,
    ⟨⟨x2, "10/d", some 18⟩, [], false⟩,
    ⟨⟨x2, "10/e", some 19⟩, [], false⟩,
    ⟨⟨x2, "10/f", some 20⟩, [], false⟩,
    ⟨⟨x2, "10/g", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s124_010_0010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩,
    ⟨⟨x3, "5", some 4⟩, [], false⟩,
    ⟨⟨x3, "6", some 5⟩, [], false⟩,
    ⟨⟨x3, "7", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s124_010_0020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩,
    ⟨⟨x4, "6", some 5⟩, [], false⟩,
    ⟨⟨x4, "7", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s124_010_0030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s124_010_0040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x6, "2", some 4⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x6, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x6, "2/d", some 8⟩, [], false⟩,
    ⟨⟨x6, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x6, "3", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s124_010_0050 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x7, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x7, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x7, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x7, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x7, "4", some 9⟩, [], false⟩,
    ⟨⟨x7, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x7, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x7, "4/c", some 12⟩, [], false⟩,
    ⟨⟨x7, "4/d", some 13⟩, [], false⟩,
    ⟨⟨x7, "4/e", some 14⟩, [], false⟩,
    ⟨⟨x7, "4/f", some 15⟩, [], false⟩,
    ⟨⟨x7, "4/g", some 16⟩, [], false⟩,
    ⟨⟨x7, "4/h", some 17⟩, [], false⟩,
    ⟨⟨x7, "4/i", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def all : List Coverage := [c_s124_001_0010, c_s124_001_0020, c_s124_005_0010, c_s124_010_0010, c_s124_010_0020, c_s124_010_0030, c_s124_010_0040, c_s124_010_0050]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s124_001_0010, c_s124_001_0020, c_s124_005_0010, c_s124_010_0010, c_s124_010_0020, c_s124_010_0030, c_s124_010_0040, c_s124_010_0050].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T124.N0
