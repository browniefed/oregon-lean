import UsLaw.Kernel.Norm
import States.OR.Admin.T137.S2

namespace States.OR.Rules.Admin.T137.N6
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T137.«s137-110-0650»
noncomputable abbrev x1 : Sec := States.OR.Admin.T137.«s137-110-0670»
noncomputable abbrev x2 : Sec := States.OR.Admin.T137.«s137-110-0675»
noncomputable abbrev x3 : Sec := States.OR.Admin.T137.«s137-120-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T137.«s137-140-0010»
noncomputable abbrev x5 : Sec := States.OR.Admin.T137.«s137-140-0020»
noncomputable abbrev x6 : Sec := States.OR.Admin.T137.«s137-140-0030»
noncomputable abbrev x7 : Sec := States.OR.Admin.T137.«s137-140-0040»
noncomputable abbrev x8 : Sec := States.OR.Admin.T137.«s137-140-0050»
noncomputable abbrev x9 : Sec := States.OR.Admin.T137.«s137-140-0060»
noncomputable abbrev x10 : Sec := States.OR.Admin.T137.«s137-140-0070»

noncomputable def c_s137_110_0650 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s137_110_0670 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x1, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x1, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x1, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x1, "2", some 7⟩, [], false⟩,
    ⟨⟨x1, "2/a", some 8⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x1, "3", some 10⟩, [], false⟩,
    ⟨⟨x1, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x1, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x1, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x1, "3/d", some 14⟩, [], false⟩,
    ⟨⟨x1, "3/e", some 15⟩, [], false⟩,
    ⟨⟨x1, "3/e/A", some 16⟩, [], false⟩,
    ⟨⟨x1, "3/e/B", some 17⟩, [], false⟩,
    ⟨⟨x1, "4", some 18⟩, [], false⟩,
    ⟨⟨x1, "5", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s137_110_0675 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩,
    ⟨⟨x2, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s137_120_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s137_140_0010 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s137_140_0020 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩,
    ⟨⟨x5, "6", some 5⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x5, "6/c", some 8⟩, [], false⟩,
    ⟨⟨x5, "6/d", some 9⟩, [], false⟩,
    ⟨⟨x5, "6/e", some 10⟩, [], false⟩,
    ⟨⟨x5, "6/f", some 11⟩, [], false⟩,
    ⟨⟨x5, "6/g", some 12⟩, [], false⟩,
    ⟨⟨x5, "6/h", some 13⟩, [], false⟩,
    ⟨⟨x5, "7", some 14⟩, [], false⟩,
    ⟨⟨x5, "8", some 15⟩, [], false⟩,
    ⟨⟨x5, "9", some 16⟩, [], false⟩,
    ⟨⟨x5, "10", some 17⟩, [], false⟩,
    ⟨⟨x5, "11", some 18⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s137_140_0030 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x6, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x6, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x6, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x6, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x6, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s137_140_0040 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x7, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x7, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x7, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x7, "3", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s137_140_0050 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "2", some 4⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x8, "2/a/A", some 6⟩, [], false⟩,
    ⟨⟨x8, "2/a/B", some 7⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x8, "3", some 10⟩, [], false⟩,
    ⟨⟨x8, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x8, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x8, "3/d", some 14⟩, [], false⟩,
    ⟨⟨x8, "4", some 15⟩, [], false⟩,
    ⟨⟨x8, "4/a", some 16⟩, [], false⟩,
    ⟨⟨x8, "4/b", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s137_140_0060 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s137_140_0070 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s137_110_0650, c_s137_110_0670, c_s137_110_0675, c_s137_120_0020, c_s137_140_0010, c_s137_140_0020, c_s137_140_0030, c_s137_140_0040, c_s137_140_0050, c_s137_140_0060, c_s137_140_0070]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s137_110_0650, c_s137_110_0670, c_s137_110_0675, c_s137_120_0020, c_s137_140_0010, c_s137_140_0020, c_s137_140_0030, c_s137_140_0040, c_s137_140_0050, c_s137_140_0060, c_s137_140_0070].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T137.N6
