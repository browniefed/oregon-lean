import UsLaw.Kernel.Norm
import States.OR.Admin.T830.S0

namespace States.OR.Rules.Admin.T830.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T830.«s830-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T830.«s830-011-0000»
noncomputable abbrev x2 : Sec := States.OR.Admin.T830.«s830-011-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T830.«s830-011-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T830.«s830-011-0040»
noncomputable abbrev x5 : Sec := States.OR.Admin.T830.«s830-011-0050»
noncomputable abbrev x6 : Sec := States.OR.Admin.T830.«s830-011-0065»
noncomputable abbrev x7 : Sec := States.OR.Admin.T830.«s830-011-0070»
noncomputable abbrev x8 : Sec := States.OR.Admin.T830.«s830-011-0080»
noncomputable abbrev x9 : Sec := States.OR.Admin.T830.«s830-020-0000»
noncomputable abbrev x10 : Sec := States.OR.Admin.T830.«s830-020-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T830.«s830-020-0015»
noncomputable abbrev x12 : Sec := States.OR.Admin.T830.«s830-020-0020»
noncomputable abbrev x13 : Sec := States.OR.Admin.T830.«s830-020-0030»
noncomputable abbrev x14 : Sec := States.OR.Admin.T830.«s830-020-0040»
noncomputable abbrev x15 : Sec := States.OR.Admin.T830.«s830-020-0050»
noncomputable abbrev x16 : Sec := States.OR.Admin.T830.«s830-030-0000»
noncomputable abbrev x17 : Sec := States.OR.Admin.T830.«s830-030-0004»
noncomputable abbrev x18 : Sec := States.OR.Admin.T830.«s830-030-0008»
noncomputable abbrev x19 : Sec := States.OR.Admin.T830.«s830-030-0010»
noncomputable abbrev x20 : Sec := States.OR.Admin.T830.«s830-030-0030»
noncomputable abbrev x21 : Sec := States.OR.Admin.T830.«s830-030-0040»
noncomputable abbrev x22 : Sec := States.OR.Admin.T830.«s830-030-0050»
noncomputable abbrev x23 : Sec := States.OR.Admin.T830.«s830-030-0060»
noncomputable abbrev x24 : Sec := States.OR.Admin.T830.«s830-030-0070»
noncomputable abbrev x25 : Sec := States.OR.Admin.T830.«s830-030-0080»
noncomputable abbrev x26 : Sec := States.OR.Admin.T830.«s830-030-0090»
noncomputable abbrev x27 : Sec := States.OR.Admin.T830.«s830-030-0100»
noncomputable abbrev x28 : Sec := States.OR.Admin.T830.«s830-040-0000»
noncomputable abbrev x29 : Sec := States.OR.Admin.T830.«s830-040-0005»
noncomputable abbrev x30 : Sec := States.OR.Admin.T830.«s830-040-0010»
noncomputable abbrev x31 : Sec := States.OR.Admin.T830.«s830-040-0020»
noncomputable abbrev x32 : Sec := States.OR.Admin.T830.«s830-040-0030»
noncomputable abbrev x33 : Sec := States.OR.Admin.T830.«s830-040-0040»
noncomputable abbrev x34 : Sec := States.OR.Admin.T830.«s830-040-0050»
noncomputable abbrev x35 : Sec := States.OR.Admin.T830.«s830-040-0060»
noncomputable abbrev x36 : Sec := States.OR.Admin.T830.«s830-040-0070»
noncomputable abbrev x37 : Sec := States.OR.Admin.T830.«s830-040-0080»
noncomputable abbrev x38 : Sec := States.OR.Admin.T830.«s830-040-0090»
noncomputable abbrev x39 : Sec := States.OR.Admin.T830.«s830-040-0095»
noncomputable abbrev x40 : Sec := States.OR.Admin.T830.«s830-050-0000»
noncomputable abbrev x41 : Sec := States.OR.Admin.T830.«s830-050-0050»
noncomputable abbrev x42 : Sec := States.OR.Admin.T830.«s830-060-0010»
noncomputable abbrev x43 : Sec := States.OR.Admin.T830.«s830-060-0020»

