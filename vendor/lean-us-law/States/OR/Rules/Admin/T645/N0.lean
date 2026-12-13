import UsLaw.Kernel.Norm
import States.OR.Admin.T645.S0

namespace States.OR.Rules.Admin.T645.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T645.«s645-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T645.«s645-010-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T645.«s645-010-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T645.«s645-010-0015»
noncomputable abbrev x4 : Sec := States.OR.Admin.T645.«s645-010-0020»
noncomputable abbrev x5 : Sec := States.OR.Admin.T645.«s645-010-0025»
noncomputable abbrev x6 : Sec := States.OR.Admin.T645.«s645-020-0010»
noncomputable abbrev x7 : Sec := States.OR.Admin.T645.«s645-020-0020»
noncomputable abbrev x8 : Sec := States.OR.Admin.T645.«s645-020-0030»
noncomputable abbrev x9 : Sec := States.OR.Admin.T645.«s645-020-0040»
noncomputable abbrev x10 : Sec := States.OR.Admin.T645.«s645-020-0050»
noncomputable abbrev x11 : Sec := States.OR.Admin.T645.«s645-020-0060»
noncomputable abbrev x12 : Sec := States.OR.Admin.T645.«s645-030-0010»
noncomputable abbrev x13 : Sec := States.OR.Admin.T645.«s645-030-0020»
noncomputable abbrev x14 : Sec := States.OR.Admin.T645.«s645-030-0030»
noncomputable abbrev x15 : Sec := States.OR.Admin.T645.«s645-030-0040»
noncomputable abbrev x16 : Sec := States.OR.Admin.T645.«s645-040-0100»
noncomputable abbrev x17 : Sec := States.OR.Admin.T645.«s645-040-0110»
noncomputable abbrev x18 : Sec := States.OR.Admin.T645.«s645-040-0120»
noncomputable abbrev x19 : Sec := States.OR.Admin.T645.«s645-040-0130»
noncomputable abbrev x20 : Sec := States.OR.Admin.T645.«s645-040-0140»

noncomputable def c_s645_001_0000 : Coverage :=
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

noncomputable def c_s645_010_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "5", some 4⟩, [], false⟩,
    ⟨⟨x1, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s645_010_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s645_010_0015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s645_010_0020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s645_010_0025 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s645_020_0010 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s645_020_0020 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s645_020_0030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 5⟩, [], false⟩,
    ⟨⟨x8, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x8, "4", some 8⟩, [], false⟩,
    ⟨⟨x8, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x8, "5", some 10⟩, [], false⟩,
    ⟨⟨x8, "6", some 11⟩, [], false⟩,
    ⟨⟨x8, "7", some 12⟩, [], false⟩,
    ⟨⟨x8, "8", some 13⟩, [], false⟩],
    [some 0, some 1, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s645_020_0040 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x9, "2", some 2⟩, [], false⟩,
    ⟨⟨x9, "3", some 3⟩, [], false⟩,
    ⟨⟨x9, "4", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s645_020_0050 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 8⟩, [], false⟩,
    ⟨⟨x10, "3", some 9⟩, [], false⟩,
    ⟨⟨x10, "4", some 10⟩, [], false⟩],
    [some 0, some 8, some 9, some 10]⟩

noncomputable def c_s645_020_0060 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x11, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x11, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x11, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x11, "4/e", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s645_030_0010 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s645_030_0020 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "2", some 3⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x13, "3", some 7⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x13, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x13, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x13, "3/d", some 11⟩, [], false⟩,
    ⟨⟨x13, "4", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s645_030_0030 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩,
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "4", some 3⟩, [], false⟩,
    ⟨⟨x14, "5", some 4⟩, [], false⟩,
    ⟨⟨x14, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s645_030_0040 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s645_040_0100 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "2", some 3⟩, [], false⟩,
    ⟨⟨x16, "3", some 4⟩, [], false⟩,
    ⟨⟨x16, "4", some 5⟩, [], false⟩,
    ⟨⟨x16, "5", some 6⟩, [], false⟩,
    ⟨⟨x16, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x16, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x16, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x16, "5/d", some 10⟩, [], false⟩,
    ⟨⟨x16, "6", some 11⟩, [], false⟩,
    ⟨⟨x16, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x16, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x16, "7", some 14⟩, [], false⟩,
    ⟨⟨x16, "7/a", some 15⟩, [], false⟩,
    ⟨⟨x16, "7/b", some 16⟩, [], false⟩,
    ⟨⟨x16, "7/c", some 17⟩, [], false⟩,
    ⟨⟨x16, "7/d", some 18⟩, [], false⟩,
    ⟨⟨x16, "7/e", some 19⟩, [], false⟩,
    ⟨⟨x16, "7/f", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s645_040_0110 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x17, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x17, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s645_040_0120 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s645_040_0130 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s645_040_0140 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x20, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s645_001_0000, c_s645_010_0005, c_s645_010_0010, c_s645_010_0015, c_s645_010_0020, c_s645_010_0025, c_s645_020_0010, c_s645_020_0020, c_s645_020_0030, c_s645_020_0040, c_s645_020_0050, c_s645_020_0060, c_s645_030_0010, c_s645_030_0020, c_s645_030_0030, c_s645_030_0040, c_s645_040_0100, c_s645_040_0110, c_s645_040_0120, c_s645_040_0130, c_s645_040_0140]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s645_001_0000, c_s645_010_0005, c_s645_010_0010, c_s645_010_0015, c_s645_010_0020, c_s645_010_0025, c_s645_020_0010, c_s645_020_0020, c_s645_020_0030, c_s645_020_0040, c_s645_020_0050, c_s645_020_0060, c_s645_030_0010, c_s645_030_0020, c_s645_030_0030, c_s645_030_0040, c_s645_040_0100, c_s645_040_0110, c_s645_040_0120, c_s645_040_0130, c_s645_040_0140].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T645.N0
