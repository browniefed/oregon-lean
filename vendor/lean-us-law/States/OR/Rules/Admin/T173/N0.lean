import UsLaw.Kernel.Norm
import States.OR.Admin.T173.S0

namespace States.OR.Rules.Admin.T173.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T173.«s173-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T173.«s173-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T173.«s173-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T173.«s173-001-0015»
noncomputable abbrev x4 : Sec := States.OR.Admin.T173.«s173-001-0020»
noncomputable abbrev x5 : Sec := States.OR.Admin.T173.«s173-005-0000»
noncomputable abbrev x6 : Sec := States.OR.Admin.T173.«s173-005-0005»
noncomputable abbrev x7 : Sec := States.OR.Admin.T173.«s173-006-0000»
noncomputable abbrev x8 : Sec := States.OR.Admin.T173.«s173-006-0005»
noncomputable abbrev x9 : Sec := States.OR.Admin.T173.«s173-007-0000»
noncomputable abbrev x10 : Sec := States.OR.Admin.T173.«s173-007-0005»
noncomputable abbrev x11 : Sec := States.OR.Admin.T173.«s173-008-0000»
noncomputable abbrev x12 : Sec := States.OR.Admin.T173.«s173-008-0005»
noncomputable abbrev x13 : Sec := States.OR.Admin.T173.«s173-008-0010»
noncomputable abbrev x14 : Sec := States.OR.Admin.T173.«s173-009-0000»
noncomputable abbrev x15 : Sec := States.OR.Admin.T173.«s173-009-0005»
noncomputable abbrev x16 : Sec := States.OR.Admin.T173.«s173-009-0010»
noncomputable abbrev x17 : Sec := States.OR.Admin.T173.«s173-009-0015»
noncomputable abbrev x18 : Sec := States.OR.Admin.T173.«s173-010-0000»
noncomputable abbrev x19 : Sec := States.OR.Admin.T173.«s173-010-0025»
noncomputable abbrev x20 : Sec := States.OR.Admin.T173.«s173-011-0000»
noncomputable abbrev x21 : Sec := States.OR.Admin.T173.«s173-012-0000»
noncomputable abbrev x22 : Sec := States.OR.Admin.T173.«s173-012-0005»
noncomputable abbrev x23 : Sec := States.OR.Admin.T173.«s173-014-0000»
noncomputable abbrev x24 : Sec := States.OR.Admin.T173.«s173-014-0005»
noncomputable abbrev x25 : Sec := States.OR.Admin.T173.«s173-014-0010»
noncomputable abbrev x26 : Sec := States.OR.Admin.T173.«s173-015-0010»
noncomputable abbrev x27 : Sec := States.OR.Admin.T173.«s173-016-0010»

noncomputable def c_s173_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x0, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x0, "4/c", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s173_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_001_0015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩,
    ⟨⟨x3, "5", some 4⟩, [], false⟩,
    ⟨⟨x3, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x3, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x3, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x3, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x3, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x3, "6", some 10⟩, [], false⟩,
    ⟨⟨x3, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x3, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x3, "7", some 13⟩, [], false⟩,
    ⟨⟨x3, "8", some 14⟩, [], false⟩,
    ⟨⟨x3, "_1", some 15⟩, [], false⟩,
    ⟨⟨x3, "_1/a", some 16⟩, [], false⟩,
    ⟨⟨x3, "_1/b", some 17⟩, [], false⟩,
    ⟨⟨x3, "_1/c", some 18⟩, [], false⟩,
    ⟨⟨x3, "_1/d", some 19⟩, [], false⟩,
    ⟨⟨x3, "_1/e", some 20⟩, [], false⟩,
    ⟨⟨x3, "9", some 21⟩, [], false⟩,
    ⟨⟨x3, "9/a", some 22⟩, [], false⟩,
    ⟨⟨x3, "9/b", some 23⟩, [], false⟩,
    ⟨⟨x3, "9/c", some 24⟩, [], false⟩,
    ⟨⟨x3, "9/d", some 25⟩, [], false⟩,
    ⟨⟨x3, "9/e", some 26⟩, [], false⟩,
    ⟨⟨x3, "9/f", some 27⟩, [], false⟩,
    ⟨⟨x3, "9/g", some 28⟩, [], false⟩,
    ⟨⟨x3, "9/h", some 29⟩, [], false⟩,
    ⟨⟨x3, "9/i", some 30⟩, [], false⟩,
    ⟨⟨x3, "9/j", some 31⟩, [], false⟩,
    ⟨⟨x3, "9/k", some 32⟩, [], false⟩,
    ⟨⟨x3, "9/k/A", some 33⟩, [], false⟩,
    ⟨⟨x3, "9/k/B", some 34⟩, [], false⟩,
    ⟨⟨x3, "9/k/C", some 35⟩, [], false⟩,
    ⟨⟨x3, "9/k/D", some 36⟩, [], false⟩,
    ⟨⟨x3, "9/l", some 37⟩, [], false⟩,
    ⟨⟨x3, "9/m", some 38⟩, [], false⟩,
    ⟨⟨x3, "9/m/A", some 39⟩, [], false⟩,
    ⟨⟨x3, "9/m/B", some 40⟩, [], false⟩,
    ⟨⟨x3, "9/m/C", some 41⟩, [], false⟩,
    ⟨⟨x3, "9/m/D", some 42⟩, [], false⟩,
    ⟨⟨x3, "9/m/E", some 43⟩, [], false⟩,
    ⟨⟨x3, "9/n", some 44⟩, [], false⟩,
    ⟨⟨x3, "9/o", some 45⟩, [], false⟩,
    ⟨⟨x3, "9/p", some 46⟩, [], false⟩,
    ⟨⟨x3, "10", some 47⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47]⟩

