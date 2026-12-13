import UsLaw.Kernel.Norm
import States.OR.Admin.T945.S0

namespace States.OR.Rules.Admin.T945.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T945.«s945-001-0002»
noncomputable abbrev x1 : Sec := States.OR.Admin.T945.«s945-001-0006»
noncomputable abbrev x2 : Sec := States.OR.Admin.T945.«s945-020-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T945.«s945-020-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T945.«s945-020-0025»
noncomputable abbrev x5 : Sec := States.OR.Admin.T945.«s945-020-0030»
noncomputable abbrev x6 : Sec := States.OR.Admin.T945.«s945-020-0040»
noncomputable abbrev x7 : Sec := States.OR.Admin.T945.«s945-030-0010»
noncomputable abbrev x8 : Sec := States.OR.Admin.T945.«s945-030-0030»
noncomputable abbrev x9 : Sec := States.OR.Admin.T945.«s945-030-0040»
noncomputable abbrev x10 : Sec := States.OR.Admin.T945.«s945-030-0045»
noncomputable abbrev x11 : Sec := States.OR.Admin.T945.«s945-040-0020»
noncomputable abbrev x12 : Sec := States.OR.Admin.T945.«s945-040-0030»
noncomputable abbrev x13 : Sec := States.OR.Admin.T945.«s945-040-0040»
noncomputable abbrev x14 : Sec := States.OR.Admin.T945.«s945-040-0050»
noncomputable abbrev x15 : Sec := States.OR.Admin.T945.«s945-040-0160»

noncomputable def c_s945_001_0002 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩,
    ⟨⟨x0, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x0, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x0, "6", some 7⟩, [], false⟩,
    ⟨⟨x0, "7", some 8⟩, [], false⟩,
    ⟨⟨x0, "8", some 9⟩, [], false⟩,
    ⟨⟨x0, "9", some 10⟩, [], false⟩,
    ⟨⟨x0, "10", some 11⟩, [], false⟩,
    ⟨⟨x0, "11", some 12⟩, [], false⟩,
    ⟨⟨x0, "12", some 13⟩, [], false⟩,
    ⟨⟨x0, "13", some 14⟩, [], false⟩,
    ⟨⟨x0, "14", some 15⟩, [], false⟩,
    ⟨⟨x0, "15", some 16⟩, [], false⟩,
    ⟨⟨x0, "16", some 17⟩, [], false⟩,
    ⟨⟨x0, "17", some 18⟩, [], false⟩,
    ⟨⟨x0, "18", some 19⟩, [], false⟩,
    ⟨⟨x0, "19", some 20⟩, [], false⟩,
    ⟨⟨x0, "19/a", some 21⟩, [], false⟩,
    ⟨⟨x0, "19/b", some 22⟩, [], false⟩,
    ⟨⟨x0, "20", some 23⟩, [], false⟩,
    ⟨⟨x0, "21", some 24⟩, [], false⟩,
    ⟨⟨x0, "22", some 25⟩, [], false⟩,
    ⟨⟨x0, "23", some 26⟩, [], false⟩,
    ⟨⟨x0, "24", some 27⟩, [], false⟩,
    ⟨⟨x0, "25", some 28⟩, [], false⟩,
    ⟨⟨x0, "26", some 29⟩, [], false⟩,
    ⟨⟨x0, "27", some 30⟩, [], false⟩,
    ⟨⟨x0, "28", some 31⟩, [], false⟩,
    ⟨⟨x0, "29", some 32⟩, [], false⟩,
    ⟨⟨x0, "30", some 33⟩, [], false⟩,
    ⟨⟨x0, "31", some 34⟩, [], false⟩,
    ⟨⟨x0, "32", some 35⟩, [], false⟩,
    ⟨⟨x0, "33", some 36⟩, [], false⟩,
    ⟨⟨x0, "34", some 37⟩, [], false⟩,
    ⟨⟨x0, "35", some 38⟩, [], false⟩,
    ⟨⟨x0, "36", some 39⟩, [], false⟩,
    ⟨⟨x0, "37", some 40⟩, [], false⟩,
    ⟨⟨x0, "38", some 41⟩, [], false⟩,
    ⟨⟨x0, "39", some 42⟩, [], false⟩,
    ⟨⟨x0, "40", some 43⟩, [], false⟩,
    ⟨⟨x0, "41", some 44⟩, [], false⟩,
    ⟨⟨x0, "42", some 45⟩, [], false⟩,
    ⟨⟨x0, "43", some 46⟩, [], false⟩,
    ⟨⟨x0, "44", some 47⟩, [], false⟩,
    ⟨⟨x0, "45", some 48⟩, [], false⟩,
    ⟨⟨x0, "46", some 49⟩, [], false⟩,
    ⟨⟨x0, "47", some 50⟩, [], false⟩,
    ⟨⟨x0, "48", some 51⟩, [], false⟩,
    ⟨⟨x0, "49", some 52⟩, [], false⟩,
    ⟨⟨x0, "50", some 53⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53]⟩

