import UsLaw.Kernel.Norm
import States.OR.Admin.T875.S0

namespace States.OR.Rules.Admin.T875.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T875.«s875-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T875.«s875-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T875.«s875-001-0015»
noncomputable abbrev x3 : Sec := States.OR.Admin.T875.«s875-001-0040»
noncomputable abbrev x4 : Sec := States.OR.Admin.T875.«s875-005-0000»
noncomputable abbrev x5 : Sec := States.OR.Admin.T875.«s875-005-0005»
noncomputable abbrev x6 : Sec := States.OR.Admin.T875.«s875-005-0006»
noncomputable abbrev x7 : Sec := States.OR.Admin.T875.«s875-005-0010»
noncomputable abbrev x8 : Sec := States.OR.Admin.T875.«s875-010-0000»
noncomputable abbrev x9 : Sec := States.OR.Admin.T875.«s875-010-0006»
noncomputable abbrev x10 : Sec := States.OR.Admin.T875.«s875-010-0016»
noncomputable abbrev x11 : Sec := States.OR.Admin.T875.«s875-010-0021»
noncomputable abbrev x12 : Sec := States.OR.Admin.T875.«s875-010-0026»
noncomputable abbrev x13 : Sec := States.OR.Admin.T875.«s875-010-0031»
noncomputable abbrev x14 : Sec := States.OR.Admin.T875.«s875-010-0045»
noncomputable abbrev x15 : Sec := States.OR.Admin.T875.«s875-010-0050»
noncomputable abbrev x16 : Sec := States.OR.Admin.T875.«s875-010-0065»
noncomputable abbrev x17 : Sec := States.OR.Admin.T875.«s875-010-0090»
noncomputable abbrev x18 : Sec := States.OR.Admin.T875.«s875-010-0095»
noncomputable abbrev x19 : Sec := States.OR.Admin.T875.«s875-010-0100»
noncomputable abbrev x20 : Sec := States.OR.Admin.T875.«s875-011-0005»
noncomputable abbrev x21 : Sec := States.OR.Admin.T875.«s875-011-0010»
noncomputable abbrev x22 : Sec := States.OR.Admin.T875.«s875-011-0012»
noncomputable abbrev x23 : Sec := States.OR.Admin.T875.«s875-011-0015»
noncomputable abbrev x24 : Sec := States.OR.Admin.T875.«s875-015-0005»
noncomputable abbrev x25 : Sec := States.OR.Admin.T875.«s875-015-0020»
noncomputable abbrev x26 : Sec := States.OR.Admin.T875.«s875-015-0030»
noncomputable abbrev x27 : Sec := States.OR.Admin.T875.«s875-015-0035»
noncomputable abbrev x28 : Sec := States.OR.Admin.T875.«s875-015-0040»
noncomputable abbrev x29 : Sec := States.OR.Admin.T875.«s875-015-0050»
noncomputable abbrev x30 : Sec := States.OR.Admin.T875.«s875-030-0000»
noncomputable abbrev x31 : Sec := States.OR.Admin.T875.«s875-030-0010»
noncomputable abbrev x32 : Sec := States.OR.Admin.T875.«s875-030-0020»
noncomputable abbrev x33 : Sec := States.OR.Admin.T875.«s875-030-0025»
noncomputable abbrev x34 : Sec := States.OR.Admin.T875.«s875-030-0030»
noncomputable abbrev x35 : Sec := States.OR.Admin.T875.«s875-030-0040»
noncomputable abbrev x36 : Sec := States.OR.Admin.T875.«s875-030-0045»
noncomputable abbrev x37 : Sec := States.OR.Admin.T875.«s875-030-0050»
noncomputable abbrev x38 : Sec := States.OR.Admin.T875.«s875-040-0000»
noncomputable abbrev x39 : Sec := States.OR.Admin.T875.«s875-040-0010»

