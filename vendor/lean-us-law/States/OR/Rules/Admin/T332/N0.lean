import UsLaw.Kernel.Norm
import States.OR.Admin.T332.S0

namespace States.OR.Rules.Admin.T332.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T332.«s332-010-0002»
noncomputable abbrev x1 : Sec := States.OR.Admin.T332.«s332-010-0004»
noncomputable abbrev x2 : Sec := States.OR.Admin.T332.«s332-010-0006»
noncomputable abbrev x3 : Sec := States.OR.Admin.T332.«s332-015-0000»
noncomputable abbrev x4 : Sec := States.OR.Admin.T332.«s332-015-0025»
noncomputable abbrev x5 : Sec := States.OR.Admin.T332.«s332-015-0030»
noncomputable abbrev x6 : Sec := States.OR.Admin.T332.«s332-015-0040»
noncomputable abbrev x7 : Sec := States.OR.Admin.T332.«s332-015-0050»
noncomputable abbrev x8 : Sec := States.OR.Admin.T332.«s332-015-0080»
noncomputable abbrev x9 : Sec := States.OR.Admin.T332.«s332-020-0000»
noncomputable abbrev x10 : Sec := States.OR.Admin.T332.«s332-020-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T332.«s332-020-0015»
noncomputable abbrev x12 : Sec := States.OR.Admin.T332.«s332-025-0015»
noncomputable abbrev x13 : Sec := States.OR.Admin.T332.«s332-025-0020»
noncomputable abbrev x14 : Sec := States.OR.Admin.T332.«s332-025-0021»
noncomputable abbrev x15 : Sec := States.OR.Admin.T332.«s332-025-0022»
noncomputable abbrev x16 : Sec := States.OR.Admin.T332.«s332-025-0110»
noncomputable abbrev x17 : Sec := States.OR.Admin.T332.«s332-025-0120»
noncomputable abbrev x18 : Sec := States.OR.Admin.T332.«s332-025-0125»
noncomputable abbrev x19 : Sec := States.OR.Admin.T332.«s332-025-0130»
noncomputable abbrev x20 : Sec := States.OR.Admin.T332.«s332-026-0000»
noncomputable abbrev x21 : Sec := States.OR.Admin.T332.«s332-026-0010»
noncomputable abbrev x22 : Sec := States.OR.Admin.T332.«s332-026-0020»
noncomputable abbrev x23 : Sec := States.OR.Admin.T332.«s332-026-0030»
noncomputable abbrev x24 : Sec := States.OR.Admin.T332.«s332-040-0000»

