import UsLaw.Kernel.Norm
import States.OR.Admin.T732.S0

namespace States.OR.Rules.Admin.T732.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T732.«s732-035-0010»
noncomputable abbrev x1 : Sec := States.OR.Admin.T732.«s732-035-0020»
noncomputable abbrev x2 : Sec := States.OR.Admin.T732.«s732-035-0030»
noncomputable abbrev x3 : Sec := States.OR.Admin.T732.«s732-035-0040»
noncomputable abbrev x4 : Sec := States.OR.Admin.T732.«s732-035-0050»
noncomputable abbrev x5 : Sec := States.OR.Admin.T732.«s732-035-0060»
noncomputable abbrev x6 : Sec := States.OR.Admin.T732.«s732-035-0070»
noncomputable abbrev x7 : Sec := States.OR.Admin.T732.«s732-035-0080»
noncomputable abbrev x8 : Sec := States.OR.Admin.T732.«s732-040-0000»
noncomputable abbrev x9 : Sec := States.OR.Admin.T732.«s732-040-0005»
noncomputable abbrev x10 : Sec := States.OR.Admin.T732.«s732-040-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T732.«s732-040-0015»
noncomputable abbrev x12 : Sec := States.OR.Admin.T732.«s732-040-0020»
noncomputable abbrev x13 : Sec := States.OR.Admin.T732.«s732-040-0025»
noncomputable abbrev x14 : Sec := States.OR.Admin.T732.«s732-040-0030»
noncomputable abbrev x15 : Sec := States.OR.Admin.T732.«s732-040-0035»
noncomputable abbrev x16 : Sec := States.OR.Admin.T732.«s732-040-0040»
noncomputable abbrev x17 : Sec := States.OR.Admin.T732.«s732-040-0050»
noncomputable abbrev x18 : Sec := States.OR.Admin.T732.«s732-040-0055»
noncomputable abbrev x19 : Sec := States.OR.Admin.T732.«s732-042-0000»
noncomputable abbrev x20 : Sec := States.OR.Admin.T732.«s732-042-0003»
noncomputable abbrev x21 : Sec := States.OR.Admin.T732.«s732-042-0005»
noncomputable abbrev x22 : Sec := States.OR.Admin.T732.«s732-042-0010»
noncomputable abbrev x23 : Sec := States.OR.Admin.T732.«s732-042-0015»
noncomputable abbrev x24 : Sec := States.OR.Admin.T732.«s732-042-0020»
noncomputable abbrev x25 : Sec := States.OR.Admin.T732.«s732-042-0025»
noncomputable abbrev x26 : Sec := States.OR.Admin.T732.«s732-042-0030»
noncomputable abbrev x27 : Sec := States.OR.Admin.T732.«s732-042-0035»
noncomputable abbrev x28 : Sec := States.OR.Admin.T732.«s732-042-0040»
noncomputable abbrev x29 : Sec := States.OR.Admin.T732.«s732-042-0045»
noncomputable abbrev x30 : Sec := States.OR.Admin.T732.«s732-042-0055»
noncomputable abbrev x31 : Sec := States.OR.Admin.T732.«s732-044-0000»
noncomputable abbrev x32 : Sec := States.OR.Admin.T732.«s732-044-0005»
noncomputable abbrev x33 : Sec := States.OR.Admin.T732.«s732-044-0010»
noncomputable abbrev x34 : Sec := States.OR.Admin.T732.«s732-044-0015»
noncomputable abbrev x35 : Sec := States.OR.Admin.T732.«s732-044-0020»
noncomputable abbrev x36 : Sec := States.OR.Admin.T732.«s732-044-0025»
noncomputable abbrev x37 : Sec := States.OR.Admin.T732.«s732-044-0030»
noncomputable abbrev x38 : Sec := States.OR.Admin.T732.«s732-044-0035»
noncomputable abbrev x39 : Sec := States.OR.Admin.T732.«s732-044-0040»
noncomputable abbrev x40 : Sec := States.OR.Admin.T732.«s732-044-0045»
noncomputable abbrev x41 : Sec := States.OR.Admin.T732.«s732-044-0050»

