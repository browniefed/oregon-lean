import UsLaw.Kernel.Norm
import States.OR.Admin.T808.S0

namespace States.OR.Rules.Admin.T808.N2
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T808.«s808-030-0070»
noncomputable abbrev x1 : Sec := States.OR.Admin.T808.«s808-040-0010»
noncomputable abbrev x2 : Sec := States.OR.Admin.T808.«s808-040-0020»
noncomputable abbrev x3 : Sec := States.OR.Admin.T808.«s808-040-0025»
noncomputable abbrev x4 : Sec := States.OR.Admin.T808.«s808-040-0030»
noncomputable abbrev x5 : Sec := States.OR.Admin.T808.«s808-040-0040»
noncomputable abbrev x6 : Sec := States.OR.Admin.T808.«s808-040-0050»
noncomputable abbrev x7 : Sec := States.OR.Admin.T808.«s808-040-0060»
noncomputable abbrev x8 : Sec := States.OR.Admin.T808.«s808-040-0070»
noncomputable abbrev x9 : Sec := States.OR.Admin.T808.«s808-040-0080»

noncomputable def c_s808_030_0070 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x0, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x0, "2/c", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s808_040_0010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s808_040_0020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "4", some 5⟩, [], false⟩,
    ⟨⟨x2, "5", some 6⟩, [], false⟩,
    ⟨⟨x2, "6", some 7⟩, [], false⟩,
    ⟨⟨x2, "7", some 8⟩, [], false⟩,
    ⟨⟨x2, "7/a", some 9⟩, [], false⟩,
    ⟨⟨x2, "7/b", some 10⟩, [], false⟩,
    ⟨⟨x2, "7/c", some 11⟩, [], false⟩,
    ⟨⟨x2, "7/d", some 12⟩, [], false⟩,
    ⟨⟨x2, "7/e", some 13⟩, [], false⟩,
    ⟨⟨x2, "8", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s808_040_0025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x3, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x3, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x3, "2", some 7⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 8⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x3, "2/d", some 11⟩, [], false⟩,
    ⟨⟨x3, "2/e", some 12⟩, [], false⟩,
    ⟨⟨x3, "2/f", some 13⟩, [], false⟩,
    ⟨⟨x3, "2/f/A", some 14⟩, [], false⟩,
    ⟨⟨x3, "2/f/B", some 15⟩, [], false⟩,
    ⟨⟨x3, "2/f/C", some 16⟩, [], false⟩,
    ⟨⟨x3, "2/f/D", some 17⟩, [], false⟩,
    ⟨⟨x3, "2/f/E", some 18⟩, [], false⟩,
    ⟨⟨x3, "2/f/F", some 19⟩, [], false⟩,
    ⟨⟨x3, "2/f/G", some 20⟩, [], false⟩,
    ⟨⟨x3, "3", some 21⟩, [], false⟩,
    ⟨⟨x3, "3/a", some 22⟩, [], false⟩,
    ⟨⟨x3, "3/b", some 23⟩, [], false⟩,
    ⟨⟨x3, "3/c", some 24⟩, [], false⟩,
    ⟨⟨x3, "3/d", some 25⟩, [], false⟩,
    ⟨⟨x3, "3/e", some 26⟩, [], false⟩,
    ⟨⟨x3, "4", some 27⟩, [], false⟩,
    ⟨⟨x3, "4/a", some 28⟩, [], false⟩,
    ⟨⟨x3, "4/b", some 29⟩, [], false⟩,
    ⟨⟨x3, "4/c", some 30⟩, [], false⟩,
    ⟨⟨x3, "4/c/A", some 31⟩, [], false⟩,
    ⟨⟨x3, "4/c/B", some 32⟩, [], false⟩,
    ⟨⟨x3, "5", some 33⟩, [], false⟩,
    ⟨⟨x3, "5/a", some 34⟩, [], false⟩,
    ⟨⟨x3, "5/b", some 35⟩, [], false⟩,
    ⟨⟨x3, "5/c", some 36⟩, [], false⟩,
    ⟨⟨x3, "5/d", some 37⟩, [], false⟩,
    ⟨⟨x3, "5/e", some 38⟩, [], false⟩,
    ⟨⟨x3, "5/f", some 39⟩, [], false⟩,
    ⟨⟨x3, "5/g", some 40⟩, [], false⟩,
    ⟨⟨x3, "5/h", some 41⟩, [], false⟩,
    ⟨⟨x3, "5/i", some 42⟩, [], false⟩,
    ⟨⟨x3, "5/j", some 43⟩, [], false⟩,
    ⟨⟨x3, "5/k", some 44⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44]⟩

