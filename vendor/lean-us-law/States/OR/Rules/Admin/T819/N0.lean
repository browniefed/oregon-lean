import UsLaw.Kernel.Norm
import States.OR.Admin.T819.S0

namespace States.OR.Rules.Admin.T819.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T819.«s819-005-0005»
noncomputable abbrev x1 : Sec := States.OR.Admin.T819.«s819-005-0015»
noncomputable abbrev x2 : Sec := States.OR.Admin.T819.«s819-005-0020»
noncomputable abbrev x3 : Sec := States.OR.Admin.T819.«s819-005-0025»
noncomputable abbrev x4 : Sec := States.OR.Admin.T819.«s819-020-0100»
noncomputable abbrev x5 : Sec := States.OR.Admin.T819.«s819-020-0110»
noncomputable abbrev x6 : Sec := States.OR.Admin.T819.«s819-020-0120»
noncomputable abbrev x7 : Sec := States.OR.Admin.T819.«s819-020-0130»
noncomputable abbrev x8 : Sec := States.OR.Admin.T819.«s819-020-0150»
noncomputable abbrev x9 : Sec := States.OR.Admin.T819.«s819-025-0000»
noncomputable abbrev x10 : Sec := States.OR.Admin.T819.«s819-025-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T819.«s819-025-0020»
noncomputable abbrev x12 : Sec := States.OR.Admin.T819.«s819-025-0030»
noncomputable abbrev x13 : Sec := States.OR.Admin.T819.«s819-030-0001»
noncomputable abbrev x14 : Sec := States.OR.Admin.T819.«s819-030-0005»
noncomputable abbrev x15 : Sec := States.OR.Admin.T819.«s819-030-0010»
noncomputable abbrev x16 : Sec := States.OR.Admin.T819.«s819-030-0020»
noncomputable abbrev x17 : Sec := States.OR.Admin.T819.«s819-030-0060»
noncomputable abbrev x18 : Sec := States.OR.Admin.T819.«s819-040-0005»
noncomputable abbrev x19 : Sec := States.OR.Admin.T819.«s819-050-0010»
noncomputable abbrev x20 : Sec := States.OR.Admin.T819.«s819-050-0020»