noncomputable def c_s830_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x0, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x0, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x0, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x0, "2/e", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s830_011_0000 : Coverage :=
  ⟨x1, [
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
    ⟨⟨x1, "15", some 14⟩, [], false⟩,
    ⟨⟨x1, "16", some 15⟩, [], false⟩,
    ⟨⟨x1, "17", some 16⟩, [], false⟩,
    ⟨⟨x1, "18", some 17⟩, [], false⟩,
    ⟨⟨x1, "19", some 18⟩, [], false⟩,
    ⟨⟨x1, "20", some 19⟩, [], false⟩,
    ⟨⟨x1, "21", some 20⟩, [], false⟩,
    ⟨⟨x1, "22", some 21⟩, [], false⟩,
    ⟨⟨x1, "23", some 22⟩, [], false⟩,
    ⟨⟨x1, "24", some 23⟩, [], false⟩,
    ⟨⟨x1, "25", some 24⟩, [], false⟩,
    ⟨⟨x1, "26", some 25⟩, [], false⟩,
    ⟨⟨x1, "27", some 26⟩, [], false⟩,
    ⟨⟨x1, "28", some 27⟩, [], false⟩,
    ⟨⟨x1, "29", some 28⟩, [], false⟩,
    ⟨⟨x1, "30", some 29⟩, [], false⟩,
    ⟨⟨x1, "31", some 30⟩, [], false⟩,
    ⟨⟨x1, "32", some 31⟩, [], false⟩,
    ⟨⟨x1, "33", some 32⟩, [], false⟩,
    ⟨⟨x1, "34", some 33⟩, [], false⟩,
    ⟨⟨x1, "35", some 34⟩, [], false⟩,
    ⟨⟨x1, "36", some 35⟩, [], false⟩,
    ⟨⟨x1, "37", some 36⟩, [], false⟩,
    ⟨⟨x1, "38", some 37⟩, [], false⟩,
    ⟨⟨x1, "39", some 38⟩, [], false⟩,
    ⟨⟨x1, "40", some 39⟩, [], false⟩,
    ⟨⟨x1, "41", some 40⟩, [], false⟩,
    ⟨⟨x1, "41/a", some 41⟩, [], false⟩,
    ⟨⟨x1, "41/b", some 42⟩, [], false⟩,
    ⟨⟨x1, "41/c", some 43⟩, [], false⟩,
    ⟨⟨x1, "41/d", some 44⟩, [], false⟩,
    ⟨⟨x1, "41/e", some 45⟩, [], false⟩,
    ⟨⟨x1, "41/f", some 46⟩, [], false⟩,
    ⟨⟨x1, "42", some 48⟩, [], false⟩,
    ⟨⟨x1, "43", some 49⟩, [], false⟩,
    ⟨⟨x1, "44", some 50⟩, [], false⟩,
    ⟨⟨x1, "44/a", some 51⟩, [], false⟩,
    ⟨⟨x1, "44/b", some 52⟩, [], false⟩,
    ⟨⟨x1, "44/c", some 53⟩, [], false⟩,
    ⟨⟨x1, "44/d", some 54⟩, [], false⟩,
    ⟨⟨x1, "44/e", some 55⟩, [], false⟩,
    ⟨⟨x1, "45", some 56⟩, [], false⟩,
    ⟨⟨x1, "46", some 57⟩, [], false⟩,
    ⟨⟨x1, "47", some 58⟩, [], false⟩,
    ⟨⟨x1, "48", some 59⟩, [], false⟩,
    ⟨⟨x1, "49", some 60⟩, [], false⟩,
    ⟨⟨x1, "50", some 61⟩, [], false⟩,
    ⟨⟨x1, "51", some 62⟩, [], false⟩,
    ⟨⟨x1, "50/a", some 64⟩, [], false⟩,
    ⟨⟨x1, "50/b", some 65⟩, [], false⟩,
    ⟨⟨x1, "52", some 67⟩, [], false⟩,
    ⟨⟨x1, "52/a", some 68⟩, [], false⟩,
    ⟨⟨x1, "52/b", some 69⟩, [], false⟩,
    ⟨⟨x1, "52/c", some 70⟩, [], false⟩,
    ⟨⟨x1, "52/d", some 71⟩, [], false⟩,
    ⟨⟨x1, "53", some 72⟩, [], false⟩,
    ⟨⟨x1, "54", some 73⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 64, some 65, some 67, some 68, some 69, some 70, some 71, some 72, some 73]⟩

