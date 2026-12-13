import UsLaw.Kernel.Norm
import States.OR.Admin.T334.S0

namespace States.OR.Rules.Admin.T334.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T334.«s334-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T334.«s334-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T334.«s334-001-0012»
noncomputable abbrev x3 : Sec := States.OR.Admin.T334.«s334-001-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T334.«s334-001-0025»
noncomputable abbrev x5 : Sec := States.OR.Admin.T334.«s334-001-0028»
noncomputable abbrev x6 : Sec := States.OR.Admin.T334.«s334-001-0032»
noncomputable abbrev x7 : Sec := States.OR.Admin.T334.«s334-001-0036»
noncomputable abbrev x8 : Sec := States.OR.Admin.T334.«s334-001-0045»
noncomputable abbrev x9 : Sec := States.OR.Admin.T334.«s334-001-0055»
noncomputable abbrev x10 : Sec := States.OR.Admin.T334.«s334-001-0060»
noncomputable abbrev x11 : Sec := States.OR.Admin.T334.«s334-010-0005»
noncomputable abbrev x12 : Sec := States.OR.Admin.T334.«s334-010-0006»
noncomputable abbrev x13 : Sec := States.OR.Admin.T334.«s334-010-0008»
noncomputable abbrev x14 : Sec := States.OR.Admin.T334.«s334-010-0009»
noncomputable abbrev x15 : Sec := States.OR.Admin.T334.«s334-010-0010»
noncomputable abbrev x16 : Sec := States.OR.Admin.T334.«s334-010-0012»
noncomputable abbrev x17 : Sec := States.OR.Admin.T334.«s334-010-0015»
noncomputable abbrev x18 : Sec := States.OR.Admin.T334.«s334-010-0017»
noncomputable abbrev x19 : Sec := States.OR.Admin.T334.«s334-010-0018»
noncomputable abbrev x20 : Sec := States.OR.Admin.T334.«s334-010-0025»
noncomputable abbrev x21 : Sec := States.OR.Admin.T334.«s334-010-0027»
noncomputable abbrev x22 : Sec := States.OR.Admin.T334.«s334-010-0028»
noncomputable abbrev x23 : Sec := States.OR.Admin.T334.«s334-010-0029»
noncomputable abbrev x24 : Sec := States.OR.Admin.T334.«s334-010-0033»
noncomputable abbrev x25 : Sec := States.OR.Admin.T334.«s334-010-0046»
noncomputable abbrev x26 : Sec := States.OR.Admin.T334.«s334-010-0047»
noncomputable abbrev x27 : Sec := States.OR.Admin.T334.«s334-010-0050»
noncomputable abbrev x28 : Sec := States.OR.Admin.T334.«s334-020-0005»
noncomputable abbrev x29 : Sec := States.OR.Admin.T334.«s334-020-0015»
noncomputable abbrev x30 : Sec := States.OR.Admin.T334.«s334-020-0050»
noncomputable abbrev x31 : Sec := States.OR.Admin.T334.«s334-020-0055»
noncomputable abbrev x32 : Sec := States.OR.Admin.T334.«s334-030-0001»
noncomputable abbrev x33 : Sec := States.OR.Admin.T334.«s334-030-0005»
noncomputable abbrev x34 : Sec := States.OR.Admin.T334.«s334-040-0001»
noncomputable abbrev x35 : Sec := States.OR.Admin.T334.«s334-040-0010»

noncomputable def c_s334_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x0, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x0, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x0, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x0, "3", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s334_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s334_001_0012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s334_001_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s334_001_0025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x4, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x4, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x4, "3", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s334_001_0028 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩,
    ⟨⟨x5, "6", some 5⟩, [], false⟩,
    ⟨⟨x5, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s334_001_0032 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "6", some 5⟩, [], false⟩,
    ⟨⟨x6, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x6, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x6, "6/b/A", some 8⟩, [], false⟩,
    ⟨⟨x6, "6/b/B", some 9⟩, [], false⟩,
    ⟨⟨x6, "6/b/C", some 10⟩, [], false⟩,
    ⟨⟨x6, "7", some 11⟩, [], false⟩,
    ⟨⟨x6, "7/a", some 12⟩, [], false⟩,
    ⟨⟨x6, "7/a/A", some 13⟩, [], false⟩,
    ⟨⟨x6, "7/a/B", some 14⟩, [], false⟩,
    ⟨⟨x6, "7/a/C", some 15⟩, [], false⟩,
    ⟨⟨x6, "7/b", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s334_001_0036 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x7, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x7, "2", some 5⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x7, "3", some 10⟩, [], false⟩,
    ⟨⟨x7, "4", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 13]⟩

