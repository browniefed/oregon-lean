import UsLaw.Kernel.Norm
import States.OR.Admin.T172.S0

namespace States.OR.Rules.Admin.T172.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T172.«s172-001-0005»
noncomputable abbrev x1 : Sec := States.OR.Admin.T172.«s172-005-0000»
noncomputable abbrev x2 : Sec := States.OR.Admin.T172.«s172-005-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T172.«s172-005-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T172.«s172-005-0030»
noncomputable abbrev x5 : Sec := States.OR.Admin.T172.«s172-005-0040»
noncomputable abbrev x6 : Sec := States.OR.Admin.T172.«s172-005-0045»
noncomputable abbrev x7 : Sec := States.OR.Admin.T172.«s172-005-0050»
noncomputable abbrev x8 : Sec := States.OR.Admin.T172.«s172-005-0060»
noncomputable abbrev x9 : Sec := States.OR.Admin.T172.«s172-005-0065»
noncomputable abbrev x10 : Sec := States.OR.Admin.T172.«s172-005-0070»

noncomputable def c_s172_001_0005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s172_005_0000 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s172_005_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s172_005_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x3, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x3, "3", some 7⟩, [], false⟩,
    ⟨⟨x3, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s172_005_0030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s172_005_0040 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s172_005_0045 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s172_005_0050 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 4⟩, [], false⟩,
    ⟨⟨x7, "2", some 5⟩, [], false⟩,
    ⟨⟨x7, "3", some 6⟩, [], false⟩],
    [some 1, some 4, some 5, some 6]⟩

noncomputable def c_s172_005_0060 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s172_005_0065 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x9, "3/b/i", some 5⟩, [], false⟩,
    ⟨⟨x9, "3/b/ii", some 6⟩, [], false⟩,
    ⟨⟨x9, "3/b/iii", some 7⟩, [], false⟩,
    ⟨⟨x9, "3/b/iv", some 8⟩, [], false⟩,
    ⟨⟨x9, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x9, "4", some 10⟩, [], false⟩,
    ⟨⟨x9, "5", some 11⟩, [], false⟩,
    ⟨⟨x9, "6", some 12⟩, [], false⟩,
    ⟨⟨x9, "7", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s172_005_0070 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s172_001_0005, c_s172_005_0000, c_s172_005_0010, c_s172_005_0020, c_s172_005_0030, c_s172_005_0040, c_s172_005_0045, c_s172_005_0050, c_s172_005_0060, c_s172_005_0065, c_s172_005_0070]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s172_001_0005, c_s172_005_0000, c_s172_005_0010, c_s172_005_0020, c_s172_005_0030, c_s172_005_0040, c_s172_005_0045, c_s172_005_0050, c_s172_005_0060, c_s172_005_0065, c_s172_005_0070].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T172.N0
