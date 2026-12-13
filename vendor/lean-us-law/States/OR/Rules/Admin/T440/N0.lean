import UsLaw.Kernel.Norm
import States.OR.Admin.T440.S0

namespace States.OR.Rules.Admin.T440.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T440.«s440-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T440.«s440-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T440.«s440-001-9001»
noncomputable abbrev x3 : Sec := States.OR.Admin.T440.«s440-005-0001»
noncomputable abbrev x4 : Sec := States.OR.Admin.T440.«s440-005-0005»
noncomputable abbrev x5 : Sec := States.OR.Admin.T440.«s440-005-0015»
noncomputable abbrev x6 : Sec := States.OR.Admin.T440.«s440-005-0020»
noncomputable abbrev x7 : Sec := States.OR.Admin.T440.«s440-005-0025»
noncomputable abbrev x8 : Sec := States.OR.Admin.T440.«s440-005-0030»
noncomputable abbrev x9 : Sec := States.OR.Admin.T440.«s440-015-0100»
noncomputable abbrev x10 : Sec := States.OR.Admin.T440.«s440-015-0105»
noncomputable abbrev x11 : Sec := States.OR.Admin.T440.«s440-015-0110»
noncomputable abbrev x12 : Sec := States.OR.Admin.T440.«s440-015-0115»
noncomputable abbrev x13 : Sec := States.OR.Admin.T440.«s440-020-0010»
noncomputable abbrev x14 : Sec := States.OR.Admin.T440.«s440-020-0015»
noncomputable abbrev x15 : Sec := States.OR.Admin.T440.«s440-045-0010»
noncomputable abbrev x16 : Sec := States.OR.Admin.T440.«s440-045-0015»
noncomputable abbrev x17 : Sec := States.OR.Admin.T440.«s440-045-0020»
noncomputable abbrev x18 : Sec := States.OR.Admin.T440.«s440-045-0025»
noncomputable abbrev x19 : Sec := States.OR.Admin.T440.«s440-045-0030»
noncomputable abbrev x20 : Sec := States.OR.Admin.T440.«s440-055-0008»
noncomputable abbrev x21 : Sec := States.OR.Admin.T440.«s440-055-0010»
noncomputable abbrev x22 : Sec := States.OR.Admin.T440.«s440-100-0010»
noncomputable abbrev x23 : Sec := States.OR.Admin.T440.«s440-150-0001»