noncomputable def c_s875_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x0, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x0, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x0, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x0, "3/e", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s875_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s875_001_0015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "4", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s875_001_0040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x3, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s875_005_0000 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s875_005_0005 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩,
    ⟨⟨x5, "6", some 5⟩, [], false⟩,
    ⟨⟨x5, "7", some 6⟩, [], false⟩,
    ⟨⟨x5, "8", some 7⟩, [], false⟩,
    ⟨⟨x5, "9", some 8⟩, [], false⟩,
    ⟨⟨x5, "10", some 9⟩, [], false⟩,
    ⟨⟨x5, "11", some 10⟩, [], false⟩,
    ⟨⟨x5, "12", some 11⟩, [], false⟩,
    ⟨⟨x5, "12/a", some 12⟩, [], false⟩,
    ⟨⟨x5, "12/b", some 13⟩, [], false⟩,
    ⟨⟨x5, "13", some 14⟩, [], false⟩,
    ⟨⟨x5, "14", some 15⟩, [], false⟩,
    ⟨⟨x5, "15", some 16⟩, [], false⟩,
    ⟨⟨x5, "16", some 17⟩, [], false⟩,
    ⟨⟨x5, "17", some 18⟩, [], false⟩,
    ⟨⟨x5, "17/a", some 19⟩, [], false⟩,
    ⟨⟨x5, "17/b", some 20⟩, [], false⟩,
    ⟨⟨x5, "17/c", some 21⟩, [], false⟩,
    ⟨⟨x5, "17/d", some 22⟩, [], false⟩,
    ⟨⟨x5, "17/e", some 23⟩, [], false⟩,
    ⟨⟨x5, "17/f", some 24⟩, [], false⟩,
    ⟨⟨x5, "18", some 25⟩, [], false⟩,
    ⟨⟨x5, "19", some 26⟩, [], false⟩,
    ⟨⟨x5, "19/a", some 27⟩, [], false⟩,
    ⟨⟨x5, "19/b", some 28⟩, [], false⟩,
    ⟨⟨x5, "20", some 29⟩, [], false⟩,
    ⟨⟨x5, "20/a", some 30⟩, [], false⟩,
    ⟨⟨x5, "20/b", some 31⟩, [], false⟩,
    ⟨⟨x5, "20/c", some 32⟩, [], false⟩,
    ⟨⟨x5, "21", some 33⟩, [], false⟩,
    ⟨⟨x5, "22", some 34⟩, [], false⟩,
    ⟨⟨x5, "22/a", some 35⟩, [], false⟩,
    ⟨⟨x5, "22/b", some 36⟩, [], false⟩,
    ⟨⟨x5, "22/c", some 37⟩, [], false⟩,
    ⟨⟨x5, "23", some 38⟩, [], false⟩,
    ⟨⟨x5, "24", some 39⟩, [], false⟩,
    ⟨⟨x5, "25", some 40⟩, [], false⟩,
    ⟨⟨x5, "26", some 41⟩, [], false⟩,
    ⟨⟨x5, "26/a", some 42⟩, [], false⟩,
    ⟨⟨x5, "26/b", some 43⟩, [], false⟩,
    ⟨⟨x5, "26/c", some 44⟩, [], false⟩,
    ⟨⟨x5, "27", some 45⟩, [], false⟩,
    ⟨⟨x5, "27/a", some 46⟩, [], false⟩,
    ⟨⟨x5, "27/b", some 47⟩, [], false⟩,
    ⟨⟨x5, "27/c", some 48⟩, [], false⟩,
    ⟨⟨x5, "27/d", some 49⟩, [], false⟩,
    ⟨⟨x5, "27/e", some 50⟩, [], false⟩,
    ⟨⟨x5, "28", some 51⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51]⟩

noncomputable def c_s875_005_0006 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s875_005_0010 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩,
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s875_010_0000 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩,
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "4", some 3⟩, [], false⟩,
    ⟨⟨x8, "5", some 4⟩, [], false⟩,
    ⟨⟨x8, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x8, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x8, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x8, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x8, "5/e", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s875_010_0006 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x9, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x9, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x9, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x9, "3", some 6⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x9, "4", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s875_010_0016 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩,
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s875_010_0021 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s875_010_0026 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩,
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x12, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x12, "4", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s875_010_0031 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x13, "2", some 6⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x13, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x13, "3", some 11⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 12⟩, [], false⟩,
    ⟨⟨x13, "3/b", some 13⟩, [], false⟩,
    ⟨⟨x13, "3/c", some 14⟩, [], false⟩,
    ⟨⟨x13, "3/d", some 15⟩, [], false⟩,
    ⟨⟨x13, "3/e", some 16⟩, [], false⟩,
    ⟨⟨x13, "4", some 17⟩, [], false⟩,
    ⟨⟨x13, "4/a", some 18⟩, [], false⟩,
    ⟨⟨x13, "4/b", some 19⟩, [], false⟩,
    ⟨⟨x13, "4/c", some 20⟩, [], false⟩,
    ⟨⟨x13, "5", some 21⟩, [], false⟩,
    ⟨⟨x13, "6", some 22⟩, [], false⟩,
    ⟨⟨x13, "7", some 23⟩, [], false⟩,
    ⟨⟨x13, "7/a", some 24⟩, [], false⟩,
    ⟨⟨x13, "7/b", some 25⟩, [], false⟩,
    ⟨⟨x13, "7/c", some 26⟩, [], false⟩,
    ⟨⟨x13, "7/d", some 27⟩, [], false⟩,
    ⟨⟨x13, "8", some 28⟩, [], false⟩,
    ⟨⟨x13, "8/a", some 29⟩, [], false⟩,
    ⟨⟨x13, "8/b", some 30⟩, [], false⟩,
    ⟨⟨x13, "8/c", some 31⟩, [], false⟩,
    ⟨⟨x13, "9", some 32⟩, [], false⟩,
    ⟨⟨x13, "10", some 33⟩, [], false⟩,
    ⟨⟨x13, "10/a", some 34⟩, [], false⟩,
    ⟨⟨x13, "10/a/A", some 35⟩, [], false⟩,
    ⟨⟨x13, "10/a/B", some 36⟩, [], false⟩,
    ⟨⟨x13, "10/b", some 37⟩, [], false⟩,
    ⟨⟨x13, "10/b/A", some 38⟩, [], false⟩,
    ⟨⟨x13, "10/b/B", some 39⟩, [], false⟩,
    ⟨⟨x13, "10/b/C", some 40⟩, [], false⟩,
    ⟨⟨x13, "10/c", some 41⟩, [], false⟩,
    ⟨⟨x13, "10/d", some 42⟩, [], false⟩,
    ⟨⟨x13, "10/e", some 43⟩, [], false⟩,
    ⟨⟨x13, "10/e/A", some 44⟩, [], false⟩,
    ⟨⟨x13, "10/e/B", some 45⟩, [], false⟩,
    ⟨⟨x13, "10/e/C", some 46⟩, [], false⟩,
    ⟨⟨x13, "11", some 47⟩, [], false⟩,
    ⟨⟨x13, "11/a", some 48⟩, [], false⟩,
    ⟨⟨x13, "11/b", some 49⟩, [], false⟩,
    ⟨⟨x13, "11/c", some 50⟩, [], false⟩,
    ⟨⟨x13, "11/d", some 51⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51]⟩

