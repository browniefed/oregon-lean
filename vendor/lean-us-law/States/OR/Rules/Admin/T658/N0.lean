import UsLaw.Kernel.Norm
import States.OR.Admin.T658.S0

namespace States.OR.Rules.Admin.T658.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T658.«s658-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T658.«s658-010-0015»
noncomputable abbrev x2 : Sec := States.OR.Admin.T658.«s658-010-0020»
noncomputable abbrev x3 : Sec := States.OR.Admin.T658.«s658-010-0030»
noncomputable abbrev x4 : Sec := States.OR.Admin.T658.«s658-010-0040»
noncomputable abbrev x5 : Sec := States.OR.Admin.T658.«s658-010-0050»
noncomputable abbrev x6 : Sec := States.OR.Admin.T658.«s658-020-0005»
noncomputable abbrev x7 : Sec := States.OR.Admin.T658.«s658-020-0010»
noncomputable abbrev x8 : Sec := States.OR.Admin.T658.«s658-020-0015»
noncomputable abbrev x9 : Sec := States.OR.Admin.T658.«s658-020-0020»
noncomputable abbrev x10 : Sec := States.OR.Admin.T658.«s658-020-0025»
noncomputable abbrev x11 : Sec := States.OR.Admin.T658.«s658-020-0030»
noncomputable abbrev x12 : Sec := States.OR.Admin.T658.«s658-030-0010»
noncomputable abbrev x13 : Sec := States.OR.Admin.T658.«s658-030-0020»
noncomputable abbrev x14 : Sec := States.OR.Admin.T658.«s658-030-0030»
noncomputable abbrev x15 : Sec := States.OR.Admin.T658.«s658-040-0100»
noncomputable abbrev x16 : Sec := States.OR.Admin.T658.«s658-040-0110»
noncomputable abbrev x17 : Sec := States.OR.Admin.T658.«s658-040-0120»
noncomputable abbrev x18 : Sec := States.OR.Admin.T658.«s658-040-0130»
noncomputable abbrev x19 : Sec := States.OR.Admin.T658.«s658-040-0140»
noncomputable abbrev x20 : Sec := States.OR.Admin.T658.«s658-050-0010»
noncomputable abbrev x21 : Sec := States.OR.Admin.T658.«s658-050-0020»
noncomputable abbrev x22 : Sec := States.OR.Admin.T658.«s658-050-0030»
noncomputable abbrev x23 : Sec := States.OR.Admin.T658.«s658-050-0040»
noncomputable abbrev x24 : Sec := States.OR.Admin.T658.«s658-050-0050»
noncomputable abbrev x25 : Sec := States.OR.Admin.T658.«s658-050-0060»

noncomputable def c_s658_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s658_010_0015 : Coverage :=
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

noncomputable def c_s658_010_0020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "4", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s658_010_0030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s658_010_0040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s658_010_0050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s658_020_0005 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s658_020_0010 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s658_020_0015 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s658_020_0020 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x9, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x9, "3/d", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s658_020_0025 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s658_020_0030 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x11, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x11, "2", some 4⟩, [], false⟩,
    ⟨⟨x11, "3", some 5⟩, [], false⟩,
    ⟨⟨x11, "4", some 6⟩, [], false⟩,
    ⟨⟨x11, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s658_030_0010 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s658_030_0020 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "2", some 3⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x13, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x13, "3", some 8⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 9⟩, [], false⟩,
    ⟨⟨x13, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x13, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x13, "3/d", some 12⟩, [], false⟩,
    ⟨⟨x13, "3/e", some 13⟩, [], false⟩,
    ⟨⟨x13, "3/f", some 14⟩, [], false⟩,
    ⟨⟨x13, "3/g", some 15⟩, [], false⟩,
    ⟨⟨x13, "4", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s658_030_0030 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s658_040_0100 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x15, "2", some 3⟩, [], false⟩,
    ⟨⟨x15, "3", some 4⟩, [], false⟩,
    ⟨⟨x15, "4", some 5⟩, [], false⟩,
    ⟨⟨x15, "5", some 6⟩, [], false⟩,
    ⟨⟨x15, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x15, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x15, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x15, "5/d", some 10⟩, [], false⟩,
    ⟨⟨x15, "6", some 11⟩, [], false⟩,
    ⟨⟨x15, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x15, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x15, "7", some 14⟩, [], false⟩,
    ⟨⟨x15, "7/a", some 15⟩, [], false⟩,
    ⟨⟨x15, "7/b", some 16⟩, [], false⟩,
    ⟨⟨x15, "7/c", some 17⟩, [], false⟩,
    ⟨⟨x15, "7/d", some 18⟩, [], false⟩,
    ⟨⟨x15, "7/e", some 19⟩, [], false⟩,
    ⟨⟨x15, "7/f", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s658_040_0110 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s658_040_0120 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s658_040_0130 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s658_040_0140 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x19, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s658_050_0010 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s658_050_0020 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s658_050_0030 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x22, "3", some 5⟩, [], false⟩,
    ⟨⟨x22, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x22, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x22, "4", some 8⟩, [], false⟩,
    ⟨⟨x22, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x22, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x22, "4/c", some 11⟩, [], false⟩,
    ⟨⟨x22, "4/d", some 12⟩, [], false⟩,
    ⟨⟨x22, "4/e", some 13⟩, [], false⟩,
    ⟨⟨x22, "4/f", some 14⟩, [], false⟩,
    ⟨⟨x22, "5", some 15⟩, [], false⟩,
    ⟨⟨x22, "6", some 16⟩, [], false⟩,
    ⟨⟨x22, "7", some 17⟩, [], false⟩,
    ⟨⟨x22, "8", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s658_050_0040 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x23, "2", some 4⟩, [], false⟩,
    ⟨⟨x23, "3", some 5⟩, [], false⟩,
    ⟨⟨x23, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s658_050_0050 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x24, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x24, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x24, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x24, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x24, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x24, "2", some 8⟩, [], false⟩,
    ⟨⟨x24, "3", some 9⟩, [], false⟩,
    ⟨⟨x24, "4", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s658_050_0060 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "3", some 2⟩, [], false⟩,
    ⟨⟨x25, "4", some 3⟩, [], false⟩,
    ⟨⟨x25, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x25, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x25, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x25, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x25, "4/e", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def all : List Coverage := [c_s658_001_0000, c_s658_010_0015, c_s658_010_0020, c_s658_010_0030, c_s658_010_0040, c_s658_010_0050, c_s658_020_0005, c_s658_020_0010, c_s658_020_0015, c_s658_020_0020, c_s658_020_0025, c_s658_020_0030, c_s658_030_0010, c_s658_030_0020, c_s658_030_0030, c_s658_040_0100, c_s658_040_0110, c_s658_040_0120, c_s658_040_0130, c_s658_040_0140, c_s658_050_0010, c_s658_050_0020, c_s658_050_0030, c_s658_050_0040, c_s658_050_0050, c_s658_050_0060]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s658_001_0000, c_s658_010_0015, c_s658_010_0020, c_s658_010_0030, c_s658_010_0040, c_s658_010_0050, c_s658_020_0005, c_s658_020_0010, c_s658_020_0015, c_s658_020_0020, c_s658_020_0025, c_s658_020_0030, c_s658_030_0010, c_s658_030_0020, c_s658_030_0030, c_s658_040_0100, c_s658_040_0110, c_s658_040_0120, c_s658_040_0130, c_s658_040_0140, c_s658_050_0010, c_s658_050_0020, c_s658_050_0030, c_s658_050_0040, c_s658_050_0050, c_s658_050_0060].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T658.N0