noncomputable def c_s819_005_0005 : Coverage :=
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
    ⟨⟨x0, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x0, "4/f", some 9⟩, [], false⟩,
    ⟨⟨x0, "5", some 10⟩, [], false⟩,
    ⟨⟨x0, "6", some 11⟩, [], false⟩,
    ⟨⟨x0, "7", some 12⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s819_005_0015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s819_005_0020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s819_005_0025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s819_020_0100 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x4, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x4, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x4, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x4, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x4, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x4, "2/h/A", some 10⟩, [], false⟩,
    ⟨⟨x4, "2/h/B", some 11⟩, [], false⟩,
    ⟨⟨x4, "2/h/C", some 12⟩, [], false⟩,
    ⟨⟨x4, "2/h/D", some 13⟩, [], false⟩,
    ⟨⟨x4, "2/h/E", some 14⟩, [], false⟩,
    ⟨⟨x4, "2/h/F", some 15⟩, [], false⟩,
    ⟨⟨x4, "2/h/G", some 16⟩, [], false⟩,
    ⟨⟨x4, "2/h/H", some 17⟩, [], false⟩,
    ⟨⟨x4, "2/h/I", some 18⟩, [], false⟩,
    ⟨⟨x4, "2/i", some 19⟩, [], false⟩,
    ⟨⟨x4, "2/j", some 20⟩, [], false⟩,
    ⟨⟨x4, "2/k", some 21⟩, [], false⟩,
    ⟨⟨x4, "2/l", some 22⟩, [], false⟩,
    ⟨⟨x4, "2/m", some 23⟩, [], false⟩,
    ⟨⟨x4, "2/n", some 24⟩, [], false⟩,
    ⟨⟨x4, "3", some 25⟩, [], false⟩,
    ⟨⟨x4, "3/a", some 26⟩, [], false⟩,
    ⟨⟨x4, "3/b", some 27⟩, [], false⟩,
    ⟨⟨x4, "3/c", some 28⟩, [], false⟩,
    ⟨⟨x4, "3/d", some 29⟩, [], false⟩,
    ⟨⟨x4, "3/e", some 30⟩, [], false⟩,
    ⟨⟨x4, "3/f", some 31⟩, [], false⟩,
    ⟨⟨x4, "4", some 32⟩, [], false⟩,
    ⟨⟨x4, "5", some 33⟩, [], false⟩,
    ⟨⟨x4, "6", some 34⟩, [], false⟩,
    ⟨⟨x4, "6/a", some 35⟩, [], false⟩,
    ⟨⟨x4, "6/b", some 36⟩, [], false⟩,
    ⟨⟨x4, "6/c", some 37⟩, [], false⟩,
    ⟨⟨x4, "6/d", some 38⟩, [], false⟩,
    ⟨⟨x4, "6/e", some 39⟩, [], false⟩,
    ⟨⟨x4, "6/f", some 40⟩, [], false⟩,
    ⟨⟨x4, "6/g", some 41⟩, [], false⟩,
    ⟨⟨x4, "6/h", some 42⟩, [], false⟩,
    ⟨⟨x4, "6/h/A", some 43⟩, [], false⟩,
    ⟨⟨x4, "6/h/B", some 44⟩, [], false⟩,
    ⟨⟨x4, "6/h/C", some 45⟩, [], false⟩,
    ⟨⟨x4, "6/h/D", some 46⟩, [], false⟩,
    ⟨⟨x4, "6/h/E", some 47⟩, [], false⟩,
    ⟨⟨x4, "6/h/F", some 48⟩, [], false⟩,
    ⟨⟨x4, "6/h/G", some 49⟩, [], false⟩,
    ⟨⟨x4, "6/h/H", some 50⟩, [], false⟩,
    ⟨⟨x4, "6/h/I", some 51⟩, [], false⟩,
    ⟨⟨x4, "6/i", some 52⟩, [], false⟩,
    ⟨⟨x4, "6/j", some 53⟩, [], false⟩,
    ⟨⟨x4, "6/k", some 54⟩, [], false⟩,
    ⟨⟨x4, "6/l", some 55⟩, [], false⟩,
    ⟨⟨x4, "6/m", some 56⟩, [], false⟩,
    ⟨⟨x4, "6/n", some 57⟩, [], false⟩,
    ⟨⟨x4, "7", some 58⟩, [], false⟩,
    ⟨⟨x4, "7/a", some 59⟩, [], false⟩,
    ⟨⟨x4, "7/b", some 60⟩, [], false⟩,
    ⟨⟨x4, "7/c", some 61⟩, [], false⟩,
    ⟨⟨x4, "7/d", some 62⟩, [], false⟩,
    ⟨⟨x4, "7/e", some 63⟩, [], false⟩,
    ⟨⟨x4, "7/f", some 64⟩, [], false⟩,
    ⟨⟨x4, "8", some 65⟩, [], false⟩,
    ⟨⟨x4, "9", some 66⟩, [], false⟩,
    ⟨⟨x4, "10", some 67⟩, [], false⟩,
    ⟨⟨x4, "11", some 68⟩, [], false⟩,
    ⟨⟨x4, "11/a", some 69⟩, [], false⟩,
    ⟨⟨x4, "11/b", some 70⟩, [], false⟩,
    ⟨⟨x4, "12", some 71⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71]⟩