noncomputable def c_s830_011_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩,
    ⟨⟨x2, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s830_011_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "2", some 4⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x3, "2/c/A", some 8⟩, [], false⟩,
    ⟨⟨x3, "2/c/B", some 9⟩, [], false⟩,
    ⟨⟨x3, "2/c/C", some 10⟩, [], false⟩,
    ⟨⟨x3, "2/c/D", some 11⟩, [], false⟩,
    ⟨⟨x3, "2/c/E", some 12⟩, [], false⟩,
    ⟨⟨x3, "2/c/F", some 13⟩, [], false⟩,
    ⟨⟨x3, "2/c/G", some 14⟩, [], false⟩,
    ⟨⟨x3, "3", some 15⟩, [], false⟩,
    ⟨⟨x3, "3/a", some 16⟩, [], false⟩,
    ⟨⟨x3, "3/b", some 17⟩, [], false⟩,
    ⟨⟨x3, "3/c", some 18⟩, [], false⟩,
    ⟨⟨x3, "3/d", some 19⟩, [], false⟩,
    ⟨⟨x3, "3/d/A", some 20⟩, [], false⟩,
    ⟨⟨x3, "3/d/B", some 21⟩, [], false⟩,
    ⟨⟨x3, "3/d/C", some 22⟩, [], false⟩,
    ⟨⟨x3, "3/d/D", some 23⟩, [], false⟩,
    ⟨⟨x3, "3/d/E", some 24⟩, [], false⟩,
    ⟨⟨x3, "3/d/F", some 25⟩, [], false⟩,
    ⟨⟨x3, "3/d/G", some 26⟩, [], false⟩,
    ⟨⟨x3, "4", some 27⟩, [], false⟩,
    ⟨⟨x3, "5", some 28⟩, [], false⟩,
    ⟨⟨x3, "5/a", some 29⟩, [], false⟩,
    ⟨⟨x3, "5/b", some 30⟩, [], false⟩,
    ⟨⟨x3, "5/c", some 31⟩, [], false⟩,
    ⟨⟨x3, "5/d", some 32⟩, [], false⟩,
    ⟨⟨x3, "5/e", some 33⟩, [], false⟩,
    ⟨⟨x3, "5/e/A", some 34⟩, [], false⟩,
    ⟨⟨x3, "5/e/B", some 35⟩, [], false⟩,
    ⟨⟨x3, "6", some 36⟩, [], false⟩,
    ⟨⟨x3, "7", some 37⟩, [], false⟩,
    ⟨⟨x3, "8", some 38⟩, [], false⟩,
    ⟨⟨x3, "9", some 39⟩, [], false⟩,
    ⟨⟨x3, "10", some 40⟩, [], false⟩,
    ⟨⟨x3, "11", some 41⟩, [], false⟩,
    ⟨⟨x3, "12", some 42⟩, [], false⟩,
    ⟨⟨x3, "13", some 43⟩, [], false⟩,
    ⟨⟨x3, "14", some 44⟩, [], false⟩,
    ⟨⟨x3, "15", some 45⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45]⟩

