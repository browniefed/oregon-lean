import UsLaw.Kernel.Norm
import States.OR.Admin.T609.S0

namespace States.OR.Rules.Admin.T609.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T609.«s609-010-0100»
noncomputable abbrev x1 : Sec := States.OR.Admin.T609.«s609-010-0110»
noncomputable abbrev x2 : Sec := States.OR.Admin.T609.«s609-010-0120»
noncomputable abbrev x3 : Sec := States.OR.Admin.T609.«s609-010-0130»
noncomputable abbrev x4 : Sec := States.OR.Admin.T609.«s609-010-0140»

noncomputable def c_s609_010_0100 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩,
    ⟨⟨x0, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s609_010_0110 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s609_010_0120 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x2, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x2, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s609_010_0130 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x3, "2", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x3, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s609_010_0140 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x4, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x4, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x4, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x4, "3/d/A", some 7⟩, [], false⟩,
    ⟨⟨x4, "3/d/B", some 8⟩, [], false⟩,
    ⟨⟨x4, "3/d/C", some 9⟩, [], false⟩,
    ⟨⟨x4, "3/d/D", some 10⟩, [], false⟩,
    ⟨⟨x4, "3/d/E", some 11⟩, [], false⟩,
    ⟨⟨x4, "3/e", some 12⟩, [], false⟩,
    ⟨⟨x4, "3/f", some 13⟩, [], false⟩,
    ⟨⟨x4, "3/g", some 14⟩, [], false⟩,
    ⟨⟨x4, "3/h", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def all : List Coverage := [c_s609_010_0100, c_s609_010_0110, c_s609_010_0120, c_s609_010_0130, c_s609_010_0140]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s609_010_0100, c_s609_010_0110, c_s609_010_0120, c_s609_010_0130, c_s609_010_0140].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T609.N0
