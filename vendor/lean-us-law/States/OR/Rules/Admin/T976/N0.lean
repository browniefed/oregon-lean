import UsLaw.Kernel.Norm
import States.OR.Admin.T976.S0

namespace States.OR.Rules.Admin.T976.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T976.«s976-001-0010»
noncomputable abbrev x1 : Sec := States.OR.Admin.T976.«s976-001-0020»
noncomputable abbrev x2 : Sec := States.OR.Admin.T976.«s976-002-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T976.«s976-002-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T976.«s976-002-0030»
noncomputable abbrev x5 : Sec := States.OR.Admin.T976.«s976-002-0040»

noncomputable def c_s976_001_0010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s976_001_0020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s976_002_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s976_002_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s976_002_0030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s976_002_0040 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩,
    ⟨⟨x5, "6", some 5⟩, [], false⟩,
    ⟨⟨x5, "7", some 6⟩, [], false⟩,
    ⟨⟨x5, "8", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s976_001_0010, c_s976_001_0020, c_s976_002_0010, c_s976_002_0020, c_s976_002_0030, c_s976_002_0040]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s976_001_0010, c_s976_001_0020, c_s976_002_0010, c_s976_002_0020, c_s976_002_0030, c_s976_002_0040].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T976.N0
