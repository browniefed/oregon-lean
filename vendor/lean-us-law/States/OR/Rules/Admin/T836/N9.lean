import UsLaw.Kernel.Norm
import States.OR.Admin.T836.S3

namespace States.OR.Rules.Admin.T836.N9
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T836.«s836-200-0715»
noncomputable abbrev x1 : Sec := States.OR.Admin.T836.«s836-200-0720»
noncomputable abbrev x2 : Sec := States.OR.Admin.T836.«s836-200-0725»
noncomputable abbrev x3 : Sec := States.OR.Admin.T836.«s836-200-0730»
noncomputable abbrev x4 : Sec := States.OR.Admin.T836.«s836-200-0735»

noncomputable def c_s836_200_0715 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s836_200_0720 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x1, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x1, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x1, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x1, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x1, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x1, "2", some 9⟩, [], false⟩,
    ⟨⟨x1, "3", some 10⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s836_200_0725 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s836_200_0730 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩,
    ⟨⟨x3, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x3, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x3, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x3, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x3, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x3, "4/f", some 9⟩, [], false⟩,
    ⟨⟨x3, "4/g", some 10⟩, [], false⟩,
    ⟨⟨x3, "4/g/A", some 11⟩, [], false⟩,
    ⟨⟨x3, "4/g/B", some 12⟩, [], false⟩,
    ⟨⟨x3, "4/h", some 13⟩, [], false⟩,
    ⟨⟨x3, "4/i", some 14⟩, [], false⟩,
    ⟨⟨x3, "4/i/A", some 15⟩, [], false⟩,
    ⟨⟨x3, "4/i/A/i", some 16⟩, [], false⟩,
    ⟨⟨x3, "4/i/A/ii", some 17⟩, [], false⟩,
    ⟨⟨x3, "4/i/A/iii", some 18⟩, [], false⟩,
    ⟨⟨x3, "4/i/B", some 19⟩, [], false⟩,
    ⟨⟨x3, "4/i/B/i", some 20⟩, [], false⟩,
    ⟨⟨x3, "4/i/B/ii", some 21⟩, [], false⟩,
    ⟨⟨x3, "4/i/B/iii", some 22⟩, [], false⟩,
    ⟨⟨x3, "4/j", some 23⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s836_200_0735 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x4, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x4, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x4, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x4, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x4, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x4, "2", some 9⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x4, "2/d", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def all : List Coverage := [c_s836_200_0715, c_s836_200_0720, c_s836_200_0725, c_s836_200_0730, c_s836_200_0735]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s836_200_0715, c_s836_200_0720, c_s836_200_0725, c_s836_200_0730, c_s836_200_0735].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T836.N9