noncomputable def c_s830_011_0040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_011_0050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_011_0065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x6, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x6, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x6, "3", some 6⟩, [], false⟩,
    ⟨⟨x6, "4", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s830_011_0070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "5", some 4⟩, [], false⟩,
    ⟨⟨x7, "6", some 5⟩, [], false⟩,
    ⟨⟨x7, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s830_011_0080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_020_0000 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x9, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x9, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x9, "3", some 5⟩, [], false⟩,
    ⟨⟨x9, "4", some 6⟩, [], false⟩,
    ⟨⟨x9, "5", some 7⟩, [], false⟩,
    ⟨⟨x9, "6", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s830_020_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s830_020_0015 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s830_020_0020 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s830_020_0030 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x13, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x13, "2", some 7⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 8⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x13, "3", some 10⟩, [], false⟩,
    ⟨⟨x13, "4", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s830_020_0040 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x14, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x14, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x14, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x14, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x14, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x14, "2/i", some 10⟩, [], false⟩,
    ⟨⟨x14, "2/j", some 11⟩, [], false⟩,
    ⟨⟨x14, "2/k", some 12⟩, [], false⟩,
    ⟨⟨x14, "2/l", some 13⟩, [], false⟩,
    ⟨⟨x14, "3", some 14⟩, [], false⟩,
    ⟨⟨x14, "3/a", some 15⟩, [], false⟩,
    ⟨⟨x14, "3/b", some 16⟩, [], false⟩,
    ⟨⟨x14, "3/c", some 17⟩, [], false⟩,
    ⟨⟨x14, "3/d", some 18⟩, [], false⟩,
    ⟨⟨x14, "3/e", some 19⟩, [], false⟩,
    ⟨⟨x14, "3/f", some 20⟩, [], false⟩,
    ⟨⟨x14, "3/g", some 21⟩, [], false⟩,
    ⟨⟨x14, "3/h", some 22⟩, [], false⟩,
    ⟨⟨x14, "3/i", some 23⟩, [], false⟩,
    ⟨⟨x14, "3/j", some 24⟩, [], false⟩,
    ⟨⟨x14, "4", some 25⟩, [], false⟩,
    ⟨⟨x14, "4/a", some 26⟩, [], false⟩,
    ⟨⟨x14, "4/b", some 27⟩, [], false⟩,
    ⟨⟨x14, "4/c", some 28⟩, [], false⟩,
    ⟨⟨x14, "5", some 29⟩, [], false⟩,
    ⟨⟨x14, "5/a", some 30⟩, [], false⟩,
    ⟨⟨x14, "5/b", some 31⟩, [], false⟩,
    ⟨⟨x14, "6", some 32⟩, [], false⟩,
    ⟨⟨x14, "7", some 33⟩, [], false⟩,
    ⟨⟨x14, "7/a", some 34⟩, [], false⟩,
    ⟨⟨x14, "7/b", some 35⟩, [], false⟩,
    ⟨⟨x14, "7/b/A", some 36⟩, [], false⟩,
    ⟨⟨x14, "7/b/B", some 37⟩, [], false⟩,
    ⟨⟨x14, "7/c", some 38⟩, [], false⟩,
    ⟨⟨x14, "8", some 39⟩, [], false⟩,
    ⟨⟨x14, "9", some 40⟩, [], false⟩,
    ⟨⟨x14, "10", some 41⟩, [], false⟩,
    ⟨⟨x14, "11", some 42⟩, [], false⟩,
    ⟨⟨x14, "12", some 43⟩, [], false⟩,
    ⟨⟨x14, "13", some 44⟩, [], false⟩,
    ⟨⟨x14, "14", some 45⟩, [], false⟩,
    ⟨⟨x14, "15", some 46⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46]⟩