noncomputable def c_s808_040_0030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 5]⟩

noncomputable def c_s808_040_0040 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x5, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x5, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x5, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x5, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x5, "1/c/E", some 8⟩, [], false⟩,
    ⟨⟨x5, "1/c/F", some 9⟩, [], false⟩,
    ⟨⟨x5, "1/d", some 10⟩, [], false⟩,
    ⟨⟨x5, "1/e", some 11⟩, [], false⟩,
    ⟨⟨x5, "2", some 12⟩, [], false⟩,
    ⟨⟨x5, "2/a", some 13⟩, [], false⟩,
    ⟨⟨x5, "2/b", some 14⟩, [], false⟩,
    ⟨⟨x5, "2/c", some 15⟩, [], false⟩,
    ⟨⟨x5, "2/d", some 16⟩, [], false⟩,
    ⟨⟨x5, "2/e", some 17⟩, [], false⟩,
    ⟨⟨x5, "2/f", some 18⟩, [], false⟩,
    ⟨⟨x5, "2/g", some 19⟩, [], false⟩,
    ⟨⟨x5, "2/h", some 20⟩, [], false⟩,
    ⟨⟨x5, "2/i", some 21⟩, [], false⟩,
    ⟨⟨x5, "2/j", some 22⟩, [], false⟩,
    ⟨⟨x5, "2/k", some 23⟩, [], false⟩,
    ⟨⟨x5, "2/L", some 24⟩, [], false⟩,
    ⟨⟨x5, "2/m", some 25⟩, [], false⟩,
    ⟨⟨x5, "3", some 26⟩, [], false⟩,
    ⟨⟨x5, "3/a", some 27⟩, [], false⟩,
    ⟨⟨x5, "3/b", some 28⟩, [], false⟩,
    ⟨⟨x5, "3/c", some 29⟩, [], false⟩,
    ⟨⟨x5, "3/d", some 30⟩, [], false⟩,
    ⟨⟨x5, "3/e", some 31⟩, [], false⟩,
    ⟨⟨x5, "3/f", some 32⟩, [], false⟩,
    ⟨⟨x5, "3/g", some 33⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s808_040_0050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x6, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x6, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x6, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x6, "1/a/E", some 6⟩, [], false⟩,
    ⟨⟨x6, "1/a/F", some 7⟩, [], false⟩,
    ⟨⟨x6, "1/a/G", some 8⟩, [], false⟩,
    ⟨⟨x6, "1/a/H", some 9⟩, [], false⟩,
    ⟨⟨x6, "1/a/I", some 10⟩, [], false⟩,
    ⟨⟨x6, "1/a/J", some 11⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 12⟩, [], false⟩,
    ⟨⟨x6, "2", some 13⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 14⟩, [], false⟩,
    ⟨⟨x6, "2/a/A", some 15⟩, [], false⟩,
    ⟨⟨x6, "2/a/B", some 16⟩, [], false⟩,
    ⟨⟨x6, "2/a/C", some 17⟩, [], false⟩,
    ⟨⟨x6, "2/a/D", some 18⟩, [], false⟩,
    ⟨⟨x6, "2/a/E", some 19⟩, [], false⟩,
    ⟨⟨x6, "2/a/F", some 20⟩, [], false⟩,
    ⟨⟨x6, "2/a/G", some 21⟩, [], false⟩,
    ⟨⟨x6, "2/a/H", some 22⟩, [], false⟩,
    ⟨⟨x6, "2/a/I", some 23⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 24⟩, [], false⟩,
    ⟨⟨x6, "2/b/A", some 25⟩, [], false⟩,
    ⟨⟨x6, "2/b/B", some 26⟩, [], false⟩,
    ⟨⟨x6, "3", some 27⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s808_040_0060 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x7, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x7, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x7, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x7, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x7, "4/f", some 9⟩, [], false⟩,
    ⟨⟨x7, "5", some 10⟩, [], false⟩,
    ⟨⟨x7, "6", some 11⟩, [], false⟩,
    ⟨⟨x7, "7", some 12⟩, [], false⟩,
    ⟨⟨x7, "8", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s808_040_0070 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s808_040_0080 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x9, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s808_030_0070, c_s808_040_0010, c_s808_040_0020, c_s808_040_0025, c_s808_040_0030, c_s808_040_0040, c_s808_040_0050, c_s808_040_0060, c_s808_040_0070, c_s808_040_0080]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s808_030_0070, c_s808_040_0010, c_s808_040_0020, c_s808_040_0025, c_s808_040_0030, c_s808_040_0040, c_s808_040_0050, c_s808_040_0060, c_s808_040_0070, c_s808_040_0080].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T808.N2