noncomputable def c_s332_010_0002 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s332_010_0004 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s332_010_0006 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s332_015_0000 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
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
    ⟨⟨x3, "13", some 12⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s332_015_0025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s332_015_0030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x5, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x5, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x5, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x5, "2", some 7⟩, [], false⟩,
    ⟨⟨x5, "2/a", some 8⟩, [], false⟩,
    ⟨⟨x5, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x5, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x5, "2/d", some 11⟩, [], false⟩,
    ⟨⟨x5, "3", some 12⟩, [], false⟩,
    ⟨⟨x5, "4", some 13⟩, [], false⟩,
    ⟨⟨x5, "4/a", some 14⟩, [], false⟩,
    ⟨⟨x5, "4/b", some 15⟩, [], false⟩,
    ⟨⟨x5, "4/c", some 16⟩, [], false⟩,
    ⟨⟨x5, "4/d", some 17⟩, [], false⟩,
    ⟨⟨x5, "5", some 18⟩, [], false⟩,
    ⟨⟨x5, "6", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s332_015_0040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s332_015_0050 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s332_015_0080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s332_020_0000 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x9, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x9, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x9, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x9, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x9, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x9, "3", some 8⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 9⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x9, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x9, "3/d", some 12⟩, [], false⟩,
    ⟨⟨x9, "3/e", some 13⟩, [], false⟩,
    ⟨⟨x9, "3/f", some 14⟩, [], false⟩,
    ⟨⟨x9, "4", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s332_020_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x10, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x10, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x10, "3", some 7⟩, [], false⟩,
    ⟨⟨x10, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x10, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x10, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x10, "3/d", some 11⟩, [], false⟩,
    ⟨⟨x10, "3/e", some 12⟩, [], false⟩,
    ⟨⟨x10, "4", some 13⟩, [], false⟩,
    ⟨⟨x10, "5", some 14⟩, [], false⟩,
    ⟨⟨x10, "5/a", some 15⟩, [], false⟩,
    ⟨⟨x10, "5/b", some 16⟩, [], false⟩,
    ⟨⟨x10, "5/c", some 17⟩, [], false⟩,
    ⟨⟨x10, "5/d", some 18⟩, [], false⟩,
    ⟨⟨x10, "6", some 19⟩, [], false⟩,
    ⟨⟨x10, "7", some 20⟩, [], false⟩,
    ⟨⟨x10, "8", some 21⟩, [], false⟩,
    ⟨⟨x10, "8/a", some 22⟩, [], false⟩,
    ⟨⟨x10, "8/b", some 23⟩, [], false⟩,
    ⟨⟨x10, "8/c", some 24⟩, [], false⟩,
    ⟨⟨x10, "9", some 25⟩, [], false⟩,
    ⟨⟨x10, "10", some 26⟩, [], false⟩,
    ⟨⟨x10, "10/a", some 27⟩, [], false⟩,
    ⟨⟨x10, "10/b", some 28⟩, [], false⟩,
    ⟨⟨x10, "10/c", some 29⟩, [], false⟩,
    ⟨⟨x10, "11", some 30⟩, [], false⟩,
    ⟨⟨x10, "12", some 31⟩, [], false⟩,
    ⟨⟨x10, "13", some 32⟩, [], false⟩,
    ⟨⟨x10, "14", some 33⟩, [], false⟩,
    ⟨⟨x10, "15", some 34⟩, [], false⟩,
    ⟨⟨x10, "16", some 35⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s332_020_0015 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x11, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x11, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x11, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x11, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x11, "4", some 9⟩, [], false⟩,
    ⟨⟨x11, "5", some 10⟩, [], false⟩,
    ⟨⟨x11, "5/a", some 11⟩, [], false⟩,
    ⟨⟨x11, "5/b", some 12⟩, [], false⟩,
    ⟨⟨x11, "5/c", some 13⟩, [], false⟩,
    ⟨⟨x11, "6", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s332_025_0015 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "5", some 4⟩, [], false⟩,
    ⟨⟨x12, "6", some 5⟩, [], false⟩,
    ⟨⟨x12, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x12, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x12, "6/c", some 8⟩, [], false⟩,
    ⟨⟨x12, "6/d", some 9⟩, [], false⟩,
    ⟨⟨x12, "6/e", some 10⟩, [], false⟩,
    ⟨⟨x12, "6/f", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s332_025_0020 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩,
    ⟨⟨x13, "5", some 4⟩, [], false⟩,
    ⟨⟨x13, "6", some 5⟩, [], false⟩,
    ⟨⟨x13, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x13, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x13, "6/c", some 8⟩, [], false⟩,
    ⟨⟨x13, "6/d", some 9⟩, [], false⟩,
    ⟨⟨x13, "6/e", some 10⟩, [], false⟩,
    ⟨⟨x13, "6/f", some 11⟩, [], false⟩,
    ⟨⟨x13, "6/g", some 12⟩, [], false⟩,
    ⟨⟨x13, "6/h", some 13⟩, [], false⟩,
    ⟨⟨x13, "7", some 14⟩, [], false⟩,
    ⟨⟨x13, "8", some 15⟩, [], false⟩,
    ⟨⟨x13, "9", some 16⟩, [], false⟩,
    ⟨⟨x13, "10", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s332_025_0021 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x14, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x14, "3", some 6⟩, [], false⟩,
    ⟨⟨x14, "4", some 7⟩, [], false⟩,
    ⟨⟨x14, "5", some 8⟩, [], false⟩,
    ⟨⟨x14, "6", some 9⟩, [], false⟩,
    ⟨⟨x14, "7", some 10⟩, [], false⟩,
    ⟨⟨x14, "8", some 11⟩, [], false⟩,
    ⟨⟨x14, "9", some 12⟩, [], false⟩,
    ⟨⟨x14, "9/a", some 13⟩, [], false⟩,
    ⟨⟨x14, "9/b", some 14⟩, [], false⟩,
    ⟨⟨x14, "9/c", some 15⟩, [], false⟩,
    ⟨⟨x14, "9/d", some 16⟩, [], false⟩,
    ⟨⟨x14, "9/e", some 17⟩, [], false⟩,
    ⟨⟨x14, "9/f", some 18⟩, [], false⟩,
    ⟨⟨x14, "10", some 19⟩, [], false⟩,
    ⟨⟨x14, "10/a", some 20⟩, [], false⟩,
    ⟨⟨x14, "10/b", some 21⟩, [], false⟩,
    ⟨⟨x14, "10/c", some 22⟩, [], false⟩,
    ⟨⟨x14, "10/d", some 23⟩, [], false⟩,
    ⟨⟨x14, "10/e", some 24⟩, [], false⟩,
    ⟨⟨x14, "10/f", some 25⟩, [], false⟩,
    ⟨⟨x14, "10/g", some 26⟩, [], false⟩,
    ⟨⟨x14, "10/h", some 27⟩, [], false⟩,
    ⟨⟨x14, "10/i", some 28⟩, [], false⟩,
    ⟨⟨x14, "10/j", some 29⟩, [], false⟩,
    ⟨⟨x14, "10/k", some 30⟩, [], false⟩,
    ⟨⟨x14, "10/l", some 31⟩, [], false⟩,
    ⟨⟨x14, "10/m", some 32⟩, [], false⟩,
    ⟨⟨x14, "10/n", some 33⟩, [], false⟩,
    ⟨⟨x14, "10/o", some 34⟩, [], false⟩,
    ⟨⟨x14, "10/p", some 35⟩, [], false⟩,
    ⟨⟨x14, "10/q", some 36⟩, [], false⟩,
    ⟨⟨x14, "10/r", some 37⟩, [], false⟩,
    ⟨⟨x14, "11", some 38⟩, [], false⟩,
    ⟨⟨x14, "11/a", some 39⟩, [], false⟩,
    ⟨⟨x14, "11/b", some 40⟩, [], false⟩,
    ⟨⟨x14, "11/c", some 41⟩, [], false⟩,
    ⟨⟨x14, "11/d", some 42⟩, [], false⟩,
    ⟨⟨x14, "11/e", some 43⟩, [], false⟩,
    ⟨⟨x14, "11/f", some 44⟩, [], false⟩,
    ⟨⟨x14, "11/g", some 45⟩, [], false⟩,
    ⟨⟨x14, "11/h", some 46⟩, [], false⟩,
    ⟨⟨x14, "11/i", some 47⟩, [], false⟩,
    ⟨⟨x14, "11/j", some 48⟩, [], false⟩,
    ⟨⟨x14, "11/k", some 49⟩, [], false⟩,
    ⟨⟨x14, "11/l", some 50⟩, [], false⟩,
    ⟨⟨x14, "11/m", some 51⟩, [], false⟩,
    ⟨⟨x14, "11/n", some 52⟩, [], false⟩,
    ⟨⟨x14, "11/o", some 53⟩, [], false⟩,
    ⟨⟨x14, "11/p", some 54⟩, [], false⟩,
    ⟨⟨x14, "11/q", some 55⟩, [], false⟩,
    ⟨⟨x14, "11/r", some 56⟩, [], false⟩,
    ⟨⟨x14, "11/s", some 57⟩, [], false⟩,
    ⟨⟨x14, "11/t", some 58⟩, [], false⟩,
    ⟨⟨x14, "11/u", some 59⟩, [], false⟩,
    ⟨⟨x14, "11/v", some 60⟩, [], false⟩,
    ⟨⟨x14, "12", some 61⟩, [], false⟩,
    ⟨⟨x14, "12/a", some 62⟩, [], false⟩,
    ⟨⟨x14, "12/b", some 63⟩, [], false⟩,
    ⟨⟨x14, "12/c", some 64⟩, [], false⟩,
    ⟨⟨x14, "12/d", some 65⟩, [], false⟩,
    ⟨⟨x14, "12/e", some 66⟩, [], false⟩,
    ⟨⟨x14, "12/f", some 67⟩, [], false⟩,
    ⟨⟨x14, "13", some 68⟩, [], false⟩,
    ⟨⟨x14, "13/a", some 69⟩, [], false⟩,
    ⟨⟨x14, "13/b", some 70⟩, [], false⟩,
    ⟨⟨x14, "13/c", some 71⟩, [], false⟩,
    ⟨⟨x14, "13/d", some 72⟩, [], false⟩,
    ⟨⟨x14, "13/e", some 73⟩, [], false⟩,
    ⟨⟨x14, "13/f", some 74⟩, [], false⟩,
    ⟨⟨x14, "13/g", some 75⟩, [], false⟩,
    ⟨⟨x14, "13/h", some 76⟩, [], false⟩,
    ⟨⟨x14, "13/i", some 77⟩, [], false⟩,
    ⟨⟨x14, "13/j", some 78⟩, [], false⟩,
    ⟨⟨x14, "13/k", some 79⟩, [], false⟩,
    ⟨⟨x14, "13/l", some 80⟩, [], false⟩,
    ⟨⟨x14, "14", some 81⟩, [], false⟩,
    ⟨⟨x14, "15", some 82⟩, [], false⟩,
    ⟨⟨x14, "15/a", some 83⟩, [], false⟩,
    ⟨⟨x14, "15/b", some 84⟩, [], false⟩,
    ⟨⟨x14, "15/b/A", some 85⟩, [], false⟩,
    ⟨⟨x14, "15/b/B", some 86⟩, [], false⟩,
    ⟨⟨x14, "15/b/C", some 87⟩, [], false⟩,
    ⟨⟨x14, "15/b/D", some 88⟩, [], false⟩,
    ⟨⟨x14, "15/b/E", some 89⟩, [], false⟩,
    ⟨⟨x14, "16", some 90⟩, [], false⟩,
    ⟨⟨x14, "16/a", some 91⟩, [], false⟩,
    ⟨⟨x14, "16/b", some 92⟩, [], false⟩,
    ⟨⟨x14, "16/c", some 95⟩, [], false⟩,
    ⟨⟨x14, "16/d", some 96⟩, [], false⟩,
    ⟨⟨x14, "16/e", some 97⟩, [], false⟩,
    ⟨⟨x14, "16/f", some 98⟩, [], false⟩,
    ⟨⟨x14, "16/g", some 99⟩, [], false⟩,
    ⟨⟨x14, "16/h", some 100⟩, [], false⟩,
    ⟨⟨x14, "16/i", some 101⟩, [], false⟩,
    ⟨⟨x14, "16/j", some 102⟩, [], false⟩,
    ⟨⟨x14, "16/k", some 103⟩, [], false⟩,
    ⟨⟨x14, "16/l", some 104⟩, [], false⟩,
    ⟨⟨x14, "16/m", some 105⟩, [], false⟩,
    ⟨⟨x14, "16/n", some 106⟩, [], false⟩,
    ⟨⟨x14, "16/o", some 107⟩, [], false⟩,
    ⟨⟨x14, "16/p", some 108⟩, [], false⟩,
    ⟨⟨x14, "16/q", some 109⟩, [], false⟩,
    ⟨⟨x14, "16/r", some 110⟩, [], false⟩,
    ⟨⟨x14, "16/s", some 111⟩, [], false⟩,
    ⟨⟨x14, "16/t", some 112⟩, [], false⟩,
    ⟨⟨x14, "16/u", some 113⟩, [], false⟩,
    ⟨⟨x14, "16/v", some 114⟩, [], false⟩,
    ⟨⟨x14, "16/w", some 115⟩, [], false⟩,
    ⟨⟨x14, "17", some 116⟩, [], false⟩,
    ⟨⟨x14, "17/a", some 117⟩, [], false⟩,
    ⟨⟨x14, "17/b", some 118⟩, [], false⟩,
    ⟨⟨x14, "17/c", some 119⟩, [], false⟩,
    ⟨⟨x14, "17/d", some 120⟩, [], false⟩,
    ⟨⟨x14, "17/e", some 121⟩, [], false⟩,
    ⟨⟨x14, "17/f", some 122⟩, [], false⟩,
    ⟨⟨x14, "17/g", some 123⟩, [], false⟩,
    ⟨⟨x14, "17/h", some 124⟩, [], false⟩,
    ⟨⟨x14, "17/i", some 125⟩, [], false⟩,
    ⟨⟨x14, "17/j", some 126⟩, [], false⟩,
    ⟨⟨x14, "17/k", some 127⟩, [], false⟩,
    ⟨⟨x14, "17/l", some 128⟩, [], false⟩,
    ⟨⟨x14, "17/m", some 129⟩, [], false⟩,
    ⟨⟨x14, "17/n", some 130⟩, [], false⟩,
    ⟨⟨x14, "17/o", some 131⟩, [], false⟩,
    ⟨⟨x14, "17/p", some 132⟩, [], false⟩,
    ⟨⟨x14, "17/q", some 133⟩, [], false⟩,
    ⟨⟨x14, "17/r", some 134⟩, [], false⟩,
    ⟨⟨x14, "17/s", some 135⟩, [], false⟩,
    ⟨⟨x14, "17/t", some 136⟩, [], false⟩,
    ⟨⟨x14, "17/u", some 137⟩, [], false⟩,
    ⟨⟨x14, "17/v", some 138⟩, [], false⟩,
    ⟨⟨x14, "17/w", some 139⟩, [], false⟩,
    ⟨⟨x14, "17/x", some 140⟩, [], false⟩,
    ⟨⟨x14, "17/y", some 141⟩, [], false⟩,
    ⟨⟨x14, "17/z", some 142⟩, [], false⟩,
    ⟨⟨x14, "18", some 143⟩, [], false⟩,
    ⟨⟨x14, "18/a", some 144⟩, [], false⟩,
    ⟨⟨x14, "18/b", some 145⟩, [], false⟩,
    ⟨⟨x14, "19", some 146⟩, [], false⟩,
    ⟨⟨x14, "19/a", some 147⟩, [], false⟩,
    ⟨⟨x14, "19/b", some 148⟩, [], false⟩,
    ⟨⟨x14, "19/c", some 149⟩, [], false⟩,
    ⟨⟨x14, "20", some 150⟩, [], false⟩,
    ⟨⟨x14, "20/a", some 151⟩, [], false⟩,
    ⟨⟨x14, "20/b", some 152⟩, [], false⟩,
    ⟨⟨x14, "20/c", some 153⟩, [], false⟩,
    ⟨⟨x14, "20/d", some 154⟩, [], false⟩,
    ⟨⟨x14, "20/e", some 155⟩, [], false⟩,
    ⟨⟨x14, "20/f", some 156⟩, [], false⟩,
    ⟨⟨x14, "20/g", some 157⟩, [], false⟩,
    ⟨⟨x14, "20/h", some 158⟩, [], false⟩,
    ⟨⟨x14, "20/i", some 159⟩, [], false⟩,
    ⟨⟨x14, "20/j", some 160⟩, [], false⟩,
    ⟨⟨x14, "20/k", some 161⟩, [], false⟩,
    ⟨⟨x14, "20/l", some 162⟩, [], false⟩,
    ⟨⟨x14, "20/m", some 163⟩, [], false⟩,
    ⟨⟨x14, "20/n", some 164⟩, [], false⟩,
    ⟨⟨x14, "20/o", some 165⟩, [], false⟩,
    ⟨⟨x14, "20/p", some 166⟩, [], false⟩,
    ⟨⟨x14, "20/q", some 167⟩, [], false⟩,
    ⟨⟨x14, "21", some 168⟩, [], false⟩,
    ⟨⟨x14, "22", some 169⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75, some 76, some 77, some 78, some 79, some 80, some 81, some 82, some 83, some 84, some 85, some 86, some 87, some 88, some 89, some 90, some 91, some 92, some 95, some 96, some 97, some 98, some 99, some 100, some 101, some 102, some 103, some 104, some 105, some 106, some 107, some 108, some 109, some 110, some 111, some 112, some 113, some 114, some 115, some 116, some 117, some 118, some 119, some 120, some 121, some 122, some 123, some 124, some 125, some 126, some 127, some 128, some 129, some 130, some 131, some 132, some 133, some 134, some 135, some 136, some 137, some 138, some 139, some 140, some 141, some 142, some 143, some 144, some 145, some 146, some 147, some 148, some 149, some 150, some 151, some 152, some 153, some 154, some 155, some 156, some 157, some 158, some 159, some 160, some 161, some 162, some 163, some 164, some 165, some 166, some 167, some 168, some 169]⟩

