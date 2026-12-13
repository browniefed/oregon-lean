import UsLaw.Kernel.Norm
import States.OR.Admin.T415.S0

namespace States.OR.Rules.Admin.T415.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T415.«s415-065-0035»
noncomputable abbrev x1 : Sec := States.OR.Admin.T415.«s415-065-0040»
noncomputable abbrev x2 : Sec := States.OR.Admin.T415.«s415-065-0045»
noncomputable abbrev x3 : Sec := States.OR.Admin.T415.«s415-065-0050»
noncomputable abbrev x4 : Sec := States.OR.Admin.T415.«s415-065-0055»
noncomputable abbrev x5 : Sec := States.OR.Admin.T415.«s415-065-0060»
noncomputable abbrev x6 : Sec := States.OR.Admin.T415.«s415-065-0070»
noncomputable abbrev x7 : Sec := States.OR.Admin.T415.«s415-065-0075»
noncomputable abbrev x8 : Sec := States.OR.Admin.T415.«s415-065-0080»

noncomputable def c_s415_065_0035 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x0, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x0, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x0, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x0, "2", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s415_065_0040 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x1, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x1, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x1, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x1, "3", some 7⟩, [], false⟩,
    ⟨⟨x1, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x1, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x1, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x1, "4", some 11⟩, [], false⟩,
    ⟨⟨x1, "5", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s415_065_0045 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s415_065_0050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s415_065_0055 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x4, "2", some 3⟩, [], false⟩,
    ⟨⟨x4, "3", some 4⟩, [], false⟩,
    ⟨⟨x4, "4", some 5⟩, [], false⟩,
    ⟨⟨x4, "5", some 6⟩, [], false⟩,
    ⟨⟨x4, "6", some 7⟩, [], false⟩,
    ⟨⟨x4, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x4, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x4, "7", some 10⟩, [], false⟩,
    ⟨⟨x4, "8", some 13⟩, [], false⟩,
    ⟨⟨x4, "8/a", some 14⟩, [], false⟩,
    ⟨⟨x4, "8/b", some 15⟩, [], false⟩,
    ⟨⟨x4, "8/c", some 16⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s415_065_0060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s415_065_0070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x6, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x6, "6", some 7⟩, [], false⟩,
    ⟨⟨x6, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x6, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x6, "6/c", some 10⟩, [], false⟩,
    ⟨⟨x6, "7", some 11⟩, [], false⟩,
    ⟨⟨x6, "8", some 12⟩, [], false⟩,
    ⟨⟨x6, "9", some 13⟩, [], false⟩,
    ⟨⟨x6, "10", some 14⟩, [], false⟩,
    ⟨⟨x6, "11", some 15⟩, [], false⟩,
    ⟨⟨x6, "12", some 16⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s415_065_0075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "2", some 3⟩, [], false⟩,
    ⟨⟨x7, "3", some 4⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x7, "3/b/A", some 7⟩, [], false⟩,
    ⟨⟨x7, "3/b/B", some 8⟩, [], false⟩,
    ⟨⟨x7, "4", some 9⟩, [], false⟩,
    ⟨⟨x7, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x7, "4/b", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s415_065_0080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s415_065_0035, c_s415_065_0040, c_s415_065_0045, c_s415_065_0050, c_s415_065_0055, c_s415_065_0060, c_s415_065_0070, c_s415_065_0075, c_s415_065_0080]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s415_065_0035, c_s415_065_0040, c_s415_065_0045, c_s415_065_0050, c_s415_065_0055, c_s415_065_0060, c_s415_065_0070, c_s415_065_0075, c_s415_065_0080].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T415.N1