noncomputable def c_s875_010_0045 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x14, "3/a/A", some 4⟩, [], false⟩,
    ⟨⟨x14, "3/a/B", some 5⟩, [], false⟩,
    ⟨⟨x14, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x14, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x14, "3/c/A", some 8⟩, [], false⟩,
    ⟨⟨x14, "3/c/B", some 9⟩, [], false⟩,
    ⟨⟨x14, "3/c/C", some 10⟩, [], false⟩,
    ⟨⟨x14, "3/c/D", some 11⟩, [], false⟩,
    ⟨⟨x14, "3/c/E", some 12⟩, [], false⟩,
    ⟨⟨x14, "3/c/F", some 13⟩, [], false⟩,
    ⟨⟨x14, "3/c/G", some 14⟩, [], false⟩,
    ⟨⟨x14, "3/d", some 15⟩, [], false⟩,
    ⟨⟨x14, "3/d/A", some 16⟩, [], false⟩,
    ⟨⟨x14, "3/d/B", some 17⟩, [], false⟩,
    ⟨⟨x14, "3/d/C", some 18⟩, [], false⟩,
    ⟨⟨x14, "3/d/D", some 19⟩, [], false⟩,
    ⟨⟨x14, "3/e", some 20⟩, [], false⟩,
    ⟨⟨x14, "3/e/A", some 21⟩, [], false⟩,
    ⟨⟨x14, "3/e/B", some 22⟩, [], false⟩,
    ⟨⟨x14, "3/e/C", some 23⟩, [], false⟩,
    ⟨⟨x14, "3/e/D", some 24⟩, [], false⟩,
    ⟨⟨x14, "3/e/E", some 25⟩, [], false⟩,
    ⟨⟨x14, "3/f", some 26⟩, [], false⟩,
    ⟨⟨x14, "4", some 27⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s875_010_0050 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩,
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x15, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x15, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x15, "2", some 5⟩, [], false⟩,
    ⟨⟨x15, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x15, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x15, "3", some 8⟩, [], false⟩,
    ⟨⟨x15, "4", some 9⟩, [], false⟩,
    ⟨⟨x15, "5", some 10⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s875_010_0065 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x16, "3", some 5⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x16, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x16, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x16, "3/e", some 10⟩, [], false⟩,
    ⟨⟨x16, "4", some 11⟩, [], false⟩,
    ⟨⟨x16, "5", some 12⟩, [], false⟩,
    ⟨⟨x16, "6", some 13⟩, [], false⟩,
    ⟨⟨x16, "7", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s875_010_0090 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x17, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x17, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x17, "3", some 6⟩, [], false⟩,
    ⟨⟨x17, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x17, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x17, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x17, "3/d", some 10⟩, [], false⟩,
    ⟨⟨x17, "3/e", some 11⟩, [], false⟩,
    ⟨⟨x17, "3/f", some 12⟩, [], false⟩,
    ⟨⟨x17, "3/g", some 13⟩, [], false⟩,
    ⟨⟨x17, "3/h", some 14⟩, [], false⟩,
    ⟨⟨x17, "3/i", some 15⟩, [], false⟩,
    ⟨⟨x17, "4", some 16⟩, [], false⟩,
    ⟨⟨x17, "5", some 17⟩, [], false⟩,
    ⟨⟨x17, "6", some 18⟩, [], false⟩,
    ⟨⟨x17, "7", some 19⟩, [], false⟩,
    ⟨⟨x17, "8", some 20⟩, [], false⟩,
    ⟨⟨x17, "8/a", some 21⟩, [], false⟩,
    ⟨⟨x17, "8/b", some 22⟩, [], false⟩,
    ⟨⟨x17, "9", some 23⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s875_010_0095 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s875_010_0100 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x19, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x19, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x19, "2/b/C", some 6⟩, [], false⟩,
    ⟨⟨x19, "2/b/D", some 7⟩, [], false⟩,
    ⟨⟨x19, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x19, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x19, "3", some 10⟩, [], false⟩,
    ⟨⟨x19, "4", some 11⟩, [], false⟩,
    ⟨⟨x19, "5", some 12⟩, [], false⟩,
    ⟨⟨x19, "6", some 13⟩, [], false⟩,
    ⟨⟨x19, "7", some 14⟩, [], false⟩,
    ⟨⟨x19, "8", some 15⟩, [], false⟩,
    ⟨⟨x19, "8/a", some 16⟩, [], false⟩,
    ⟨⟨x19, "8/b", some 17⟩, [], false⟩,
    ⟨⟨x19, "8/c", some 18⟩, [], false⟩,
    ⟨⟨x19, "8/d", some 19⟩, [], false⟩,
    ⟨⟨x19, "9", some 20⟩, [], false⟩,
    ⟨⟨x19, "10", some 21⟩, [], false⟩,
    ⟨⟨x19, "11", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s875_011_0005 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩,
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s875_011_0010 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩,
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "6", some 5⟩, [], false⟩,
    ⟨⟨x21, "7", some 6⟩, [], false⟩,
    ⟨⟨x21, "8", some 7⟩, [], false⟩,
    ⟨⟨x21, "9", some 8⟩, [], false⟩,
    ⟨⟨x21, "10", some 9⟩, [], false⟩,
    ⟨⟨x21, "11", some 10⟩, [], false⟩,
    ⟨⟨x21, "12", some 11⟩, [], false⟩,
    ⟨⟨x21, "13", some 12⟩, [], false⟩,
    ⟨⟨x21, "14", some 13⟩, [], false⟩,
    ⟨⟨x21, "15", some 14⟩, [], false⟩,
    ⟨⟨x21, "16", some 15⟩, [], false⟩,
    ⟨⟨x21, "17", some 16⟩, [], false⟩,
    ⟨⟨x21, "18", some 17⟩, [], false⟩,
    ⟨⟨x21, "19", some 18⟩, [], false⟩,
    ⟨⟨x21, "20", some 19⟩, [], false⟩,
    ⟨⟨x21, "21", some 20⟩, [], false⟩,
    ⟨⟨x21, "22", some 21⟩, [], false⟩,
    ⟨⟨x21, "23", some 22⟩, [], false⟩,
    ⟨⟨x21, "24", some 23⟩, [], false⟩,
    ⟨⟨x21, "25", some 24⟩, [], false⟩,
    ⟨⟨x21, "26", some 25⟩, [], false⟩,
    ⟨⟨x21, "27", some 26⟩, [], false⟩,
    ⟨⟨x21, "28", some 27⟩, [], false⟩,
    ⟨⟨x21, "29", some 28⟩, [], false⟩,
    ⟨⟨x21, "30", some 29⟩, [], false⟩,
    ⟨⟨x21, "31", some 30⟩, [], false⟩,
    ⟨⟨x21, "32", some 31⟩, [], false⟩,
    ⟨⟨x21, "33", some 32⟩, [], false⟩,
    ⟨⟨x21, "33/a", some 33⟩, [], false⟩,
    ⟨⟨x21, "33/a/A", some 34⟩, [], false⟩,
    ⟨⟨x21, "33/a/B", some 35⟩, [], false⟩,
    ⟨⟨x21, "33/b", some 36⟩, [], false⟩,
    ⟨⟨x21, "33/c", some 37⟩, [], false⟩,
    ⟨⟨x21, "33/d", some 38⟩, [], false⟩,
    ⟨⟨x21, "33/e", some 39⟩, [], false⟩,
    ⟨⟨x21, "33/f", some 40⟩, [], false⟩,
    ⟨⟨x21, "33/g", some 41⟩, [], false⟩,
    ⟨⟨x21, "33/h", some 42⟩, [], false⟩,
    ⟨⟨x21, "33/i", some 43⟩, [], false⟩,
    ⟨⟨x21, "33/j", some 44⟩, [], false⟩,
    ⟨⟨x21, "33/k", some 45⟩, [], false⟩,
    ⟨⟨x21, "33/l", some 46⟩, [], false⟩,
    ⟨⟨x21, "34", some 47⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47]⟩