noncomputable def c_s732_035_0010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s732_035_0020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "5", some 4⟩, [], false⟩,
    ⟨⟨x1, "6", some 5⟩, [], false⟩,
    ⟨⟨x1, "7", some 6⟩, [], false⟩,
    ⟨⟨x1, "8", some 7⟩, [], false⟩,
    ⟨⟨x1, "9", some 8⟩, [], false⟩,
    ⟨⟨x1, "10", some 9⟩, [], false⟩,
    ⟨⟨x1, "11", some 10⟩, [], false⟩,
    ⟨⟨x1, "12", some 11⟩, [], false⟩,
    ⟨⟨x1, "13", some 12⟩, [], false⟩,
    ⟨⟨x1, "14", some 13⟩, [], false⟩,
    ⟨⟨x1, "15", some 14⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s732_035_0030 : Coverage :=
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

noncomputable def c_s732_035_0040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s732_035_0050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s732_035_0060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x5, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x5, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x5, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x5, "4", some 7⟩, [], false⟩,
    ⟨⟨x5, "4/a", some 8⟩, [], false⟩,
    ⟨⟨x5, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x5, "5", some 10⟩, [], false⟩,
    ⟨⟨x5, "5/a", some 11⟩, [], false⟩,
    ⟨⟨x5, "5/b", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s732_035_0070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s732_035_0080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x7, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x7, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x7, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x7, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x7, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x7, "3/h", some 10⟩, [], false⟩,
    ⟨⟨x7, "4", some 11⟩, [], false⟩,
    ⟨⟨x7, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x7, "4/b", some 13⟩, [], false⟩,
    ⟨⟨x7, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x7, "5", some 15⟩, [], false⟩,
    ⟨⟨x7, "5/a", some 16⟩, [], false⟩,
    ⟨⟨x7, "5/b", some 17⟩, [], false⟩,
    ⟨⟨x7, "5/c", some 18⟩, [], false⟩,
    ⟨⟨x7, "5/d", some 19⟩, [], false⟩,
    ⟨⟨x7, "5/e", some 20⟩, [], false⟩,
    ⟨⟨x7, "6", some 21⟩, [], false⟩,
    ⟨⟨x7, "7", some 22⟩, [], false⟩,
    ⟨⟨x7, "8", some 23⟩, [], false⟩,
    ⟨⟨x7, "9", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s732_040_0000 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s732_040_0005 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩,
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩,
    ⟨⟨x9, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x9, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x9, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x9, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x9, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x9, "5/e/A", some 10⟩, [], false⟩,
    ⟨⟨x9, "5/e/B", some 11⟩, [], false⟩,
    ⟨⟨x9, "6", some 12⟩, [], false⟩,
    ⟨⟨x9, "7", some 13⟩, [], false⟩,
    ⟨⟨x9, "8", some 14⟩, [], false⟩,
    ⟨⟨x9, "9", some 15⟩, [], false⟩,
    ⟨⟨x9, "10", some 16⟩, [], false⟩,
    ⟨⟨x9, "11", some 17⟩, [], false⟩,
    ⟨⟨x9, "11/a", some 18⟩, [], false⟩,
    ⟨⟨x9, "11/b", some 19⟩, [], false⟩,
    ⟨⟨x9, "12", some 20⟩, [], false⟩,
    ⟨⟨x9, "13", some 21⟩, [], false⟩,
    ⟨⟨x9, "14", some 22⟩, [], false⟩,
    ⟨⟨x9, "15", some 23⟩, [], false⟩,
    ⟨⟨x9, "16", some 24⟩, [], false⟩,
    ⟨⟨x9, "17", some 25⟩, [], false⟩,
    ⟨⟨x9, "18", some 26⟩, [], false⟩,
    ⟨⟨x9, "19", some 27⟩, [], false⟩,
    ⟨⟨x9, "19/a", some 28⟩, [], false⟩,
    ⟨⟨x9, "19/b", some 29⟩, [], false⟩,
    ⟨⟨x9, "19/b/A", some 30⟩, [], false⟩,
    ⟨⟨x9, "19/b/B", some 31⟩, [], false⟩,
    ⟨⟨x9, "19/b/C", some 32⟩, [], false⟩,
    ⟨⟨x9, "19/c", some 33⟩, [], false⟩,
    ⟨⟨x9, "19/d", some 34⟩, [], false⟩,
    ⟨⟨x9, "19/e", some 35⟩, [], false⟩,
    ⟨⟨x9, "20", some 36⟩, [], false⟩,
    ⟨⟨x9, "21", some 37⟩, [], false⟩,
    ⟨⟨x9, "22", some 38⟩, [], false⟩,
    ⟨⟨x9, "23", some 39⟩, [], false⟩,
    ⟨⟨x9, "24", some 40⟩, [], false⟩,
    ⟨⟨x9, "25", some 41⟩, [], false⟩,
    ⟨⟨x9, "26", some 42⟩, [], false⟩,
    ⟨⟨x9, "27", some 43⟩, [], false⟩,
    ⟨⟨x9, "28", some 44⟩, [], false⟩,
    ⟨⟨x9, "29", some 45⟩, [], false⟩,
    ⟨⟨x9, "30", some 46⟩, [], false⟩,
    ⟨⟨x9, "31", some 47⟩, [], false⟩,
    ⟨⟨x9, "32", some 48⟩, [], false⟩,
    ⟨⟨x9, "33", some 49⟩, [], false⟩,
    ⟨⟨x9, "33/a", some 50⟩, [], false⟩,
    ⟨⟨x9, "33/b", some 51⟩, [], false⟩,
    ⟨⟨x9, "34", some 52⟩, [], false⟩,
    ⟨⟨x9, "35", some 53⟩, [], false⟩,
    ⟨⟨x9, "36", some 54⟩, [], false⟩,
    ⟨⟨x9, "37", some 55⟩, [], false⟩,
    ⟨⟨x9, "38", some 56⟩, [], false⟩,
    ⟨⟨x9, "39", some 57⟩, [], false⟩,
    ⟨⟨x9, "40", some 58⟩, [], false⟩,
    ⟨⟨x9, "41", some 59⟩, [], false⟩,
    ⟨⟨x9, "42", some 60⟩, [], false⟩,
    ⟨⟨x9, "43", some 61⟩, [], false⟩,
    ⟨⟨x9, "44", some 62⟩, [], false⟩,
    ⟨⟨x9, "45", some 63⟩, [], false⟩,
    ⟨⟨x9, "46", some 64⟩, [], false⟩,
    ⟨⟨x9, "47", some 65⟩, [], false⟩,
    ⟨⟨x9, "48", some 66⟩, [], false⟩,
    ⟨⟨x9, "49", some 67⟩, [], false⟩,
    ⟨⟨x9, "50", some 68⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68]⟩

