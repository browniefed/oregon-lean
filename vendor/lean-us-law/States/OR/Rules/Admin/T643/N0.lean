import UsLaw.Kernel.Norm
import States.OR.Admin.T643.S0

namespace States.OR.Rules.Admin.T643.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T643.«s643-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T643.«s643-001-0020»
noncomputable abbrev x2 : Sec := States.OR.Admin.T643.«s643-010-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T643.«s643-010-0015»
noncomputable abbrev x4 : Sec := States.OR.Admin.T643.«s643-010-0020»
noncomputable abbrev x5 : Sec := States.OR.Admin.T643.«s643-010-0025»
noncomputable abbrev x6 : Sec := States.OR.Admin.T643.«s643-010-0030»
noncomputable abbrev x7 : Sec := States.OR.Admin.T643.«s643-030-0010»
noncomputable abbrev x8 : Sec := States.OR.Admin.T643.«s643-030-0020»
noncomputable abbrev x9 : Sec := States.OR.Admin.T643.«s643-030-0030»
noncomputable abbrev x10 : Sec := States.OR.Admin.T643.«s643-030-0040»

noncomputable def c_s643_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x0, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x0, "4/c", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s643_001_0020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s643_010_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s643_010_0015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s643_010_0020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s643_010_0025 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s643_010_0030 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s643_030_0010 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s643_030_0020 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "2", some 3⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x8, "2/d", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s643_030_0030 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩,
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩,
    ⟨⟨x9, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s643_030_0040 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s643_001_0000, c_s643_001_0020, c_s643_010_0010, c_s643_010_0015, c_s643_010_0020, c_s643_010_0025, c_s643_010_0030, c_s643_030_0010, c_s643_030_0020, c_s643_030_0030, c_s643_030_0040]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s643_001_0000, c_s643_001_0020, c_s643_010_0010, c_s643_010_0015, c_s643_010_0020, c_s643_010_0025, c_s643_010_0030, c_s643_030_0010, c_s643_030_0020, c_s643_030_0030, c_s643_030_0040].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T643.N0
