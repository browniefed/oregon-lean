import UsLaw.Kernel.Norm
import States.OR.Admin.T824.S0

namespace States.OR.Rules.Admin.T824.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T824.«s824-010-0005»
noncomputable abbrev x1 : Sec := States.OR.Admin.T824.«s824-020-0040»
noncomputable abbrev x2 : Sec := States.OR.Admin.T824.«s824-030-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T824.«s824-030-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T824.«s824-030-0040»
noncomputable abbrev x5 : Sec := States.OR.Admin.T824.«s824-036-0001»
noncomputable abbrev x6 : Sec := States.OR.Admin.T824.«s824-040-0010»
noncomputable abbrev x7 : Sec := States.OR.Admin.T824.«s824-050-0010»
noncomputable abbrev x8 : Sec := States.OR.Admin.T824.«s824-060-0010»
noncomputable abbrev x9 : Sec := States.OR.Admin.T824.«s824-060-0020»
noncomputable abbrev x10 : Sec := States.OR.Admin.T824.«s824-070-0005»
noncomputable abbrev x11 : Sec := States.OR.Admin.T824.«s824-070-0010»

noncomputable def c_s824_010_0005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩,
    ⟨⟨x0, "6", some 5⟩, [], false⟩,
    ⟨⟨x0, "7", some 6⟩, [], false⟩,
    ⟨⟨x0, "8", some 7⟩, [], false⟩,
    ⟨⟨x0, "9", some 8⟩, [], false⟩,
    ⟨⟨x0, "10", some 9⟩, [], false⟩,
    ⟨⟨x0, "11", some 10⟩, [], false⟩,
    ⟨⟨x0, "12", some 11⟩, [], false⟩,
    ⟨⟨x0, "13", some 12⟩, [], false⟩,
    ⟨⟨x0, "14", some 13⟩, [], false⟩,
    ⟨⟨x0, "15", some 14⟩, [], false⟩,
    ⟨⟨x0, "16", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 16]⟩