noncomputable def c_s875_011_0012 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s875_011_0015 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s875_015_0005 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x24, "2", some 3⟩, [], false⟩,
    ⟨⟨x24, "3", some 4⟩, [], false⟩,
    ⟨⟨x24, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x24, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x24, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x24, "3/d", some 8⟩, [], false⟩,
    ⟨⟨x24, "3/e", some 9⟩, [], false⟩,
    ⟨⟨x24, "3/f", some 10⟩, [], false⟩,
    ⟨⟨x24, "3/g", some 11⟩, [], false⟩,
    ⟨⟨x24, "6", some 12⟩, [], false⟩,
    ⟨⟨x24, "6/a", some 13⟩, [], false⟩,
    ⟨⟨x24, "6/b", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 16]⟩

noncomputable def c_s875_015_0020 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩,
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "3", some 2⟩, [], false⟩,
    ⟨⟨x25, "4", some 3⟩, [], false⟩,
    ⟨⟨x25, "5", some 4⟩, [], false⟩,
    ⟨⟨x25, "6", some 5⟩, [], false⟩,
    ⟨⟨x25, "7", some 6⟩, [], false⟩,
    ⟨⟨x25, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x25, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x25, "7/c", some 9⟩, [], false⟩,
    ⟨⟨x25, "7/d", some 10⟩, [], false⟩,
    ⟨⟨x25, "8", some 11⟩, [], false⟩,
    ⟨⟨x25, "9", some 12⟩, [], false⟩,
    ⟨⟨x25, "10", some 13⟩, [], false⟩,
    ⟨⟨x25, "11", some 14⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s875_015_0030 : Coverage :=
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
    ⟨⟨x26, "2", some 8⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x26, "2/c", some 11⟩, [], false⟩,
    ⟨⟨x26, "2/d", some 12⟩, [], false⟩,
    ⟨⟨x26, "2/e", some 13⟩, [], false⟩,
    ⟨⟨x26, "2/f", some 14⟩, [], false⟩,
    ⟨⟨x26, "2/f/A", some 15⟩, [], false⟩,
    ⟨⟨x26, "2/f/B", some 16⟩, [], false⟩,
    ⟨⟨x26, "2/f/C", some 17⟩, [], false⟩,
    ⟨⟨x26, "2/f/D", some 18⟩, [], false⟩,
    ⟨⟨x26, "2/f/E", some 19⟩, [], false⟩,
    ⟨⟨x26, "2/f/F", some 20⟩, [], false⟩,
    ⟨⟨x26, "2/f/G", some 21⟩, [], false⟩,
    ⟨⟨x26, "2/f/H", some 22⟩, [], false⟩,
    ⟨⟨x26, "2/f/I", some 23⟩, [], false⟩,
    ⟨⟨x26, "2/f/J", some 24⟩, [], false⟩,
    ⟨⟨x26, "2/f/K", some 25⟩, [], false⟩,
    ⟨⟨x26, "2/f/L", some 26⟩, [], false⟩,
    ⟨⟨x26, "2/f/M", some 27⟩, [], false⟩,
    ⟨⟨x26, "2/f/N", some 28⟩, [], false⟩,
    ⟨⟨x26, "2/f/O", some 29⟩, [], false⟩,
    ⟨⟨x26, "2/f/P", some 30⟩, [], false⟩,
    ⟨⟨x26, "2/f/Q", some 31⟩, [], false⟩,
    ⟨⟨x26, "2/f/R", some 32⟩, [], false⟩,
    ⟨⟨x26, "2/f/S", some 33⟩, [], false⟩,
    ⟨⟨x26, "2/f/T", some 34⟩, [], false⟩,
    ⟨⟨x26, "2/f/U", some 35⟩, [], false⟩,
    ⟨⟨x26, "2/f/V", some 36⟩, [], false⟩,
    ⟨⟨x26, "2/f/W", some 37⟩, [], false⟩,
    ⟨⟨x26, "3", some 38⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 39⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 40⟩, [], false⟩,
    ⟨⟨x26, "3/c", some 41⟩, [], false⟩,
    ⟨⟨x26, "3/c/A", some 42⟩, [], false⟩,
    ⟨⟨x26, "3/c/B", some 43⟩, [], false⟩,
    ⟨⟨x26, "3/d", some 44⟩, [], false⟩,
    ⟨⟨x26, "3/e", some 45⟩, [], false⟩,
    ⟨⟨x26, "3/f", some 46⟩, [], false⟩,
    ⟨⟨x26, "3/f/A", some 47⟩, [], false⟩,
    ⟨⟨x26, "3/f/B", some 48⟩, [], false⟩,
    ⟨⟨x26, "3/f/C", some 49⟩, [], false⟩,
    ⟨⟨x26, "3/f/D", some 50⟩, [], false⟩,
    ⟨⟨x26, "3/f/E", some 51⟩, [], false⟩,
    ⟨⟨x26, "4", some 52⟩, [], false⟩,
    ⟨⟨x26, "4/a", some 53⟩, [], false⟩,
    ⟨⟨x26, "4/b", some 54⟩, [], false⟩,
    ⟨⟨x26, "4/c", some 55⟩, [], false⟩,
    ⟨⟨x26, "4/d", some 56⟩, [], false⟩,
    ⟨⟨x26, "4/e", some 57⟩, [], false⟩,
    ⟨⟨x26, "4/f", some 58⟩, [], false⟩,
    ⟨⟨x26, "4/g", some 59⟩, [], false⟩,
    ⟨⟨x26, "4/h", some 60⟩, [], false⟩,
    ⟨⟨x26, "4/i", some 61⟩, [], false⟩,
    ⟨⟨x26, "4/j", some 62⟩, [], false⟩,
    ⟨⟨x26, "4/k", some 63⟩, [], false⟩,
    ⟨⟨x26, "4/l", some 64⟩, [], false⟩,
    ⟨⟨x26, "5", some 65⟩, [], false⟩,
    ⟨⟨x26, "6", some 66⟩, [], false⟩,
    ⟨⟨x26, "7", some 67⟩, [], false⟩,
    ⟨⟨x26, "7/a", some 68⟩, [], false⟩,
    ⟨⟨x26, "7/b", some 69⟩, [], false⟩,
    ⟨⟨x26, "7/b/A", some 70⟩, [], false⟩,
    ⟨⟨x26, "7/b/B", some 71⟩, [], false⟩,
    ⟨⟨x26, "7/b/C", some 72⟩, [], false⟩,
    ⟨⟨x26, "7/b/D", some 73⟩, [], false⟩,
    ⟨⟨x26, "7/b/E", some 74⟩, [], false⟩,
    ⟨⟨x26, "7/b/F", some 75⟩, [], false⟩,
    ⟨⟨x26, "7/c", some 76⟩, [], false⟩,
    ⟨⟨x26, "7/d", some 77⟩, [], false⟩,
    ⟨⟨x26, "7/e", some 78⟩, [], false⟩,
    ⟨⟨x26, "8", some 79⟩, [], false⟩,
    ⟨⟨x26, "8/a", some 80⟩, [], false⟩,
    ⟨⟨x26, "8/b", some 81⟩, [], false⟩,
    ⟨⟨x26, "9", some 82⟩, [], false⟩,
    ⟨⟨x26, "10", some 83⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75, some 76, some 77, some 78, some 79, some 80, some 81, some 82, some 83]⟩

