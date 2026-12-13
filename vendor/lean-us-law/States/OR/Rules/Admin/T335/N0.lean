import UsLaw.Kernel.Norm
import States.OR.Admin.T335.S0

namespace States.OR.Rules.Admin.T335.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T335.«s335-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T335.«s335-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T335.«s335-001-0007»
noncomputable abbrev x3 : Sec := States.OR.Admin.T335.«s335-001-0008»
noncomputable abbrev x4 : Sec := States.OR.Admin.T335.«s335-001-0009»
noncomputable abbrev x5 : Sec := States.OR.Admin.T335.«s335-001-0011»
noncomputable abbrev x6 : Sec := States.OR.Admin.T335.«s335-001-0012»
noncomputable abbrev x7 : Sec := States.OR.Admin.T335.«s335-005-0010»
noncomputable abbrev x8 : Sec := States.OR.Admin.T335.«s335-005-0015»
noncomputable abbrev x9 : Sec := States.OR.Admin.T335.«s335-005-0016»
noncomputable abbrev x10 : Sec := States.OR.Admin.T335.«s335-005-0020»
noncomputable abbrev x11 : Sec := States.OR.Admin.T335.«s335-005-0025»
noncomputable abbrev x12 : Sec := States.OR.Admin.T335.«s335-005-0026»
noncomputable abbrev x13 : Sec := States.OR.Admin.T335.«s335-005-0030»
noncomputable abbrev x14 : Sec := States.OR.Admin.T335.«s335-005-0035»
noncomputable abbrev x15 : Sec := States.OR.Admin.T335.«s335-010-0050»
noncomputable abbrev x16 : Sec := States.OR.Admin.T335.«s335-010-0060»
noncomputable abbrev x17 : Sec := States.OR.Admin.T335.«s335-010-0070»
noncomputable abbrev x18 : Sec := States.OR.Admin.T335.«s335-010-0080»
noncomputable abbrev x19 : Sec := States.OR.Admin.T335.«s335-040-0005»
noncomputable abbrev x20 : Sec := States.OR.Admin.T335.«s335-060-0005»
noncomputable abbrev x21 : Sec := States.OR.Admin.T335.«s335-060-0006»
noncomputable abbrev x22 : Sec := States.OR.Admin.T335.«s335-060-0007»
noncomputable abbrev x23 : Sec := States.OR.Admin.T335.«s335-060-0010»
noncomputable abbrev x24 : Sec := States.OR.Admin.T335.«s335-060-0020»
noncomputable abbrev x25 : Sec := States.OR.Admin.T335.«s335-060-0030»
noncomputable abbrev x26 : Sec := States.OR.Admin.T335.«s335-060-0050»
noncomputable abbrev x27 : Sec := States.OR.Admin.T335.«s335-060-0060»
noncomputable abbrev x28 : Sec := States.OR.Admin.T335.«s335-070-0020»
noncomputable abbrev x29 : Sec := States.OR.Admin.T335.«s335-070-0040»
noncomputable abbrev x30 : Sec := States.OR.Admin.T335.«s335-070-0050»
noncomputable abbrev x31 : Sec := States.OR.Admin.T335.«s335-070-0080»
noncomputable abbrev x32 : Sec := States.OR.Admin.T335.«s335-070-0090»
noncomputable abbrev x33 : Sec := States.OR.Admin.T335.«s335-080-0005»
noncomputable abbrev x34 : Sec := States.OR.Admin.T335.«s335-080-0010»
noncomputable abbrev x35 : Sec := States.OR.Admin.T335.«s335-080-0015»
noncomputable abbrev x36 : Sec := States.OR.Admin.T335.«s335-080-0025»
noncomputable abbrev x37 : Sec := States.OR.Admin.T335.«s335-085-0010»
noncomputable abbrev x38 : Sec := States.OR.Admin.T335.«s335-090-0010»
noncomputable abbrev x39 : Sec := States.OR.Admin.T335.«s335-095-0010»
noncomputable abbrev x40 : Sec := States.OR.Admin.T335.«s335-095-0030»
noncomputable abbrev x41 : Sec := States.OR.Admin.T335.«s335-095-0040»
noncomputable abbrev x42 : Sec := States.OR.Admin.T335.«s335-095-0050»
noncomputable abbrev x43 : Sec := States.OR.Admin.T335.«s335-095-0060»
noncomputable abbrev x44 : Sec := States.OR.Admin.T335.«s335-095-0065»

