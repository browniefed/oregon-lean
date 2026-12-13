import UsLaw.Kernel.Norm
import States.OR.Admin.T105.S0

namespace States.OR.Rules.Admin.T105.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T105.«s105-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T105.«s105-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T105.«s105-020-0001»
noncomputable abbrev x3 : Sec := States.OR.Admin.T105.«s105-020-0015»
noncomputable abbrev x4 : Sec := States.OR.Admin.T105.«s105-040-0001»
noncomputable abbrev x5 : Sec := States.OR.Admin.T105.«s105-050-0003»
noncomputable abbrev x6 : Sec := States.OR.Admin.T105.«s105-050-0004»
noncomputable abbrev x7 : Sec := States.OR.Admin.T105.«s105-050-0025»
noncomputable abbrev x8 : Sec := States.OR.Admin.T105.«s105-050-0030»

noncomputable def c_s105_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x0, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x0, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x0, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x0, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x0, "4", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s105_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s105_020_0001 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s105_020_0015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s105_040_0001 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x4, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x4, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x4, "1/a/B/i", some 4⟩, [], false⟩,
    ⟨⟨x4, "1/a/B/ii", some 5⟩, [], false⟩,
    ⟨⟨x4, "1/b", some 6⟩, [], false⟩,
    ⟨⟨x4, "1/b/A", some 7⟩, [], false⟩,
    ⟨⟨x4, "1/b/B", some 8⟩, [], false⟩,
    ⟨⟨x4, "1/c", some 9⟩, [], false⟩,
    ⟨⟨x4, "2", some 10⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 12⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 13⟩, [], false⟩,
    ⟨⟨x4, "2/d", some 14⟩, [], false⟩,
    ⟨⟨x4, "2/e", some 15⟩, [], false⟩,
    ⟨⟨x4, "2/f", some 16⟩, [], false⟩,
    ⟨⟨x4, "2/g", some 17⟩, [], false⟩,
    ⟨⟨x4, "2/h", some 18⟩, [], false⟩,
    ⟨⟨x4, "2/i", some 19⟩, [], false⟩,
    ⟨⟨x4, "2/j", some 20⟩, [], false⟩,
    ⟨⟨x4, "3", some 21⟩, [], false⟩,
    ⟨⟨x4, "4", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s105_050_0003 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "2", some 3⟩, [], false⟩,
    ⟨⟨x5, "3", some 4⟩, [], false⟩,
    ⟨⟨x5, "4", some 5⟩, [], false⟩,
    ⟨⟨x5, "5", some 6⟩, [], false⟩,
    ⟨⟨x5, "6", some 7⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x5, "6/c", some 10⟩, [], false⟩,
    ⟨⟨x5, "6/d", some 11⟩, [], false⟩,
    ⟨⟨x5, "7", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s105_050_0004 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x6, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x6, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x6, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x6, "1/c", some 7⟩, [], false⟩,
    ⟨⟨x6, "1/d", some 8⟩, [], false⟩,
    ⟨⟨x6, "1/d/A", some 9⟩, [], false⟩,
    ⟨⟨x6, "1/d/B", some 10⟩, [], false⟩,
    ⟨⟨x6, "1/e", some 11⟩, [], false⟩,
    ⟨⟨x6, "1/f", some 12⟩, [], false⟩,
    ⟨⟨x6, "1/g", some 13⟩, [], false⟩,
    ⟨⟨x6, "1/h", some 14⟩, [], false⟩,
    ⟨⟨x6, "1/i", some 15⟩, [], false⟩,
    ⟨⟨x6, "2", some 16⟩, [], false⟩,
    ⟨⟨x6, "3", some 17⟩, [], false⟩,
    ⟨⟨x6, "4", some 18⟩, [], false⟩,
    ⟨⟨x6, "5", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s105_050_0025 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x7, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x7, "2", some 5⟩, [], false⟩,
    ⟨⟨x7, "3", some 6⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x7, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x7, "3/d", some 10⟩, [], false⟩,
    ⟨⟨x7, "3/e", some 11⟩, [], false⟩,
    ⟨⟨x7, "3/f", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s105_050_0030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x8, "2", some 5⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x8, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x8, "2/e", some 10⟩, [], false⟩,
    ⟨⟨x8, "2/f", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def all : List Coverage := [c_s105_001_0000, c_s105_001_0005, c_s105_020_0001, c_s105_020_0015, c_s105_040_0001, c_s105_050_0003, c_s105_050_0004, c_s105_050_0025, c_s105_050_0030]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s105_001_0000, c_s105_001_0005, c_s105_020_0001, c_s105_020_0015, c_s105_040_0001, c_s105_050_0003, c_s105_050_0004, c_s105_050_0025, c_s105_050_0030].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T105.N0
