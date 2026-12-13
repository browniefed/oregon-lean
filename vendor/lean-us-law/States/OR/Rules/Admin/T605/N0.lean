import UsLaw.Kernel.Norm
import States.OR.Admin.T605.S0

namespace States.OR.Rules.Admin.T605.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T605.«s605-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T605.«s605-001-0015»
noncomputable abbrev x2 : Sec := States.OR.Admin.T605.«s605-010-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T605.«s605-010-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T605.«s605-010-0030»
noncomputable abbrev x5 : Sec := States.OR.Admin.T605.«s605-010-0040»
noncomputable abbrev x6 : Sec := States.OR.Admin.T605.«s605-010-0050»
noncomputable abbrev x7 : Sec := States.OR.Admin.T605.«s605-020-0010»
noncomputable abbrev x8 : Sec := States.OR.Admin.T605.«s605-020-0020»
noncomputable abbrev x9 : Sec := States.OR.Admin.T605.«s605-020-0030»
noncomputable abbrev x10 : Sec := States.OR.Admin.T605.«s605-020-0100»
noncomputable abbrev x11 : Sec := States.OR.Admin.T605.«s605-020-0110»
noncomputable abbrev x12 : Sec := States.OR.Admin.T605.«s605-020-0120»
noncomputable abbrev x13 : Sec := States.OR.Admin.T605.«s605-020-0130»
noncomputable abbrev x14 : Sec := States.OR.Admin.T605.«s605-020-0140»
noncomputable abbrev x15 : Sec := States.OR.Admin.T605.«s605-030-0010»
noncomputable abbrev x16 : Sec := States.OR.Admin.T605.«s605-030-0020»
noncomputable abbrev x17 : Sec := States.OR.Admin.T605.«s605-030-0030»
noncomputable abbrev x18 : Sec := States.OR.Admin.T605.«s605-030-0040»
noncomputable abbrev x19 : Sec := States.OR.Admin.T605.«s605-040-0010»
noncomputable abbrev x20 : Sec := States.OR.Admin.T605.«s605-040-0020»
noncomputable abbrev x21 : Sec := States.OR.Admin.T605.«s605-040-0030»
noncomputable abbrev x22 : Sec := States.OR.Admin.T605.«s605-040-0040»
noncomputable abbrev x23 : Sec := States.OR.Admin.T605.«s605-040-0050»
noncomputable abbrev x24 : Sec := States.OR.Admin.T605.«s605-040-0060»

noncomputable def c_s605_001_0000 : Coverage :=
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

noncomputable def c_s605_001_0015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s605_010_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "4", some 5⟩, [], false⟩,
    ⟨⟨x2, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s605_010_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s605_010_0030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x4, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x4, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x4, "1/f", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s605_010_0040 : Coverage :=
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