noncomputable def c_s440_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x0, "2", some 4⟩, [], false⟩,
    ⟨⟨x0, "3", some 5⟩, [], false⟩,
    ⟨⟨x0, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x0, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x0, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x0, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x0, "3/e", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s440_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_001_9001 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_005_0001 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_005_0005 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_005_0015 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s440_005_0020 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s440_005_0025 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x7, "2", some 4⟩, [], false⟩,
    ⟨⟨x7, "3", some 5⟩, [], false⟩,
    ⟨⟨x7, "4", some 6⟩, [], false⟩,
    ⟨⟨x7, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s440_005_0030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_015_0100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s440_015_0105 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩,
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s440_015_0110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩,
    ⟨⟨x11, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s440_015_0115 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_020_0010 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_020_0015 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x14, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s440_045_0010 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_045_0015 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_045_0020 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_045_0025 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_045_0030 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_055_0008 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩,
    ⟨⟨x20, "4", some 3⟩, [], false⟩,
    ⟨⟨x20, "5", some 4⟩, [], false⟩,
    ⟨⟨x20, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x20, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x20, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x20, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x20, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x20, "6", some 10⟩, [], false⟩,
    ⟨⟨x20, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x20, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x20, "7", some 13⟩, [], false⟩,
    ⟨⟨x20, "8", some 14⟩, [], false⟩,
    ⟨⟨x20, "9", some 15⟩, [], false⟩,
    ⟨⟨x20, "9/a", some 16⟩, [], false⟩,
    ⟨⟨x20, "9/b", some 17⟩, [], false⟩,
    ⟨⟨x20, "9/c", some 18⟩, [], false⟩,
    ⟨⟨x20, "9/d", some 19⟩, [], false⟩,
    ⟨⟨x20, "9/e", some 20⟩, [], false⟩,
    ⟨⟨x20, "9/f", some 21⟩, [], false⟩,
    ⟨⟨x20, "9/g", some 22⟩, [], false⟩,
    ⟨⟨x20, "9/h", some 23⟩, [], false⟩,
    ⟨⟨x20, "9/i", some 24⟩, [], false⟩,
    ⟨⟨x20, "9/j", some 25⟩, [], false⟩,
    ⟨⟨x20, "9/k", some 26⟩, [], false⟩,
    ⟨⟨x20, "9/k/A", some 27⟩, [], false⟩,
    ⟨⟨x20, "9/k/B", some 28⟩, [], false⟩,
    ⟨⟨x20, "9/k/C", some 29⟩, [], false⟩,
    ⟨⟨x20, "9/k/D", some 30⟩, [], false⟩,
    ⟨⟨x20, "9/l", some 31⟩, [], false⟩,
    ⟨⟨x20, "9/m", some 32⟩, [], false⟩,
    ⟨⟨x20, "9/m/A", some 33⟩, [], false⟩,
    ⟨⟨x20, "9/m/B", some 34⟩, [], false⟩,
    ⟨⟨x20, "9/m/C", some 35⟩, [], false⟩,
    ⟨⟨x20, "9/m/D", some 36⟩, [], false⟩,
    ⟨⟨x20, "9/m/E", some 37⟩, [], false⟩,
    ⟨⟨x20, "9/n", some 38⟩, [], false⟩,
    ⟨⟨x20, "9/o", some 39⟩, [], false⟩,
    ⟨⟨x20, "9/p", some 40⟩, [], false⟩,
    ⟨⟨x20, "10", some 41⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s440_055_0010 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x21, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x21, "6", some 7⟩, [], false⟩,
    ⟨⟨x21, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x21, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x21, "6/b/A", some 10⟩, [], false⟩,
    ⟨⟨x21, "6/b/B", some 11⟩, [], false⟩,
    ⟨⟨x21, "6/b/C", some 12⟩, [], false⟩,
    ⟨⟨x21, "7", some 13⟩, [], false⟩,
    ⟨⟨x21, "7/a", some 14⟩, [], false⟩,
    ⟨⟨x21, "7/b", some 15⟩, [], false⟩,
    ⟨⟨x21, "7/c", some 16⟩, [], false⟩,
    ⟨⟨x21, "7/d", some 17⟩, [], false⟩,
    ⟨⟨x21, "7/e", some 18⟩, [], false⟩,
    ⟨⟨x21, "7/f", some 19⟩, [], false⟩,
    ⟨⟨x21, "7/g", some 20⟩, [], false⟩,
    ⟨⟨x21, "7/h", some 21⟩, [], false⟩,
    ⟨⟨x21, "7/i", some 22⟩, [], false⟩,
    ⟨⟨x21, "7/j", some 23⟩, [], false⟩,
    ⟨⟨x21, "8", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 25]⟩

