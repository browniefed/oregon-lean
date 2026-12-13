import UsLaw.Kernel.Norm
import States.OR.Admin.T705.S0

namespace States.OR.Rules.Admin.T705.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T705.«s705-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T705.«s705-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T705.«s705-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T705.«s705-010-0005»
noncomputable abbrev x4 : Sec := States.OR.Admin.T705.«s705-010-0010»
noncomputable abbrev x5 : Sec := States.OR.Admin.T705.«s705-010-0015»
noncomputable abbrev x6 : Sec := States.OR.Admin.T705.«s705-010-0020»
noncomputable abbrev x7 : Sec := States.OR.Admin.T705.«s705-010-0025»
noncomputable abbrev x8 : Sec := States.OR.Admin.T705.«s705-010-0030»
noncomputable abbrev x9 : Sec := States.OR.Admin.T705.«s705-010-0035»
noncomputable abbrev x10 : Sec := States.OR.Admin.T705.«s705-010-0040»
noncomputable abbrev x11 : Sec := States.OR.Admin.T705.«s705-010-0045»
noncomputable abbrev x12 : Sec := States.OR.Admin.T705.«s705-010-0050»
noncomputable abbrev x13 : Sec := States.OR.Admin.T705.«s705-010-0055»
noncomputable abbrev x14 : Sec := States.OR.Admin.T705.«s705-010-0060»
noncomputable abbrev x15 : Sec := States.OR.Admin.T705.«s705-010-0065»
noncomputable abbrev x16 : Sec := States.OR.Admin.T705.«s705-010-0070»
noncomputable abbrev x17 : Sec := States.OR.Admin.T705.«s705-010-0072»
noncomputable abbrev x18 : Sec := States.OR.Admin.T705.«s705-010-0075»
noncomputable abbrev x19 : Sec := States.OR.Admin.T705.«s705-050-0010»

noncomputable def c_s705_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x0, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x0, "2", some 5⟩, [], false⟩,
    ⟨⟨x0, "3", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s705_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s705_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩,
    ⟨⟨x2, "4", some 3⟩, [], false⟩,
    ⟨⟨x2, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x2, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x2, "4/c", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s705_010_0005 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x3, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x3, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x3, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x3, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x3, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x3, "4", some 9⟩, [], false⟩,
    ⟨⟨x3, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x3, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x3, "4/c", some 12⟩, [], false⟩,
    ⟨⟨x3, "4/d", some 13⟩, [], false⟩,
    ⟨⟨x3, "4/e", some 14⟩, [], false⟩,
    ⟨⟨x3, "4/f", some 15⟩, [], false⟩,
    ⟨⟨x3, "5", some 16⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s705_010_0010 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s705_010_0015 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x5, "1/b/A/i", some 4⟩, [], false⟩,
    ⟨⟨x5, "1/b/A/ii", some 5⟩, [], false⟩,
    ⟨⟨x5, "1/b/A/iii", some 6⟩, [], false⟩,
    ⟨⟨x5, "1/b/B", some 7⟩, [], false⟩,
    ⟨⟨x5, "1/b/C", some 8⟩, [], false⟩,
    ⟨⟨x5, "1/c", some 9⟩, [], false⟩,
    ⟨⟨x5, "2", some 10⟩, [], false⟩,
    ⟨⟨x5, "3", some 11⟩, [], false⟩,
    ⟨⟨x5, "4", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s705_010_0020 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s705_010_0025 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x7, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x7, "3", some 7⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x7, "3/a/A", some 9⟩, [], false⟩,
    ⟨⟨x7, "3/a/B", some 10⟩, [], false⟩,
    ⟨⟨x7, "3/a/C", some 11⟩, [], false⟩,
    ⟨⟨x7, "3/a/D", some 12⟩, [], false⟩,
    ⟨⟨x7, "3/a/E", some 13⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x7, "4", some 15⟩, [], false⟩,
    ⟨⟨x7, "4/a", some 16⟩, [], false⟩,
    ⟨⟨x7, "4/b", some 17⟩, [], false⟩,
    ⟨⟨x7, "4/c", some 18⟩, [], false⟩,
    ⟨⟨x7, "5", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s705_010_0030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_010_0035 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x9, "2", some 3⟩, [], false⟩,
    ⟨⟨x9, "3", some 4⟩, [], false⟩,
    ⟨⟨x9, "4", some 5⟩, [], false⟩,
    ⟨⟨x9, "5", some 6⟩, [], false⟩,
    ⟨⟨x9, "6", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s705_010_0040 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x10, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x10, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x10, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x10, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x10, "3", some 9⟩, [], false⟩,
    ⟨⟨x10, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x10, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x10, "4", some 12⟩, [], false⟩,
    ⟨⟨x10, "4/a", some 13⟩, [], false⟩,
    ⟨⟨x10, "4/b", some 14⟩, [], false⟩,
    ⟨⟨x10, "4/c", some 15⟩, [], false⟩,
    ⟨⟨x10, "4/d", some 16⟩, [], false⟩,
    ⟨⟨x10, "4/e", some 17⟩, [], false⟩,
    ⟨⟨x10, "4/f", some 18⟩, [], false⟩,
    ⟨⟨x10, "5", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s705_010_0045 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s705_010_0050 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_010_0055 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_010_0060 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x14, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s705_010_0065 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_010_0070 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x16, "4", some 5⟩, [], false⟩,
    ⟨⟨x16, "5", some 6⟩, [], false⟩,
    ⟨⟨x16, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x16, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x16, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x16, "6", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s705_010_0072 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_010_0075 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s705_050_0010 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s705_001_0000, c_s705_001_0005, c_s705_001_0010, c_s705_010_0005, c_s705_010_0010, c_s705_010_0015, c_s705_010_0020, c_s705_010_0025, c_s705_010_0030, c_s705_010_0035, c_s705_010_0040, c_s705_010_0045, c_s705_010_0050, c_s705_010_0055, c_s705_010_0060, c_s705_010_0065, c_s705_010_0070, c_s705_010_0072, c_s705_010_0075, c_s705_050_0010]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s705_001_0000, c_s705_001_0005, c_s705_001_0010, c_s705_010_0005, c_s705_010_0010, c_s705_010_0015, c_s705_010_0020, c_s705_010_0025, c_s705_010_0030, c_s705_010_0035, c_s705_010_0040, c_s705_010_0045, c_s705_010_0050, c_s705_010_0055, c_s705_010_0060, c_s705_010_0065, c_s705_010_0070, c_s705_010_0072, c_s705_010_0075, c_s705_050_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T705.N0
