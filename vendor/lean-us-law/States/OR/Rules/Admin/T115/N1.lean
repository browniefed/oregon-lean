import UsLaw.Kernel.Norm
import States.OR.Admin.T115.S0

namespace States.OR.Rules.Admin.T115.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T115.«s115-070-0035»
noncomputable abbrev x1 : Sec := States.OR.Admin.T115.«s115-070-0040»
noncomputable abbrev x2 : Sec := States.OR.Admin.T115.«s115-070-0045»
noncomputable abbrev x3 : Sec := States.OR.Admin.T115.«s115-070-0050»
noncomputable abbrev x4 : Sec := States.OR.Admin.T115.«s115-070-0055»

noncomputable def c_s115_070_0035 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s115_070_0040 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s115_070_0045 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x2, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x2, "2", some 5⟩, [], false⟩,
    ⟨⟨x2, "3", some 6⟩, [], false⟩,
    ⟨⟨x2, "4", some 7⟩, [], false⟩,
    ⟨⟨x2, "5", some 8⟩, [], false⟩,
    ⟨⟨x2, "6", some 9⟩, [], false⟩,
    ⟨⟨x2, "7", some 10⟩, [], false⟩,
    ⟨⟨x2, "8", some 11⟩, [], false⟩,
    ⟨⟨x2, "9", some 12⟩, [], false⟩,
    ⟨⟨x2, "10", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s115_070_0050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s115_070_0055 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x4, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x4, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x4, "4", some 6⟩, [], false⟩,
    ⟨⟨x4, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s115_070_0035, c_s115_070_0040, c_s115_070_0045, c_s115_070_0050, c_s115_070_0055]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s115_070_0035, c_s115_070_0040, c_s115_070_0045, c_s115_070_0050, c_s115_070_0055].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T115.N1
