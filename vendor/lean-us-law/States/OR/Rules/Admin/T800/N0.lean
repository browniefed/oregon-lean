import UsLaw.Kernel.Norm
import States.OR.Admin.T800.S0

namespace States.OR.Rules.Admin.T800.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T800.«s800-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T800.«s800-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T800.«s800-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T800.«s800-001-0015»
noncomputable abbrev x4 : Sec := States.OR.Admin.T800.«s800-001-0020»
noncomputable abbrev x5 : Sec := States.OR.Admin.T800.«s800-001-0025»
noncomputable abbrev x6 : Sec := States.OR.Admin.T800.«s800-010-0015»
noncomputable abbrev x7 : Sec := States.OR.Admin.T800.«s800-010-0017»
noncomputable abbrev x8 : Sec := States.OR.Admin.T800.«s800-010-0020»
noncomputable abbrev x9 : Sec := States.OR.Admin.T800.«s800-010-0025»
noncomputable abbrev x10 : Sec := States.OR.Admin.T800.«s800-010-0030»
noncomputable abbrev x11 : Sec := States.OR.Admin.T800.«s800-010-0035»
noncomputable abbrev x12 : Sec := States.OR.Admin.T800.«s800-010-0040»
noncomputable abbrev x13 : Sec := States.OR.Admin.T800.«s800-010-0041»
noncomputable abbrev x14 : Sec := States.OR.Admin.T800.«s800-010-0042»
noncomputable abbrev x15 : Sec := States.OR.Admin.T800.«s800-010-0045»
noncomputable abbrev x16 : Sec := States.OR.Admin.T800.«s800-010-0050»
noncomputable abbrev x17 : Sec := States.OR.Admin.T800.«s800-015-0005»
noncomputable abbrev x18 : Sec := States.OR.Admin.T800.«s800-015-0010»
noncomputable abbrev x19 : Sec := States.OR.Admin.T800.«s800-015-0015»
noncomputable abbrev x20 : Sec := States.OR.Admin.T800.«s800-015-0020»
noncomputable abbrev x21 : Sec := States.OR.Admin.T800.«s800-015-0030»
noncomputable abbrev x22 : Sec := States.OR.Admin.T800.«s800-016-0001»
noncomputable abbrev x23 : Sec := States.OR.Admin.T800.«s800-020-0015»
noncomputable abbrev x24 : Sec := States.OR.Admin.T800.«s800-020-0020»
noncomputable abbrev x25 : Sec := States.OR.Admin.T800.«s800-020-0022»
noncomputable abbrev x26 : Sec := States.OR.Admin.T800.«s800-020-0025»
noncomputable abbrev x27 : Sec := States.OR.Admin.T800.«s800-020-0026»
noncomputable abbrev x28 : Sec := States.OR.Admin.T800.«s800-020-0030»
noncomputable abbrev x29 : Sec := States.OR.Admin.T800.«s800-020-0031»
noncomputable abbrev x30 : Sec := States.OR.Admin.T800.«s800-020-0035»
noncomputable abbrev x31 : Sec := States.OR.Admin.T800.«s800-020-0065»
noncomputable abbrev x32 : Sec := States.OR.Admin.T800.«s800-025-0010»
noncomputable abbrev x33 : Sec := States.OR.Admin.T800.«s800-025-0020»
noncomputable abbrev x34 : Sec := States.OR.Admin.T800.«s800-025-0023»
noncomputable abbrev x35 : Sec := States.OR.Admin.T800.«s800-025-0025»
noncomputable abbrev x36 : Sec := States.OR.Admin.T800.«s800-025-0027»
noncomputable abbrev x37 : Sec := States.OR.Admin.T800.«s800-025-0029»
noncomputable abbrev x38 : Sec := States.OR.Admin.T800.«s800-025-0030»
noncomputable abbrev x39 : Sec := States.OR.Admin.T800.«s800-025-0040»
noncomputable abbrev x40 : Sec := States.OR.Admin.T800.«s800-025-0050»
noncomputable abbrev x41 : Sec := States.OR.Admin.T800.«s800-025-0060»
noncomputable abbrev x42 : Sec := States.OR.Admin.T800.«s800-025-0070»
noncomputable abbrev x43 : Sec := States.OR.Admin.T800.«s800-030-0025»
noncomputable abbrev x44 : Sec := States.OR.Admin.T800.«s800-030-0030»
noncomputable abbrev x45 : Sec := States.OR.Admin.T800.«s800-030-0035»
noncomputable abbrev x46 : Sec := States.OR.Admin.T800.«s800-030-0045»
noncomputable abbrev x47 : Sec := States.OR.Admin.T800.«s800-030-0050»