noncomputable def c_s605_010_0050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s605_020_0010 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s605_020_0020 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x8, "3", some 5⟩, [], false⟩,
    ⟨⟨x8, "4", some 6⟩, [], false⟩,
    ⟨⟨x8, "4/a", some 7⟩, [], false⟩,
    ⟨⟨x8, "4/b", some 8⟩, [], false⟩,
    ⟨⟨x8, "5", some 9⟩, [], false⟩,
    ⟨⟨x8, "5/a", some 10⟩, [], false⟩,
    ⟨⟨x8, "5/b", some 11⟩, [], false⟩,
    ⟨⟨x8, "5/c", some 12⟩, [], false⟩,
    ⟨⟨x8, "5/d", some 13⟩, [], false⟩,
    ⟨⟨x8, "5/e", some 14⟩, [], false⟩,
    ⟨⟨x8, "6", some 15⟩, [], false⟩,
    ⟨⟨x8, "6/a", some 16⟩, [], false⟩,
    ⟨⟨x8, "6/b", some 17⟩, [], false⟩,
    ⟨⟨x8, "6/c", some 18⟩, [], false⟩,
    ⟨⟨x8, "6/d", some 19⟩, [], false⟩,
    ⟨⟨x8, "6/e", some 20⟩, [], false⟩,
    ⟨⟨x8, "6/f", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s605_020_0030 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s605_020_0100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x10, "2", some 3⟩, [], false⟩,
    ⟨⟨x10, "3", some 4⟩, [], false⟩,
    ⟨⟨x10, "4", some 5⟩, [], false⟩,
    ⟨⟨x10, "5", some 6⟩, [], false⟩,
    ⟨⟨x10, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x10, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x10, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x10, "5/d", some 10⟩, [], false⟩,
    ⟨⟨x10, "6", some 11⟩, [], false⟩,
    ⟨⟨x10, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x10, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x10, "7", some 14⟩, [], false⟩,
    ⟨⟨x10, "7/a", some 15⟩, [], false⟩,
    ⟨⟨x10, "7/b", some 16⟩, [], false⟩,
    ⟨⟨x10, "7/c", some 17⟩, [], false⟩,
    ⟨⟨x10, "7/d", some 18⟩, [], false⟩,
    ⟨⟨x10, "7/e", some 19⟩, [], false⟩,
    ⟨⟨x10, "7/f", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s605_020_0110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x11, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s605_020_0120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s605_020_0130 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s605_020_0140 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x14, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x14, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s605_030_0010 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s605_030_0020 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x16, "2", some 4⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x16, "2/d", some 8⟩, [], false⟩,
    ⟨⟨x16, "2/e", some 9⟩, [], false⟩,
    ⟨⟨x16, "3", some 10⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x16, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x16, "3/d", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s605_030_0030 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x17, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x17, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x17, "2", some 4⟩, [], false⟩,
    ⟨⟨x17, "3", some 5⟩, [], false⟩,
    ⟨⟨x17, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s605_030_0040 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s605_040_0010 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s605_040_0020 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s605_040_0030 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 5⟩, [], false⟩,
    ⟨⟨x21, "4", some 8⟩, [], false⟩,
    ⟨⟨x21, "5", some 15⟩, [], false⟩,
    ⟨⟨x21, "6", some 16⟩, [], false⟩,
    ⟨⟨x21, "7", some 17⟩, [], false⟩,
    ⟨⟨x21, "8", some 18⟩, [], false⟩],
    [some 0, some 1, some 5, some 8, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s605_040_0040 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "3", some 2⟩, [], false⟩,
    ⟨⟨x22, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s605_040_0050 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "2", some 2⟩, [], false⟩,
    ⟨⟨x23, "3", some 3⟩, [], false⟩,
    ⟨⟨x23, "4", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s605_040_0060 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "3", some 2⟩, [], false⟩,
    ⟨⟨x24, "4", some 3⟩, [], false⟩,
    ⟨⟨x24, "4/a", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s605_001_0000, c_s605_001_0015, c_s605_010_0010, c_s605_010_0020, c_s605_010_0030, c_s605_010_0040, c_s605_010_0050, c_s605_020_0010, c_s605_020_0020, c_s605_020_0030, c_s605_020_0100, c_s605_020_0110, c_s605_020_0120, c_s605_020_0130, c_s605_020_0140, c_s605_030_0010, c_s605_030_0020, c_s605_030_0030, c_s605_030_0040, c_s605_040_0010, c_s605_040_0020, c_s605_040_0030, c_s605_040_0040, c_s605_040_0050, c_s605_040_0060]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s605_001_0000, c_s605_001_0015, c_s605_010_0010, c_s605_010_0020, c_s605_010_0030, c_s605_010_0040, c_s605_010_0050, c_s605_020_0010, c_s605_020_0020, c_s605_020_0030, c_s605_020_0100, c_s605_020_0110, c_s605_020_0120, c_s605_020_0130, c_s605_020_0140, c_s605_030_0010, c_s605_030_0020, c_s605_030_0030, c_s605_030_0040, c_s605_040_0010, c_s605_040_0020, c_s605_040_0030, c_s605_040_0040, c_s605_040_0050, c_s605_040_0060].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T605.N0
