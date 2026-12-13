import UsLaw.Kernel.Norm
import States.OR.Admin.T834.S0

namespace States.OR.Rules.Admin.T834.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T834.«s834-020-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T834.«s834-030-0000»
noncomputable abbrev x2 : Sec := States.OR.Admin.T834.«s834-030-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T834.«s834-040-0000»
noncomputable abbrev x4 : Sec := States.OR.Admin.T834.«s834-050-0000»
noncomputable abbrev x5 : Sec := States.OR.Admin.T834.«s834-050-0010»
noncomputable abbrev x6 : Sec := States.OR.Admin.T834.«s834-060-0000»
noncomputable abbrev x7 : Sec := States.OR.Admin.T834.«s834-060-0010»

noncomputable def c_s834_020_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩,
    ⟨⟨x0, "6", some 5⟩, [], false⟩,
    ⟨⟨x0, "7", some 6⟩, [], false⟩,
    ⟨⟨x0, "8", some 7⟩, [], false⟩,
    ⟨⟨x0, "9", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s834_030_0000 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x1, "3/a/A", some 6⟩, [], false⟩,
    ⟨⟨x1, "3/a/B", some 7⟩, [], false⟩,
    ⟨⟨x1, "3/a/C", some 8⟩, [], false⟩,
    ⟨⟨x1, "3/a/D", some 9⟩, [], false⟩,
    ⟨⟨x1, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x1, "3/b/A", some 11⟩, [], false⟩,
    ⟨⟨x1, "3/b/B", some 12⟩, [], false⟩,
    ⟨⟨x1, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x1, "3/c/A", some 14⟩, [], false⟩,
    ⟨⟨x1, "3/c/B", some 15⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s834_030_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x2, "3", some 7⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x2, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x2, "3/d", some 11⟩, [], false⟩,
    ⟨⟨x2, "3/e", some 12⟩, [], false⟩,
    ⟨⟨x2, "4", some 13⟩, [], false⟩,
    ⟨⟨x2, "5", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s834_040_0000 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x3, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/d/A", some 6⟩, [], false⟩,
    ⟨⟨x3, "2/d/B", some 7⟩, [], false⟩,
    ⟨⟨x3, "2/d/C", some 8⟩, [], false⟩,
    ⟨⟨x3, "2/d/D", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s834_050_0000 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩,
    ⟨⟨x4, "6", some 5⟩, [], false⟩,
    ⟨⟨x4, "7", some 6⟩, [], false⟩,
    ⟨⟨x4, "8", some 7⟩, [], false⟩,
    ⟨⟨x4, "8/a", some 8⟩, [], false⟩,
    ⟨⟨x4, "8/b", some 9⟩, [], false⟩,
    ⟨⟨x4, "9", some 10⟩, [], false⟩,
    ⟨⟨x4, "10", some 11⟩, [], false⟩,
    ⟨⟨x4, "10/a", some 12⟩, [], false⟩,
    ⟨⟨x4, "10/b", some 13⟩, [], false⟩,
    ⟨⟨x4, "10/c", some 14⟩, [], false⟩,
    ⟨⟨x4, "11", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s834_050_0010 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x5, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x5, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x5, "4", some 6⟩, [], false⟩,
    ⟨⟨x5, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s834_060_0000 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "6", some 5⟩, [], false⟩,
    ⟨⟨x6, "7", some 6⟩, [], false⟩,
    ⟨⟨x6, "8", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s834_060_0010 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩,
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s834_020_0000, c_s834_030_0000, c_s834_030_0010, c_s834_040_0000, c_s834_050_0000, c_s834_050_0010, c_s834_060_0000, c_s834_060_0010]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s834_020_0000, c_s834_030_0000, c_s834_030_0010, c_s834_040_0000, c_s834_050_0000, c_s834_050_0010, c_s834_060_0000, c_s834_060_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T834.N0