noncomputable def c_s945_001_0006 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x1, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x1, "1/f", some 5⟩, [], false⟩,
    ⟨⟨x1, "2", some 6⟩, [], false⟩,
    ⟨⟨x1, "3", some 7⟩, [], false⟩,
    ⟨⟨x1, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x1, "3/a/A", some 9⟩, [], false⟩,
    ⟨⟨x1, "3/a/B", some 10⟩, [], false⟩,
    ⟨⟨x1, "3/a/C", some 11⟩, [], false⟩,
    ⟨⟨x1, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x1, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x1, "4", some 14⟩, [], false⟩,
    ⟨⟨x1, "4/a", some 15⟩, [], false⟩,
    ⟨⟨x1, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x1, "4/c", some 17⟩, [], false⟩,
    ⟨⟨x1, "4/d", some 18⟩, [], false⟩,
    ⟨⟨x1, "5", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s945_020_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s945_020_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x3, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x3, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x3, "3/c/A", some 6⟩, [], false⟩,
    ⟨⟨x3, "3/c/B", some 7⟩, [], false⟩,
    ⟨⟨x3, "3/c/C", some 8⟩, [], false⟩,
    ⟨⟨x3, "3/c/D", some 9⟩, [], false⟩,
    ⟨⟨x3, "3/c/E", some 10⟩, [], false⟩,
    ⟨⟨x3, "3/c/F", some 11⟩, [], false⟩,
    ⟨⟨x3, "3/c/G", some 12⟩, [], false⟩,
    ⟨⟨x3, "3/c/H", some 13⟩, [], false⟩,
    ⟨⟨x3, "3/c/I", some 14⟩, [], false⟩,
    ⟨⟨x3, "4", some 15⟩, [], false⟩,
    ⟨⟨x3, "4/a", some 16⟩, [], false⟩,
    ⟨⟨x3, "4/b", some 17⟩, [], false⟩,
    ⟨⟨x3, "4/b/A", some 18⟩, [], false⟩,
    ⟨⟨x3, "4/b/B", some 19⟩, [], false⟩,
    ⟨⟨x3, "4/b/C", some 20⟩, [], false⟩,
    ⟨⟨x3, "4/b/D", some 21⟩, [], false⟩,
    ⟨⟨x3, "5", some 22⟩, [], false⟩,
    ⟨⟨x3, "6", some 23⟩, [], false⟩,
    ⟨⟨x3, "6/A", some 24⟩, [], false⟩,
    ⟨⟨x3, "6/B", some 25⟩, [], false⟩,
    ⟨⟨x3, "6/C", some 26⟩, [], false⟩,
    ⟨⟨x3, "6/D", some 27⟩, [], false⟩,
    ⟨⟨x3, "7", some 28⟩, [], false⟩,
    ⟨⟨x3, "8", some 29⟩, [], false⟩,
    ⟨⟨x3, "8/a", some 30⟩, [], false⟩,
    ⟨⟨x3, "8/b", some 31⟩, [], false⟩,
    ⟨⟨x3, "8/b/A", some 32⟩, [], false⟩,
    ⟨⟨x3, "8/b/B", some 33⟩, [], false⟩,
    ⟨⟨x3, "9", some 34⟩, [], false⟩,
    ⟨⟨x3, "10", some 35⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s945_020_0025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x4, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x4, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x4, "3", some 7⟩, [], false⟩,
    ⟨⟨x4, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x4, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x4, "4/c", some 11⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11]⟩