noncomputable def c_s875_015_0035 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩,
    ⟨⟨x27, "4", some 3⟩, [], false⟩,
    ⟨⟨x27, "5", some 4⟩, [], false⟩,
    ⟨⟨x27, "6", some 5⟩, [], false⟩,
    ⟨⟨x27, "7", some 6⟩, [], false⟩,
    ⟨⟨x27, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x27, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x27, "8", some 9⟩, [], false⟩,
    ⟨⟨x27, "9", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s875_015_0040 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x28, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x28, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x28, "1/b", some 4⟩, [], false⟩,
    ⟨⟨x28, "1/c", some 5⟩, [], false⟩,
    ⟨⟨x28, "2", some 6⟩, [], false⟩,
    ⟨⟨x28, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x28, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x28, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x28, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x28, "2/e", some 11⟩, [], false⟩,
    ⟨⟨x28, "2/f", some 12⟩, [], false⟩,
    ⟨⟨x28, "3", some 13⟩, [], false⟩,
    ⟨⟨x28, "3/a", some 14⟩, [], false⟩,
    ⟨⟨x28, "3/b", some 15⟩, [], false⟩,
    ⟨⟨x28, "3/c", some 16⟩, [], false⟩,
    ⟨⟨x28, "3/d", some 17⟩, [], false⟩,
    ⟨⟨x28, "3/e", some 18⟩, [], false⟩,
    ⟨⟨x28, "3/f", some 19⟩, [], false⟩,
    ⟨⟨x28, "3/f/A", some 20⟩, [], false⟩,
    ⟨⟨x28, "3/f/B", some 21⟩, [], false⟩,
    ⟨⟨x28, "3/f/C", some 22⟩, [], false⟩,
    ⟨⟨x28, "3/f/D", some 23⟩, [], false⟩,
    ⟨⟨x28, "3/f/E", some 24⟩, [], false⟩,
    ⟨⟨x28, "3/f/F", some 25⟩, [], false⟩,
    ⟨⟨x28, "3/f/G", some 26⟩, [], false⟩,
    ⟨⟨x28, "3/f/H", some 27⟩, [], false⟩,
    ⟨⟨x28, "3/f/I", some 28⟩, [], false⟩,
    ⟨⟨x28, "3/f/J", some 29⟩, [], false⟩,
    ⟨⟨x28, "3/f/K", some 30⟩, [], false⟩,
    ⟨⟨x28, "3/f/L", some 31⟩, [], false⟩,
    ⟨⟨x28, "3/g", some 32⟩, [], false⟩,
    ⟨⟨x28, "3/g/A", some 33⟩, [], false⟩,
    ⟨⟨x28, "3/g/B", some 34⟩, [], false⟩,
    ⟨⟨x28, "3/g/C", some 35⟩, [], false⟩,
    ⟨⟨x28, "3/g/D", some 36⟩, [], false⟩,
    ⟨⟨x28, "3/g/E", some 37⟩, [], false⟩,
    ⟨⟨x28, "3/h", some 38⟩, [], false⟩,
    ⟨⟨x28, "3/h/A", some 39⟩, [], false⟩,
    ⟨⟨x28, "3/h/B", some 40⟩, [], false⟩,
    ⟨⟨x28, "3/h/C", some 41⟩, [], false⟩,
    ⟨⟨x28, "3/h/D", some 42⟩, [], false⟩,
    ⟨⟨x28, "3/h/E", some 43⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43]⟩