noncomputable def c_s334_001_0045 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s334_001_0055 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x9, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x9, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x9, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x9, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x9, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x9, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s334_001_0060 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩,
    ⟨⟨x10, "5", some 4⟩, [], false⟩,
    ⟨⟨x10, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x10, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x10, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x10, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x10, "6", some 9⟩, [], false⟩,
    ⟨⟨x10, "7", some 10⟩, [], false⟩,
    ⟨⟨x10, "8", some 11⟩, [], false⟩,
    ⟨⟨x10, "9", some 12⟩, [], false⟩,
    ⟨⟨x10, "9/a", some 13⟩, [], false⟩,
    ⟨⟨x10, "9/b", some 14⟩, [], false⟩,
    ⟨⟨x10, "9/c", some 15⟩, [], false⟩,
    ⟨⟨x10, "9/d", some 16⟩, [], false⟩,
    ⟨⟨x10, "10", some 17⟩, [], false⟩,
    ⟨⟨x10, "11", some 18⟩, [], false⟩,
    ⟨⟨x10, "12", some 19⟩, [], false⟩,
    ⟨⟨x10, "13", some 20⟩, [], false⟩,
    ⟨⟨x10, "14", some 21⟩, [], false⟩,
    ⟨⟨x10, "15", some 22⟩, [], false⟩,
    ⟨⟨x10, "15/a", some 23⟩, [], false⟩,
    ⟨⟨x10, "15/b", some 24⟩, [], false⟩,
    ⟨⟨x10, "15/c", some 25⟩, [], false⟩,
    ⟨⟨x10, "16", some 26⟩, [], false⟩,
    ⟨⟨x10, "17", some 27⟩, [], false⟩,
    ⟨⟨x10, "17/a", some 28⟩, [], false⟩,
    ⟨⟨x10, "17/b", some 29⟩, [], false⟩,
    ⟨⟨x10, "17/c", some 30⟩, [], false⟩,
    ⟨⟨x10, "18", some 31⟩, [], false⟩,
    ⟨⟨x10, "19", some 32⟩, [], false⟩,
    ⟨⟨x10, "20", some 33⟩, [], false⟩,
    ⟨⟨x10, "20/a", some 34⟩, [], false⟩,
    ⟨⟨x10, "20/b", some 35⟩, [], false⟩,
    ⟨⟨x10, "20/c", some 36⟩, [], false⟩,
    ⟨⟨x10, "21", some 37⟩, [], false⟩,
    ⟨⟨x10, "22", some 38⟩, [], false⟩,
    ⟨⟨x10, "22/a", some 39⟩, [], false⟩,
    ⟨⟨x10, "22/b", some 40⟩, [], false⟩,
    ⟨⟨x10, "22/c", some 41⟩, [], false⟩,
    ⟨⟨x10, "22/d", some 42⟩, [], false⟩,
    ⟨⟨x10, "23", some 43⟩, [], false⟩,
    ⟨⟨x10, "24", some 44⟩, [], false⟩,
    ⟨⟨x10, "25", some 45⟩, [], false⟩,
    ⟨⟨x10, "26", some 46⟩, [], false⟩,
    ⟨⟨x10, "27", some 47⟩, [], false⟩,
    ⟨⟨x10, "28", some 48⟩, [], false⟩,
    ⟨⟨x10, "29", some 49⟩, [], false⟩,
    ⟨⟨x10, "30", some 50⟩, [], false⟩,
    ⟨⟨x10, "31", some 51⟩, [], false⟩,
    ⟨⟨x10, "31/a", some 52⟩, [], false⟩,
    ⟨⟨x10, "31/b", some 53⟩, [], false⟩,
    ⟨⟨x10, "31/c", some 54⟩, [], false⟩,
    ⟨⟨x10, "31/d", some 55⟩, [], false⟩,
    ⟨⟨x10, "32", some 56⟩, [], false⟩,
    ⟨⟨x10, "33", some 57⟩, [], false⟩,
    ⟨⟨x10, "34", some 58⟩, [], false⟩,
    ⟨⟨x10, "35", some 59⟩, [], false⟩,
    ⟨⟨x10, "36", some 60⟩, [], false⟩,
    ⟨⟨x10, "37", some 61⟩, [], false⟩,
    ⟨⟨x10, "38", some 62⟩, [], false⟩,
    ⟨⟨x10, "39", some 63⟩, [], false⟩,
    ⟨⟨x10, "40", some 64⟩, [], false⟩,
    ⟨⟨x10, "41", some 65⟩, [], false⟩,
    ⟨⟨x10, "42", some 66⟩, [], false⟩,
    ⟨⟨x10, "43", some 67⟩, [], false⟩,
    ⟨⟨x10, "44", some 68⟩, [], false⟩,
    ⟨⟨x10, "45", some 69⟩, [], false⟩,
    ⟨⟨x10, "46", some 70⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70]⟩

