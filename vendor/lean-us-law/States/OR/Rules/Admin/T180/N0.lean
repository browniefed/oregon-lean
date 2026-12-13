import UsLaw.Kernel.Norm
import States.OR.Admin.T180.S0

namespace States.OR.Rules.Admin.T180.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T180.«s180-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T180.«s180-001-0001»
noncomputable abbrev x2 : Sec := States.OR.Admin.T180.«s180-001-0002»
noncomputable abbrev x3 : Sec := States.OR.Admin.T180.«s180-001-0003»
noncomputable abbrev x4 : Sec := States.OR.Admin.T180.«s180-001-0004»
noncomputable abbrev x5 : Sec := States.OR.Admin.T180.«s180-001-0005»
noncomputable abbrev x6 : Sec := States.OR.Admin.T180.«s180-001-0006»
noncomputable abbrev x7 : Sec := States.OR.Admin.T180.«s180-001-0007»
noncomputable abbrev x8 : Sec := States.OR.Admin.T180.«s180-001-0008»
noncomputable abbrev x9 : Sec := States.OR.Admin.T180.«s180-001-0009»
noncomputable abbrev x10 : Sec := States.OR.Admin.T180.«s180-001-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T180.«s180-001-0011»
noncomputable abbrev x12 : Sec := States.OR.Admin.T180.«s180-001-0012»
noncomputable abbrev x13 : Sec := States.OR.Admin.T180.«s180-001-0013»

noncomputable def c_s180_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x0, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x0, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x0, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x0, "5", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s180_001_0001 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s180_001_0002 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s180_001_0003 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s180_001_0004 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x4, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x4, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x4, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x4, "2/b/A", some 7⟩, [], false⟩,
    ⟨⟨x4, "2/b/B", some 8⟩, [], false⟩,
    ⟨⟨x4, "2/b/C", some 9⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x4, "2/d", some 11⟩, [], false⟩,
    ⟨⟨x4, "3", some 12⟩, [], false⟩,
    ⟨⟨x4, "4", some 13⟩, [], false⟩,
    ⟨⟨x4, "5", some 14⟩, [], false⟩,
    ⟨⟨x4, "6", some 15⟩, [], false⟩,
    ⟨⟨x4, "7", some 16⟩, [], false⟩,
    ⟨⟨x4, "7/a", some 17⟩, [], false⟩,
    ⟨⟨x4, "7/b", some 18⟩, [], false⟩,
    ⟨⟨x4, "7/b/A", some 19⟩, [], false⟩,
    ⟨⟨x4, "7/b/B", some 20⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s180_001_0005 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s180_001_0006 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x6, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x6, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x6, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x6, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x6, "1/c/E", some 8⟩, [], false⟩,
    ⟨⟨x6, "1/c/F", some 9⟩, [], false⟩,
    ⟨⟨x6, "1/c/G", some 10⟩, [], false⟩,
    ⟨⟨x6, "1/d", some 11⟩, [], false⟩,
    ⟨⟨x6, "1/d/A", some 12⟩, [], false⟩,
    ⟨⟨x6, "1/d/B", some 13⟩, [], false⟩,
    ⟨⟨x6, "1/d/C", some 14⟩, [], false⟩,
    ⟨⟨x6, "1/e", some 15⟩, [], false⟩,
    ⟨⟨x6, "1/f", some 16⟩, [], false⟩,
    ⟨⟨x6, "2", some 17⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 18⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 19⟩, [], false⟩,
    ⟨⟨x6, "2/c", some 20⟩, [], false⟩,
    ⟨⟨x6, "3", some 21⟩, [], false⟩,
    ⟨⟨x6, "3/a", some 22⟩, [], false⟩,
    ⟨⟨x6, "3/b", some 23⟩, [], false⟩,
    ⟨⟨x6, "3/b/A", some 24⟩, [], false⟩,
    ⟨⟨x6, "3/b/B", some 25⟩, [], false⟩,
    ⟨⟨x6, "3/b/C", some 26⟩, [], false⟩,
    ⟨⟨x6, "3/c", some 27⟩, [], false⟩,
    ⟨⟨x6, "4", some 28⟩, [], false⟩,
    ⟨⟨x6, "5", some 29⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s180_001_0007 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x7, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x7, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x7, "2", some 6⟩, [], false⟩,
    ⟨⟨x7, "3", some 7⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x7, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x7, "3/d", some 11⟩, [], false⟩,
    ⟨⟨x7, "3/e", some 12⟩, [], false⟩,
    ⟨⟨x7, "3/f", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s180_001_0008 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s180_001_0009 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x9, "2", some 3⟩, [], false⟩,
    ⟨⟨x9, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x9, "2/b", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s180_001_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s180_001_0011 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩,
    ⟨⟨x11, "6", some 5⟩, [], false⟩,
    ⟨⟨x11, "7", some 6⟩, [], false⟩,
    ⟨⟨x11, "8", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s180_001_0012 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s180_001_0013 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x13, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x13, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x13, "3", some 6⟩, [], false⟩,
    ⟨⟨x13, "4", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s180_001_0000, c_s180_001_0001, c_s180_001_0002, c_s180_001_0003, c_s180_001_0004, c_s180_001_0005, c_s180_001_0006, c_s180_001_0007, c_s180_001_0008, c_s180_001_0009, c_s180_001_0010, c_s180_001_0011, c_s180_001_0012, c_s180_001_0013]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s180_001_0000, c_s180_001_0001, c_s180_001_0002, c_s180_001_0003, c_s180_001_0004, c_s180_001_0005, c_s180_001_0006, c_s180_001_0007, c_s180_001_0008, c_s180_001_0009, c_s180_001_0010, c_s180_001_0011, c_s180_001_0012, c_s180_001_0013].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T180.N0
