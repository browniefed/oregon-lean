import UsLaw.Kernel.Norm
import States.OR.Admin.T628.S0

namespace States.OR.Rules.Admin.T628.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T628.«s628-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T628.«s628-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T628.«s628-010-0005»
noncomputable abbrev x3 : Sec := States.OR.Admin.T628.«s628-010-0010»
noncomputable abbrev x4 : Sec := States.OR.Admin.T628.«s628-010-0020»
noncomputable abbrev x5 : Sec := States.OR.Admin.T628.«s628-010-0030»
noncomputable abbrev x6 : Sec := States.OR.Admin.T628.«s628-010-0220»
noncomputable abbrev x7 : Sec := States.OR.Admin.T628.«s628-010-0230»
noncomputable abbrev x8 : Sec := States.OR.Admin.T628.«s628-020-0000»
noncomputable abbrev x9 : Sec := States.OR.Admin.T628.«s628-020-0010»
noncomputable abbrev x10 : Sec := States.OR.Admin.T628.«s628-020-0020»

noncomputable def c_s628_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩,
    ⟨⟨x0, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x0, "5/a/A", some 6⟩, [], false⟩,
    ⟨⟨x0, "5/a/B", some 7⟩, [], false⟩,
    ⟨⟨x0, "5/a/C", some 8⟩, [], false⟩,
    ⟨⟨x0, "5/b", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s628_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s628_010_0005 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩,
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "4", some 5⟩, [], false⟩,
    ⟨⟨x2, "5", some 6⟩, [], false⟩,
    ⟨⟨x2, "6", some 7⟩, [], false⟩,
    ⟨⟨x2, "7", some 8⟩, [], false⟩,
    ⟨⟨x2, "8", some 9⟩, [], false⟩,
    ⟨⟨x2, "9", some 10⟩, [], false⟩,
    ⟨⟨x2, "10", some 11⟩, [], false⟩,
    ⟨⟨x2, "11", some 12⟩, [], false⟩,
    ⟨⟨x2, "11/a", some 13⟩, [], false⟩,
    ⟨⟨x2, "11/b", some 14⟩, [], false⟩,
    ⟨⟨x2, "11/c", some 15⟩, [], false⟩,
    ⟨⟨x2, "12", some 16⟩, [], false⟩,
    ⟨⟨x2, "12/a", some 17⟩, [], false⟩,
    ⟨⟨x2, "12/b", some 18⟩, [], false⟩,
    ⟨⟨x2, "13", some 19⟩, [], false⟩,
    ⟨⟨x2, "13/a", some 20⟩, [], false⟩,
    ⟨⟨x2, "13/b", some 21⟩, [], false⟩,
    ⟨⟨x2, "13/c", some 22⟩, [], false⟩,
    ⟨⟨x2, "13/d", some 23⟩, [], false⟩,
    ⟨⟨x2, "13/e", some 24⟩, [], false⟩,
    ⟨⟨x2, "13/f", some 25⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s628_010_0010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x3, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x3, "4", some 5⟩, [], false⟩,
    ⟨⟨x3, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s628_010_0020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩,
    ⟨⟨x4, "6", some 5⟩, [], false⟩,
    ⟨⟨x4, "7", some 6⟩, [], false⟩,
    ⟨⟨x4, "8/a", some 8⟩, [], false⟩,
    ⟨⟨x4, "8/b", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9]⟩

noncomputable def c_s628_010_0030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "2", some 3⟩, [], false⟩,
    ⟨⟨x5, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x5, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x5, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x5, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x5, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x5, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x5, "2/g", some 10⟩, [], false⟩,
    ⟨⟨x5, "2/h", some 11⟩, [], false⟩,
    ⟨⟨x5, "2/i", some 12⟩, [], false⟩,
    ⟨⟨x5, "2/j", some 13⟩, [], false⟩,
    ⟨⟨x5, "3", some 14⟩, [], false⟩,
    ⟨⟨x5, "4", some 15⟩, [], false⟩,
    ⟨⟨x5, "5", some 16⟩, [], false⟩,
    ⟨⟨x5, "6", some 17⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 18⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 19⟩, [], false⟩,
    ⟨⟨x5, "6/c", some 20⟩, [], false⟩,
    ⟨⟨x5, "6/d", some 21⟩, [], false⟩,
    ⟨⟨x5, "7", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s628_010_0220 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x6, "2", some 4⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x6, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x6, "2/d", some 8⟩, [], false⟩,
    ⟨⟨x6, "2/e", some 9⟩, [], false⟩,
    ⟨⟨x6, "2/f", some 10⟩, [], false⟩,
    ⟨⟨x6, "2/g", some 11⟩, [], false⟩,
    ⟨⟨x6, "3", some 12⟩, [], false⟩,
    ⟨⟨x6, "4", some 13⟩, [], false⟩,
    ⟨⟨x6, "5", some 14⟩, [], false⟩,
    ⟨⟨x6, "6", some 15⟩, [], false⟩,
    ⟨⟨x6, "7", some 16⟩, [], false⟩,
    ⟨⟨x6, "8", some 17⟩, [], false⟩,
    ⟨⟨x6, "8/a", some 18⟩, [], false⟩,
    ⟨⟨x6, "8/b", some 19⟩, [], false⟩,
    ⟨⟨x6, "8/c", some 20⟩, [], false⟩,
    ⟨⟨x6, "8/d", some 21⟩, [], false⟩,
    ⟨⟨x6, "8/e", some 22⟩, [], false⟩,
    ⟨⟨x6, "8/f", some 23⟩, [], false⟩,
    ⟨⟨x6, "8/g", some 24⟩, [], false⟩,
    ⟨⟨x6, "8/h", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s628_010_0230 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s628_020_0000 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩,
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s628_020_0010 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩,
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s628_020_0020 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩,
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s628_001_0000, c_s628_001_0005, c_s628_010_0005, c_s628_010_0010, c_s628_010_0020, c_s628_010_0030, c_s628_010_0220, c_s628_010_0230, c_s628_020_0000, c_s628_020_0010, c_s628_020_0020]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s628_001_0000, c_s628_001_0005, c_s628_010_0005, c_s628_010_0010, c_s628_010_0020, c_s628_010_0030, c_s628_010_0220, c_s628_010_0230, c_s628_020_0000, c_s628_020_0010, c_s628_020_0020].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T628.N0