noncomputable def c_s334_010_0005 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x11, "3/b/A", some 5⟩, [], false⟩,
    ⟨⟨x11, "3/b/B", some 6⟩, [], false⟩,
    ⟨⟨x11, "3/b/B/i", some 7⟩, [], false⟩,
    ⟨⟨x11, "3/b/B/ii", some 8⟩, [], false⟩,
    ⟨⟨x11, "3/b/C", some 9⟩, [], false⟩,
    ⟨⟨x11, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x11, "4", some 11⟩, [], false⟩,
    ⟨⟨x11, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x11, "4/b", some 13⟩, [], false⟩,
    ⟨⟨x11, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x11, "4/d", some 15⟩, [], false⟩,
    ⟨⟨x11, "5", some 16⟩, [], false⟩,
    ⟨⟨x11, "6", some 17⟩, [], false⟩,
    ⟨⟨x11, "7", some 18⟩, [], false⟩,
    ⟨⟨x11, "7/a", some 19⟩, [], false⟩,
    ⟨⟨x11, "7/b", some 20⟩, [], false⟩,
    ⟨⟨x11, "7/c", some 21⟩, [], false⟩,
    ⟨⟨x11, "8", some 22⟩, [], false⟩,
    ⟨⟨x11, "9", some 23⟩, [], false⟩,
    ⟨⟨x11, "10", some 24⟩, [], false⟩,
    ⟨⟨x11, "11", some 25⟩, [], false⟩,
    ⟨⟨x11, "11/a", some 26⟩, [], false⟩,
    ⟨⟨x11, "11/b", some 27⟩, [], false⟩,
    ⟨⟨x11, "11/c", some 28⟩, [], false⟩,
    ⟨⟨x11, "11/c/A", some 29⟩, [], false⟩,
    ⟨⟨x11, "11/c/B", some 30⟩, [], false⟩,
    ⟨⟨x11, "11/c/C", some 31⟩, [], false⟩,
    ⟨⟨x11, "12", some 32⟩, [], false⟩,
    ⟨⟨x11, "12/a", some 33⟩, [], false⟩,
    ⟨⟨x11, "12/a/A", some 34⟩, [], false⟩,
    ⟨⟨x11, "12/a/B", some 35⟩, [], false⟩,
    ⟨⟨x11, "12/a/C", some 36⟩, [], false⟩,
    ⟨⟨x11, "12/b", some 37⟩, [], false⟩,
    ⟨⟨x11, "12/b/A", some 38⟩, [], false⟩,
    ⟨⟨x11, "12/b/B", some 39⟩, [], false⟩,
    ⟨⟨x11, "12/b/C", some 40⟩, [], false⟩,
    ⟨⟨x11, "12/b/C/i", some 41⟩, [], false⟩,
    ⟨⟨x11, "12/b/C/ii", some 42⟩, [], false⟩,
    ⟨⟨x11, "12/b/C/iii", some 43⟩, [], false⟩,
    ⟨⟨x11, "12/b/C/iv", some 44⟩, [], false⟩,
    ⟨⟨x11, "12/b/C/v", some 45⟩, [], false⟩,
    ⟨⟨x11, "12/c", some 46⟩, [], false⟩,
    ⟨⟨x11, "13", some 47⟩, [], false⟩,
    ⟨⟨x11, "13/a", some 48⟩, [], false⟩,
    ⟨⟨x11, "13/a/A", some 49⟩, [], false⟩,
    ⟨⟨x11, "13/a/B", some 50⟩, [], false⟩,
    ⟨⟨x11, "13/b", some 51⟩, [], false⟩,
    ⟨⟨x11, "13/b/A", some 52⟩, [], false⟩,
    ⟨⟨x11, "13/b/B", some 53⟩, [], false⟩,
    ⟨⟨x11, "14", some 54⟩, [], false⟩,
    ⟨⟨x11, "14/a", some 55⟩, [], false⟩,
    ⟨⟨x11, "14/b", some 56⟩, [], false⟩,
    ⟨⟨x11, "14/b/A", some 57⟩, [], false⟩,
    ⟨⟨x11, "14/b/B", some 58⟩, [], false⟩,
    ⟨⟨x11, "14/b/C", some 59⟩, [], false⟩,
    ⟨⟨x11, "15", some 60⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60]⟩