noncomputable def c_s824_020_0040 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x1, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 5⟩, [], false⟩,
    ⟨⟨x1, "1/b/A", some 6⟩, [], false⟩,
    ⟨⟨x1, "1/b/B", some 7⟩, [], false⟩,
    ⟨⟨x1, "1/b/C", some 8⟩, [], false⟩,
    ⟨⟨x1, "1/c", some 9⟩, [], false⟩,
    ⟨⟨x1, "1/c/A", some 10⟩, [], false⟩,
    ⟨⟨x1, "1/c/B", some 11⟩, [], false⟩,
    ⟨⟨x1, "1/c/C", some 12⟩, [], false⟩,
    ⟨⟨x1, "1/d", some 13⟩, [], false⟩,
    ⟨⟨x1, "1/d/A", some 14⟩, [], false⟩,
    ⟨⟨x1, "1/d/B", some 15⟩, [], false⟩,
    ⟨⟨x1, "1/d/C", some 16⟩, [], false⟩,
    ⟨⟨x1, "1/d/D", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s824_030_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩,
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "4", some 5⟩, [], false⟩,
    ⟨⟨x2, "5", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s824_030_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "3", some 4⟩, [], false⟩,
    ⟨⟨x3, "4", some 5⟩, [], false⟩,
    ⟨⟨x3, "5", some 6⟩, [], false⟩,
    ⟨⟨x3, "6", some 7⟩, [], false⟩,
    ⟨⟨x3, "7", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s824_030_0040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x4, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x4, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x4, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x4, "1/f/i", some 7⟩, [], false⟩,
    ⟨⟨x4, "1/f/ii", some 8⟩, [], false⟩,
    ⟨⟨x4, "1/f/iii", some 9⟩, [], false⟩,
    ⟨⟨x4, "1/f/iv", some 10⟩, [], false⟩,
    ⟨⟨x4, "1/f/v", some 11⟩, [], false⟩,
    ⟨⟨x4, "2", some 12⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 13⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 14⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 15⟩, [], false⟩,
    ⟨⟨x4, "3", some 16⟩, [], false⟩,
    ⟨⟨x4, "4", some 17⟩, [], false⟩,
    ⟨⟨x4, "4/a", some 18⟩, [], false⟩,
    ⟨⟨x4, "4/b", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s824_036_0001 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x5, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x5, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x5, "5", some 7⟩, [], false⟩,
    ⟨⟨x5, "6", some 8⟩, [], false⟩,
    ⟨⟨x5, "7", some 9⟩, [], false⟩,
    ⟨⟨x5, "8", some 10⟩, [], false⟩,
    ⟨⟨x5, "9", some 11⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s824_040_0010 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "2", some 3⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x6, "3", some 6⟩, [], false⟩,
    ⟨⟨x6, "4", some 7⟩, [], false⟩,
    ⟨⟨x6, "5", some 8⟩, [], false⟩,
    ⟨⟨x6, "6", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s824_050_0010 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x7, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x7, "5", some 6⟩, [], false⟩,
    ⟨⟨x7, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x7, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x7, "6", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s824_060_0010 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x8, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x8, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x8, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x8, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x8, "2/g/A", some 9⟩, [], false⟩,
    ⟨⟨x8, "2/g/B", some 10⟩, [], false⟩,
    ⟨⟨x8, "2/h", some 11⟩, [], false⟩,
    ⟨⟨x8, "3", some 12⟩, [], false⟩,
    ⟨⟨x8, "3/a", some 13⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x8, "3/c", some 15⟩, [], false⟩,
    ⟨⟨x8, "3/c/A", some 16⟩, [], false⟩,
    ⟨⟨x8, "3/c/B", some 17⟩, [], false⟩,
    ⟨⟨x8, "3/c/C", some 18⟩, [], false⟩,
    ⟨⟨x8, "3/c/D", some 19⟩, [], false⟩,
    ⟨⟨x8, "3/c/E", some 20⟩, [], false⟩,
    ⟨⟨x8, "3/c/F", some 21⟩, [], false⟩,
    ⟨⟨x8, "3/c/G", some 22⟩, [], false⟩,
    ⟨⟨x8, "3/c/H", some 23⟩, [], false⟩,
    ⟨⟨x8, "3/c/I", some 24⟩, [], false⟩,
    ⟨⟨x8, "3/c/J", some 25⟩, [], false⟩,
    ⟨⟨x8, "3/c/K", some 26⟩, [], false⟩,
    ⟨⟨x8, "3/c/L", some 27⟩, [], false⟩,
    ⟨⟨x8, "3/c/M", some 28⟩, [], false⟩,
    ⟨⟨x8, "3/c/N", some 29⟩, [], false⟩,
    ⟨⟨x8, "3/c/O", some 30⟩, [], false⟩,
    ⟨⟨x8, "3/c/P", some 31⟩, [], false⟩,
    ⟨⟨x8, "3/c/Q", some 32⟩, [], false⟩,
    ⟨⟨x8, "3/c/R", some 33⟩, [], false⟩,
    ⟨⟨x8, "4", some 34⟩, [], false⟩,
    ⟨⟨x8, "5", some 35⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s824_060_0020 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩,
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩,
    ⟨⟨x9, "6", some 5⟩, [], false⟩,
    ⟨⟨x9, "7", some 6⟩, [], false⟩,
    ⟨⟨x9, "8", some 7⟩, [], false⟩,
    ⟨⟨x9, "9", some 8⟩, [], false⟩,
    ⟨⟨x9, "10", some 9⟩, [], false⟩,
    ⟨⟨x9, "11", some 10⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s824_070_0005 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩,
    ⟨⟨x10, "5", some 4⟩, [], false⟩,
    ⟨⟨x10, "6", some 5⟩, [], false⟩,
    ⟨⟨x10, "7", some 6⟩, [], false⟩,
    ⟨⟨x10, "8", some 7⟩, [], false⟩,
    ⟨⟨x10, "9", some 8⟩, [], false⟩,
    ⟨⟨x10, "10", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s824_070_0010 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s824_010_0005, c_s824_020_0040, c_s824_030_0010, c_s824_030_0020, c_s824_030_0040, c_s824_036_0001, c_s824_040_0010, c_s824_050_0010, c_s824_060_0010, c_s824_060_0020, c_s824_070_0005, c_s824_070_0010]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s824_010_0005, c_s824_020_0040, c_s824_030_0010, c_s824_030_0020, c_s824_030_0040, c_s824_036_0001, c_s824_040_0010, c_s824_050_0010, c_s824_060_0010, c_s824_060_0020, c_s824_070_0005, c_s824_070_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T824.N0