noncomputable def c_s173_001_0020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_005_0000 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 6⟩, [], false⟩,
    ⟨⟨x5, "5", some 7⟩, [], false⟩,
    ⟨⟨x5, "6", some 8⟩, [], false⟩,
    ⟨⟨x5, "7", some 9⟩, [], false⟩,
    ⟨⟨x5, "8", some 10⟩, [], false⟩,
    ⟨⟨x5, "9", some 11⟩, [], false⟩,
    ⟨⟨x5, "10", some 12⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s173_005_0005 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_006_0000 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_006_0005 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "4", some 3⟩, [], false⟩,
    ⟨⟨x8, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s173_007_0000 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s173_007_0005 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_008_0000 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s173_008_0005 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩,
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "5", some 4⟩, [], false⟩,
    ⟨⟨x12, "6", some 5⟩, [], false⟩,
    ⟨⟨x12, "7", some 6⟩, [], false⟩,
    ⟨⟨x12, "8", some 7⟩, [], false⟩,
    ⟨⟨x12, "9", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s173_008_0010 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s173_009_0000 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s173_009_0005 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_009_0010 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s173_009_0015 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s173_010_0000 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s173_010_0025 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_011_0000 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s173_012_0000 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_012_0005 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_014_0000 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_014_0005 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_014_0010 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_015_0010 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s173_016_0010 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s173_001_0000, c_s173_001_0005, c_s173_001_0010, c_s173_001_0015, c_s173_001_0020, c_s173_005_0000, c_s173_005_0005, c_s173_006_0000, c_s173_006_0005, c_s173_007_0000, c_s173_007_0005, c_s173_008_0000, c_s173_008_0005, c_s173_008_0010, c_s173_009_0000, c_s173_009_0005, c_s173_009_0010, c_s173_009_0015, c_s173_010_0000, c_s173_010_0025, c_s173_011_0000, c_s173_012_0000, c_s173_012_0005, c_s173_014_0000, c_s173_014_0005, c_s173_014_0010, c_s173_015_0010, c_s173_016_0010]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s173_001_0000, c_s173_001_0005, c_s173_001_0010, c_s173_001_0015, c_s173_001_0020, c_s173_005_0000, c_s173_005_0005, c_s173_006_0000, c_s173_006_0005, c_s173_007_0000, c_s173_007_0005, c_s173_008_0000, c_s173_008_0005, c_s173_008_0010, c_s173_009_0000, c_s173_009_0005, c_s173_009_0010, c_s173_009_0015, c_s173_010_0000, c_s173_010_0025, c_s173_011_0000, c_s173_012_0000, c_s173_012_0005, c_s173_014_0000, c_s173_014_0005, c_s173_014_0010, c_s173_015_0010, c_s173_016_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T173.N0