noncomputable def c_s334_010_0006 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s334_010_0008 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s334_010_0009 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x14, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x14, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x14, "2", some 6⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 8⟩, [], false⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s334_010_0010 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩,
    ⟨⟨x15, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x15, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x15, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x15, "4", some 6⟩, [], false⟩,
    ⟨⟨x15, "5", some 7⟩, [], false⟩,
    ⟨⟨x15, "6", some 8⟩, [], false⟩,
    ⟨⟨x15, "6/a", some 9⟩, [], false⟩,
    ⟨⟨x15, "6/b", some 10⟩, [], false⟩,
    ⟨⟨x15, "6/c", some 11⟩, [], false⟩,
    ⟨⟨x15, "6/d", some 12⟩, [], false⟩,
    ⟨⟨x15, "6/e", some 13⟩, [], false⟩,
    ⟨⟨x15, "6/f", some 14⟩, [], false⟩,
    ⟨⟨x15, "7", some 15⟩, [], false⟩,
    ⟨⟨x15, "8", some 16⟩, [], false⟩,
    ⟨⟨x15, "9", some 17⟩, [], false⟩,
    ⟨⟨x15, "10", some 18⟩, [], false⟩,
    ⟨⟨x15, "10/a", some 19⟩, [], false⟩,
    ⟨⟨x15, "10/b", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s334_010_0012 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "2", some 3⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x16, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x16, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x16, "3", some 9⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x16, "3/c", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s334_010_0015 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "4", some 3⟩, [], false⟩,
    ⟨⟨x17, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x17, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x17, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x17, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x17, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x17, "5", some 9⟩, [], false⟩,
    ⟨⟨x17, "6", some 10⟩, [], false⟩,
    ⟨⟨x17, "7", some 11⟩, [], false⟩,
    ⟨⟨x17, "8", some 12⟩, [], false⟩,
    ⟨⟨x17, "8/a", some 13⟩, [], false⟩,
    ⟨⟨x17, "8/b", some 14⟩, [], false⟩,
    ⟨⟨x17, "8/c", some 15⟩, [], false⟩,
    ⟨⟨x17, "8/d", some 16⟩, [], false⟩,
    ⟨⟨x17, "8/e", some 17⟩, [], false⟩,
    ⟨⟨x17, "8/f", some 18⟩, [], false⟩,
    ⟨⟨x17, "9", some 19⟩, [], false⟩,
    ⟨⟨x17, "10", some 20⟩, [], false⟩,
    ⟨⟨x17, "11", some 21⟩, [], false⟩,
    ⟨⟨x17, "12", some 22⟩, [], false⟩,
    ⟨⟨x17, "12/a", some 23⟩, [], false⟩,
    ⟨⟨x17, "12/b", some 24⟩, [], false⟩,
    ⟨⟨x17, "12/c", some 25⟩, [], false⟩,
    ⟨⟨x17, "12/d", some 26⟩, [], false⟩,
    ⟨⟨x17, "12/e", some 27⟩, [], false⟩,
    ⟨⟨x17, "13", some 28⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s334_010_0017 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x18, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x18, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x18, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x18, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x18, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x18, "4", some 9⟩, [], false⟩,
    ⟨⟨x18, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x18, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x18, "4/c", some 12⟩, [], false⟩,
    ⟨⟨x18, "4/d", some 13⟩, [], false⟩,
    ⟨⟨x18, "4/e", some 14⟩, [], false⟩,
    ⟨⟨x18, "4/f", some 15⟩, [], false⟩,
    ⟨⟨x18, "4/g", some 16⟩, [], false⟩,
    ⟨⟨x18, "5", some 17⟩, [], false⟩,
    ⟨⟨x18, "5/a", some 18⟩, [], false⟩,
    ⟨⟨x18, "5/b", some 19⟩, [], false⟩,
    ⟨⟨x18, "5/c", some 20⟩, [], false⟩,
    ⟨⟨x18, "5/d", some 21⟩, [], false⟩,
    ⟨⟨x18, "5/e", some 22⟩, [], false⟩,
    ⟨⟨x18, "5/f", some 23⟩, [], false⟩,
    ⟨⟨x18, "5/g", some 24⟩, [], false⟩,
    ⟨⟨x18, "6", some 25⟩, [], false⟩,
    ⟨⟨x18, "7", some 26⟩, [], false⟩,
    ⟨⟨x18, "8", some 27⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s334_010_0018 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "2", some 2⟩, [], false⟩,
    ⟨⟨x19, "3", some 3⟩, [], false⟩,
    ⟨⟨x19, "4", some 4⟩, [], false⟩,
    ⟨⟨x19, "5", some 5⟩, [], false⟩,
    ⟨⟨x19, "6", some 6⟩, [], false⟩,
    ⟨⟨x19, "7", some 7⟩, [], false⟩,
    ⟨⟨x19, "7/a", some 8⟩, [], false⟩,
    ⟨⟨x19, "7/b", some 9⟩, [], false⟩,
    ⟨⟨x19, "7/c", some 10⟩, [], false⟩,
    ⟨⟨x19, "7/d", some 11⟩, [], false⟩,
    ⟨⟨x19, "7/e", some 12⟩, [], false⟩,
    ⟨⟨x19, "7/f", some 13⟩, [], false⟩,
    ⟨⟨x19, "7/g", some 14⟩, [], false⟩,
    ⟨⟨x19, "7/g/A", some 15⟩, [], false⟩,
    ⟨⟨x19, "7/g/B", some 16⟩, [], false⟩,
    ⟨⟨x19, "7/g/C", some 17⟩, [], false⟩,
    ⟨⟨x19, "7/g/D", some 18⟩, [], false⟩,
    ⟨⟨x19, "7/g/E", some 19⟩, [], false⟩,
    ⟨⟨x19, "7/g/F", some 20⟩, [], false⟩,
    ⟨⟨x19, "8", some 21⟩, [], false⟩,
    ⟨⟨x19, "9", some 22⟩, [], false⟩,
    ⟨⟨x19, "9/a", some 23⟩, [], false⟩,
    ⟨⟨x19, "10", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s334_010_0025 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x20, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x20, "2", some 5⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x20, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x20, "3", some 9⟩, [], false⟩,
    ⟨⟨x20, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x20, "3/a/A", some 11⟩, [], false⟩,
    ⟨⟨x20, "3/a/B", some 12⟩, [], false⟩,
    ⟨⟨x20, "3/a/C", some 13⟩, [], false⟩,
    ⟨⟨x20, "3/a/D", some 14⟩, [], false⟩,
    ⟨⟨x20, "3/b", some 15⟩, [], false⟩,
    ⟨⟨x20, "4", some 16⟩, [], false⟩,
    ⟨⟨x20, "5", some 17⟩, [], false⟩,
    ⟨⟨x20, "6", some 18⟩, [], false⟩,
    ⟨⟨x20, "7", some 19⟩, [], false⟩,
    ⟨⟨x20, "8", some 20⟩, [], false⟩,
    ⟨⟨x20, "9", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s334_010_0027 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x21, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x21, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x21, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x21, "1/b", some 5⟩, [], false⟩,
    ⟨⟨x21, "1/b/A", some 6⟩, [], false⟩,
    ⟨⟨x21, "1/b/B", some 7⟩, [], false⟩,
    ⟨⟨x21, "1/c", some 8⟩, [], false⟩,
    ⟨⟨x21, "2", some 9⟩, [], false⟩,
    ⟨⟨x21, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x21, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x21, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x21, "2/d", some 13⟩, [], false⟩,
    ⟨⟨x21, "3", some 14⟩, [], false⟩,
    ⟨⟨x21, "4", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s334_010_0028 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x22, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x22, "2", some 4⟩, [], false⟩,
    ⟨⟨x22, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s334_010_0029 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "3", some 2⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x23, "4", some 5⟩, [], false⟩,
    ⟨⟨x23, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x23, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x23, "5", some 8⟩, [], false⟩,
    ⟨⟨x23, "5/a", some 9⟩, [], false⟩,
    ⟨⟨x23, "5/b", some 10⟩, [], false⟩,
    ⟨⟨x23, "6", some 11⟩, [], false⟩,
    ⟨⟨x23, "7", some 12⟩, [], false⟩,
    ⟨⟨x23, "8", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s334_010_0033 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x24, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x24, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x24, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x24, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x24, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x24, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x24, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x24, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x24, "1/k", some 11⟩, [], false⟩,
    ⟨⟨x24, "1/l", some 12⟩, [], false⟩,
    ⟨⟨x24, "1/m", some 13⟩, [], false⟩,
    ⟨⟨x24, "1/n", some 14⟩, [], false⟩,
    ⟨⟨x24, "1/o", some 15⟩, [], false⟩,
    ⟨⟨x24, "1/p", some 16⟩, [], false⟩,
    ⟨⟨x24, "1/q", some 17⟩, [], false⟩,
    ⟨⟨x24, "1/r", some 18⟩, [], false⟩,
    ⟨⟨x24, "1/s", some 19⟩, [], false⟩,
    ⟨⟨x24, "1/t", some 20⟩, [], false⟩,
    ⟨⟨x24, "1/u", some 21⟩, [], false⟩,
    ⟨⟨x24, "2", some 22⟩, [], false⟩,
    ⟨⟨x24, "3", some 23⟩, [], false⟩,
    ⟨⟨x24, "4", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s334_010_0046 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x25, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x25, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x25, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x25, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x25, "1/b", some 6⟩, [], false⟩,
    ⟨⟨x25, "1/b/A", some 7⟩, [], false⟩,
    ⟨⟨x25, "1/b/B", some 8⟩, [], false⟩,
    ⟨⟨x25, "2", some 9⟩, [], false⟩,
    ⟨⟨x25, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x25, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x25, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x25, "2/d", some 13⟩, [], false⟩,
    ⟨⟨x25, "2/e", some 14⟩, [], false⟩,
    ⟨⟨x25, "2/f", some 15⟩, [], false⟩,
    ⟨⟨x25, "2/g", some 16⟩, [], false⟩,
    ⟨⟨x25, "3", some 17⟩, [], false⟩,
    ⟨⟨x25, "4", some 18⟩, [], false⟩,
    ⟨⟨x25, "5", some 19⟩, [], false⟩,
    ⟨⟨x25, "6", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s334_010_0047 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], false⟩,
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x26, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x26, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x26, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x26, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x26, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x26, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x26, "2", some 9⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x26, "2/a/A", some 11⟩, [], false⟩,
    ⟨⟨x26, "2/a/B", some 12⟩, [], false⟩,
    ⟨⟨x26, "2/a/C", some 13⟩, [], false⟩,
    ⟨⟨x26, "2/a/D", some 14⟩, [], false⟩,
    ⟨⟨x26, "2/a/E", some 15⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 16⟩, [], false⟩,
    ⟨⟨x26, "2/c", some 17⟩, [], false⟩,
    ⟨⟨x26, "2/d", some 18⟩, [], false⟩,
    ⟨⟨x26, "3", some 19⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 20⟩, [], false⟩,
    ⟨⟨x26, "3/a/A", some 21⟩, [], false⟩,
    ⟨⟨x26, "3/a/B", some 22⟩, [], false⟩,
    ⟨⟨x26, "3/a/C", some 23⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 24⟩, [], false⟩,
    ⟨⟨x26, "3/c", some 25⟩, [], false⟩,
    ⟨⟨x26, "3/d", some 26⟩, [], false⟩,
    ⟨⟨x26, "3/e", some 27⟩, [], false⟩,
    ⟨⟨x26, "3/f", some 28⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s334_010_0050 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x27, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x27, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x27, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x27, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x27, "2", some 6⟩, [], false⟩,
    ⟨⟨x27, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x27, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x27, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x27, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x27, "2/e", some 11⟩, [], false⟩,
    ⟨⟨x27, "2/f", some 12⟩, [], false⟩,
    ⟨⟨x27, "2/g", some 13⟩, [], false⟩,
    ⟨⟨x27, "2/h", some 14⟩, [], false⟩,
    ⟨⟨x27, "2/i", some 15⟩, [], false⟩,
    ⟨⟨x27, "2/j", some 16⟩, [], false⟩,
    ⟨⟨x27, "2/k", some 17⟩, [], false⟩,
    ⟨⟨x27, "2/l", some 18⟩, [], false⟩,
    ⟨⟨x27, "2/m", some 19⟩, [], false⟩,
    ⟨⟨x27, "2/n", some 20⟩, [], false⟩,
    ⟨⟨x27, "2/o", some 21⟩, [], false⟩,
    ⟨⟨x27, "3", some 22⟩, [], false⟩,
    ⟨⟨x27, "3/a", some 23⟩, [], false⟩,
    ⟨⟨x27, "3/a/A", some 24⟩, [], false⟩,
    ⟨⟨x27, "3/a/A/i", some 25⟩, [], false⟩,
    ⟨⟨x27, "3/a/A/ii", some 26⟩, [], false⟩,
    ⟨⟨x27, "3/a/A/iii", some 27⟩, [], false⟩,
    ⟨⟨x27, "3/a/A/iv", some 28⟩, [], false⟩,
    ⟨⟨x27, "3/a/A/v", some 29⟩, [], false⟩,
    ⟨⟨x27, "3/a/B", some 30⟩, [], false⟩,
    ⟨⟨x27, "3/a/C", some 31⟩, [], false⟩,
    ⟨⟨x27, "3/b", some 32⟩, [], false⟩,
    ⟨⟨x27, "3/b/A", some 33⟩, [], false⟩,
    ⟨⟨x27, "3/b/A/i", some 34⟩, [], false⟩,
    ⟨⟨x27, "3/b/A/ii", some 35⟩, [], false⟩,
    ⟨⟨x27, "3/b/A/iii", some 36⟩, [], false⟩,
    ⟨⟨x27, "3/b/A/iv", some 37⟩, [], false⟩,
    ⟨⟨x27, "3/b/A/v", some 38⟩, [], false⟩,
    ⟨⟨x27, "3/b/A/vi", some 39⟩, [], false⟩,
    ⟨⟨x27, "3/b/A/vii", some 40⟩, [], false⟩,
    ⟨⟨x27, "3/b/A/viii", some 41⟩, [], false⟩,
    ⟨⟨x27, "3/b/B", some 42⟩, [], false⟩,
    ⟨⟨x27, "4", some 43⟩, [], false⟩,
    ⟨⟨x27, "5", some 44⟩, [], false⟩,
    ⟨⟨x27, "5/a", some 45⟩, [], false⟩,
    ⟨⟨x27, "5/b", some 46⟩, [], false⟩,
    ⟨⟨x27, "6", some 47⟩, [], false⟩,
    ⟨⟨x27, "6/a", some 48⟩, [], false⟩,
    ⟨⟨x27, "6/b", some 49⟩, [], false⟩,
    ⟨⟨x27, "7", some 50⟩, [], false⟩,
    ⟨⟨x27, "8", some 51⟩, [], false⟩,
    ⟨⟨x27, "9", some 52⟩, [], false⟩,
    ⟨⟨x27, "10", some 53⟩, [], false⟩,
    ⟨⟨x27, "11", some 54⟩, [], false⟩,
    ⟨⟨x27, "11/a", some 55⟩, [], false⟩,
    ⟨⟨x27, "11/b", some 56⟩, [], false⟩,
    ⟨⟨x27, "11/c", some 57⟩, [], false⟩,
    ⟨⟨x27, "11/d", some 58⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58]⟩