noncomputable def c_s800_001_0000 : Coverage :=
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

noncomputable def c_s800_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s800_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s800_001_0015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s800_001_0020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x4, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x4, "4", some 5⟩, [], false⟩,
    ⟨⟨x4, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x4, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x4, "4/c", some 8⟩, [], false⟩,
    ⟨⟨x4, "5", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s800_001_0025 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s800_010_0015 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x6, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x6, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x6, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x6, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x6, "5", some 9⟩, [], false⟩,
    ⟨⟨x6, "6", some 10⟩, [], false⟩,
    ⟨⟨x6, "7", some 11⟩, [], false⟩,
    ⟨⟨x6, "8", some 12⟩, [], false⟩,
    ⟨⟨x6, "9", some 13⟩, [], false⟩,
    ⟨⟨x6, "10", some 14⟩, [], false⟩,
    ⟨⟨x6, "11", some 15⟩, [], false⟩,
    ⟨⟨x6, "12", some 16⟩, [], false⟩,
    ⟨⟨x6, "13", some 17⟩, [], false⟩,
    ⟨⟨x6, "14", some 18⟩, [], false⟩,
    ⟨⟨x6, "15", some 19⟩, [], false⟩,
    ⟨⟨x6, "16", some 20⟩, [], false⟩,
    ⟨⟨x6, "17", some 21⟩, [], false⟩,
    ⟨⟨x6, "18", some 22⟩, [], false⟩,
    ⟨⟨x6, "19", some 23⟩, [], false⟩,
    ⟨⟨x6, "20", some 24⟩, [], false⟩,
    ⟨⟨x6, "21", some 25⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s800_010_0017 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩,
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s800_010_0020 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x8, "2", some 5⟩, [], false⟩,
    ⟨⟨x8, "3", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s800_010_0025 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩,
    ⟨⟨x9, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x9, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x9, "6/c", some 8⟩, [], false⟩,
    ⟨⟨x9, "7", some 9⟩, [], false⟩,
    ⟨⟨x9, "7/a", some 10⟩, [], false⟩,
    ⟨⟨x9, "7/b", some 11⟩, [], false⟩,
    ⟨⟨x9, "7/c", some 12⟩, [], false⟩,
    ⟨⟨x9, "7/d", some 13⟩, [], false⟩,
    ⟨⟨x9, "7/e", some 14⟩, [], false⟩,
    ⟨⟨x9, "7/e/A", some 15⟩, [], false⟩,
    ⟨⟨x9, "7/e/B", some 16⟩, [], false⟩,
    ⟨⟨x9, "8", some 17⟩, [], false⟩,
    ⟨⟨x9, "9", some 18⟩, [], false⟩,
    ⟨⟨x9, "10", some 19⟩, [], false⟩,
    ⟨⟨x9, "11", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s800_010_0030 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x10, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x10, "4", some 5⟩, [], false⟩,
    ⟨⟨x10, "5", some 6⟩, [], false⟩,
    ⟨⟨x10, "6", some 7⟩, [], false⟩,
    ⟨⟨x10, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x10, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x10, "6/c", some 10⟩, [], false⟩,
    ⟨⟨x10, "7", some 11⟩, [], false⟩,
    ⟨⟨x10, "8", some 12⟩, [], false⟩,
    ⟨⟨x10, "9", some 13⟩, [], false⟩,
    ⟨⟨x10, "9/a", some 14⟩, [], false⟩,
    ⟨⟨x10, "9/b", some 15⟩, [], false⟩,
    ⟨⟨x10, "9/c", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s800_010_0035 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s800_010_0040 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s800_010_0041 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s800_010_0042 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s800_010_0045 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s800_010_0050 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x16, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x16, "4", some 6⟩, [], false⟩,
    ⟨⟨x16, "5", some 7⟩, [], false⟩,
    ⟨⟨x16, "5/a", some 8⟩, [], false⟩,
    ⟨⟨x16, "5/b", some 9⟩, [], false⟩,
    ⟨⟨x16, "5/c", some 10⟩, [], false⟩,
    ⟨⟨x16, "6", some 11⟩, [], false⟩,
    ⟨⟨x16, "7", some 12⟩, [], false⟩,
    ⟨⟨x16, "8", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s800_015_0005 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x17, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x17, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x17, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x17, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x17, "4", some 8⟩, [], false⟩,
    ⟨⟨x17, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x17, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x17, "4/c", some 11⟩, [], false⟩,
    ⟨⟨x17, "4/d", some 12⟩, [], false⟩,
    ⟨⟨x17, "5", some 13⟩, [], false⟩,
    ⟨⟨x17, "6", some 14⟩, [], false⟩,
    ⟨⟨x17, "7", some 15⟩, [], false⟩,
    ⟨⟨x17, "7/a", some 16⟩, [], false⟩,
    ⟨⟨x17, "7/b", some 17⟩, [], false⟩,
    ⟨⟨x17, "7/c", some 18⟩, [], false⟩,
    ⟨⟨x17, "8", some 19⟩, [], false⟩,
    ⟨⟨x17, "9", some 20⟩, [], false⟩,
    ⟨⟨x17, "9/a", some 21⟩, [], false⟩,
    ⟨⟨x17, "9/b", some 22⟩, [], false⟩,
    ⟨⟨x17, "9/c", some 23⟩, [], false⟩,
    ⟨⟨x17, "9/d", some 24⟩, [], false⟩,
    ⟨⟨x17, "10", some 25⟩, [], false⟩,
    ⟨⟨x17, "11", some 26⟩, [], false⟩,
    ⟨⟨x17, "12", some 27⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s800_015_0010 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩,
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x18, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x18, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x18, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x18, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x18, "4", some 8⟩, [], false⟩,
    ⟨⟨x18, "5", some 9⟩, [], false⟩,
    ⟨⟨x18, "6", some 10⟩, [], false⟩,
    ⟨⟨x18, "7", some 11⟩, [], false⟩,
    ⟨⟨x18, "8", some 12⟩, [], false⟩,
    ⟨⟨x18, "9", some 13⟩, [], false⟩,
    ⟨⟨x18, "10", some 14⟩, [], false⟩,
    ⟨⟨x18, "11", some 15⟩, [], false⟩,
    ⟨⟨x18, "12", some 16⟩, [], false⟩,
    ⟨⟨x18, "12/a", some 17⟩, [], false⟩,
    ⟨⟨x18, "12/b", some 18⟩, [], false⟩,
    ⟨⟨x18, "12/c", some 19⟩, [], false⟩,
    ⟨⟨x18, "13", some 20⟩, [], false⟩,
    ⟨⟨x18, "14", some 21⟩, [], false⟩,
    ⟨⟨x18, "15", some 22⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s800_015_0015 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩,
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩,
    ⟨⟨x19, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x19, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x19, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x19, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x19, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x19, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x19, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x19, "4", some 10⟩, [], false⟩,
    ⟨⟨x19, "5", some 11⟩, [], false⟩,
    ⟨⟨x19, "6", some 12⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s800_015_0020 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩,
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x20, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x20, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x20, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x20, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x20, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x20, "3", some 9⟩, [], false⟩,
    ⟨⟨x20, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x20, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x20, "3/c", some 12⟩, [], false⟩,
    ⟨⟨x20, "3/d", some 13⟩, [], false⟩,
    ⟨⟨x20, "3/e", some 14⟩, [], false⟩,
    ⟨⟨x20, "3/f", some 15⟩, [], false⟩,
    ⟨⟨x20, "3/g", some 16⟩, [], false⟩,
    ⟨⟨x20, "3/h", some 17⟩, [], false⟩,
    ⟨⟨x20, "3/i", some 18⟩, [], false⟩,
    ⟨⟨x20, "4", some 19⟩, [], false⟩,
    ⟨⟨x20, "5", some 20⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s800_015_0030 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x21, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x21, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x21, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x21, "1/d/A", some 5⟩, [], false⟩,
    ⟨⟨x21, "1/d/B", some 6⟩, [], false⟩,
    ⟨⟨x21, "1/d/C", some 7⟩, [], false⟩,
    ⟨⟨x21, "1/d/D", some 8⟩, [], false⟩,
    ⟨⟨x21, "1/d/E", some 9⟩, [], false⟩,
    ⟨⟨x21, "1/d/F", some 10⟩, [], false⟩,
    ⟨⟨x21, "2", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s800_016_0001 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x22, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x22, "2", some 4⟩, [], false⟩,
    ⟨⟨x22, "3", some 5⟩, [], false⟩,
    ⟨⟨x22, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s800_020_0015 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x23, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x23, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x23, "2", some 6⟩, [], false⟩,
    ⟨⟨x23, "3", some 7⟩, [], false⟩,
    ⟨⟨x23, "4", some 8⟩, [], false⟩,
    ⟨⟨x23, "5", some 9⟩, [], false⟩,
    ⟨⟨x23, "6", some 10⟩, [], false⟩,
    ⟨⟨x23, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x23, "6/a/A", some 12⟩, [], false⟩,
    ⟨⟨x23, "6/a/B", some 13⟩, [], false⟩,
    ⟨⟨x23, "6/b", some 14⟩, [], false⟩,
    ⟨⟨x23, "7", some 15⟩, [], false⟩,
    ⟨⟨x23, "8", some 16⟩, [], false⟩,
    ⟨⟨x23, "8/a", some 17⟩, [], false⟩,
    ⟨⟨x23, "8/b", some 18⟩, [], false⟩,
    ⟨⟨x23, "9", some 19⟩, [], false⟩,
    ⟨⟨x23, "9/a", some 20⟩, [], false⟩,
    ⟨⟨x23, "9/b", some 21⟩, [], false⟩,
    ⟨⟨x23, "9/c", some 22⟩, [], false⟩,
    ⟨⟨x23, "9/d", some 23⟩, [], false⟩,
    ⟨⟨x23, "10", some 24⟩, [], false⟩,
    ⟨⟨x23, "10/a", some 25⟩, [], false⟩,
    ⟨⟨x23, "10/b", some 26⟩, [], false⟩,
    ⟨⟨x23, "10/c", some 27⟩, [], false⟩,
    ⟨⟨x23, "11", some 28⟩, [], false⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s800_020_0020 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "3", some 2⟩, [], false⟩,
    ⟨⟨x24, "4", some 3⟩, [], false⟩,
    ⟨⟨x24, "5", some 4⟩, [], false⟩,
    ⟨⟨x24, "6", some 5⟩, [], false⟩,
    ⟨⟨x24, "7", some 6⟩, [], false⟩,
    ⟨⟨x24, "8", some 7⟩, [], false⟩,
    ⟨⟨x24, "9", some 8⟩, [], false⟩,
    ⟨⟨x24, "10", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s800_020_0022 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x25, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x25, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x25, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x25, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x25, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x25, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x25, "3", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s800_020_0025 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], false⟩,
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x26, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x26, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x26, "1/f", some 5⟩, [], false⟩,
    ⟨⟨x26, "1/g", some 6⟩, [], false⟩,
    ⟨⟨x26, "1/h", some 7⟩, [], false⟩,
    ⟨⟨x26, "1/i", some 8⟩, [], false⟩,
    ⟨⟨x26, "2", some 9⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x26, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x26, "2/d", some 13⟩, [], false⟩,
    ⟨⟨x26, "2/e", some 14⟩, [], false⟩,
    ⟨⟨x26, "2/f", some 15⟩, [], false⟩,
    ⟨⟨x26, "2/g", some 16⟩, [], false⟩,
    ⟨⟨x26, "2/h", some 17⟩, [], false⟩,
    ⟨⟨x26, "2/i", some 18⟩, [], false⟩,
    ⟨⟨x26, "3", some 19⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 20⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 21⟩, [], false⟩,
    ⟨⟨x26, "3/c", some 22⟩, [], false⟩,
    ⟨⟨x26, "3/d", some 23⟩, [], false⟩,
    ⟨⟨x26, "3/e", some 24⟩, [], false⟩,
    ⟨⟨x26, "4", some 25⟩, [], false⟩,
    ⟨⟨x26, "4/a", some 26⟩, [], false⟩,
    ⟨⟨x26, "4/b", some 27⟩, [], false⟩,
    ⟨⟨x26, "5", some 28⟩, [], false⟩,
    ⟨⟨x26, "5/a", some 29⟩, [], false⟩,
    ⟨⟨x26, "5/b", some 30⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s800_020_0026 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩,
    ⟨⟨x27, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x27, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x27, "4", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s800_020_0030 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "3", some 2⟩, [], false⟩,
    ⟨⟨x28, "4", some 3⟩, [], false⟩,
    ⟨⟨x28, "5", some 4⟩, [], false⟩,
    ⟨⟨x28, "6", some 5⟩, [], false⟩,
    ⟨⟨x28, "7", some 6⟩, [], false⟩,
    ⟨⟨x28, "8", some 7⟩, [], false⟩,
    ⟨⟨x28, "9", some 8⟩, [], false⟩,
    ⟨⟨x28, "10", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s800_020_0031 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s800_020_0035 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], false⟩,
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩,
    ⟨⟨x30, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s800_020_0065 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s800_025_0010 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], false⟩,
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩,
    ⟨⟨x32, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s800_025_0020 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x33, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x33, "2", some 4⟩, [], false⟩,
    ⟨⟨x33, "3", some 5⟩, [], false⟩,
    ⟨⟨x33, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s800_025_0023 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], false⟩,
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩,
    ⟨⟨x34, "3", some 2⟩, [], false⟩,
    ⟨⟨x34, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s800_025_0025 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x35, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x35, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x35, "2", some 4⟩, [], false⟩,
    ⟨⟨x35, "3", some 5⟩, [], false⟩,
    ⟨⟨x35, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s800_025_0027 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x36, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x36, "3", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s800_025_0029 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s800_025_0030 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x38, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x38, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x38, "2", some 4⟩, [], false⟩,
    ⟨⟨x38, "3", some 5⟩, [], false⟩,
    ⟨⟨x38, "4", some 6⟩, [], false⟩,
    ⟨⟨x38, "5", some 7⟩, [], false⟩,
    ⟨⟨x38, "5/a", some 8⟩, [], false⟩,
    ⟨⟨x38, "5/b", some 9⟩, [], false⟩,
    ⟨⟨x38, "5/c", some 10⟩, [], false⟩,
    ⟨⟨x38, "6", some 11⟩, [], false⟩,
    ⟨⟨x38, "7", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s800_025_0040 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "2", some 1⟩, [], false⟩,
    ⟨⟨x39, "3", some 2⟩, [], false⟩,
    ⟨⟨x39, "4", some 3⟩, [], false⟩,
    ⟨⟨x39, "5", some 4⟩, [], false⟩,
    ⟨⟨x39, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x39, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x39, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x39, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x39, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x39, "6", some 10⟩, [], false⟩,
    ⟨⟨x39, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x39, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x39, "7", some 13⟩, [], false⟩,
    ⟨⟨x39, "8", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s800_025_0050 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩,
    ⟨⟨x40, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x40, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x40, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x40, "2/c/A", some 5⟩, [], false⟩,
    ⟨⟨x40, "2/c/B", some 6⟩, [], false⟩,
    ⟨⟨x40, "2/c/C", some 7⟩, [], false⟩,
    ⟨⟨x40, "2/c/D", some 8⟩, [], false⟩,
    ⟨⟨x40, "2/c/E", some 9⟩, [], false⟩,
    ⟨⟨x40, "3", some 10⟩, [], false⟩,
    ⟨⟨x40, "4", some 11⟩, [], false⟩,
    ⟨⟨x40, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x40, "4/b", some 13⟩, [], false⟩,
    ⟨⟨x40, "4/b/A", some 14⟩, [], false⟩,
    ⟨⟨x40, "4/b/B", some 15⟩, [], false⟩,
    ⟨⟨x40, "4/b/C", some 16⟩, [], false⟩,
    ⟨⟨x40, "5", some 17⟩, [], false⟩,
    ⟨⟨x40, "6", some 18⟩, [], false⟩,
    ⟨⟨x40, "7", some 19⟩, [], false⟩,
    ⟨⟨x40, "8", some 20⟩, [], false⟩,
    ⟨⟨x40, "8/a", some 21⟩, [], false⟩,
    ⟨⟨x40, "8/b", some 22⟩, [], false⟩,
    ⟨⟨x40, "9", some 23⟩, [], false⟩,
    ⟨⟨x40, "9/a", some 24⟩, [], false⟩,
    ⟨⟨x40, "9/b", some 25⟩, [], false⟩,
    ⟨⟨x40, "9/c", some 26⟩, [], false⟩,
    ⟨⟨x40, "9/d", some 27⟩, [], false⟩,
    ⟨⟨x40, "10", some 28⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s800_025_0060 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "2", some 1⟩, [], false⟩,
    ⟨⟨x41, "3", some 4⟩, [], false⟩,
    ⟨⟨x41, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x41, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x41, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x41, "3/d", some 8⟩, [], false⟩,
    ⟨⟨x41, "3/e", some 9⟩, [], false⟩,
    ⟨⟨x41, "4", some 10⟩, [], false⟩,
    ⟨⟨x41, "5", some 11⟩, [], false⟩,
    ⟨⟨x41, "6", some 12⟩, [], false⟩,
    ⟨⟨x41, "7", some 13⟩, [], false⟩,
    ⟨⟨x41, "8", some 14⟩, [], false⟩],
    [some 0, some 1, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s800_025_0070 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], false⟩,
    ⟨⟨x42, "2", some 1⟩, [], false⟩,
    ⟨⟨x42, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s800_030_0025 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], false⟩,
    ⟨⟨x43, "2", some 1⟩, [], false⟩,
    ⟨⟨x43, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x43, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x43, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x43, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x43, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x43, "3", some 7⟩, [], false⟩,
    ⟨⟨x43, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s800_030_0030 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [], false⟩,
    ⟨⟨x44, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s800_030_0035 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [], false⟩,
    ⟨⟨x45, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s800_030_0045 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s800_030_0050 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [], false⟩,
    ⟨⟨x47, "1", some 0⟩, [], false⟩,
    ⟨⟨x47, "2", some 1⟩, [], false⟩,
    ⟨⟨x47, "3", some 2⟩, [], false⟩,
    ⟨⟨x47, "4", some 5⟩, [], false⟩,
    ⟨⟨x47, "5", some 6⟩, [], false⟩,
    ⟨⟨x47, "6", some 7⟩, [], false⟩,
    ⟨⟨x47, "7", some 8⟩, [], false⟩,
    ⟨⟨x47, "7/a", some 9⟩, [], false⟩,
    ⟨⟨x47, "7/b", some 10⟩, [], false⟩,
    ⟨⟨x47, "7/c", some 11⟩, [], false⟩,
    ⟨⟨x47, "7/d", some 12⟩, [], false⟩,
    ⟨⟨x47, "8", some 13⟩, [], false⟩,
    ⟨⟨x47, "9", some 14⟩, [], false⟩,
    ⟨⟨x47, "9/a", some 15⟩, [], false⟩,
    ⟨⟨x47, "9/b", some 16⟩, [], false⟩,
    ⟨⟨x47, "9/c", some 17⟩, [], false⟩,
    ⟨⟨x47, "9/d", some 18⟩, [], false⟩,
    ⟨⟨x47, "9/d/A", some 19⟩, [], false⟩,
    ⟨⟨x47, "9/d/B", some 20⟩, [], false⟩,
    ⟨⟨x47, "9/e", some 21⟩, [], false⟩,
    ⟨⟨x47, "9/f", some 22⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def all : List Coverage := [c_s800_001_0000, c_s800_001_0005, c_s800_001_0010, c_s800_001_0015, c_s800_001_0020, c_s800_001_0025, c_s800_010_0015, c_s800_010_0017, c_s800_010_0020, c_s800_010_0025, c_s800_010_0030, c_s800_010_0035, c_s800_010_0040, c_s800_010_0041, c_s800_010_0042, c_s800_010_0045, c_s800_010_0050, c_s800_015_0005, c_s800_015_0010, c_s800_015_0015, c_s800_015_0020, c_s800_015_0030, c_s800_016_0001, c_s800_020_0015, c_s800_020_0020, c_s800_020_0022, c_s800_020_0025, c_s800_020_0026, c_s800_020_0030, c_s800_020_0031, c_s800_020_0035, c_s800_020_0065, c_s800_025_0010, c_s800_025_0020, c_s800_025_0023, c_s800_025_0025, c_s800_025_0027, c_s800_025_0029, c_s800_025_0030, c_s800_025_0040, c_s800_025_0050, c_s800_025_0060, c_s800_025_0070, c_s800_030_0025, c_s800_030_0030, c_s800_030_0035, c_s800_030_0045, c_s800_030_0050]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s800_001_0000, c_s800_001_0005, c_s800_001_0010, c_s800_001_0015, c_s800_001_0020, c_s800_001_0025, c_s800_010_0015, c_s800_010_0017, c_s800_010_0020, c_s800_010_0025, c_s800_010_0030, c_s800_010_0035, c_s800_010_0040, c_s800_010_0041, c_s800_010_0042, c_s800_010_0045, c_s800_010_0050, c_s800_015_0005, c_s800_015_0010, c_s800_015_0015, c_s800_015_0020, c_s800_015_0030, c_s800_016_0001, c_s800_020_0015, c_s800_020_0020, c_s800_020_0022, c_s800_020_0025].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s800_020_0026, c_s800_020_0030, c_s800_020_0031, c_s800_020_0035, c_s800_020_0065, c_s800_025_0010, c_s800_025_0020, c_s800_025_0023, c_s800_025_0025, c_s800_025_0027, c_s800_025_0029, c_s800_025_0030, c_s800_025_0040, c_s800_025_0050, c_s800_025_0060, c_s800_025_0070, c_s800_030_0025, c_s800_030_0030, c_s800_030_0035, c_s800_030_0045, c_s800_030_0050].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T800.N0