noncomputable def c_s875_015_0050 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x29, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x29, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x29, "3", some 5⟩, [], false⟩,
    ⟨⟨x29, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s875_030_0000 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s875_030_0010 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], false⟩,
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩,
    ⟨⟨x31, "3", some 2⟩, [], false⟩,
    ⟨⟨x31, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x31, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x31, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x31, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x31, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x31, "4", some 8⟩, [], false⟩,
    ⟨⟨x31, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x31, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x31, "5", some 11⟩, [], false⟩,
    ⟨⟨x31, "6", some 12⟩, [], false⟩,
    ⟨⟨x31, "6/a", some 13⟩, [], false⟩,
    ⟨⟨x31, "6/b", some 14⟩, [], false⟩,
    ⟨⟨x31, "6/c", some 15⟩, [], false⟩,
    ⟨⟨x31, "6/d", some 16⟩, [], false⟩,
    ⟨⟨x31, "6/e", some 17⟩, [], false⟩,
    ⟨⟨x31, "6/f", some 18⟩, [], false⟩,
    ⟨⟨x31, "6/g", some 19⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s875_030_0020 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s875_030_0025 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x33, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x33, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x33, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x33, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x33, "2", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s875_030_0030 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩,
    ⟨⟨x34, "3", some 2⟩, [], false⟩,
    ⟨⟨x34, "4", some 3⟩, [], false⟩,
    ⟨⟨x34, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x34, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x34, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x34, "4/d", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s875_030_0040 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩,
    ⟨⟨x35, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x35, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x35, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x35, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x35, "2/b/A", some 6⟩, [], false⟩,
    ⟨⟨x35, "2/b/B", some 7⟩, [], false⟩,
    ⟨⟨x35, "2/b/C", some 8⟩, [], false⟩,
    ⟨⟨x35, "2/b/D", some 9⟩, [], false⟩,
    ⟨⟨x35, "2/b/E", some 10⟩, [], false⟩,
    ⟨⟨x35, "2/b/F", some 11⟩, [], false⟩,
    ⟨⟨x35, "2/b/G", some 12⟩, [], false⟩,
    ⟨⟨x35, "2/c", some 13⟩, [], false⟩,
    ⟨⟨x35, "2/c/A", some 14⟩, [], false⟩,
    ⟨⟨x35, "2/c/B", some 15⟩, [], false⟩,
    ⟨⟨x35, "2/c/C", some 16⟩, [], false⟩,
    ⟨⟨x35, "2/c/D", some 17⟩, [], false⟩,
    ⟨⟨x35, "2/d", some 18⟩, [], false⟩,
    ⟨⟨x35, "2/e", some 19⟩, [], false⟩,
    ⟨⟨x35, "2/e/A", some 20⟩, [], false⟩,
    ⟨⟨x35, "2/e/B", some 21⟩, [], false⟩,
    ⟨⟨x35, "2/e/C", some 22⟩, [], false⟩,
    ⟨⟨x35, "2/e/D", some 23⟩, [], false⟩,
    ⟨⟨x35, "2/e/E", some 24⟩, [], false⟩,
    ⟨⟨x35, "2/e/F", some 25⟩, [], false⟩,
    ⟨⟨x35, "2/e/G", some 26⟩, [], false⟩,
    ⟨⟨x35, "2/e/H", some 27⟩, [], false⟩,
    ⟨⟨x35, "2/e/I", some 28⟩, [], false⟩,
    ⟨⟨x35, "2/e/J", some 29⟩, [], false⟩,
    ⟨⟨x35, "3", some 30⟩, [], false⟩,
    ⟨⟨x35, "3/a", some 31⟩, [], false⟩,
    ⟨⟨x35, "3/b", some 32⟩, [], false⟩,
    ⟨⟨x35, "3/c", some 33⟩, [], false⟩,
    ⟨⟨x35, "3/d", some 34⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s875_030_0045 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], false⟩,
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "3", some 2⟩, [], false⟩,
    ⟨⟨x36, "4", some 3⟩, [], false⟩,
    ⟨⟨x36, "5", some 4⟩, [], false⟩,
    ⟨⟨x36, "6", some 5⟩, [], false⟩,
    ⟨⟨x36, "7", some 6⟩, [], false⟩,
    ⟨⟨x36, "8", some 7⟩, [], false⟩,
    ⟨⟨x36, "9", some 8⟩, [], false⟩,
    ⟨⟨x36, "10", some 9⟩, [], false⟩,
    ⟨⟨x36, "11", some 10⟩, [], false⟩,
    ⟨⟨x36, "12", some 11⟩, [], false⟩,
    ⟨⟨x36, "13", some 12⟩, [], false⟩,
    ⟨⟨x36, "14", some 13⟩, [], false⟩,
    ⟨⟨x36, "15", some 14⟩, [], false⟩,
    ⟨⟨x36, "15/a", some 15⟩, [], false⟩,
    ⟨⟨x36, "15/b", some 16⟩, [], false⟩,
    ⟨⟨x36, "16", some 17⟩, [], false⟩,
    ⟨⟨x36, "17", some 18⟩, [], false⟩,
    ⟨⟨x36, "18", some 19⟩, [], false⟩,
    ⟨⟨x36, "19", some 20⟩, [], false⟩,
    ⟨⟨x36, "20", some 21⟩, [], false⟩,
    ⟨⟨x36, "21", some 22⟩, [], false⟩,
    ⟨⟨x36, "22", some 23⟩, [], false⟩,
    ⟨⟨x36, "23", some 24⟩, [], false⟩,
    ⟨⟨x36, "24", some 25⟩, [], false⟩,
    ⟨⟨x36, "25", some 26⟩, [], false⟩,
    ⟨⟨x36, "26", some 27⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s875_030_0050 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "2", some 1⟩, [], false⟩,
    ⟨⟨x37, "3", some 2⟩, [], false⟩,
    ⟨⟨x37, "4", some 3⟩, [], false⟩,
    ⟨⟨x37, "5", some 4⟩, [], false⟩,
    ⟨⟨x37, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s875_040_0000 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "2", some 1⟩, [], false⟩,
    ⟨⟨x38, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x38, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x38, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x38, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x38, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x38, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x38, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x38, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x38, "3", some 10⟩, [], false⟩,
    ⟨⟨x38, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x38, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x38, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x38, "4", some 14⟩, [], false⟩,
    ⟨⟨x38, "5", some 15⟩, [], false⟩,
    ⟨⟨x38, "5/a", some 16⟩, [], false⟩,
    ⟨⟨x38, "5/b", some 17⟩, [], false⟩,
    ⟨⟨x38, "5/c", some 18⟩, [], false⟩,
    ⟨⟨x38, "5/d", some 19⟩, [], false⟩,
    ⟨⟨x38, "5/e", some 20⟩, [], false⟩,
    ⟨⟨x38, "5/f", some 21⟩, [], false⟩,
    ⟨⟨x38, "5/g", some 22⟩, [], false⟩,
    ⟨⟨x38, "5/h", some 23⟩, [], false⟩,
    ⟨⟨x38, "5/i", some 24⟩, [], false⟩,
    ⟨⟨x38, "5/j", some 25⟩, [], false⟩,
    ⟨⟨x38, "5/k", some 26⟩, [], false⟩,
    ⟨⟨x38, "5/l", some 27⟩, [], false⟩,
    ⟨⟨x38, "5/m", some 28⟩, [], false⟩,
    ⟨⟨x38, "5/n", some 29⟩, [], false⟩,
    ⟨⟨x38, "5/o", some 30⟩, [], false⟩,
    ⟨⟨x38, "5/p", some 31⟩, [], false⟩,
    ⟨⟨x38, "5/q", some 32⟩, [], false⟩,
    ⟨⟨x38, "5/r", some 33⟩, [], false⟩,
    ⟨⟨x38, "5/s", some 34⟩, [], false⟩,
    ⟨⟨x38, "5/t", some 35⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s875_040_0010 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x39, "2", some 4⟩, [], false⟩,
    ⟨⟨x39, "3", some 5⟩, [], false⟩,
    ⟨⟨x39, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x39, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x39, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x39, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x39, "4", some 10⟩, [], false⟩,
    ⟨⟨x39, "4/a", some 11⟩, [], false⟩,
    ⟨⟨x39, "4/b", some 12⟩, [], false⟩,
    ⟨⟨x39, "4/b/A", some 13⟩, [], false⟩,
    ⟨⟨x39, "4/b/B", some 14⟩, [], false⟩,
    ⟨⟨x39, "4/b/C", some 15⟩, [], false⟩,
    ⟨⟨x39, "4/b/D", some 16⟩, [], false⟩,
    ⟨⟨x39, "4/b/E", some 17⟩, [], false⟩,
    ⟨⟨x39, "4/b/F", some 18⟩, [], false⟩,
    ⟨⟨x39, "4/b/G", some 19⟩, [], false⟩,
    ⟨⟨x39, "4/b/H", some 20⟩, [], false⟩,
    ⟨⟨x39, "4/b/I", some 21⟩, [], false⟩,
    ⟨⟨x39, "4/b/J", some 22⟩, [], false⟩,
    ⟨⟨x39, "4/b/K", some 23⟩, [], false⟩,
    ⟨⟨x39, "4/b/L", some 24⟩, [], false⟩,
    ⟨⟨x39, "5", some 25⟩, [], false⟩,
    ⟨⟨x39, "5/a", some 26⟩, [], false⟩,
    ⟨⟨x39, "5/b", some 30⟩, [], false⟩,
    ⟨⟨x39, "5/c", some 31⟩, [], false⟩,
    ⟨⟨x39, "6", some 32⟩, [], false⟩,
    ⟨⟨x39, "6/a", some 33⟩, [], false⟩,
    ⟨⟨x39, "6/b", some 34⟩, [], false⟩,
    ⟨⟨x39, "7", some 35⟩, [], false⟩,
    ⟨⟨x39, "8", some 36⟩, [], false⟩,
    ⟨⟨x39, "9", some 37⟩, [], false⟩,
    ⟨⟨x39, "10", some 38⟩, [], false⟩,
    ⟨⟨x39, "11", some 39⟩, [], false⟩,
    ⟨⟨x39, "12", some 40⟩, [], false⟩,
    ⟨⟨x39, "13", some 41⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def all : List Coverage := [c_s875_001_0000, c_s875_001_0005, c_s875_001_0015, c_s875_001_0040, c_s875_005_0000, c_s875_005_0005, c_s875_005_0006, c_s875_005_0010, c_s875_010_0000, c_s875_010_0006, c_s875_010_0016, c_s875_010_0021, c_s875_010_0026, c_s875_010_0031, c_s875_010_0045, c_s875_010_0050, c_s875_010_0065, c_s875_010_0090, c_s875_010_0095, c_s875_010_0100, c_s875_011_0005, c_s875_011_0010, c_s875_011_0012, c_s875_011_0015, c_s875_015_0005, c_s875_015_0020, c_s875_015_0030, c_s875_015_0035, c_s875_015_0040, c_s875_015_0050, c_s875_030_0000, c_s875_030_0010, c_s875_030_0020, c_s875_030_0025, c_s875_030_0030, c_s875_030_0040, c_s875_030_0045, c_s875_030_0050, c_s875_040_0000, c_s875_040_0010]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s875_001_0000, c_s875_001_0005, c_s875_001_0015, c_s875_001_0040, c_s875_005_0000, c_s875_005_0005, c_s875_005_0006, c_s875_005_0010, c_s875_010_0000, c_s875_010_0006, c_s875_010_0016, c_s875_010_0021, c_s875_010_0026, c_s875_010_0031, c_s875_010_0045, c_s875_010_0050, c_s875_010_0065, c_s875_010_0090, c_s875_010_0095, c_s875_010_0100, c_s875_011_0005, c_s875_011_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s875_011_0012, c_s875_011_0015, c_s875_015_0005, c_s875_015_0020, c_s875_015_0030, c_s875_015_0035, c_s875_015_0040, c_s875_015_0050, c_s875_030_0000, c_s875_030_0010, c_s875_030_0020, c_s875_030_0025, c_s875_030_0030, c_s875_030_0040, c_s875_030_0045, c_s875_030_0050, c_s875_040_0000].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s875_040_0010].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T875.N0