noncomputable def c_s334_020_0005 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x28, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x28, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x28, "1/a/B/i", some 4⟩, [], false⟩,
    ⟨⟨x28, "1/a/B/i/I", some 5⟩, [], false⟩,
    ⟨⟨x28, "1/a/B/i/II", some 6⟩, [], false⟩,
    ⟨⟨x28, "1/a/B/ii", some 7⟩, [], false⟩,
    ⟨⟨x28, "1/a/B/iii", some 8⟩, [], false⟩,
    ⟨⟨x28, "1/a/B/iv", some 9⟩, [], false⟩,
    ⟨⟨x28, "1/a/C", some 10⟩, [], false⟩,
    ⟨⟨x28, "1/a/C/i", some 11⟩, [], false⟩,
    ⟨⟨x28, "1/a/C/ii", some 12⟩, [], false⟩,
    ⟨⟨x28, "1/a/C/iii", some 13⟩, [], false⟩,
    ⟨⟨x28, "1/a/D", some 14⟩, [], false⟩,
    ⟨⟨x28, "1/a/D/i", some 15⟩, [], false⟩,
    ⟨⟨x28, "1/a/D/ii", some 16⟩, [], false⟩,
    ⟨⟨x28, "1/a/D/iii", some 17⟩, [], false⟩,
    ⟨⟨x28, "1/a/D/iv", some 18⟩, [], false⟩,
    ⟨⟨x28, "1/a/D/v", some 19⟩, [], false⟩,
    ⟨⟨x28, "1/a/D/vi", some 20⟩, [], false⟩,
    ⟨⟨x28, "1/a/E", some 21⟩, [], false⟩,
    ⟨⟨x28, "1/a/F", some 22⟩, [], false⟩,
    ⟨⟨x28, "1/b", some 23⟩, [], false⟩,
    ⟨⟨x28, "1/b/A", some 24⟩, [], false⟩,
    ⟨⟨x28, "1/b/B", some 25⟩, [], false⟩,
    ⟨⟨x28, "1/b/C", some 26⟩, [], false⟩,
    ⟨⟨x28, "1/b/D", some 27⟩, [], false⟩,
    ⟨⟨x28, "1/c", some 28⟩, [], false⟩,
    ⟨⟨x28, "1/c/A", some 29⟩, [], false⟩,
    ⟨⟨x28, "1/c/B", some 30⟩, [], false⟩,
    ⟨⟨x28, "1/c/C", some 31⟩, [], false⟩,
    ⟨⟨x28, "2", some 32⟩, [], false⟩,
    ⟨⟨x28, "2/a", some 33⟩, [], false⟩,
    ⟨⟨x28, "2/b", some 34⟩, [], false⟩,
    ⟨⟨x28, "2/c", some 35⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s334_020_0015 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x29, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x29, "2", some 4⟩, [], false⟩,
    ⟨⟨x29, "3", some 5⟩, [], false⟩,
    ⟨⟨x29, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x29, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x29, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x29, "4", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s334_020_0050 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩,
    ⟨⟨x30, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x30, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x30, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x30, "3/d", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s334_020_0055 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩,
    ⟨⟨x31, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s334_030_0001 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩,
    ⟨⟨x32, "3", some 2⟩, [], false⟩,
    ⟨⟨x32, "4", some 3⟩, [], false⟩,
    ⟨⟨x32, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s334_030_0005 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x33, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x33, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x33, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x33, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x33, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x33, "2", some 8⟩, [], false⟩,
    ⟨⟨x33, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x33, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x33, "2/c", some 11⟩, [], false⟩,
    ⟨⟨x33, "2/d", some 12⟩, [], false⟩,
    ⟨⟨x33, "2/e", some 13⟩, [], false⟩,
    ⟨⟨x33, "2/f", some 14⟩, [], false⟩,
    ⟨⟨x33, "2/g", some 15⟩, [], false⟩,
    ⟨⟨x33, "2/h", some 16⟩, [], false⟩,
    ⟨⟨x33, "3", some 17⟩, [], false⟩,
    ⟨⟨x33, "3/a", some 18⟩, [], false⟩,
    ⟨⟨x33, "3/b", some 19⟩, [], false⟩,
    ⟨⟨x33, "3/c", some 20⟩, [], false⟩,
    ⟨⟨x33, "3/d", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s334_040_0001 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩,
    ⟨⟨x34, "3", some 2⟩, [], false⟩,
    ⟨⟨x34, "4", some 3⟩, [], false⟩,
    ⟨⟨x34, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x34, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x34, "5", some 6⟩, [], false⟩,
    ⟨⟨x34, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x34, "5/b", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s334_040_0010 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], false⟩,
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩,
    ⟨⟨x35, "3", some 2⟩, [], false⟩,
    ⟨⟨x35, "4", some 3⟩, [], false⟩,
    ⟨⟨x35, "5", some 4⟩, [], false⟩,
    ⟨⟨x35, "6", some 5⟩, [], false⟩,
    ⟨⟨x35, "7", some 6⟩, [], false⟩,
    ⟨⟨x35, "8", some 7⟩, [], false⟩,
    ⟨⟨x35, "9", some 8⟩, [], false⟩,
    ⟨⟨x35, "10", some 9⟩, [], false⟩,
    ⟨⟨x35, "11", some 10⟩, [], false⟩,
    ⟨⟨x35, "12", some 11⟩, [], false⟩,
    ⟨⟨x35, "13", some 12⟩, [], false⟩,
    ⟨⟨x35, "14", some 13⟩, [], false⟩,
    ⟨⟨x35, "15", some 14⟩, [], false⟩,
    ⟨⟨x35, "16", some 15⟩, [], false⟩,
    ⟨⟨x35, "17", some 16⟩, [], false⟩,
    ⟨⟨x35, "18", some 17⟩, [], false⟩,
    ⟨⟨x35, "19", some 18⟩, [], false⟩,
    ⟨⟨x35, "19/a", some 19⟩, [], false⟩,
    ⟨⟨x35, "19/b", some 20⟩, [], false⟩,
    ⟨⟨x35, "19/c", some 21⟩, [], false⟩,
    ⟨⟨x35, "19/d", some 22⟩, [], false⟩,
    ⟨⟨x35, "19/e", some 23⟩, [], false⟩,
    ⟨⟨x35, "20", some 24⟩, [], false⟩,
    ⟨⟨x35, "21", some 25⟩, [], false⟩,
    ⟨⟨x35, "22", some 26⟩, [], false⟩,
    ⟨⟨x35, "23", some 27⟩, [], false⟩,
    ⟨⟨x35, "24", some 28⟩, [], false⟩,
    ⟨⟨x35, "25", some 29⟩, [], false⟩,
    ⟨⟨x35, "25/a", some 30⟩, [], false⟩,
    ⟨⟨x35, "25/a/A", some 31⟩, [], false⟩,
    ⟨⟨x35, "25/a/B", some 32⟩, [], false⟩,
    ⟨⟨x35, "25/a/B/i", some 33⟩, [], false⟩,
    ⟨⟨x35, "25/a/B/ii", some 34⟩, [], false⟩,
    ⟨⟨x35, "25/a/B/iii", some 35⟩, [], false⟩,
    ⟨⟨x35, "25/a/B/iv", some 36⟩, [], false⟩,
    ⟨⟨x35, "25/a/B/v", some 37⟩, [], false⟩,
    ⟨⟨x35, "25/a/B/vi", some 38⟩, [], false⟩,
    ⟨⟨x35, "25/a/C", some 39⟩, [], false⟩,
    ⟨⟨x35, "25/a/C/i", some 40⟩, [], false⟩,
    ⟨⟨x35, "25/a/C/ii", some 41⟩, [], false⟩,
    ⟨⟨x35, "25/a/C/iii", some 42⟩, [], false⟩,
    ⟨⟨x35, "25/a/C/iv", some 43⟩, [], false⟩,
    ⟨⟨x35, "25/a/C/v", some 44⟩, [], false⟩,
    ⟨⟨x35, "25/a/C/vi", some 45⟩, [], false⟩,
    ⟨⟨x35, "25/b", some 46⟩, [], false⟩,
    ⟨⟨x35, "25/c", some 47⟩, [], false⟩,
    ⟨⟨x35, "25/d", some 48⟩, [], false⟩,
    ⟨⟨x35, "25/e", some 49⟩, [], false⟩,
    ⟨⟨x35, "25/f", some 50⟩, [], false⟩,
    ⟨⟨x35, "25/g", some 51⟩, [], false⟩,
    ⟨⟨x35, "25/h", some 52⟩, [], false⟩,
    ⟨⟨x35, "25/i", some 53⟩, [], false⟩,
    ⟨⟨x35, "25/i/A", some 54⟩, [], false⟩,
    ⟨⟨x35, "25/i/B", some 55⟩, [], false⟩,
    ⟨⟨x35, "25/i/C", some 56⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56]⟩