noncomputable def c_s819_020_0110 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s819_020_0120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x6, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x6, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x6, "2", some 6⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x6, "3", some 9⟩, [], false⟩,
    ⟨⟨x6, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x6, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x6, "4", some 12⟩, [], false⟩,
    ⟨⟨x6, "4/a", some 13⟩, [], false⟩,
    ⟨⟨x6, "4/b", some 14⟩, [], false⟩,
    ⟨⟨x6, "4/c", some 15⟩, [], false⟩,
    ⟨⟨x6, "4/d", some 16⟩, [], false⟩,
    ⟨⟨x6, "4/e", some 17⟩, [], false⟩,
    ⟨⟨x6, "4/f", some 18⟩, [], false⟩,
    ⟨⟨x6, "5", some 19⟩, [], false⟩,
    ⟨⟨x6, "5/a", some 20⟩, [], false⟩,
    ⟨⟨x6, "5/b", some 21⟩, [], false⟩,
    ⟨⟨x6, "5/c", some 22⟩, [], false⟩,
    ⟨⟨x6, "5/d", some 23⟩, [], false⟩,
    ⟨⟨x6, "5/e", some 24⟩, [], false⟩,
    ⟨⟨x6, "5/f", some 25⟩, [], false⟩,
    ⟨⟨x6, "6", some 26⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s819_020_0130 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s819_020_0150 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x8, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x8, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x8, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x8, "2", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s819_025_0000 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s819_025_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x10, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x10, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x10, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x10, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x10, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x10, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x10, "3/h", some 10⟩, [], false⟩,
    ⟨⟨x10, "4", some 11⟩, [], false⟩,
    ⟨⟨x10, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x10, "4/b", some 13⟩, [], false⟩,
    ⟨⟨x10, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x10, "4/d", some 15⟩, [], false⟩,
    ⟨⟨x10, "4/e", some 16⟩, [], false⟩,
    ⟨⟨x10, "4/f", some 17⟩, [], false⟩,
    ⟨⟨x10, "4/g", some 18⟩, [], false⟩,
    ⟨⟨x10, "4/h", some 19⟩, [], false⟩,
    ⟨⟨x10, "5", some 20⟩, [], false⟩,
    ⟨⟨x10, "6", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s819_025_0020 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x11, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x11, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x11, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x11, "5", some 8⟩, [], false⟩,
    ⟨⟨x11, "6", some 9⟩, [], false⟩,
    ⟨⟨x11, "7", some 10⟩, [], false⟩,
    ⟨⟨x11, "8", some 11⟩, [], false⟩,
    ⟨⟨x11, "9", some 12⟩, [], false⟩,
    ⟨⟨x11, "10", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s819_025_0030 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x12, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x12, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x12, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x12, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x12, "4", some 8⟩, [], false⟩,
    ⟨⟨x12, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x12, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x12, "4/c", some 11⟩, [], false⟩,
    ⟨⟨x12, "4/d", some 12⟩, [], false⟩,
    ⟨⟨x12, "5", some 13⟩, [], false⟩,
    ⟨⟨x12, "6", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s819_030_0001 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩,
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "2", some 3⟩, [], false⟩,
    ⟨⟨x13, "3", some 4⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x13, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x13, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x13, "3/c/i", some 8⟩, [], false⟩,
    ⟨⟨x13, "3/c/ii", some 9⟩, [], false⟩,
    ⟨⟨x13, "3/c/iii", some 10⟩, [], false⟩,
    ⟨⟨x13, "3/c/iv", some 11⟩, [], false⟩,
    ⟨⟨x13, "4", some 12⟩, [], false⟩,
    ⟨⟨x13, "5", some 13⟩, [], false⟩,
    ⟨⟨x13, "6", some 14⟩, [], false⟩,
    ⟨⟨x13, "7", some 15⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s819_030_0005 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x14, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x14, "4", some 5⟩, [], false⟩,
    ⟨⟨x14, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s819_030_0010 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s819_030_0020 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x16, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x16, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x16, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x16, "2", some 7⟩, [], false⟩,
    ⟨⟨x16, "3", some 8⟩, [], false⟩,
    ⟨⟨x16, "4", some 9⟩, [], false⟩,
    ⟨⟨x16, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x16, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x16, "4/c", some 12⟩, [], false⟩,
    ⟨⟨x16, "4/d", some 13⟩, [], false⟩,
    ⟨⟨x16, "4/e", some 14⟩, [], false⟩,
    ⟨⟨x16, "4/f", some 15⟩, [], false⟩,
    ⟨⟨x16, "5", some 16⟩, [], false⟩,
    ⟨⟨x16, "6", some 17⟩, [], false⟩,
    ⟨⟨x16, "7", some 18⟩, [], false⟩,
    ⟨⟨x16, "8", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s819_030_0060 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x17, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x17, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x17, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x17, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x17, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x17, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x17, "2", some 8⟩, [], false⟩,
    ⟨⟨x17, "3", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s819_040_0005 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x18, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x18, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x18, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x18, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x18, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x18, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x18, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x18, "2/i", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s819_050_0010 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩,
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x19, "2", some 4⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x19, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x19, "2/d", some 8⟩, [], false⟩,
    ⟨⟨x19, "3", some 9⟩, [], false⟩,
    ⟨⟨x19, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x19, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x19, "3/c", some 12⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s819_050_0020 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩,
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x20, "2", some 4⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x20, "2/c", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s819_005_0005, c_s819_005_0015, c_s819_005_0020, c_s819_005_0025, c_s819_020_0100, c_s819_020_0110, c_s819_020_0120, c_s819_020_0130, c_s819_020_0150, c_s819_025_0000, c_s819_025_0010, c_s819_025_0020, c_s819_025_0030, c_s819_030_0001, c_s819_030_0005, c_s819_030_0010, c_s819_030_0020, c_s819_030_0060, c_s819_040_0005, c_s819_050_0010, c_s819_050_0020]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s819_005_0005, c_s819_005_0015, c_s819_005_0020, c_s819_005_0025, c_s819_020_0100, c_s819_020_0110, c_s819_020_0120, c_s819_020_0130, c_s819_020_0150, c_s819_025_0000, c_s819_025_0010, c_s819_025_0020, c_s819_025_0030, c_s819_030_0001, c_s819_030_0005, c_s819_030_0010, c_s819_030_0020, c_s819_030_0060, c_s819_040_0005, c_s819_050_0010, c_s819_050_0020].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T819.N0