noncomputable def c_s732_040_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x10, "3", some 5⟩, [], false⟩,
    ⟨⟨x10, "4", some 6⟩, [], false⟩,
    ⟨⟨x10, "5", some 7⟩, [], false⟩,
    ⟨⟨x10, "5/a", some 8⟩, [], false⟩,
    ⟨⟨x10, "5/b", some 9⟩, [], false⟩,
    ⟨⟨x10, "5/c", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s732_040_0015 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s732_040_0020 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x12, "4/b", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s732_040_0025 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩,
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x13, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x13, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x13, "4", some 6⟩, [], false⟩,
    ⟨⟨x13, "5", some 7⟩, [], false⟩,
    ⟨⟨x13, "6", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s732_040_0030 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x14, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x14, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x14, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x14, "4", some 7⟩, [], false⟩,
    ⟨⟨x14, "5", some 8⟩, [], false⟩,
    ⟨⟨x14, "5/a", some 9⟩, [], false⟩,
    ⟨⟨x14, "5/b", some 10⟩, [], false⟩,
    ⟨⟨x14, "5/c", some 11⟩, [], false⟩,
    ⟨⟨x14, "6", some 12⟩, [], false⟩,
    ⟨⟨x14, "7", some 13⟩, [], false⟩,
    ⟨⟨x14, "8", some 14⟩, [], false⟩,
    ⟨⟨x14, "8/a", some 15⟩, [], false⟩,
    ⟨⟨x14, "8/b", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s732_040_0035 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩,
    ⟨⟨x15, "4", some 3⟩, [], false⟩,
    ⟨⟨x15, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x15, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x15, "5", some 6⟩, [], false⟩,
    ⟨⟨x15, "6", some 7⟩, [], false⟩,
    ⟨⟨x15, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x15, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x15, "6/b/A", some 10⟩, [], false⟩,
    ⟨⟨x15, "6/b/B", some 11⟩, [], false⟩,
    ⟨⟨x15, "6/b/C", some 12⟩, [], false⟩,
    ⟨⟨x15, "6/b/D", some 13⟩, [], false⟩,
    ⟨⟨x15, "6/b/E", some 14⟩, [], false⟩,
    ⟨⟨x15, "6/b/F", some 15⟩, [], false⟩,
    ⟨⟨x15, "6/b/G", some 16⟩, [], false⟩,
    ⟨⟨x15, "6/b/H", some 17⟩, [], false⟩,
    ⟨⟨x15, "6/b/I", some 18⟩, [], false⟩,
    ⟨⟨x15, "6/b/J", some 19⟩, [], false⟩,
    ⟨⟨x15, "6/b/K", some 20⟩, [], false⟩,
    ⟨⟨x15, "6/b/L", some 21⟩, [], false⟩,
    ⟨⟨x15, "6/b/M", some 22⟩, [], false⟩,
    ⟨⟨x15, "6/b/N", some 23⟩, [], false⟩,
    ⟨⟨x15, "6/b/O", some 24⟩, [], false⟩,
    ⟨⟨x15, "6/b/P", some 25⟩, [], false⟩,
    ⟨⟨x15, "6/b/Q", some 26⟩, [], false⟩,
    ⟨⟨x15, "6/b/R", some 27⟩, [], false⟩,
    ⟨⟨x15, "7", some 28⟩, [], false⟩,
    ⟨⟨x15, "7/a", some 29⟩, [], false⟩,
    ⟨⟨x15, "7/b", some 30⟩, [], false⟩,
    ⟨⟨x15, "7/c", some 31⟩, [], false⟩,
    ⟨⟨x15, "7/d", some 32⟩, [], false⟩,
    ⟨⟨x15, "8", some 33⟩, [], false⟩,
    ⟨⟨x15, "9", some 34⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s732_040_0040 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s732_040_0050 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x17, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x17, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x17, "2", some 4⟩, [], false⟩,
    ⟨⟨x17, "3", some 5⟩, [], false⟩,
    ⟨⟨x17, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x17, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x17, "4", some 8⟩, [], false⟩,
    ⟨⟨x17, "5", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s732_040_0055 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x18, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x18, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x18, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x18, "3/d/A", some 7⟩, [], false⟩,
    ⟨⟨x18, "3/d/B", some 8⟩, [], false⟩,
    ⟨⟨x18, "4", some 9⟩, [], false⟩,
    ⟨⟨x18, "5", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s732_042_0000 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s732_042_0003 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x20, "2", some 4⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x20, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x20, "2/d", some 8⟩, [], false⟩,
    ⟨⟨x20, "2/e", some 9⟩, [], false⟩,
    ⟨⟨x20, "2/f", some 10⟩, [], false⟩,
    ⟨⟨x20, "3", some 11⟩, [], false⟩,
    ⟨⟨x20, "4", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s732_042_0005 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "6", some 5⟩, [], false⟩,
    ⟨⟨x21, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s732_042_0010 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x22, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x22, "2", some 4⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x22, "3", some 7⟩, [], false⟩,
    ⟨⟨x22, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x22, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x22, "4", some 10⟩, [], false⟩,
    ⟨⟨x22, "4/a", some 11⟩, [], false⟩,
    ⟨⟨x22, "4/b", some 12⟩, [], false⟩,
    ⟨⟨x22, "4/c", some 13⟩, [], false⟩,
    ⟨⟨x22, "5", some 14⟩, [], false⟩,
    ⟨⟨x22, "5/a", some 15⟩, [], false⟩,
    ⟨⟨x22, "5/a/A", some 16⟩, [], false⟩,
    ⟨⟨x22, "5/a/B", some 17⟩, [], false⟩,
    ⟨⟨x22, "5/a/B/i", some 18⟩, [], false⟩,
    ⟨⟨x22, "5/a/B/ii", some 19⟩, [], false⟩,
    ⟨⟨x22, "5/a/B/iii", some 20⟩, [], false⟩,
    ⟨⟨x22, "5/a/C", some 21⟩, [], false⟩,
    ⟨⟨x22, "5/a/D", some 22⟩, [], false⟩,
    ⟨⟨x22, "5/a/E", some 23⟩, [], false⟩,
    ⟨⟨x22, "5/b", some 24⟩, [], false⟩,
    ⟨⟨x22, "5/b/A", some 25⟩, [], false⟩,
    ⟨⟨x22, "5/b/B", some 26⟩, [], false⟩,
    ⟨⟨x22, "5/c", some 27⟩, [], false⟩,
    ⟨⟨x22, "5/c/A", some 28⟩, [], false⟩,
    ⟨⟨x22, "5/c/A/i", some 29⟩, [], false⟩,
    ⟨⟨x22, "5/c/A/ii", some 30⟩, [], false⟩,
    ⟨⟨x22, "5/c/B", some 31⟩, [], false⟩,
    ⟨⟨x22, "5/c/B/i", some 32⟩, [], false⟩,
    ⟨⟨x22, "5/c/B/ii", some 33⟩, [], false⟩,
    ⟨⟨x22, "6", some 34⟩, [], false⟩,
    ⟨⟨x22, "6/a", some 35⟩, [], false⟩,
    ⟨⟨x22, "6/b", some 36⟩, [], false⟩,
    ⟨⟨x22, "6/c", some 37⟩, [], false⟩,
    ⟨⟨x22, "6/d", some 38⟩, [], false⟩,
    ⟨⟨x22, "6/e", some 39⟩, [], false⟩,
    ⟨⟨x22, "6/f", some 40⟩, [], false⟩,
    ⟨⟨x22, "6/f/A", some 41⟩, [], false⟩,
    ⟨⟨x22, "6/f/B", some 42⟩, [], false⟩,
    ⟨⟨x22, "7", some 43⟩, [], false⟩,
    ⟨⟨x22, "7/a", some 44⟩, [], false⟩,
    ⟨⟨x22, "7/a/A", some 45⟩, [], false⟩,
    ⟨⟨x22, "7/a/B", some 46⟩, [], false⟩,
    ⟨⟨x22, "7/a/C", some 47⟩, [], false⟩,
    ⟨⟨x22, "7/a/D", some 48⟩, [], false⟩,
    ⟨⟨x22, "7/a/E", some 49⟩, [], false⟩,
    ⟨⟨x22, "7/a/F", some 50⟩, [], false⟩,
    ⟨⟨x22, "7/a/G", some 51⟩, [], false⟩,
    ⟨⟨x22, "7/b", some 52⟩, [], false⟩,
    ⟨⟨x22, "7/b/A", some 53⟩, [], false⟩,
    ⟨⟨x22, "7/b/B", some 54⟩, [], false⟩,
    ⟨⟨x22, "7/b/C", some 55⟩, [], false⟩,
    ⟨⟨x22, "7/b/D", some 56⟩, [], false⟩,
    ⟨⟨x22, "7/c", some 57⟩, [], false⟩,
    ⟨⟨x22, "8", some 58⟩, [], false⟩,
    ⟨⟨x22, "9", some 59⟩, [], false⟩,
    ⟨⟨x22, "10", some 60⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60]⟩

