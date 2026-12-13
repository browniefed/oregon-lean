import UsLaw.Kernel.Norm
import States.OR.Admin.T345.S0

namespace States.OR.Rules.Admin.T345.N2
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T345.«s345-095-0100»
noncomputable abbrev x1 : Sec := States.OR.Admin.T345.«s345-095-0115»
noncomputable abbrev x2 : Sec := States.OR.Admin.T345.«s345-095-0117»
noncomputable abbrev x3 : Sec := States.OR.Admin.T345.«s345-095-0118»
noncomputable abbrev x4 : Sec := States.OR.Admin.T345.«s345-095-0120»
noncomputable abbrev x5 : Sec := States.OR.Admin.T345.«s345-095-0150»
noncomputable abbrev x6 : Sec := States.OR.Admin.T345.«s345-095-0160»

noncomputable def c_s345_095_0100 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x0, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x0, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x0, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x0, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x0, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x0, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x0, "3/h", some 10⟩, [], false⟩,
    ⟨⟨x0, "3/i", some 11⟩, [], false⟩,
    ⟨⟨x0, "3/j", some 12⟩, [], false⟩,
    ⟨⟨x0, "4", some 13⟩, [], false⟩,
    ⟨⟨x0, "5", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s345_095_0115 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x1, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x1, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x1, "3", some 6⟩, [], false⟩,
    ⟨⟨x1, "4", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s345_095_0117 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s345_095_0118 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s345_095_0120 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩,
    ⟨⟨x4, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s345_095_0150 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s345_095_0160 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s345_095_0100, c_s345_095_0115, c_s345_095_0117, c_s345_095_0118, c_s345_095_0120, c_s345_095_0150, c_s345_095_0160]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s345_095_0100, c_s345_095_0115, c_s345_095_0117, c_s345_095_0118, c_s345_095_0120, c_s345_095_0150, c_s345_095_0160].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T345.N2
