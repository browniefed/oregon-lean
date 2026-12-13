import UsLaw.Kernel.Norm
import States.OR.Admin.T710.S0

namespace States.OR.Rules.Admin.T710.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T710.«s710-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T710.«s710-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T710.«s710-005-0005»
noncomputable abbrev x3 : Sec := States.OR.Admin.T710.«s710-010-0000»
noncomputable abbrev x4 : Sec := States.OR.Admin.T710.«s710-015-0000»

noncomputable def c_s710_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x0, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x0, "5", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s710_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s710_005_0005 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s710_010_0000 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s710_015_0000 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s710_001_0000, c_s710_001_0005, c_s710_005_0005, c_s710_010_0000, c_s710_015_0000]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s710_001_0000, c_s710_001_0005, c_s710_005_0005, c_s710_010_0000, c_s710_015_0000].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T710.N0