noncomputable def c_s335_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩,
    ⟨⟨x0, "6", some 5⟩, [], false⟩,
    ⟨⟨x0, "7", some 6⟩, [], false⟩,
    ⟨⟨x0, "8", some 7⟩, [], false⟩,
    ⟨⟨x0, "9", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s335_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s335_001_0007 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s335_001_0008 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s335_001_0009 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s335_001_0011 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩,
    ⟨⟨x5, "6", some 5⟩, [], false⟩,
    ⟨⟨x5, "7", some 6⟩, [], false⟩,
    ⟨⟨x5, "8", some 7⟩, [], false⟩,
    ⟨⟨x5, "9", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s335_001_0012 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s335_005_0010 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x7, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x7, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x7, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x7, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x7, "2/i", some 10⟩, [], false⟩,
    ⟨⟨x7, "2/j", some 11⟩, [], false⟩,
    ⟨⟨x7, "2/j/A", some 12⟩, [], false⟩,
    ⟨⟨x7, "2/j/B", some 13⟩, [], false⟩,
    ⟨⟨x7, "2/j/C", some 14⟩, [], false⟩,
    ⟨⟨x7, "2/k", some 15⟩, [], false⟩,
    ⟨⟨x7, "2/l", some 16⟩, [], false⟩,
    ⟨⟨x7, "2/m", some 17⟩, [], false⟩,
    ⟨⟨x7, "2/n", some 18⟩, [], false⟩,
    ⟨⟨x7, "2/o", some 19⟩, [], false⟩,
    ⟨⟨x7, "2/p", some 20⟩, [], false⟩,
    ⟨⟨x7, "2/p/A", some 21⟩, [], false⟩,
    ⟨⟨x7, "2/p/B", some 22⟩, [], false⟩,
    ⟨⟨x7, "2/p/C", some 23⟩, [], false⟩,
    ⟨⟨x7, "2/p/C/i", some 24⟩, [], false⟩,
    ⟨⟨x7, "2/p/C/ii", some 25⟩, [], false⟩,
    ⟨⟨x7, "2/p/D", some 26⟩, [], false⟩,
    ⟨⟨x7, "3", some 27⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 28⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 29⟩, [], false⟩,
    ⟨⟨x7, "3/c", some 30⟩, [], false⟩,
    ⟨⟨x7, "3/d", some 31⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s335_005_0015 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "4", some 3⟩, [], false⟩,
    ⟨⟨x8, "5", some 4⟩, [], false⟩,
    ⟨⟨x8, "6", some 5⟩, [], false⟩,
    ⟨⟨x8, "7", some 6⟩, [], false⟩,
    ⟨⟨x8, "8", some 7⟩, [], false⟩,
    ⟨⟨x8, "9", some 8⟩, [], false⟩,
    ⟨⟨x8, "10", some 9⟩, [], false⟩,
    ⟨⟨x8, "11", some 10⟩, [], false⟩,
    ⟨⟨x8, "12", some 11⟩, [], false⟩,
    ⟨⟨x8, "13", some 12⟩, [], false⟩,
    ⟨⟨x8, "14", some 13⟩, [], false⟩,
    ⟨⟨x8, "15", some 14⟩, [], false⟩,
    ⟨⟨x8, "16", some 15⟩, [], false⟩,
    ⟨⟨x8, "17", some 16⟩, [], false⟩,
    ⟨⟨x8, "17/a", some 17⟩, [], false⟩,
    ⟨⟨x8, "17/a/A", some 18⟩, [], false⟩,
    ⟨⟨x8, "17/a/B", some 19⟩, [], false⟩,
    ⟨⟨x8, "17/a/C", some 20⟩, [], false⟩,
    ⟨⟨x8, "17/b", some 21⟩, [], false⟩,
    ⟨⟨x8, "17/c", some 22⟩, [], false⟩,
    ⟨⟨x8, "17/c/A", some 23⟩, [], false⟩,
    ⟨⟨x8, "17/c/B", some 24⟩, [], false⟩,
    ⟨⟨x8, "17/c/C", some 25⟩, [], false⟩,
    ⟨⟨x8, "17/d", some 26⟩, [], false⟩,
    ⟨⟨x8, "17/d/A", some 27⟩, [], false⟩,
    ⟨⟨x8, "17/d/B", some 28⟩, [], false⟩,
    ⟨⟨x8, "17/d/C", some 29⟩, [], false⟩,
    ⟨⟨x8, "17/d/D", some 30⟩, [], false⟩,
    ⟨⟨x8, "17/d/E", some 31⟩, [], false⟩,
    ⟨⟨x8, "17/d/F", some 32⟩, [], false⟩,
    ⟨⟨x8, "17/d/G", some 33⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s335_005_0016 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩,
    ⟨⟨x9, "6", some 5⟩, [], false⟩,
    ⟨⟨x9, "7", some 6⟩, [], false⟩,
    ⟨⟨x9, "8", some 7⟩, [], false⟩,
    ⟨⟨x9, "9", some 8⟩, [], false⟩,
    ⟨⟨x9, "10", some 9⟩, [], false⟩,
    ⟨⟨x9, "11", some 10⟩, [], false⟩,
    ⟨⟨x9, "12", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s335_005_0020 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩,
    ⟨⟨x10, "5", some 4⟩, [], false⟩,
    ⟨⟨x10, "6", some 5⟩, [], false⟩,
    ⟨⟨x10, "7", some 6⟩, [], false⟩,
    ⟨⟨x10, "8", some 7⟩, [], false⟩,
    ⟨⟨x10, "9", some 8⟩, [], false⟩,
    ⟨⟨x10, "10", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s335_005_0025 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩,
    ⟨⟨x11, "6", some 5⟩, [], false⟩,
    ⟨⟨x11, "7", some 6⟩, [], false⟩,
    ⟨⟨x11, "8", some 7⟩, [], false⟩,
    ⟨⟨x11, "9", some 8⟩, [], false⟩,
    ⟨⟨x11, "10", some 9⟩, [], false⟩,
    ⟨⟨x11, "10/a", some 10⟩, [], false⟩,
    ⟨⟨x11, "10/b", some 11⟩, [], false⟩,
    ⟨⟨x11, "10/c", some 12⟩, [], false⟩,
    ⟨⟨x11, "11", some 13⟩, [], false⟩,
    ⟨⟨x11, "12", some 14⟩, [], false⟩,
    ⟨⟨x11, "13", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s335_005_0026 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x12, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x12, "4", some 5⟩, [], false⟩,
    ⟨⟨x12, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x12, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x12, "4/c", some 8⟩, [], false⟩,
    ⟨⟨x12, "4/d", some 9⟩, [], false⟩,
    ⟨⟨x12, "5", some 10⟩, [], false⟩,
    ⟨⟨x12, "5/a", some 11⟩, [], false⟩,
    ⟨⟨x12, "5/b", some 12⟩, [], false⟩,
    ⟨⟨x12, "5/c", some 13⟩, [], false⟩,
    ⟨⟨x12, "5/d", some 14⟩, [], false⟩,
    ⟨⟨x12, "5/d/A", some 15⟩, [], false⟩,
    ⟨⟨x12, "5/d/B", some 16⟩, [], false⟩,
    ⟨⟨x12, "5/d/C", some 17⟩, [], false⟩,
    ⟨⟨x12, "5/d/D", some 18⟩, [], false⟩,
    ⟨⟨x12, "5/d/E", some 19⟩, [], false⟩,
    ⟨⟨x12, "5/d/F", some 20⟩, [], false⟩,
    ⟨⟨x12, "5/e", some 21⟩, [], false⟩,
    ⟨⟨x12, "6", some 22⟩, [], false⟩,
    ⟨⟨x12, "7", some 23⟩, [], false⟩,
    ⟨⟨x12, "8", some 24⟩, [], false⟩,
    ⟨⟨x12, "9", some 25⟩, [], false⟩,
    ⟨⟨x12, "10", some 26⟩, [], false⟩,
    ⟨⟨x12, "11", some 27⟩, [], false⟩,
    ⟨⟨x12, "12", some 28⟩, [], false⟩,
    ⟨⟨x12, "13", some 29⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s335_005_0030 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x13, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x13, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x13, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x13, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x13, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x13, "2", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s335_005_0035 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s335_010_0050 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s335_010_0060 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x16, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s335_010_0070 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x17, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x17, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x17, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x17, "4", some 7⟩, [], false⟩,
    ⟨⟨x17, "4/a", some 8⟩, [], false⟩,
    ⟨⟨x17, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x17, "5", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s335_010_0080 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s335_040_0005 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩,
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s335_060_0005 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩,
    ⟨⟨x20, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x20, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x20, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x20, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x20, "4", some 7⟩, [], false⟩,
    ⟨⟨x20, "4/a", some 8⟩, [], false⟩,
    ⟨⟨x20, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x20, "4/b/A", some 10⟩, [], false⟩,
    ⟨⟨x20, "4/b/B", some 11⟩, [], false⟩,
    ⟨⟨x20, "4/b/C", some 12⟩, [], false⟩,
    ⟨⟨x20, "4/b/D", some 13⟩, [], false⟩,
    ⟨⟨x20, "4/b/E", some 14⟩, [], false⟩,
    ⟨⟨x20, "4/b/F", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s335_060_0006 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x21, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x21, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x21, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x21, "2", some 5⟩, [], false⟩,
    ⟨⟨x21, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x21, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x21, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x21, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x21, "3", some 10⟩, [], false⟩,
    ⟨⟨x21, "4", some 11⟩, [], false⟩,
    ⟨⟨x21, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x21, "4/b", some 13⟩, [], false⟩,
    ⟨⟨x21, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x21, "5", some 15⟩, [], false⟩,
    ⟨⟨x21, "5/a", some 16⟩, [], false⟩,
    ⟨⟨x21, "5/b", some 17⟩, [], false⟩,
    ⟨⟨x21, "5/c", some 18⟩, [], false⟩,
    ⟨⟨x21, "6", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s335_060_0007 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x22, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x22, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x22, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x22, "1/b", some 5⟩, [], false⟩,
    ⟨⟨x22, "1/b/A", some 6⟩, [], false⟩,
    ⟨⟨x22, "1/b/B", some 7⟩, [], false⟩,
    ⟨⟨x22, "1/c", some 8⟩, [], false⟩,
    ⟨⟨x22, "1/c/A", some 9⟩, [], false⟩,
    ⟨⟨x22, "2", some 10⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x22, "2/a/A", some 12⟩, [], false⟩,
    ⟨⟨x22, "2/a/B", some 13⟩, [], false⟩,
    ⟨⟨x22, "2/a/C", some 14⟩, [], false⟩,
    ⟨⟨x22, "2/a/D", some 15⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 16⟩, [], false⟩,
    ⟨⟨x22, "2/b/A", some 17⟩, [], false⟩,
    ⟨⟨x22, "2/b/B", some 18⟩, [], false⟩,
    ⟨⟨x22, "2/b/C", some 19⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 20⟩, [], false⟩,
    ⟨⟨x22, "2/c/A", some 21⟩, [], false⟩,
    ⟨⟨x22, "2/c/B", some 22⟩, [], false⟩,
    ⟨⟨x22, "3", some 23⟩, [], false⟩,
    ⟨⟨x22, "4", some 24⟩, [], false⟩,
    ⟨⟨x22, "4/a", some 25⟩, [], false⟩,
    ⟨⟨x22, "4/b", some 26⟩, [], false⟩,
    ⟨⟨x22, "4/c", some 27⟩, [], false⟩,
    ⟨⟨x22, "5", some 28⟩, [], false⟩,
    ⟨⟨x22, "5/a", some 29⟩, [], false⟩,
    ⟨⟨x22, "5/b", some 30⟩, [], false⟩,
    ⟨⟨x22, "5/c", some 31⟩, [], false⟩,
    ⟨⟨x22, "6", some 32⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s335_060_0010 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], false⟩,
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x23, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x23, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x23, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x23, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x23, "1/d", some 8⟩, [], false⟩,
    ⟨⟨x23, "1/d/A", some 9⟩, [], false⟩,
    ⟨⟨x23, "1/d/B", some 10⟩, [], false⟩,
    ⟨⟨x23, "1/d/C", some 11⟩, [], false⟩,
    ⟨⟨x23, "1/d/D", some 12⟩, [], false⟩,
    ⟨⟨x23, "1/d/E", some 13⟩, [], false⟩,
    ⟨⟨x23, "1/e", some 14⟩, [], false⟩,
    ⟨⟨x23, "1/f", some 15⟩, [], false⟩,
    ⟨⟨x23, "2", some 16⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 17⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 18⟩, [], false⟩,
    ⟨⟨x23, "2/c", some 19⟩, [], false⟩,
    ⟨⟨x23, "2/d", some 20⟩, [], false⟩,
    ⟨⟨x23, "2/e", some 21⟩, [], false⟩,
    ⟨⟨x23, "3", some 22⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 23⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 24⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 25⟩, [], false⟩,
    ⟨⟨x23, "3/d", some 26⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s335_060_0020 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s335_060_0030 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x25, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x25, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x25, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x25, "3", some 6⟩, [], false⟩,
    ⟨⟨x25, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x25, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x25, "4", some 9⟩, [], false⟩,
    ⟨⟨x25, "5", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s335_060_0050 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s335_060_0060 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩,
    ⟨⟨x27, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x27, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x27, "3/c", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s335_070_0020 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "3", some 2⟩, [], false⟩,
    ⟨⟨x28, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x28, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x28, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x28, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x28, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x28, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x28, "4", some 9⟩, [], false⟩,
    ⟨⟨x28, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x28, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x28, "4/c", some 12⟩, [], false⟩,
    ⟨⟨x28, "4/d", some 13⟩, [], false⟩,
    ⟨⟨x28, "4/e", some 14⟩, [], false⟩,
    ⟨⟨x28, "4/f", some 15⟩, [], false⟩,
    ⟨⟨x28, "4/g", some 16⟩, [], false⟩,
    ⟨⟨x28, "4/h", some 17⟩, [], false⟩,
    ⟨⟨x28, "4/i", some 18⟩, [], false⟩,
    ⟨⟨x28, "4/j", some 19⟩, [], false⟩,
    ⟨⟨x28, "4/k", some 20⟩, [], false⟩,
    ⟨⟨x28, "5", some 21⟩, [], false⟩,
    ⟨⟨x28, "5/a", some 22⟩, [], false⟩,
    ⟨⟨x28, "5/b", some 23⟩, [], false⟩,
    ⟨⟨x28, "5/c", some 24⟩, [], false⟩,
    ⟨⟨x28, "5/d", some 25⟩, [], false⟩,
    ⟨⟨x28, "5/e", some 26⟩, [], false⟩,
    ⟨⟨x28, "5/f", some 27⟩, [], false⟩,
    ⟨⟨x28, "5/g", some 28⟩, [], false⟩,
    ⟨⟨x28, "5/h", some 29⟩, [], false⟩,
    ⟨⟨x28, "6", some 30⟩, [], false⟩,
    ⟨⟨x28, "6/a", some 31⟩, [], false⟩,
    ⟨⟨x28, "6/b", some 32⟩, [], false⟩,
    ⟨⟨x28, "6/c", some 33⟩, [], false⟩,
    ⟨⟨x28, "6/d", some 34⟩, [], false⟩,
    ⟨⟨x28, "6/e", some 35⟩, [], false⟩,
    ⟨⟨x28, "6/f", some 36⟩, [], false⟩,
    ⟨⟨x28, "6/g", some 37⟩, [], false⟩,
    ⟨⟨x28, "6/h", some 38⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38]⟩