noncomputable def c_s332_025_0022 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x15, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x15, "3", some 4⟩, [], false⟩,
    ⟨⟨x15, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x15, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x15, "3/b/A", some 7⟩, [], false⟩,
    ⟨⟨x15, "3/b/B", some 8⟩, [], false⟩,
    ⟨⟨x15, "3/b/C", some 9⟩, [], false⟩,
    ⟨⟨x15, "3/b/D", some 10⟩, [], false⟩,
    ⟨⟨x15, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x15, "3/c/A", some 12⟩, [], false⟩,
    ⟨⟨x15, "3/c/B", some 13⟩, [], false⟩,
    ⟨⟨x15, "4", some 14⟩, [], false⟩,
    ⟨⟨x15, "4/a", some 15⟩, [], false⟩,
    ⟨⟨x15, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x15, "4/c", some 17⟩, [], false⟩,
    ⟨⟨x15, "4/c/A", some 18⟩, [], false⟩,
    ⟨⟨x15, "4/c/B", some 19⟩, [], false⟩,
    ⟨⟨x15, "4/c/C", some 20⟩, [], false⟩,
    ⟨⟨x15, "5", some 21⟩, [], false⟩,
    ⟨⟨x15, "6", some 22⟩, [], false⟩,
    ⟨⟨x15, "6/a", some 23⟩, [], false⟩,
    ⟨⟨x15, "6/b", some 24⟩, [], false⟩,
    ⟨⟨x15, "7", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s332_025_0110 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x16, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x16, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x16, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x16, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x16, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x16, "2/i", some 10⟩, [], false⟩,
    ⟨⟨x16, "2/j", some 11⟩, [], false⟩,
    ⟨⟨x16, "2/k", some 12⟩, [], false⟩,
    ⟨⟨x16, "3", some 13⟩, [], false⟩,
    ⟨⟨x16, "4", some 14⟩, [], false⟩,
    ⟨⟨x16, "5", some 15⟩, [], false⟩,
    ⟨⟨x16, "6", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s332_025_0120 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x17, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x17, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x17, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x17, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x17, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x17, "4", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s332_025_0125 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x18, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x18, "3", some 4⟩, [], false⟩,
    ⟨⟨x18, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x18, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x18, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x18, "3/d", some 8⟩, [], false⟩,
    ⟨⟨x18, "3/e", some 9⟩, [], false⟩,
    ⟨⟨x18, "3/f", some 10⟩, [], false⟩,
    ⟨⟨x18, "3/g", some 11⟩, [], false⟩,
    ⟨⟨x18, "3/h", some 12⟩, [], false⟩,
    ⟨⟨x18, "4", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s332_025_0130 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x19, "2", some 4⟩, [], false⟩,
    ⟨⟨x19, "3", some 5⟩, [], false⟩,
    ⟨⟨x19, "4", some 6⟩, [], false⟩,
    ⟨⟨x19, "4/a", some 7⟩, [], false⟩,
    ⟨⟨x19, "4/b", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s332_026_0000 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩,
    ⟨⟨x20, "4", some 3⟩, [], false⟩,
    ⟨⟨x20, "5", some 4⟩, [], false⟩,
    ⟨⟨x20, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x20, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x20, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x20, "6", some 8⟩, [], false⟩,
    ⟨⟨x20, "7", some 9⟩, [], false⟩,
    ⟨⟨x20, "8", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s332_026_0010 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩,
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x21, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x21, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x21, "2", some 4⟩, [], false⟩,
    ⟨⟨x21, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x21, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x21, "3", some 7⟩, [], false⟩,
    ⟨⟨x21, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x21, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x21, "4", some 10⟩, [], false⟩,
    ⟨⟨x21, "5", some 11⟩, [], false⟩,
    ⟨⟨x21, "6", some 12⟩, [], false⟩,
    ⟨⟨x21, "6/a", some 13⟩, [], false⟩,
    ⟨⟨x21, "6/b", some 14⟩, [], false⟩,
    ⟨⟨x21, "6/c", some 15⟩, [], false⟩,
    ⟨⟨x21, "6/d", some 16⟩, [], false⟩,
    ⟨⟨x21, "7", some 17⟩, [], false⟩,
    ⟨⟨x21, "8", some 18⟩, [], false⟩,
    ⟨⟨x21, "8/a", some 19⟩, [], false⟩,
    ⟨⟨x21, "8/b", some 20⟩, [], false⟩,
    ⟨⟨x21, "8/c", some 21⟩, [], false⟩,
    ⟨⟨x21, "8/d", some 22⟩, [], false⟩,
    ⟨⟨x21, "9", some 23⟩, [], false⟩,
    ⟨⟨x21, "10", some 24⟩, [], false⟩,
    ⟨⟨x21, "11", some 25⟩, [], false⟩,
    ⟨⟨x21, "11/a", some 26⟩, [], false⟩,
    ⟨⟨x21, "11/b", some 27⟩, [], false⟩,
    ⟨⟨x21, "11/c", some 28⟩, [], false⟩,
    ⟨⟨x21, "11/d", some 29⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s332_026_0020 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩,
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "3", some 2⟩, [], false⟩,
    ⟨⟨x22, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x22, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x22, "4", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s332_026_0030 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], false⟩,
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "2", some 3⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x23, "3", some 6⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x23, "4", some 10⟩, [], false⟩,
    ⟨⟨x23, "5", some 11⟩, [], false⟩,
    ⟨⟨x23, "5/a", some 12⟩, [], false⟩,
    ⟨⟨x23, "5/b", some 13⟩, [], false⟩,
    ⟨⟨x23, "5/c", some 14⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s332_040_0000 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x24, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x24, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x24, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x24, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x24, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x24, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x24, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x24, "2/f/A", some 10⟩, [], false⟩,
    ⟨⟨x24, "2/f/B", some 11⟩, [], false⟩,
    ⟨⟨x24, "2/f/C", some 12⟩, [], false⟩,
    ⟨⟨x24, "2/f/D", some 13⟩, [], false⟩,
    ⟨⟨x24, "2/f/E", some 14⟩, [], false⟩,
    ⟨⟨x24, "3", some 15⟩, [], false⟩,
    ⟨⟨x24, "4", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def all : List Coverage := [c_s332_010_0002, c_s332_010_0004, c_s332_010_0006, c_s332_015_0000, c_s332_015_0025, c_s332_015_0030, c_s332_015_0040, c_s332_015_0050, c_s332_015_0080, c_s332_020_0000, c_s332_020_0010, c_s332_020_0015, c_s332_025_0015, c_s332_025_0020, c_s332_025_0021, c_s332_025_0022, c_s332_025_0110, c_s332_025_0120, c_s332_025_0125, c_s332_025_0130, c_s332_026_0000, c_s332_026_0010, c_s332_026_0020, c_s332_026_0030, c_s332_040_0000]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s332_010_0002, c_s332_010_0004, c_s332_010_0006, c_s332_015_0000, c_s332_015_0025, c_s332_015_0030, c_s332_015_0040, c_s332_015_0050, c_s332_015_0080, c_s332_020_0000, c_s332_020_0010, c_s332_020_0015, c_s332_025_0015, c_s332_025_0020, c_s332_025_0021].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s332_025_0022, c_s332_025_0110, c_s332_025_0120, c_s332_025_0125, c_s332_025_0130, c_s332_026_0000, c_s332_026_0010, c_s332_026_0020, c_s332_026_0030, c_s332_040_0000].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T332.N0
