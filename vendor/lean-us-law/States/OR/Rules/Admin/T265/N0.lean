import UsLaw.Kernel.Norm
import States.OR.Admin.T265.S0

namespace States.OR.Rules.Admin.T265.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T265.«s265-001-0001»
noncomputable abbrev x1 : Sec := States.OR.Admin.T265.«s265-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T265.«s265-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T265.«s265-005-0001»
noncomputable abbrev x4 : Sec := States.OR.Admin.T265.«s265-005-0005»
noncomputable abbrev x5 : Sec := States.OR.Admin.T265.«s265-005-0010»
noncomputable abbrev x6 : Sec := States.OR.Admin.T265.«s265-005-0015»
noncomputable abbrev x7 : Sec := States.OR.Admin.T265.«s265-005-0020»
noncomputable abbrev x8 : Sec := States.OR.Admin.T265.«s265-005-0025»
noncomputable abbrev x9 : Sec := States.OR.Admin.T265.«s265-005-0030»
noncomputable abbrev x10 : Sec := States.OR.Admin.T265.«s265-010-0001»
noncomputable abbrev x11 : Sec := States.OR.Admin.T265.«s265-010-0005»
noncomputable abbrev x12 : Sec := States.OR.Admin.T265.«s265-010-0010»
noncomputable abbrev x13 : Sec := States.OR.Admin.T265.«s265-010-0015»
noncomputable abbrev x14 : Sec := States.OR.Admin.T265.«s265-010-0020»
noncomputable abbrev x15 : Sec := States.OR.Admin.T265.«s265-010-0025»
noncomputable abbrev x16 : Sec := States.OR.Admin.T265.«s265-010-0030»
noncomputable abbrev x17 : Sec := States.OR.Admin.T265.«s265-010-0035»

noncomputable def c_s265_001_0001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s265_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x1, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x1, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x1, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x1, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x1, "4/f", some 9⟩, [], false⟩,
    ⟨⟨x1, "4/g", some 10⟩, [], false⟩,
    ⟨⟨x1, "4/h", some 11⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s265_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x2, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x2, "3", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s265_005_0001 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩,
    ⟨⟨x3, "5", some 4⟩, [], false⟩,
    ⟨⟨x3, "6", some 5⟩, [], false⟩,
    ⟨⟨x3, "7", some 6⟩, [], false⟩,
    ⟨⟨x3, "8", some 7⟩, [], false⟩,
    ⟨⟨x3, "9", some 8⟩, [], false⟩,
    ⟨⟨x3, "10", some 9⟩, [], false⟩,
    ⟨⟨x3, "11", some 10⟩, [], false⟩,
    ⟨⟨x3, "12", some 11⟩, [], false⟩,
    ⟨⟨x3, "13", some 12⟩, [], false⟩,
    ⟨⟨x3, "14", some 13⟩, [], false⟩,
    ⟨⟨x3, "15", some 14⟩, [], false⟩,
    ⟨⟨x3, "16", some 15⟩, [], false⟩,
    ⟨⟨x3, "17", some 16⟩, [], false⟩,
    ⟨⟨x3, "18", some 17⟩, [], false⟩,
    ⟨⟨x3, "19", some 18⟩, [], false⟩,
    ⟨⟨x3, "20", some 19⟩, [], false⟩,
    ⟨⟨x3, "21", some 20⟩, [], false⟩,
    ⟨⟨x3, "22", some 21⟩, [], false⟩,
    ⟨⟨x3, "23", some 22⟩, [], false⟩,
    ⟨⟨x3, "24", some 23⟩, [], false⟩,
    ⟨⟨x3, "25", some 24⟩, [], false⟩,
    ⟨⟨x3, "26", some 25⟩, [], false⟩,
    ⟨⟨x3, "27", some 26⟩, [], false⟩,
    ⟨⟨x3, "28", some 27⟩, [], false⟩,
    ⟨⟨x3, "29", some 28⟩, [], false⟩,
    ⟨⟨x3, "30", some 29⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s265_005_0005 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s265_005_0010 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s265_005_0015 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s265_005_0020 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "2", some 3⟩, [], false⟩,
    ⟨⟨x7, "3", some 4⟩, [], false⟩,
    ⟨⟨x7, "4", some 5⟩, [], false⟩,
    ⟨⟨x7, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s265_005_0025 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s265_005_0030 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s265_010_0001 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s265_010_0005 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩,
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s265_010_0010 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x12, "2/b", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s265_010_0015 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x13, "3", some 4⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x13, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x13, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x13, "4", some 8⟩, [], false⟩,
    ⟨⟨x13, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x13, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x13, "4/c", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s265_010_0020 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x14, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s265_010_0025 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x15, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x15, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x15, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x15, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x15, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x15, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x15, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x15, "2", some 10⟩, [], false⟩,
    ⟨⟨x15, "3", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s265_010_0030 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "2", some 3⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x16, "3", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s265_010_0035 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x17, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x17, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x17, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x17, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x17, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x17, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x17, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x17, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x17, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x17, "1/k", some 11⟩, [], false⟩,
    ⟨⟨x17, "1/l", some 12⟩, [], false⟩,
    ⟨⟨x17, "1/m", some 13⟩, [], false⟩,
    ⟨⟨x17, "1/n", some 14⟩, [], false⟩,
    ⟨⟨x17, "1/o", some 15⟩, [], false⟩,
    ⟨⟨x17, "2", some 16⟩, [], false⟩,
    ⟨⟨x17, "2/a", some 17⟩, [], false⟩,
    ⟨⟨x17, "2/b", some 18⟩, [], false⟩,
    ⟨⟨x17, "2/c", some 19⟩, [], false⟩,
    ⟨⟨x17, "2/d", some 20⟩, [], false⟩,
    ⟨⟨x17, "2/e", some 21⟩, [], false⟩,
    ⟨⟨x17, "2/f", some 22⟩, [], false⟩,
    ⟨⟨x17, "2/g", some 23⟩, [], false⟩,
    ⟨⟨x17, "2/h", some 24⟩, [], false⟩,
    ⟨⟨x17, "2/i", some 25⟩, [], false⟩,
    ⟨⟨x17, "2/j", some 26⟩, [], false⟩,
    ⟨⟨x17, "2/k", some 27⟩, [], false⟩,
    ⟨⟨x17, "2/l", some 28⟩, [], false⟩,
    ⟨⟨x17, "2/m", some 29⟩, [], false⟩,
    ⟨⟨x17, "2/n", some 30⟩, [], false⟩,
    ⟨⟨x17, "2/o", some 31⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def all : List Coverage := [c_s265_001_0001, c_s265_001_0005, c_s265_001_0010, c_s265_005_0001, c_s265_005_0005, c_s265_005_0010, c_s265_005_0015, c_s265_005_0020, c_s265_005_0025, c_s265_005_0030, c_s265_010_0001, c_s265_010_0005, c_s265_010_0010, c_s265_010_0015, c_s265_010_0020, c_s265_010_0025, c_s265_010_0030, c_s265_010_0035]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s265_001_0001, c_s265_001_0005, c_s265_001_0010, c_s265_005_0001, c_s265_005_0005, c_s265_005_0010, c_s265_005_0015, c_s265_005_0020, c_s265_005_0025, c_s265_005_0030, c_s265_010_0001, c_s265_010_0005, c_s265_010_0010, c_s265_010_0015, c_s265_010_0020, c_s265_010_0025, c_s265_010_0030, c_s265_010_0035].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T265.N0
