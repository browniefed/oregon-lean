import UsLaw.Kernel.Norm
import States.OR.Admin.T699.S0

namespace States.OR.Rules.Admin.T699.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T699.«s699-010-0010»
noncomputable abbrev x1 : Sec := States.OR.Admin.T699.«s699-010-0020»
noncomputable abbrev x2 : Sec := States.OR.Admin.T699.«s699-010-0030»
noncomputable abbrev x3 : Sec := States.OR.Admin.T699.«s699-010-0040»
noncomputable abbrev x4 : Sec := States.OR.Admin.T699.«s699-010-0050»
noncomputable abbrev x5 : Sec := States.OR.Admin.T699.«s699-010-0060»
noncomputable abbrev x6 : Sec := States.OR.Admin.T699.«s699-010-0070»
noncomputable abbrev x7 : Sec := States.OR.Admin.T699.«s699-010-0080»
noncomputable abbrev x8 : Sec := States.OR.Admin.T699.«s699-010-0090»
noncomputable abbrev x9 : Sec := States.OR.Admin.T699.«s699-010-0100»
noncomputable abbrev x10 : Sec := States.OR.Admin.T699.«s699-020-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T699.«s699-020-0020»
noncomputable abbrev x12 : Sec := States.OR.Admin.T699.«s699-020-0030»
noncomputable abbrev x13 : Sec := States.OR.Admin.T699.«s699-020-0040»
noncomputable abbrev x14 : Sec := States.OR.Admin.T699.«s699-020-0050»
noncomputable abbrev x15 : Sec := States.OR.Admin.T699.«s699-020-0060»
noncomputable abbrev x16 : Sec := States.OR.Admin.T699.«s699-020-0070»

noncomputable def c_s699_010_0010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s699_010_0020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "5", some 4⟩, [], false⟩,
    ⟨⟨x1, "6", some 5⟩, [], false⟩,
    ⟨⟨x1, "7", some 6⟩, [], false⟩,
    ⟨⟨x1, "8", some 7⟩, [], false⟩,
    ⟨⟨x1, "9", some 8⟩, [], false⟩,
    ⟨⟨x1, "10", some 9⟩, [], false⟩,
    ⟨⟨x1, "11", some 10⟩, [], false⟩,
    ⟨⟨x1, "12", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s699_010_0030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩,
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s699_010_0040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s699_010_0050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x4, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x4, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x4, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x4, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x4, "1/a/E", some 6⟩, [], false⟩,
    ⟨⟨x4, "1/a/F", some 7⟩, [], false⟩,
    ⟨⟨x4, "1/b", some 8⟩, [], false⟩,
    ⟨⟨x4, "1/b/A", some 9⟩, [], false⟩,
    ⟨⟨x4, "1/b/B", some 10⟩, [], false⟩,
    ⟨⟨x4, "1/b/C", some 11⟩, [], false⟩,
    ⟨⟨x4, "1/b/D", some 12⟩, [], false⟩,
    ⟨⟨x4, "1/b/E", some 13⟩, [], false⟩,
    ⟨⟨x4, "1/b/F", some 14⟩, [], false⟩,
    ⟨⟨x4, "1/b/G", some 15⟩, [], false⟩,
    ⟨⟨x4, "1/c", some 16⟩, [], false⟩,
    ⟨⟨x4, "1/d", some 17⟩, [], false⟩,
    ⟨⟨x4, "1/e", some 18⟩, [], false⟩,
    ⟨⟨x4, "2", some 19⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 20⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s699_010_0060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s699_010_0070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s699_010_0080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s699_010_0090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s699_010_0100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s699_020_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩,
    ⟨⟨x10, "5", some 4⟩, [], false⟩,
    ⟨⟨x10, "6", some 5⟩, [], false⟩,
    ⟨⟨x10, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s699_020_0020 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s699_020_0030 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x12, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x12, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x12, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x12, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x12, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x12, "2/g", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s699_020_0040 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x13, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x13, "1/a/E", some 6⟩, [], false⟩,
    ⟨⟨x13, "1/a/F", some 7⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 8⟩, [], false⟩,
    ⟨⟨x13, "1/b/A", some 9⟩, [], false⟩,
    ⟨⟨x13, "1/b/B", some 10⟩, [], false⟩,
    ⟨⟨x13, "1/b/B/i", some 11⟩, [], false⟩,
    ⟨⟨x13, "1/b/B/ii", some 12⟩, [], false⟩,
    ⟨⟨x13, "1/b/C", some 13⟩, [], false⟩,
    ⟨⟨x13, "1/b/D", some 14⟩, [], false⟩,
    ⟨⟨x13, "1/b/E", some 15⟩, [], false⟩,
    ⟨⟨x13, "1/b/F", some 16⟩, [], false⟩,
    ⟨⟨x13, "1/b/G", some 17⟩, [], false⟩,
    ⟨⟨x13, "1/c", some 18⟩, [], false⟩,
    ⟨⟨x13, "1/d", some 19⟩, [], false⟩,
    ⟨⟨x13, "2", some 20⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 21⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s699_020_0050 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "4", some 3⟩, [], false⟩,
    ⟨⟨x14, "5", some 4⟩, [], false⟩,
    ⟨⟨x14, "6", some 5⟩, [], false⟩,
    ⟨⟨x14, "7", some 6⟩, [], false⟩,
    ⟨⟨x14, "8", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s699_020_0060 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s699_020_0070 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s699_010_0010, c_s699_010_0020, c_s699_010_0030, c_s699_010_0040, c_s699_010_0050, c_s699_010_0060, c_s699_010_0070, c_s699_010_0080, c_s699_010_0090, c_s699_010_0100, c_s699_020_0010, c_s699_020_0020, c_s699_020_0030, c_s699_020_0040, c_s699_020_0050, c_s699_020_0060, c_s699_020_0070]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s699_010_0010, c_s699_010_0020, c_s699_010_0030, c_s699_010_0040, c_s699_010_0050, c_s699_010_0060, c_s699_010_0070, c_s699_010_0080, c_s699_010_0090, c_s699_010_0100, c_s699_020_0010, c_s699_020_0020, c_s699_020_0030, c_s699_020_0040, c_s699_020_0050, c_s699_020_0060, c_s699_020_0070].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T699.N0