noncomputable def c_s732_042_0015 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x23, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x23, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x23, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x23, "2", some 7⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 8⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x23, "2/b/A", some 10⟩, [], false⟩,
    ⟨⟨x23, "2/b/B", some 11⟩, [], false⟩,
    ⟨⟨x23, "2/b/C", some 12⟩, [], false⟩,
    ⟨⟨x23, "2/c", some 13⟩, [], false⟩,
    ⟨⟨x23, "2/c/A", some 14⟩, [], false⟩,
    ⟨⟨x23, "2/c/B", some 15⟩, [], false⟩,
    ⟨⟨x23, "2/c/C", some 16⟩, [], false⟩,
    ⟨⟨x23, "2/c/D", some 17⟩, [], false⟩,
    ⟨⟨x23, "2/c/E", some 18⟩, [], false⟩,
    ⟨⟨x23, "2/c/F", some 19⟩, [], false⟩,
    ⟨⟨x23, "2/c/G", some 20⟩, [], false⟩,
    ⟨⟨x23, "2/c/H", some 21⟩, [], false⟩,
    ⟨⟨x23, "2/c/I", some 22⟩, [], false⟩,
    ⟨⟨x23, "2/d", some 23⟩, [], false⟩,
    ⟨⟨x23, "2/e", some 24⟩, [], false⟩,
    ⟨⟨x23, "2/f", some 25⟩, [], false⟩,
    ⟨⟨x23, "2/g", some 26⟩, [], false⟩,
    ⟨⟨x23, "2/h", some 27⟩, [], false⟩,
    ⟨⟨x23, "2/i", some 28⟩, [], false⟩,
    ⟨⟨x23, "2/j", some 29⟩, [], false⟩,
    ⟨⟨x23, "3", some 30⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 31⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 32⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 33⟩, [], false⟩,
    ⟨⟨x23, "3/d", some 34⟩, [], false⟩,
    ⟨⟨x23, "3/e", some 35⟩, [], false⟩,
    ⟨⟨x23, "3/f", some 36⟩, [], false⟩,
    ⟨⟨x23, "3/g", some 37⟩, [], false⟩,
    ⟨⟨x23, "3/h", some 38⟩, [], false⟩,
    ⟨⟨x23, "3/i", some 39⟩, [], false⟩,
    ⟨⟨x23, "3/j", some 40⟩, [], false⟩,
    ⟨⟨x23, "4", some 41⟩, [], false⟩,
    ⟨⟨x23, "4/a", some 42⟩, [], false⟩,
    ⟨⟨x23, "4/b", some 43⟩, [], false⟩,
    ⟨⟨x23, "4/c", some 44⟩, [], false⟩,
    ⟨⟨x23, "5", some 45⟩, [], false⟩,
    ⟨⟨x23, "5/a", some 46⟩, [], false⟩,
    ⟨⟨x23, "5/b", some 47⟩, [], false⟩,
    ⟨⟨x23, "6", some 48⟩, [], false⟩,
    ⟨⟨x23, "7", some 49⟩, [], false⟩,
    ⟨⟨x23, "7/a", some 50⟩, [], false⟩,
    ⟨⟨x23, "7/b", some 51⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51]⟩