noncomputable def c_s335_070_0040 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x29, "2", some 3⟩, [], false⟩,
    ⟨⟨x29, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x29, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x29, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x29, "2/d", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s335_070_0050 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x30, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x30, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x30, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x30, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x30, "2/e/A", some 7⟩, [], false⟩,
    ⟨⟨x30, "2/e/B", some 8⟩, [], false⟩,
    ⟨⟨x30, "2/e/C", some 9⟩, [], false⟩,
    ⟨⟨x30, "3", some 10⟩, [], false⟩,
    ⟨⟨x30, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x30, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x30, "4", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s335_070_0080 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], false⟩,
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩,
    ⟨⟨x31, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s335_070_0090 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s335_080_0005 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s335_080_0010 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x34, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x34, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x34, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s335_080_0015 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩,
    ⟨⟨x35, "3", some 2⟩, [], false⟩,
    ⟨⟨x35, "4", some 3⟩, [], false⟩,
    ⟨⟨x35, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s335_080_0025 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "3", some 2⟩, [], false⟩,
    ⟨⟨x36, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s335_085_0010 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x37, "2", some 3⟩, [], false⟩,
    ⟨⟨x37, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x37, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x37, "3", some 6⟩, [], false⟩,
    ⟨⟨x37, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x37, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x37, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x37, "3/d", some 10⟩, [], false⟩,
    ⟨⟨x37, "4", some 11⟩, [], false⟩,
    ⟨⟨x37, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x37, "4/b", some 13⟩, [], false⟩,
    ⟨⟨x37, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x37, "4/d", some 15⟩, [], false⟩,
    ⟨⟨x37, "4/d/A", some 16⟩, [], false⟩,
    ⟨⟨x37, "4/d/B", some 17⟩, [], false⟩,
    ⟨⟨x37, "4/d/C", some 18⟩, [], false⟩,
    ⟨⟨x37, "4/d/D", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s335_090_0010 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "2", some 1⟩, [], false⟩,
    ⟨⟨x38, "3", some 2⟩, [], false⟩,
    ⟨⟨x38, "4", some 3⟩, [], false⟩,
    ⟨⟨x38, "5", some 4⟩, [], false⟩,
    ⟨⟨x38, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x38, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x38, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x38, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x38, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x38, "6", some 10⟩, [], false⟩,
    ⟨⟨x38, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x38, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x38, "7", some 13⟩, [], false⟩,
    ⟨⟨x38, "8", some 14⟩, [], false⟩,
    ⟨⟨x38, "9", some 15⟩, [], false⟩,
    ⟨⟨x38, "9/a", some 16⟩, [], false⟩,
    ⟨⟨x38, "9/b", some 17⟩, [], false⟩,
    ⟨⟨x38, "9/c", some 18⟩, [], false⟩,
    ⟨⟨x38, "9/d", some 19⟩, [], false⟩,
    ⟨⟨x38, "9/e", some 20⟩, [], false⟩,
    ⟨⟨x38, "9/f", some 21⟩, [], false⟩,
    ⟨⟨x38, "9/g", some 22⟩, [], false⟩,
    ⟨⟨x38, "9/h", some 23⟩, [], false⟩,
    ⟨⟨x38, "9/i", some 24⟩, [], false⟩,
    ⟨⟨x38, "9/j", some 25⟩, [], false⟩,
    ⟨⟨x38, "9/k", some 26⟩, [], false⟩,
    ⟨⟨x38, "9/k/A", some 27⟩, [], false⟩,
    ⟨⟨x38, "9/k/B", some 28⟩, [], false⟩,
    ⟨⟨x38, "9/k/C", some 29⟩, [], false⟩,
    ⟨⟨x38, "9/k/D", some 30⟩, [], false⟩,
    ⟨⟨x38, "9/l", some 31⟩, [], false⟩,
    ⟨⟨x38, "9/m", some 32⟩, [], false⟩,
    ⟨⟨x38, "9/m/A", some 33⟩, [], false⟩,
    ⟨⟨x38, "9/m/B", some 34⟩, [], false⟩,
    ⟨⟨x38, "9/m/C", some 35⟩, [], false⟩,
    ⟨⟨x38, "9/m/D", some 36⟩, [], false⟩,
    ⟨⟨x38, "9/m/E", some 37⟩, [], false⟩,
    ⟨⟨x38, "9/n", some 38⟩, [], false⟩,
    ⟨⟨x38, "9/o", some 39⟩, [], false⟩,
    ⟨⟨x38, "9/p", some 40⟩, [], false⟩,
    ⟨⟨x38, "10", some 41⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s335_095_0010 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x39, "2", some 4⟩, [], false⟩,
    ⟨⟨x39, "3", some 5⟩, [], false⟩,
    ⟨⟨x39, "4", some 6⟩, [], false⟩,
    ⟨⟨x39, "5", some 7⟩, [], false⟩,
    ⟨⟨x39, "6", some 8⟩, [], false⟩,
    ⟨⟨x39, "7", some 9⟩, [], false⟩,
    ⟨⟨x39, "8", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s335_095_0030 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], false⟩,
    ⟨⟨x40, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x40, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x40, "2", some 3⟩, [], false⟩,
    ⟨⟨x40, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x40, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x40, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x40, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x40, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x40, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x40, "3", some 10⟩, [], false⟩,
    ⟨⟨x40, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x40, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x40, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x40, "4", some 14⟩, [], false⟩,
    ⟨⟨x40, "4/a", some 15⟩, [], false⟩,
    ⟨⟨x40, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x40, "4/c", some 17⟩, [], false⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s335_095_0040 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x41, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x41, "2", some 3⟩, [], false⟩,
    ⟨⟨x41, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x41, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x41, "3", some 6⟩, [], false⟩,
    ⟨⟨x41, "4", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s335_095_0050 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], false⟩,
    ⟨⟨x42, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x42, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x42, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x42, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x42, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x42, "2", some 6⟩, [], false⟩,
    ⟨⟨x42, "3", some 7⟩, [], false⟩,
    ⟨⟨x42, "4", some 8⟩, [], false⟩,
    ⟨⟨x42, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x42, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x42, "5", some 11⟩, [], false⟩,
    ⟨⟨x42, "5/a", some 12⟩, [], false⟩,
    ⟨⟨x42, "5/b", some 13⟩, [], false⟩,
    ⟨⟨x42, "6", some 14⟩, [], false⟩,
    ⟨⟨x42, "7", some 15⟩, [], false⟩,
    ⟨⟨x42, "7/a", some 16⟩, [], false⟩,
    ⟨⟨x42, "7/b", some 17⟩, [], false⟩,
    ⟨⟨x42, "7/c", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s335_095_0060 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], false⟩,
    ⟨⟨x43, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x43, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x43, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x43, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x43, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x43, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x43, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x43, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x43, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x43, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x43, "1/k", some 11⟩, [], false⟩,
    ⟨⟨x43, "2", some 12⟩, [], false⟩,
    ⟨⟨x43, "2/a", some 13⟩, [], false⟩,
    ⟨⟨x43, "2/b", some 14⟩, [], false⟩,
    ⟨⟨x43, "2/c", some 15⟩, [], false⟩,
    ⟨⟨x43, "2/d", some 16⟩, [], false⟩,
    ⟨⟨x43, "2/e", some 17⟩, [], false⟩,
    ⟨⟨x43, "2/f", some 18⟩, [], false⟩,
    ⟨⟨x43, "2/g", some 19⟩, [], false⟩,
    ⟨⟨x43, "2/h", some 20⟩, [], false⟩,
    ⟨⟨x43, "2/i", some 21⟩, [], false⟩,
    ⟨⟨x43, "2/j", some 22⟩, [], false⟩,
    ⟨⟨x43, "2/k", some 23⟩, [], false⟩,
    ⟨⟨x43, "2/l", some 24⟩, [], false⟩,
    ⟨⟨x43, "2/m", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s335_095_0065 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [], false⟩,
    ⟨⟨x44, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x44, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x44, "2", some 3⟩, [], false⟩,
    ⟨⟨x44, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x44, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x44, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x44, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x44, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x44, "2/f", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def all : List Coverage := [c_s335_001_0000, c_s335_001_0005, c_s335_001_0007, c_s335_001_0008, c_s335_001_0009, c_s335_001_0011, c_s335_001_0012, c_s335_005_0010, c_s335_005_0015, c_s335_005_0016, c_s335_005_0020, c_s335_005_0025, c_s335_005_0026, c_s335_005_0030, c_s335_005_0035, c_s335_010_0050, c_s335_010_0060, c_s335_010_0070, c_s335_010_0080, c_s335_040_0005, c_s335_060_0005, c_s335_060_0006, c_s335_060_0007, c_s335_060_0010, c_s335_060_0020, c_s335_060_0030, c_s335_060_0050, c_s335_060_0060, c_s335_070_0020, c_s335_070_0040, c_s335_070_0050, c_s335_070_0080, c_s335_070_0090, c_s335_080_0005, c_s335_080_0010, c_s335_080_0015, c_s335_080_0025, c_s335_085_0010, c_s335_090_0010, c_s335_095_0010, c_s335_095_0030, c_s335_095_0040, c_s335_095_0050, c_s335_095_0060, c_s335_095_0065]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s335_001_0000, c_s335_001_0005, c_s335_001_0007, c_s335_001_0008, c_s335_001_0009, c_s335_001_0011, c_s335_001_0012, c_s335_005_0010, c_s335_005_0015, c_s335_005_0016, c_s335_005_0020, c_s335_005_0025, c_s335_005_0026, c_s335_005_0030, c_s335_005_0035, c_s335_010_0050, c_s335_010_0060, c_s335_010_0070, c_s335_010_0080, c_s335_040_0005, c_s335_060_0005, c_s335_060_0006, c_s335_060_0007, c_s335_060_0010, c_s335_060_0020].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s335_060_0030, c_s335_060_0050, c_s335_060_0060, c_s335_070_0020, c_s335_070_0040, c_s335_070_0050, c_s335_070_0080, c_s335_070_0090, c_s335_080_0005, c_s335_080_0010, c_s335_080_0015, c_s335_080_0025, c_s335_085_0010, c_s335_090_0010, c_s335_095_0010, c_s335_095_0030, c_s335_095_0040, c_s335_095_0050, c_s335_095_0060, c_s335_095_0065].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T335.N0
