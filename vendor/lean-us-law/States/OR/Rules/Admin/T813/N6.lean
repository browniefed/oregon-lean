import UsLaw.Kernel.Norm
import States.OR.Admin.T813.S2

namespace States.OR.Rules.Admin.T813.N6
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T813.«s813-395-0010»
noncomputable abbrev x1 : Sec := States.OR.Admin.T813.«s813-395-0015»
noncomputable abbrev x2 : Sec := States.OR.Admin.T813.«s813-395-0020»
noncomputable abbrev x3 : Sec := States.OR.Admin.T813.«s813-395-0025»
noncomputable abbrev x4 : Sec := States.OR.Admin.T813.«s813-395-0030»
noncomputable abbrev x5 : Sec := States.OR.Admin.T813.«s813-395-0035»
noncomputable abbrev x6 : Sec := States.OR.Admin.T813.«s813-395-0040»
noncomputable abbrev x7 : Sec := States.OR.Admin.T813.«s813-395-0045»
noncomputable abbrev x8 : Sec := States.OR.Admin.T813.«s813-395-0050»
noncomputable abbrev x9 : Sec := States.OR.Admin.T813.«s813-405-0005»
noncomputable abbrev x10 : Sec := States.OR.Admin.T813.«s813-405-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T813.«s813-405-0015»
noncomputable abbrev x12 : Sec := States.OR.Admin.T813.«s813-405-0020»
noncomputable abbrev x13 : Sec := States.OR.Admin.T813.«s813-405-0025»
noncomputable abbrev x14 : Sec := States.OR.Admin.T813.«s813-405-0030»
noncomputable abbrev x15 : Sec := States.OR.Admin.T813.«s813-405-0035»
noncomputable abbrev x16 : Sec := States.OR.Admin.T813.«s813-405-0040»
noncomputable abbrev x17 : Sec := States.OR.Admin.T813.«s813-410-0005»
noncomputable abbrev x18 : Sec := States.OR.Admin.T813.«s813-410-0010»

noncomputable def c_s813_395_0010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s813_395_0015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s813_395_0020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s813_395_0025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s813_395_0030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s813_395_0035 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s813_395_0040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s813_395_0045 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s813_395_0050 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s813_405_0005 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s813_405_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩,
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩,
    ⟨⟨x10, "5", some 4⟩, [], false⟩,
    ⟨⟨x10, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s813_405_0015 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x11, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x11, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x11, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x11, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x11, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x11, "3/h", some 10⟩, [], false⟩,
    ⟨⟨x11, "3/i", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s813_405_0020 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x12, "2", some 3⟩, [], false⟩,
    ⟨⟨x12, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x12, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x12, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x12, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x12, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x12, "3", some 9⟩, [], false⟩,
    ⟨⟨x12, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x12, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x12, "3/c", some 12⟩, [], false⟩,
    ⟨⟨x12, "3/c/A", some 13⟩, [], false⟩,
    ⟨⟨x12, "3/c/B", some 14⟩, [], false⟩,
    ⟨⟨x12, "3/d", some 15⟩, [], false⟩,
    ⟨⟨x12, "4", some 16⟩, [], false⟩,
    ⟨⟨x12, "4/a", some 17⟩, [], false⟩,
    ⟨⟨x12, "4/b", some 18⟩, [], false⟩,
    ⟨⟨x12, "4/c", some 19⟩, [], false⟩,
    ⟨⟨x12, "4/d", some 20⟩, [], false⟩,
    ⟨⟨x12, "4/d/A", some 21⟩, [], false⟩,
    ⟨⟨x12, "4/d/B", some 22⟩, [], false⟩,
    ⟨⟨x12, "4/d/C", some 23⟩, [], false⟩,
    ⟨⟨x12, "4/d/D", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s813_405_0025 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x13, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x13, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x13, "2", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s813_405_0030 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s813_405_0035 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x15, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x15, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x15, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x15, "2/b/C", some 6⟩, [], false⟩,
    ⟨⟨x15, "2/b/D", some 7⟩, [], false⟩,
    ⟨⟨x15, "2/b/D/i", some 8⟩, [], false⟩,
    ⟨⟨x15, "2/b/D/ii", some 9⟩, [], false⟩,
    ⟨⟨x15, "2/b/D/iii", some 10⟩, [], false⟩,
    ⟨⟨x15, "2/b/D/iv", some 11⟩, [], false⟩,
    ⟨⟨x15, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x15, "2/c/A", some 13⟩, [], false⟩,
    ⟨⟨x15, "2/c/B", some 14⟩, [], false⟩,
    ⟨⟨x15, "2/d", some 15⟩, [], false⟩,
    ⟨⟨x15, "2/e", some 16⟩, [], false⟩,
    ⟨⟨x15, "2/f", some 17⟩, [], false⟩,
    ⟨⟨x15, "3", some 18⟩, [], false⟩,
    ⟨⟨x15, "3/a", some 19⟩, [], false⟩,
    ⟨⟨x15, "3/b", some 20⟩, [], false⟩,
    ⟨⟨x15, "3/c", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s813_405_0040 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s813_410_0005 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s813_410_0010 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s813_395_0010, c_s813_395_0015, c_s813_395_0020, c_s813_395_0025, c_s813_395_0030, c_s813_395_0035, c_s813_395_0040, c_s813_395_0045, c_s813_395_0050, c_s813_405_0005, c_s813_405_0010, c_s813_405_0015, c_s813_405_0020, c_s813_405_0025, c_s813_405_0030, c_s813_405_0035, c_s813_405_0040, c_s813_410_0005, c_s813_410_0010]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s813_395_0010, c_s813_395_0015, c_s813_395_0020, c_s813_395_0025, c_s813_395_0030, c_s813_395_0035, c_s813_395_0040, c_s813_395_0045, c_s813_395_0050, c_s813_405_0005, c_s813_405_0010, c_s813_405_0015, c_s813_405_0020, c_s813_405_0025, c_s813_405_0030, c_s813_405_0035, c_s813_405_0040, c_s813_410_0005, c_s813_410_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T813.N6