noncomputable def c_s440_100_0010 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s440_150_0001 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x23, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x23, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x23, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x23, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x23, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x23, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x23, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x23, "1/k", some 11⟩, [], false⟩,
    ⟨⟨x23, "2", some 12⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 13⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 14⟩, [], false⟩,
    ⟨⟨x23, "2/b/A", some 15⟩, [], false⟩,
    ⟨⟨x23, "2/b/B", some 16⟩, [], false⟩,
    ⟨⟨x23, "3", some 17⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 18⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 19⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 20⟩, [], false⟩,
    ⟨⟨x23, "3/d", some 21⟩, [], false⟩,
    ⟨⟨x23, "3/e", some 22⟩, [], false⟩,
    ⟨⟨x23, "3/f", some 23⟩, [], false⟩,
    ⟨⟨x23, "3/g", some 24⟩, [], false⟩,
    ⟨⟨x23, "3/h", some 25⟩, [], false⟩,
    ⟨⟨x23, "3/i", some 26⟩, [], false⟩,
    ⟨⟨x23, "3/i/A", some 27⟩, [], false⟩,
    ⟨⟨x23, "3/i/B", some 28⟩, [], false⟩,
    ⟨⟨x23, "3/i/C", some 29⟩, [], false⟩,
    ⟨⟨x23, "3/j", some 30⟩, [], false⟩,
    ⟨⟨x23, "3/k", some 31⟩, [], false⟩,
    ⟨⟨x23, "3/k/A", some 32⟩, [], false⟩,
    ⟨⟨x23, "3/k/B", some 33⟩, [], false⟩,
    ⟨⟨x23, "3/k/C", some 34⟩, [], false⟩,
    ⟨⟨x23, "3/k/D", some 35⟩, [], false⟩,
    ⟨⟨x23, "4", some 36⟩, [], false⟩,
    ⟨⟨x23, "4/a", some 37⟩, [], false⟩,
    ⟨⟨x23, "4/a/A", some 38⟩, [], false⟩,
    ⟨⟨x23, "4/a/B", some 39⟩, [], false⟩,
    ⟨⟨x23, "4/a/C", some 40⟩, [], false⟩,
    ⟨⟨x23, "4/a/D", some 41⟩, [], false⟩,
    ⟨⟨x23, "4/a/E", some 42⟩, [], false⟩,
    ⟨⟨x23, "4/b", some 43⟩, [], false⟩,
    ⟨⟨x23, "5", some 44⟩, [], false⟩,
    ⟨⟨x23, "5/a", some 45⟩, [], false⟩,
    ⟨⟨x23, "5/b", some 46⟩, [], false⟩,
    ⟨⟨x23, "5/c", some 47⟩, [], false⟩,
    ⟨⟨x23, "5/d", some 48⟩, [], false⟩,
    ⟨⟨x23, "5/e", some 49⟩, [], false⟩,
    ⟨⟨x23, "5/f", some 50⟩, [], false⟩,
    ⟨⟨x23, "5/g", some 51⟩, [], false⟩,
    ⟨⟨x23, "6", some 52⟩, [], false⟩,
    ⟨⟨x23, "6/a", some 53⟩, [], false⟩,
    ⟨⟨x23, "6/b", some 54⟩, [], false⟩,
    ⟨⟨x23, "7", some 55⟩, [], false⟩,
    ⟨⟨x23, "7/a", some 56⟩, [], false⟩,
    ⟨⟨x23, "7/b", some 57⟩, [], false⟩,
    ⟨⟨x23, "7/c", some 58⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58]⟩

noncomputable def all : List Coverage := [c_s440_001_0000, c_s440_001_0005, c_s440_001_9001, c_s440_005_0001, c_s440_005_0005, c_s440_005_0015, c_s440_005_0020, c_s440_005_0025, c_s440_005_0030, c_s440_015_0100, c_s440_015_0105, c_s440_015_0110, c_s440_015_0115, c_s440_020_0010, c_s440_020_0015, c_s440_045_0010, c_s440_045_0015, c_s440_045_0020, c_s440_045_0025, c_s440_045_0030, c_s440_055_0008, c_s440_055_0010, c_s440_100_0010, c_s440_150_0001]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s440_001_0000, c_s440_001_0005, c_s440_001_9001, c_s440_005_0001, c_s440_005_0005, c_s440_005_0015, c_s440_005_0020, c_s440_005_0025, c_s440_005_0030, c_s440_015_0100, c_s440_015_0105, c_s440_015_0110, c_s440_015_0115, c_s440_020_0010, c_s440_020_0015, c_s440_045_0010, c_s440_045_0015, c_s440_045_0020, c_s440_045_0025, c_s440_045_0030, c_s440_055_0008, c_s440_055_0010, c_s440_100_0010, c_s440_150_0001].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T440.N0