noncomputable def all : List Coverage := [c_s334_001_0000, c_s334_001_0005, c_s334_001_0012, c_s334_001_0020, c_s334_001_0025, c_s334_001_0028, c_s334_001_0032, c_s334_001_0036, c_s334_001_0045, c_s334_001_0055, c_s334_001_0060, c_s334_010_0005, c_s334_010_0006, c_s334_010_0008, c_s334_010_0009, c_s334_010_0010, c_s334_010_0012, c_s334_010_0015, c_s334_010_0017, c_s334_010_0018, c_s334_010_0025, c_s334_010_0027, c_s334_010_0028, c_s334_010_0029, c_s334_010_0033, c_s334_010_0046, c_s334_010_0047, c_s334_010_0050, c_s334_020_0005, c_s334_020_0015, c_s334_020_0050, c_s334_020_0055, c_s334_030_0001, c_s334_030_0005, c_s334_040_0001, c_s334_040_0010]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s334_001_0000, c_s334_001_0005, c_s334_001_0012, c_s334_001_0020, c_s334_001_0025, c_s334_001_0028, c_s334_001_0032, c_s334_001_0036, c_s334_001_0045, c_s334_001_0055, c_s334_001_0060, c_s334_010_0005, c_s334_010_0006, c_s334_010_0008, c_s334_010_0009, c_s334_010_0010, c_s334_010_0012, c_s334_010_0015, c_s334_010_0017].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s334_010_0018, c_s334_010_0025, c_s334_010_0027, c_s334_010_0028, c_s334_010_0029, c_s334_010_0033, c_s334_010_0046, c_s334_010_0047, c_s334_010_0050, c_s334_020_0005, c_s334_020_0015, c_s334_020_0050, c_s334_020_0055, c_s334_030_0001, c_s334_030_0005].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s334_040_0001, c_s334_040_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T334.N0