noncomputable def c_s732_042_0020 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "3", some 2⟩, [], false⟩,
    ⟨⟨x24, "4", some 3⟩, [], false⟩,
    ⟨⟨x24, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x24, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x24, "5", some 6⟩, [], false⟩,
    ⟨⟨x24, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x24, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x24, "6", some 9⟩, [], false⟩,
    ⟨⟨x24, "6/a", some 10⟩, [], false⟩,
    ⟨⟨x24, "6/b", some 11⟩, [], false⟩,
    ⟨⟨x24, "6/c", some 12⟩, [], false⟩,
    ⟨⟨x24, "6/d", some 13⟩, [], false⟩,
    ⟨⟨x24, "6/e", some 14⟩, [], false⟩,
    ⟨⟨x24, "6/f", some 15⟩, [], false⟩,
    ⟨⟨x24, "6/g", some 16⟩, [], false⟩,
    ⟨⟨x24, "7", some 17⟩, [], false⟩,
    ⟨⟨x24, "8", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s732_042_0025 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "3", some 2⟩, [], false⟩,
    ⟨⟨x25, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x25, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x25, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x25, "4", some 6⟩, [], false⟩,
    ⟨⟨x25, "5", some 7⟩, [], false⟩,
    ⟨⟨x25, "5/a", some 8⟩, [], false⟩,
    ⟨⟨x25, "5/b", some 9⟩, [], false⟩,
    ⟨⟨x25, "5/c", some 10⟩, [], false⟩,
    ⟨⟨x25, "5/d", some 11⟩, [], false⟩,
    ⟨⟨x25, "5/e", some 12⟩, [], false⟩,
    ⟨⟨x25, "6", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s732_042_0030 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "3", some 2⟩, [], false⟩,
    ⟨⟨x26, "4", some 3⟩, [], false⟩,
    ⟨⟨x26, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s732_042_0035 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩,
    ⟨⟨x27, "4", some 3⟩, [], false⟩,
    ⟨⟨x27, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x27, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x27, "4/c", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s732_042_0040 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x28, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x28, "3", some 4⟩, [], false⟩,
    ⟨⟨x28, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x28, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x28, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x28, "4", some 8⟩, [], false⟩,
    ⟨⟨x28, "5", some 9⟩, [], false⟩,
    ⟨⟨x28, "5/a", some 10⟩, [], false⟩,
    ⟨⟨x28, "5/b", some 11⟩, [], false⟩,
    ⟨⟨x28, "5/c", some 12⟩, [], false⟩,
    ⟨⟨x28, "5/d", some 13⟩, [], false⟩,
    ⟨⟨x28, "5/e", some 14⟩, [], false⟩,
    ⟨⟨x28, "6", some 15⟩, [], false⟩,
    ⟨⟨x28, "6/a", some 16⟩, [], false⟩,
    ⟨⟨x28, "6/b", some 17⟩, [], false⟩,
    ⟨⟨x28, "6/c", some 18⟩, [], false⟩,
    ⟨⟨x28, "6/d", some 19⟩, [], false⟩,
    ⟨⟨x28, "6/e", some 20⟩, [], false⟩,
    ⟨⟨x28, "6/f", some 21⟩, [], false⟩,
    ⟨⟨x28, "6/f/A", some 22⟩, [], false⟩,
    ⟨⟨x28, "6/f/B", some 23⟩, [], false⟩,
    ⟨⟨x28, "7", some 24⟩, [], false⟩,
    ⟨⟨x28, "8", some 25⟩, [], false⟩,
    ⟨⟨x28, "9", some 26⟩, [], false⟩,
    ⟨⟨x28, "9/a", some 27⟩, [], false⟩,
    ⟨⟨x28, "9/b", some 28⟩, [], false⟩,
    ⟨⟨x28, "10", some 29⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s732_042_0045 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "3", some 2⟩, [], false⟩,
    ⟨⟨x29, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x29, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x29, "4", some 5⟩, [], false⟩,
    ⟨⟨x29, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x29, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x29, "5", some 8⟩, [], false⟩,
    ⟨⟨x29, "6", some 9⟩, [], false⟩,
    ⟨⟨x29, "7", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s732_042_0055 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x30, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x30, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x30, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x30, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x30, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x30, "3", some 8⟩, [], false⟩,
    ⟨⟨x30, "3/a", some 9⟩, [], false⟩,
    ⟨⟨x30, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x30, "4", some 11⟩, [], false⟩,
    ⟨⟨x30, "5", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s732_044_0000 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s732_044_0005 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩,
    ⟨⟨x32, "3", some 2⟩, [], false⟩,
    ⟨⟨x32, "4", some 3⟩, [], false⟩,
    ⟨⟨x32, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x32, "4/a/A", some 5⟩, [], false⟩,
    ⟨⟨x32, "4/a/B", some 6⟩, [], false⟩,
    ⟨⟨x32, "4/a/C", some 7⟩, [], false⟩,
    ⟨⟨x32, "4/a/D", some 8⟩, [], false⟩,
    ⟨⟨x32, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x32, "4/c", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s732_044_0010 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "2", some 1⟩, [], false⟩,
    ⟨⟨x33, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s732_044_0015 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩,
    ⟨⟨x34, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x34, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x34, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x34, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x34, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x34, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x34, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x34, "2/h", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s732_044_0020 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩,
    ⟨⟨x35, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x35, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x35, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x35, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x35, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x35, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x35, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x35, "3", some 9⟩, [], false⟩,
    ⟨⟨x35, "4", some 10⟩, [], false⟩,
    ⟨⟨x35, "5", some 11⟩, [], false⟩,
    ⟨⟨x35, "6", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s732_044_0025 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "3", some 2⟩, [], false⟩,
    ⟨⟨x36, "4", some 3⟩, [], false⟩,
    ⟨⟨x36, "5", some 4⟩, [], false⟩,
    ⟨⟨x36, "6", some 5⟩, [], false⟩,
    ⟨⟨x36, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x36, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x36, "6/c", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s732_044_0030 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x37, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x37, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x37, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x37, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x37, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x37, "1/c/E", some 8⟩, [], false⟩,
    ⟨⟨x37, "1/c/F", some 9⟩, [], false⟩,
    ⟨⟨x37, "1/d", some 10⟩, [], false⟩,
    ⟨⟨x37, "1/e", some 11⟩, [], false⟩,
    ⟨⟨x37, "1/f", some 12⟩, [], false⟩,
    ⟨⟨x37, "2", some 13⟩, [], false⟩,
    ⟨⟨x37, "3", some 14⟩, [], false⟩,
    ⟨⟨x37, "4", some 15⟩, [], false⟩,
    ⟨⟨x37, "5", some 16⟩, [], false⟩,
    ⟨⟨x37, "6", some 17⟩, [], false⟩,
    ⟨⟨x37, "7", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s732_044_0035 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x38, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x38, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x38, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x38, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x38, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x38, "2", some 7⟩, [], false⟩,
    ⟨⟨x38, "3", some 8⟩, [], false⟩,
    ⟨⟨x38, "4", some 9⟩, [], false⟩,
    ⟨⟨x38, "5", some 10⟩, [], false⟩,
    ⟨⟨x38, "6", some 11⟩, [], false⟩,
    ⟨⟨x38, "7", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s732_044_0040 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x39, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s732_044_0045 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x40, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x40, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x40, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x40, "2", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s732_044_0050 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "2", some 1⟩, [], false⟩,
    ⟨⟨x41, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x41, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x41, "3", some 4⟩, [], false⟩,
    ⟨⟨x41, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x41, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x41, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x41, "4", some 8⟩, [], false⟩,
    ⟨⟨x41, "5", some 9⟩, [], false⟩,
    ⟨⟨x41, "5/a", some 10⟩, [], false⟩,
    ⟨⟨x41, "5/b", some 11⟩, [], false⟩,
    ⟨⟨x41, "5/c", some 12⟩, [], false⟩,
    ⟨⟨x41, "5/d", some 13⟩, [], false⟩,
    ⟨⟨x41, "5/e", some 14⟩, [], false⟩,
    ⟨⟨x41, "6", some 15⟩, [], false⟩,
    ⟨⟨x41, "6/a", some 16⟩, [], false⟩,
    ⟨⟨x41, "6/b", some 17⟩, [], false⟩,
    ⟨⟨x41, "6/c", some 18⟩, [], false⟩,
    ⟨⟨x41, "6/d", some 19⟩, [], false⟩,
    ⟨⟨x41, "6/e", some 20⟩, [], false⟩,
    ⟨⟨x41, "6/f", some 21⟩, [], false⟩,
    ⟨⟨x41, "6/f/A", some 22⟩, [], false⟩,
    ⟨⟨x41, "6/f/B", some 23⟩, [], false⟩,
    ⟨⟨x41, "7", some 24⟩, [], false⟩,
    ⟨⟨x41, "8", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def all : List Coverage := [c_s732_035_0010, c_s732_035_0020, c_s732_035_0030, c_s732_035_0040, c_s732_035_0050, c_s732_035_0060, c_s732_035_0070, c_s732_035_0080, c_s732_040_0000, c_s732_040_0005, c_s732_040_0010, c_s732_040_0015, c_s732_040_0020, c_s732_040_0025, c_s732_040_0030, c_s732_040_0035, c_s732_040_0040, c_s732_040_0050, c_s732_040_0055, c_s732_042_0000, c_s732_042_0003, c_s732_042_0005, c_s732_042_0010, c_s732_042_0015, c_s732_042_0020, c_s732_042_0025, c_s732_042_0030, c_s732_042_0035, c_s732_042_0040, c_s732_042_0045, c_s732_042_0055, c_s732_044_0000, c_s732_044_0005, c_s732_044_0010, c_s732_044_0015, c_s732_044_0020, c_s732_044_0025, c_s732_044_0030, c_s732_044_0035, c_s732_044_0040, c_s732_044_0045, c_s732_044_0050]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s732_035_0010, c_s732_035_0020, c_s732_035_0030, c_s732_035_0040, c_s732_035_0050, c_s732_035_0060, c_s732_035_0070, c_s732_035_0080, c_s732_040_0000, c_s732_040_0005, c_s732_040_0010, c_s732_040_0015, c_s732_040_0020, c_s732_040_0025, c_s732_040_0030, c_s732_040_0035, c_s732_040_0040, c_s732_040_0050, c_s732_040_0055, c_s732_042_0000, c_s732_042_0003, c_s732_042_0005, c_s732_042_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s732_042_0015, c_s732_042_0020, c_s732_042_0025, c_s732_042_0030, c_s732_042_0035, c_s732_042_0040, c_s732_042_0045, c_s732_042_0055, c_s732_044_0000, c_s732_044_0005, c_s732_044_0010, c_s732_044_0015, c_s732_044_0020, c_s732_044_0025, c_s732_044_0030, c_s732_044_0035, c_s732_044_0040, c_s732_044_0045, c_s732_044_0050].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T732.N0