noncomputable def c_s830_020_0050 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_030_0000 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x16, "4", some 5⟩, [], false⟩,
    ⟨⟨x16, "5", some 6⟩, [], false⟩,
    ⟨⟨x16, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x16, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x16, "6", some 9⟩, [], false⟩,
    ⟨⟨x16, "7", some 10⟩, [], false⟩,
    ⟨⟨x16, "8", some 11⟩, [], false⟩,
    ⟨⟨x16, "9", some 12⟩, [], false⟩,
    ⟨⟨x16, "9/a", some 13⟩, [], false⟩,
    ⟨⟨x16, "9/b", some 14⟩, [], false⟩,
    ⟨⟨x16, "9/c", some 15⟩, [], false⟩,
    ⟨⟨x16, "9/d", some 16⟩, [], false⟩,
    ⟨⟨x16, "9/e", some 17⟩, [], false⟩,
    ⟨⟨x16, "10", some 18⟩, [], false⟩,
    ⟨⟨x16, "10/a", some 19⟩, [], false⟩,
    ⟨⟨x16, "10/b", some 20⟩, [], false⟩,
    ⟨⟨x16, "10/c", some 21⟩, [], false⟩,
    ⟨⟨x16, "10/d", some 22⟩, [], false⟩,
    ⟨⟨x16, "11", some 23⟩, [], false⟩,
    ⟨⟨x16, "12", some 24⟩, [], false⟩,
    ⟨⟨x16, "13", some 25⟩, [], false⟩,
    ⟨⟨x16, "13/a", some 26⟩, [], false⟩,
    ⟨⟨x16, "13/b", some 27⟩, [], false⟩,
    ⟨⟨x16, "14", some 28⟩, [], false⟩,
    ⟨⟨x16, "14/a", some 29⟩, [], false⟩,
    ⟨⟨x16, "14/b", some 30⟩, [], false⟩,
    ⟨⟨x16, "14/c", some 31⟩, [], false⟩,
    ⟨⟨x16, "14/c/A", some 32⟩, [], false⟩,
    ⟨⟨x16, "14/c/B", some 33⟩, [], false⟩,
    ⟨⟨x16, "15", some 34⟩, [], false⟩,
    ⟨⟨x16, "16", some 35⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s830_030_0004 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩,
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x17, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x17, "2", some 3⟩, [], false⟩,
    ⟨⟨x17, "3", some 4⟩, [], false⟩,
    ⟨⟨x17, "4", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s830_030_0008 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩,
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x18, "2", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s830_030_0010 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩,
    ⟨⟨x19, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s830_030_0030 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x20, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x20, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x20, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x20, "3", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s830_030_0040 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "6", some 5⟩, [], false⟩,
    ⟨⟨x21, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s830_030_0050 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩,
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "3", some 2⟩, [], false⟩,
    ⟨⟨x22, "4", some 3⟩, [], false⟩,
    ⟨⟨x22, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s830_030_0060 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_030_0070 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x24, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x24, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x24, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x24, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x24, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x24, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x24, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x24, "2/i", some 10⟩, [], false⟩,
    ⟨⟨x24, "2/j", some 11⟩, [], false⟩,
    ⟨⟨x24, "3", some 12⟩, [], false⟩,
    ⟨⟨x24, "4", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s830_030_0080 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s830_030_0090 : Coverage :=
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
    ⟨⟨x26, "3", some 9⟩, [], false⟩,
    ⟨⟨x26, "4", some 10⟩, [], false⟩,
    ⟨⟨x26, "4/a", some 11⟩, [], false⟩,
    ⟨⟨x26, "4/b", some 12⟩, [], false⟩,
    ⟨⟨x26, "4/c", some 13⟩, [], false⟩,
    ⟨⟨x26, "4/d", some 14⟩, [], false⟩,
    ⟨⟨x26, "4/e", some 15⟩, [], false⟩,
    ⟨⟨x26, "4/f", some 16⟩, [], false⟩,
    ⟨⟨x26, "4/g", some 17⟩, [], false⟩,
    ⟨⟨x26, "4/h", some 18⟩, [], false⟩,
    ⟨⟨x26, "4/i", some 19⟩, [], false⟩,
    ⟨⟨x26, "4/j", some 20⟩, [], false⟩,
    ⟨⟨x26, "4/k", some 21⟩, [], false⟩,
    ⟨⟨x26, "5", some 22⟩, [], false⟩,
    ⟨⟨x26, "5/a", some 23⟩, [], false⟩,
    ⟨⟨x26, "5/b", some 24⟩, [], false⟩,
    ⟨⟨x26, "5/c", some 25⟩, [], false⟩,
    ⟨⟨x26, "5/d", some 26⟩, [], false⟩,
    ⟨⟨x26, "5/e", some 27⟩, [], false⟩,
    ⟨⟨x26, "5/f", some 28⟩, [], false⟩,
    ⟨⟨x26, "5/g", some 29⟩, [], false⟩,
    ⟨⟨x26, "5/h", some 30⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s830_030_0100 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], false⟩,
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩,
    ⟨⟨x27, "4", some 3⟩, [], false⟩,
    ⟨⟨x27, "5", some 4⟩, [], false⟩,
    ⟨⟨x27, "6", some 5⟩, [], false⟩,
    ⟨⟨x27, "7", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s830_040_0000 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "3", some 2⟩, [], false⟩,
    ⟨⟨x28, "4", some 3⟩, [], false⟩,
    ⟨⟨x28, "5", some 4⟩, [], false⟩,
    ⟨⟨x28, "6", some 5⟩, [], false⟩,
    ⟨⟨x28, "7", some 6⟩, [], false⟩,
    ⟨⟨x28, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x28, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x28, "7/c", some 9⟩, [], false⟩,
    ⟨⟨x28, "7/d", some 10⟩, [], false⟩,
    ⟨⟨x28, "7/e", some 11⟩, [], false⟩,
    ⟨⟨x28, "7/f", some 12⟩, [], false⟩,
    ⟨⟨x28, "7/g", some 13⟩, [], false⟩,
    ⟨⟨x28, "8", some 14⟩, [], false⟩,
    ⟨⟨x28, "9", some 15⟩, [], false⟩,
    ⟨⟨x28, "10", some 16⟩, [], false⟩,
    ⟨⟨x28, "10/a", some 17⟩, [], false⟩,
    ⟨⟨x28, "10/b", some 18⟩, [], false⟩,
    ⟨⟨x28, "11", some 19⟩, [], false⟩,
    ⟨⟨x28, "12", some 20⟩, [], false⟩,
    ⟨⟨x28, "13", some 21⟩, [], false⟩,
    ⟨⟨x28, "14", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s830_040_0005 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_040_0010 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩,
    ⟨⟨x30, "4", some 3⟩, [], false⟩,
    ⟨⟨x30, "5", some 4⟩, [], false⟩,
    ⟨⟨x30, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s830_040_0020 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩,
    ⟨⟨x31, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x31, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x31, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x31, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x31, "3", some 6⟩, [], false⟩,
    ⟨⟨x31, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x31, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x31, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x31, "3/d", some 10⟩, [], false⟩,
    ⟨⟨x31, "4", some 11⟩, [], false⟩,
    ⟨⟨x31, "5", some 12⟩, [], false⟩,
    ⟨⟨x31, "6", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s830_040_0030 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s830_040_0040 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "2", some 1⟩, [], false⟩,
    ⟨⟨x33, "3", some 2⟩, [], false⟩,
    ⟨⟨x33, "4", some 3⟩, [], false⟩,
    ⟨⟨x33, "5", some 4⟩, [], false⟩,
    ⟨⟨x33, "6", some 5⟩, [], false⟩,
    ⟨⟨x33, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x33, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x33, "6/c", some 8⟩, [], false⟩,
    ⟨⟨x33, "7", some 9⟩, [], false⟩,
    ⟨⟨x33, "7/a", some 10⟩, [], false⟩,
    ⟨⟨x33, "7/b", some 11⟩, [], false⟩,
    ⟨⟨x33, "7/c", some 12⟩, [], false⟩,
    ⟨⟨x33, "7/d", some 13⟩, [], false⟩,
    ⟨⟨x33, "8", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s830_040_0050 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩,
    ⟨⟨x34, "3", some 2⟩, [], false⟩,
    ⟨⟨x34, "4", some 3⟩, [], false⟩,
    ⟨⟨x34, "5", some 4⟩, [], false⟩,
    ⟨⟨x34, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s830_040_0060 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_040_0070 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], false⟩,
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s830_040_0080 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s830_040_0090 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x38, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x38, "2", some 3⟩, [], false⟩,
    ⟨⟨x38, "3", some 4⟩, [], false⟩,
    ⟨⟨x38, "4", some 5⟩, [], false⟩,
    ⟨⟨x38, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x38, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x38, "4/c", some 8⟩, [], false⟩,
    ⟨⟨x38, "4/d", some 9⟩, [], false⟩,
    ⟨⟨x38, "5", some 10⟩, [], false⟩,
    ⟨⟨x38, "6", some 11⟩, [], false⟩,
    ⟨⟨x38, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x38, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x38, "7", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s830_040_0095 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_050_0000 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s830_050_0050 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [], false⟩,
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "2", some 1⟩, [], false⟩,
    ⟨⟨x41, "3", some 2⟩, [], false⟩,
    ⟨⟨x41, "4", some 3⟩, [], false⟩,
    ⟨⟨x41, "5", some 4⟩, [], false⟩,
    ⟨⟨x41, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s830_060_0010 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], false⟩,
    ⟨⟨x42, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x42, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x42, "2", some 3⟩, [], false⟩,
    ⟨⟨x42, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x42, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x42, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x42, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x42, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x42, "3", some 9⟩, [], false⟩,
    ⟨⟨x42, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x42, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x42, "3/c", some 12⟩, [], false⟩,
    ⟨⟨x42, "3/d", some 13⟩, [], false⟩,
    ⟨⟨x42, "3/e", some 14⟩, [], false⟩,
    ⟨⟨x42, "3/f", some 15⟩, [], false⟩,
    ⟨⟨x42, "4", some 16⟩, [], false⟩,
    ⟨⟨x42, "4/a", some 17⟩, [], false⟩,
    ⟨⟨x42, "4/b", some 18⟩, [], false⟩,
    ⟨⟨x42, "4/c", some 19⟩, [], false⟩,
    ⟨⟨x42, "4/d", some 20⟩, [], false⟩,
    ⟨⟨x42, "4/e", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s830_060_0020 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], false⟩,
    ⟨⟨x43, "2", some 1⟩, [], false⟩,
    ⟨⟨x43, "3", some 2⟩, [], false⟩,
    ⟨⟨x43, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x43, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x43, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x43, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x43, "4", some 7⟩, [], false⟩,
    ⟨⟨x43, "4/a", some 8⟩, [], false⟩,
    ⟨⟨x43, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x43, "4/c", some 10⟩, [], false⟩,
    ⟨⟨x43, "4/d", some 11⟩, [], false⟩,
    ⟨⟨x43, "5", some 12⟩, [], false⟩,
    ⟨⟨x43, "6", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def all : List Coverage := [c_s830_001_0000, c_s830_011_0000, c_s830_011_0010, c_s830_011_0020, c_s830_011_0040, c_s830_011_0050, c_s830_011_0065, c_s830_011_0070, c_s830_011_0080, c_s830_020_0000, c_s830_020_0010, c_s830_020_0015, c_s830_020_0020, c_s830_020_0030, c_s830_020_0040, c_s830_020_0050, c_s830_030_0000, c_s830_030_0004, c_s830_030_0008, c_s830_030_0010, c_s830_030_0030, c_s830_030_0040, c_s830_030_0050, c_s830_030_0060, c_s830_030_0070, c_s830_030_0080, c_s830_030_0090, c_s830_030_0100, c_s830_040_0000, c_s830_040_0005, c_s830_040_0010, c_s830_040_0020, c_s830_040_0030, c_s830_040_0040, c_s830_040_0050, c_s830_040_0060, c_s830_040_0070, c_s830_040_0080, c_s830_040_0090, c_s830_040_0095, c_s830_050_0000, c_s830_050_0050, c_s830_060_0010, c_s830_060_0020]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s830_001_0000, c_s830_011_0000, c_s830_011_0010, c_s830_011_0020, c_s830_011_0040, c_s830_011_0050, c_s830_011_0065, c_s830_011_0070, c_s830_011_0080, c_s830_020_0000, c_s830_020_0010, c_s830_020_0015, c_s830_020_0020, c_s830_020_0030, c_s830_020_0040, c_s830_020_0050, c_s830_030_0000, c_s830_030_0004, c_s830_030_0008, c_s830_030_0010, c_s830_030_0030, c_s830_030_0040, c_s830_030_0050, c_s830_030_0060].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s830_030_0070, c_s830_030_0080, c_s830_030_0090, c_s830_030_0100, c_s830_040_0000, c_s830_040_0005, c_s830_040_0010, c_s830_040_0020, c_s830_040_0030, c_s830_040_0040, c_s830_040_0050, c_s830_040_0060, c_s830_040_0070, c_s830_040_0080, c_s830_040_0090, c_s830_040_0095, c_s830_050_0000, c_s830_050_0050, c_s830_060_0010, c_s830_060_0020].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T830.N0