noncomputable def c_s945_020_0030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s945_020_0040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x6, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s945_030_0010 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s945_030_0030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "2", some 3⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x8, "3", some 6⟩, [], false⟩,
    ⟨⟨x8, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x8, "4", some 9⟩, [], false⟩,
    ⟨⟨x8, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x8, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x8, "5", some 12⟩, [], false⟩,
    ⟨⟨x8, "5/a", some 13⟩, [], false⟩,
    ⟨⟨x8, "5/b", some 14⟩, [], false⟩,
    ⟨⟨x8, "6", some 15⟩, [], false⟩,
    ⟨⟨x8, "6/a", some 16⟩, [], false⟩,
    ⟨⟨x8, "6/b", some 17⟩, [], false⟩,
    ⟨⟨x8, "7", some 18⟩, [], false⟩,
    ⟨⟨x8, "7/a", some 19⟩, [], false⟩,
    ⟨⟨x8, "7/b", some 20⟩, [], false⟩,
    ⟨⟨x8, "8", some 21⟩, [], false⟩,
    ⟨⟨x8, "8/a", some 22⟩, [], false⟩,
    ⟨⟨x8, "8/b", some 23⟩, [], false⟩,
    ⟨⟨x8, "9", some 24⟩, [], false⟩,
    ⟨⟨x8, "9/a", some 25⟩, [], false⟩,
    ⟨⟨x8, "9/b", some 26⟩, [], false⟩,
    ⟨⟨x8, "10", some 27⟩, [], false⟩,
    ⟨⟨x8, "10/a", some 28⟩, [], false⟩,
    ⟨⟨x8, "10/b", some 29⟩, [], false⟩,
    ⟨⟨x8, "11", some 30⟩, [], false⟩,
    ⟨⟨x8, "11/a", some 31⟩, [], false⟩,
    ⟨⟨x8, "11/b", some 32⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s945_030_0040 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x9, "4", some 5⟩, [], false⟩,
    ⟨⟨x9, "5", some 6⟩, [], false⟩,
    ⟨⟨x9, "6", some 7⟩, [], false⟩,
    ⟨⟨x9, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x9, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x9, "6/c", some 10⟩, [], false⟩,
    ⟨⟨x9, "7", some 11⟩, [], false⟩,
    ⟨⟨x9, "7/a", some 12⟩, [], false⟩,
    ⟨⟨x9, "7/b", some 13⟩, [], false⟩,
    ⟨⟨x9, "8", some 14⟩, [], false⟩,
    ⟨⟨x9, "9", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s945_030_0045 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s945_040_0020 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x11, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x11, "2", some 4⟩, [], false⟩,
    ⟨⟨x11, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x11, "2/b/A", some 7⟩, [], false⟩,
    ⟨⟨x11, "2/b/B", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s945_040_0030 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x12, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x12, "2", some 4⟩, [], false⟩,
    ⟨⟨x12, "3", some 5⟩, [], false⟩,
    ⟨⟨x12, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s945_040_0040 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/A", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/B", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/B/b", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/B/b/A", some 4⟩, [], false⟩,
    ⟨⟨x13, "1/B/b/B", some 5⟩, [], false⟩,
    ⟨⟨x13, "1/B/b/C", some 6⟩, [], false⟩,
    ⟨⟨x13, "1/B/b/D", some 7⟩, [], false⟩,
    ⟨⟨x13, "2", some 8⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x13, "3", some 11⟩, [], false⟩,
    ⟨⟨x13, "4", some 12⟩, [], false⟩,
    ⟨⟨x13, "5", some 13⟩, [], false⟩,
    ⟨⟨x13, "6", some 14⟩, [], false⟩,
    ⟨⟨x13, "6/a", some 15⟩, [], false⟩,
    ⟨⟨x13, "6/b", some 16⟩, [], false⟩,
    ⟨⟨x13, "6/c", some 17⟩, [], false⟩,
    ⟨⟨x13, "6/d", some 18⟩, [], false⟩,
    ⟨⟨x13, "7", some 19⟩, [], false⟩,
    ⟨⟨x13, "7/a", some 20⟩, [], false⟩,
    ⟨⟨x13, "7/b", some 21⟩, [], false⟩,
    ⟨⟨x13, "7/c", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s945_040_0050 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x14, "2", some 3⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x14, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x14, "3", some 8⟩, [], false⟩,
    ⟨⟨x14, "4", some 9⟩, [], false⟩,
    ⟨⟨x14, "5", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s945_040_0160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s945_001_0002, c_s945_001_0006, c_s945_020_0010, c_s945_020_0020, c_s945_020_0025, c_s945_020_0030, c_s945_020_0040, c_s945_030_0010, c_s945_030_0030, c_s945_030_0040, c_s945_030_0045, c_s945_040_0020, c_s945_040_0030, c_s945_040_0040, c_s945_040_0050, c_s945_040_0160]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s945_001_0002, c_s945_001_0006, c_s945_020_0010, c_s945_020_0020, c_s945_020_0025, c_s945_020_0030, c_s945_020_0040, c_s945_030_0010, c_s945_030_0030, c_s945_030_0040, c_s945_030_0045, c_s945_040_0020, c_s945_040_0030, c_s945_040_0040, c_s945_040_0050, c_s945_040_0160].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T945.N0
