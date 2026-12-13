import UsLaw.Kernel.Norm
import States.OR.Admin.T607.S0

namespace States.OR.Rules.Admin.T607.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T607.«s607-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T607.«s607-010-0015»
noncomputable abbrev x2 : Sec := States.OR.Admin.T607.«s607-010-0020»
noncomputable abbrev x3 : Sec := States.OR.Admin.T607.«s607-010-0025»
noncomputable abbrev x4 : Sec := States.OR.Admin.T607.«s607-010-0030»
noncomputable abbrev x5 : Sec := States.OR.Admin.T607.«s607-020-0100»
noncomputable abbrev x6 : Sec := States.OR.Admin.T607.«s607-020-0110»
noncomputable abbrev x7 : Sec := States.OR.Admin.T607.«s607-020-0120»
noncomputable abbrev x8 : Sec := States.OR.Admin.T607.«s607-020-0130»
noncomputable abbrev x9 : Sec := States.OR.Admin.T607.«s607-020-0140»
noncomputable abbrev x10 : Sec := States.OR.Admin.T607.«s607-030-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T607.«s607-030-0020»
noncomputable abbrev x12 : Sec := States.OR.Admin.T607.«s607-030-0030»
noncomputable abbrev x13 : Sec := States.OR.Admin.T607.«s607-030-0040»
noncomputable abbrev x14 : Sec := States.OR.Admin.T607.«s607-040-0010»
noncomputable abbrev x15 : Sec := States.OR.Admin.T607.«s607-040-0020»
noncomputable abbrev x16 : Sec := States.OR.Admin.T607.«s607-040-0030»
noncomputable abbrev x17 : Sec := States.OR.Admin.T607.«s607-040-0040»
noncomputable abbrev x18 : Sec := States.OR.Admin.T607.«s607-040-0050»
noncomputable abbrev x19 : Sec := States.OR.Admin.T607.«s607-040-0060»

noncomputable def c_s607_001_0000 : Coverage :=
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

noncomputable def c_s607_010_0015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "5", some 4⟩, [], false⟩,
    ⟨⟨x1, "6", some 5⟩, [], false⟩,
    ⟨⟨x1, "7", some 6⟩, [], false⟩,
    ⟨⟨x1, "8", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s607_010_0020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩,
    ⟨⟨x2, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s607_010_0025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x3, "2", some 5⟩, [], false⟩,
    ⟨⟨x3, "3", some 6⟩, [], false⟩,
    ⟨⟨x3, "4", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s607_010_0030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s607_020_0100 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "2", some 3⟩, [], false⟩,
    ⟨⟨x5, "3", some 4⟩, [], false⟩,
    ⟨⟨x5, "4", some 5⟩, [], false⟩,
    ⟨⟨x5, "5", some 6⟩, [], false⟩,
    ⟨⟨x5, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x5, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x5, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x5, "6", some 10⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x5, "7", some 13⟩, [], false⟩,
    ⟨⟨x5, "7/a", some 14⟩, [], false⟩,
    ⟨⟨x5, "7/b", some 15⟩, [], false⟩,
    ⟨⟨x5, "7/c", some 16⟩, [], false⟩,
    ⟨⟨x5, "7/d", some 17⟩, [], false⟩,
    ⟨⟨x5, "7/e", some 18⟩, [], false⟩,
    ⟨⟨x5, "7/f", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s607_020_0110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s607_020_0120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s607_020_0130 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s607_020_0140 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x9, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s607_030_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s607_030_0020 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x11, "2", some 3⟩, [], false⟩,
    ⟨⟨x11, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x11, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x11, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x11, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x11, "3", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s607_030_0030 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x12, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x12, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x12, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x12, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x12, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x12, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x12, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x12, "2", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s607_030_0040 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s607_040_0010 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s607_040_0020 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s607_040_0030 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x16, "3", some 5⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x16, "4", some 8⟩, [], false⟩,
    ⟨⟨x16, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x16, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x16, "4/c", some 11⟩, [], false⟩,
    ⟨⟨x16, "4/d", some 12⟩, [], false⟩,
    ⟨⟨x16, "4/e", some 13⟩, [], false⟩,
    ⟨⟨x16, "4/f", some 14⟩, [], false⟩,
    ⟨⟨x16, "5", some 15⟩, [], false⟩,
    ⟨⟨x16, "6", some 16⟩, [], false⟩,
    ⟨⟨x16, "7", some 17⟩, [], false⟩,
    ⟨⟨x16, "8", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s607_040_0040 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x17, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x17, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x17, "2", some 4⟩, [], false⟩,
    ⟨⟨x17, "3", some 5⟩, [], false⟩,
    ⟨⟨x17, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s607_040_0050 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x18, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x18, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x18, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x18, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x18, "2", some 8⟩, [], false⟩,
    ⟨⟨x18, "3", some 9⟩, [], false⟩,
    ⟨⟨x18, "4", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s607_040_0060 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩,
    ⟨⟨x19, "4", some 3⟩, [], false⟩,
    ⟨⟨x19, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x19, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x19, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x19, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x19, "4/e", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def all : List Coverage := [c_s607_001_0000, c_s607_010_0015, c_s607_010_0020, c_s607_010_0025, c_s607_010_0030, c_s607_020_0100, c_s607_020_0110, c_s607_020_0120, c_s607_020_0130, c_s607_020_0140, c_s607_030_0010, c_s607_030_0020, c_s607_030_0030, c_s607_030_0040, c_s607_040_0010, c_s607_040_0020, c_s607_040_0030, c_s607_040_0040, c_s607_040_0050, c_s607_040_0060]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s607_001_0000, c_s607_010_0015, c_s607_010_0020, c_s607_010_0025, c_s607_010_0030, c_s607_020_0100, c_s607_020_0110, c_s607_020_0120, c_s607_020_0130, c_s607_020_0140, c_s607_030_0010, c_s607_030_0020, c_s607_030_0030, c_s607_030_0040, c_s607_040_0010, c_s607_040_0020, c_s607_040_0030, c_s607_040_0040, c_s607_040_0050, c_s607_040_0060].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T607.N0
