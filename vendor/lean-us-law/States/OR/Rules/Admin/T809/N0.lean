import UsLaw.Kernel.Norm
import States.OR.Admin.T809.S0

namespace States.OR.Rules.Admin.T809.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T809.«s809-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T809.«s809-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T809.«s809-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T809.«s809-001-0015»
noncomputable abbrev x4 : Sec := States.OR.Admin.T809.«s809-001-0035»
noncomputable abbrev x5 : Sec := States.OR.Admin.T809.«s809-003-0000»
noncomputable abbrev x6 : Sec := States.OR.Admin.T809.«s809-005-0000»
noncomputable abbrev x7 : Sec := States.OR.Admin.T809.«s809-005-0005»
noncomputable abbrev x8 : Sec := States.OR.Admin.T809.«s809-010-0001»
noncomputable abbrev x9 : Sec := States.OR.Admin.T809.«s809-010-0025»
noncomputable abbrev x10 : Sec := States.OR.Admin.T809.«s809-015-0000»
noncomputable abbrev x11 : Sec := States.OR.Admin.T809.«s809-015-0005»
noncomputable abbrev x12 : Sec := States.OR.Admin.T809.«s809-015-0010»
noncomputable abbrev x13 : Sec := States.OR.Admin.T809.«s809-015-0020»
noncomputable abbrev x14 : Sec := States.OR.Admin.T809.«s809-020-0001»
noncomputable abbrev x15 : Sec := States.OR.Admin.T809.«s809-020-0006»
noncomputable abbrev x16 : Sec := States.OR.Admin.T809.«s809-020-0011»
noncomputable abbrev x17 : Sec := States.OR.Admin.T809.«s809-020-0025»
noncomputable abbrev x18 : Sec := States.OR.Admin.T809.«s809-020-0030»
noncomputable abbrev x19 : Sec := States.OR.Admin.T809.«s809-025-0000»
noncomputable abbrev x20 : Sec := States.OR.Admin.T809.«s809-025-0010»
noncomputable abbrev x21 : Sec := States.OR.Admin.T809.«s809-025-0015»
noncomputable abbrev x22 : Sec := States.OR.Admin.T809.«s809-025-0020»
noncomputable abbrev x23 : Sec := States.OR.Admin.T809.«s809-025-0025»
noncomputable abbrev x24 : Sec := States.OR.Admin.T809.«s809-025-0030»
noncomputable abbrev x25 : Sec := States.OR.Admin.T809.«s809-025-0035»
noncomputable abbrev x26 : Sec := States.OR.Admin.T809.«s809-025-0040»
noncomputable abbrev x27 : Sec := States.OR.Admin.T809.«s809-025-0045»
noncomputable abbrev x28 : Sec := States.OR.Admin.T809.«s809-030-0000»
noncomputable abbrev x29 : Sec := States.OR.Admin.T809.«s809-030-0005»
noncomputable abbrev x30 : Sec := States.OR.Admin.T809.«s809-030-0010»
noncomputable abbrev x31 : Sec := States.OR.Admin.T809.«s809-030-0015»
noncomputable abbrev x32 : Sec := States.OR.Admin.T809.«s809-030-0020»
noncomputable abbrev x33 : Sec := States.OR.Admin.T809.«s809-030-0022»
noncomputable abbrev x34 : Sec := States.OR.Admin.T809.«s809-030-0025»
noncomputable abbrev x35 : Sec := States.OR.Admin.T809.«s809-040-0000»
noncomputable abbrev x36 : Sec := States.OR.Admin.T809.«s809-040-0001»
noncomputable abbrev x37 : Sec := States.OR.Admin.T809.«s809-040-0002»
noncomputable abbrev x38 : Sec := States.OR.Admin.T809.«s809-040-0003»
noncomputable abbrev x39 : Sec := States.OR.Admin.T809.«s809-040-0004»
noncomputable abbrev x40 : Sec := States.OR.Admin.T809.«s809-040-0005»
noncomputable abbrev x41 : Sec := States.OR.Admin.T809.«s809-040-0006»
noncomputable abbrev x42 : Sec := States.OR.Admin.T809.«s809-040-0008»
noncomputable abbrev x43 : Sec := States.OR.Admin.T809.«s809-040-0009»
noncomputable abbrev x44 : Sec := States.OR.Admin.T809.«s809-040-0010»
noncomputable abbrev x45 : Sec := States.OR.Admin.T809.«s809-040-0011»
noncomputable abbrev x46 : Sec := States.OR.Admin.T809.«s809-040-0020»
noncomputable abbrev x47 : Sec := States.OR.Admin.T809.«s809-040-0021»
noncomputable abbrev x48 : Sec := States.OR.Admin.T809.«s809-040-0022»
noncomputable abbrev x49 : Sec := States.OR.Admin.T809.«s809-040-0023»
noncomputable abbrev x50 : Sec := States.OR.Admin.T809.«s809-040-0030»
noncomputable abbrev x51 : Sec := States.OR.Admin.T809.«s809-050-0000»
noncomputable abbrev x52 : Sec := States.OR.Admin.T809.«s809-050-0005»
noncomputable abbrev x53 : Sec := States.OR.Admin.T809.«s809-050-0010»
noncomputable abbrev x54 : Sec := States.OR.Admin.T809.«s809-050-0015»
noncomputable abbrev x55 : Sec := States.OR.Admin.T809.«s809-050-0025»
noncomputable abbrev x56 : Sec := States.OR.Admin.T809.«s809-050-0050»
noncomputable abbrev x57 : Sec := States.OR.Admin.T809.«s809-055-0000»
noncomputable abbrev x58 : Sec := States.OR.Admin.T809.«s809-055-0010»
noncomputable abbrev x59 : Sec := States.OR.Admin.T809.«s809-055-0020»
noncomputable abbrev x60 : Sec := States.OR.Admin.T809.«s809-060-0001»
noncomputable abbrev x61 : Sec := States.OR.Admin.T809.«s809-060-0002»
noncomputable abbrev x62 : Sec := States.OR.Admin.T809.«s809-060-0003»

noncomputable def c_s809_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x0, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x0, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x0, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x0, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x0, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x0, "3/g", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s809_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_001_0015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x3, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x3, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x3, "3", some 8⟩, [], false⟩,
    ⟨⟨x3, "4", some 9⟩, [], false⟩,
    ⟨⟨x3, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x3, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x3, "4/b/A", some 12⟩, [], false⟩,
    ⟨⟨x3, "4/b/B", some 13⟩, [], false⟩,
    ⟨⟨x3, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x3, "4/d", some 15⟩, [], false⟩,
    ⟨⟨x3, "4/d/A", some 16⟩, [], false⟩,
    ⟨⟨x3, "4/d/B", some 17⟩, [], false⟩,
    ⟨⟨x3, "4/d/C", some 18⟩, [], false⟩,
    ⟨⟨x3, "4/e", some 19⟩, [], false⟩,
    ⟨⟨x3, "4/e/A", some 20⟩, [], false⟩,
    ⟨⟨x3, "4/e/B", some 21⟩, [], false⟩,
    ⟨⟨x3, "4/e/C", some 22⟩, [], false⟩,
    ⟨⟨x3, "4/f", some 23⟩, [], false⟩,
    ⟨⟨x3, "4/g", some 24⟩, [], false⟩,
    ⟨⟨x3, "5", some 25⟩, [], false⟩,
    ⟨⟨x3, "5/a", some 26⟩, [], false⟩,
    ⟨⟨x3, "5/b", some 27⟩, [], false⟩,
    ⟨⟨x3, "5/c", some 28⟩, [], false⟩,
    ⟨⟨x3, "6", some 29⟩, [], false⟩,
    ⟨⟨x3, "6/a", some 30⟩, [], false⟩,
    ⟨⟨x3, "6/b", some 31⟩, [], false⟩,
    ⟨⟨x3, "6/c", some 32⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s809_001_0035 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩,
    ⟨⟨x4, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x4, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x4, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x4, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x4, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x4, "6", some 10⟩, [], false⟩,
    ⟨⟨x4, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x4, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x4, "7", some 13⟩, [], false⟩,
    ⟨⟨x4, "8", some 14⟩, [], false⟩,
    ⟨⟨x4, "9", some 15⟩, [], false⟩,
    ⟨⟨x4, "9/a", some 16⟩, [], false⟩,
    ⟨⟨x4, "9/b", some 17⟩, [], false⟩,
    ⟨⟨x4, "9/c", some 18⟩, [], false⟩,
    ⟨⟨x4, "9/d", some 19⟩, [], false⟩,
    ⟨⟨x4, "9/e", some 20⟩, [], false⟩,
    ⟨⟨x4, "9/f", some 21⟩, [], false⟩,
    ⟨⟨x4, "9/g", some 22⟩, [], false⟩,
    ⟨⟨x4, "9/h", some 23⟩, [], false⟩,
    ⟨⟨x4, "9/i", some 24⟩, [], false⟩,
    ⟨⟨x4, "9/j", some 25⟩, [], false⟩,
    ⟨⟨x4, "9/k", some 26⟩, [], false⟩,
    ⟨⟨x4, "9/k/A", some 27⟩, [], false⟩,
    ⟨⟨x4, "9/k/B", some 28⟩, [], false⟩,
    ⟨⟨x4, "9/k/C", some 29⟩, [], false⟩,
    ⟨⟨x4, "9/k/D", some 30⟩, [], false⟩,
    ⟨⟨x4, "9/l", some 31⟩, [], false⟩,
    ⟨⟨x4, "9/m", some 32⟩, [], false⟩,
    ⟨⟨x4, "9/m/A", some 33⟩, [], false⟩,
    ⟨⟨x4, "9/m/B", some 34⟩, [], false⟩,
    ⟨⟨x4, "9/m/C", some 35⟩, [], false⟩,
    ⟨⟨x4, "9/m/D", some 36⟩, [], false⟩,
    ⟨⟨x4, "9/m/E", some 37⟩, [], false⟩,
    ⟨⟨x4, "9/n", some 38⟩, [], false⟩,
    ⟨⟨x4, "9/o", some 39⟩, [], false⟩,
    ⟨⟨x4, "9/p", some 40⟩, [], false⟩,
    ⟨⟨x4, "10", some 41⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s809_003_0000 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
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
    ⟨⟨x5, "13", some 12⟩, [], false⟩,
    ⟨⟨x5, "14", some 13⟩, [], false⟩,
    ⟨⟨x5, "15", some 14⟩, [], false⟩,
    ⟨⟨x5, "16", some 15⟩, [], false⟩,
    ⟨⟨x5, "17", some 16⟩, [], false⟩,
    ⟨⟨x5, "18", some 17⟩, [], false⟩,
    ⟨⟨x5, "19", some 18⟩, [], false⟩,
    ⟨⟨x5, "20", some 19⟩, [], false⟩,
    ⟨⟨x5, "21", some 20⟩, [], false⟩,
    ⟨⟨x5, "22", some 21⟩, [], false⟩,
    ⟨⟨x5, "23", some 22⟩, [], false⟩,
    ⟨⟨x5, "24", some 23⟩, [], false⟩,
    ⟨⟨x5, "25", some 24⟩, [], false⟩,
    ⟨⟨x5, "26", some 25⟩, [], false⟩,
    ⟨⟨x5, "27", some 26⟩, [], false⟩,
    ⟨⟨x5, "27/a", some 27⟩, [], false⟩,
    ⟨⟨x5, "27/b", some 28⟩, [], false⟩,
    ⟨⟨x5, "27/c", some 29⟩, [], false⟩,
    ⟨⟨x5, "27/d", some 30⟩, [], false⟩,
    ⟨⟨x5, "27/e", some 31⟩, [], false⟩,
    ⟨⟨x5, "28", some 32⟩, [], false⟩,
    ⟨⟨x5, "29", some 33⟩, [], false⟩,
    ⟨⟨x5, "30", some 34⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s809_005_0000 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s809_005_0005 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_010_0001 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩,
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x8, "2", some 5⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x8, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x8, "2/e", some 10⟩, [], false⟩,
    ⟨⟨x8, "2/e/A", some 11⟩, [], false⟩,
    ⟨⟨x8, "2/e/B", some 12⟩, [], false⟩,
    ⟨⟨x8, "2/e/C", some 13⟩, [], false⟩,
    ⟨⟨x8, "2/f", some 14⟩, [], false⟩,
    ⟨⟨x8, "2/g", some 15⟩, [], false⟩,
    ⟨⟨x8, "3", some 16⟩, [], false⟩,
    ⟨⟨x8, "3/a", some 17⟩, [], false⟩,
    ⟨⟨x8, "3/a/A", some 18⟩, [], false⟩,
    ⟨⟨x8, "3/a/B", some 19⟩, [], false⟩,
    ⟨⟨x8, "3/a/C", some 20⟩, [], false⟩,
    ⟨⟨x8, "3/a/D", some 21⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 22⟩, [], false⟩,
    ⟨⟨x8, "3/c", some 23⟩, [], false⟩,
    ⟨⟨x8, "3/d", some 24⟩, [], false⟩,
    ⟨⟨x8, "3/e", some 25⟩, [], false⟩,
    ⟨⟨x8, "3/f", some 26⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s809_010_0025 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_015_0000 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x10, "2", some 4⟩, [], false⟩,
    ⟨⟨x10, "3", some 5⟩, [], false⟩,
    ⟨⟨x10, "4", some 6⟩, [], false⟩,
    ⟨⟨x10, "4/a", some 7⟩, [], false⟩,
    ⟨⟨x10, "4/b", some 8⟩, [], false⟩,
    ⟨⟨x10, "4/c", some 9⟩, [], false⟩,
    ⟨⟨x10, "4/d", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s809_015_0005 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x11, "2/c", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s809_015_0010 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s809_015_0020 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩,
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s809_020_0001 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s809_020_0006 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩,
    ⟨⟨x15, "4", some 3⟩, [], false⟩,
    ⟨⟨x15, "5", some 4⟩, [], false⟩,
    ⟨⟨x15, "6", some 5⟩, [], false⟩,
    ⟨⟨x15, "7", some 6⟩, [], false⟩,
    ⟨⟨x15, "8", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s809_020_0011 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩,
    ⟨⟨x16, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x16, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x16, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x16, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x16, "5", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s809_020_0025 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s809_020_0030 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩,
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "4", some 3⟩, [], false⟩,
    ⟨⟨x18, "5", some 4⟩, [], false⟩,
    ⟨⟨x18, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s809_025_0000 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩,
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩,
    ⟨⟨x19, "4", some 3⟩, [], false⟩,
    ⟨⟨x19, "5", some 4⟩, [], false⟩,
    ⟨⟨x19, "6", some 5⟩, [], false⟩,
    ⟨⟨x19, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x19, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x19, "6/c", some 8⟩, [], false⟩,
    ⟨⟨x19, "7", some 9⟩, [], false⟩,
    ⟨⟨x19, "8", some 10⟩, [], false⟩,
    ⟨⟨x19, "8/a", some 11⟩, [], false⟩,
    ⟨⟨x19, "8/b", some 12⟩, [], false⟩,
    ⟨⟨x19, "8/c", some 13⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s809_025_0010 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x20, "2", some 4⟩, [], false⟩,
    ⟨⟨x20, "3", some 5⟩, [], false⟩,
    ⟨⟨x20, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s809_025_0015 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x21, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x21, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x21, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x21, "2", some 5⟩, [], false⟩,
    ⟨⟨x21, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x21, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x21, "2/b/A", some 8⟩, [], false⟩,
    ⟨⟨x21, "2/b/B", some 9⟩, [], false⟩,
    ⟨⟨x21, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x21, "2/d", some 11⟩, [], false⟩,
    ⟨⟨x21, "2/d/A", some 12⟩, [], false⟩,
    ⟨⟨x21, "2/d/B", some 13⟩, [], false⟩,
    ⟨⟨x21, "2/d/C", some 14⟩, [], false⟩,
    ⟨⟨x21, "2/d/D", some 15⟩, [], false⟩,
    ⟨⟨x21, "2/d/E", some 16⟩, [], false⟩,
    ⟨⟨x21, "2/d/F", some 17⟩, [], false⟩,
    ⟨⟨x21, "2/d/G", some 18⟩, [], false⟩,
    ⟨⟨x21, "2/d/H", some 19⟩, [], false⟩,
    ⟨⟨x21, "2/d/H/i", some 20⟩, [], false⟩,
    ⟨⟨x21, "2/d/H/ii", some 21⟩, [], false⟩,
    ⟨⟨x21, "2/d/H/iii", some 22⟩, [], false⟩,
    ⟨⟨x21, "2/d/I", some 23⟩, [], false⟩,
    ⟨⟨x21, "3", some 26⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 26]⟩

noncomputable def c_s809_025_0020 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x22, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x22, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x22, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x22, "2/a/D", some 6⟩, [], false⟩,
    ⟨⟨x22, "2/a/E", some 7⟩, [], false⟩,
    ⟨⟨x22, "2/a/F", some 8⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x22, "2/b/A", some 10⟩, [], false⟩,
    ⟨⟨x22, "2/b/B", some 11⟩, [], false⟩,
    ⟨⟨x22, "2/b/C", some 12⟩, [], false⟩,
    ⟨⟨x22, "2/b/D", some 13⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 14⟩, [], false⟩,
    ⟨⟨x22, "2/d", some 15⟩, [], false⟩,
    ⟨⟨x22, "2/d/A", some 16⟩, [], false⟩,
    ⟨⟨x22, "2/d/B", some 17⟩, [], false⟩,
    ⟨⟨x22, "2/d/C", some 18⟩, [], false⟩,
    ⟨⟨x22, "2/d/D", some 19⟩, [], false⟩,
    ⟨⟨x22, "2/d/E", some 20⟩, [], false⟩,
    ⟨⟨x22, "3", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s809_025_0025 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "3", some 2⟩, [], false⟩,
    ⟨⟨x23, "4", some 3⟩, [], false⟩,
    ⟨⟨x23, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x23, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x23, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x23, "5", some 7⟩, [], false⟩,
    ⟨⟨x23, "6", some 8⟩, [], false⟩,
    ⟨⟨x23, "7", some 9⟩, [], false⟩,
    ⟨⟨x23, "7/a", some 10⟩, [], false⟩,
    ⟨⟨x23, "7/b", some 11⟩, [], false⟩,
    ⟨⟨x23, "8", some 12⟩, [], false⟩,
    ⟨⟨x23, "9", some 13⟩, [], false⟩,
    ⟨⟨x23, "9/a", some 14⟩, [], false⟩,
    ⟨⟨x23, "9/b", some 15⟩, [], false⟩,
    ⟨⟨x23, "9/c", some 16⟩, [], false⟩,
    ⟨⟨x23, "9/d", some 17⟩, [], false⟩,
    ⟨⟨x23, "9/e", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s809_025_0030 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_025_0035 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s809_025_0040 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x26, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x26, "2", some 4⟩, [], false⟩,
    ⟨⟨x26, "3", some 5⟩, [], false⟩,
    ⟨⟨x26, "4", some 6⟩, [], false⟩,
    ⟨⟨x26, "5", some 7⟩, [], false⟩,
    ⟨⟨x26, "6", some 8⟩, [], false⟩,
    ⟨⟨x26, "7", some 9⟩, [], false⟩,
    ⟨⟨x26, "8", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s809_025_0045 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], false⟩,
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩,
    ⟨⟨x27, "4", some 3⟩, [], false⟩,
    ⟨⟨x27, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s809_030_0000 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], false⟩,
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s809_030_0005 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], false⟩,
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "3", some 2⟩, [], false⟩,
    ⟨⟨x29, "4", some 3⟩, [], false⟩,
    ⟨⟨x29, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s809_030_0010 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_030_0015 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x31, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x31, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x31, "1/b", some 4⟩, [], false⟩,
    ⟨⟨x31, "1/c", some 5⟩, [], false⟩,
    ⟨⟨x31, "1/d", some 6⟩, [], false⟩,
    ⟨⟨x31, "1/e", some 7⟩, [], false⟩,
    ⟨⟨x31, "1/f", some 8⟩, [], false⟩,
    ⟨⟨x31, "1/f/A", some 9⟩, [], false⟩,
    ⟨⟨x31, "1/f/B", some 10⟩, [], false⟩,
    ⟨⟨x31, "1/f/B/i", some 11⟩, [], false⟩,
    ⟨⟨x31, "1/f/B/ii", some 12⟩, [], false⟩,
    ⟨⟨x31, "1/f/B/iii", some 13⟩, [], false⟩,
    ⟨⟨x31, "1/f/B/iv", some 14⟩, [], false⟩,
    ⟨⟨x31, "1/f/C", some 15⟩, [], false⟩,
    ⟨⟨x31, "1/f/C/i", some 16⟩, [], false⟩,
    ⟨⟨x31, "1/f/C/ii", some 17⟩, [], false⟩,
    ⟨⟨x31, "1/f/D", some 18⟩, [], false⟩,
    ⟨⟨x31, "1/g", some 19⟩, [], false⟩,
    ⟨⟨x31, "1/h", some 20⟩, [], false⟩,
    ⟨⟨x31, "2", some 21⟩, [], false⟩,
    ⟨⟨x31, "2/a", some 22⟩, [], false⟩,
    ⟨⟨x31, "2/b", some 23⟩, [], false⟩,
    ⟨⟨x31, "2/c", some 24⟩, [], false⟩,
    ⟨⟨x31, "3", some 25⟩, [], false⟩,
    ⟨⟨x31, "3/a", some 26⟩, [], false⟩,
    ⟨⟨x31, "3/b", some 27⟩, [], false⟩,
    ⟨⟨x31, "3/c", some 28⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s809_030_0020 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x32, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x32, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x32, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x32, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/i", some 7⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/ii", some 8⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii", some 9⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/I", some 10⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/II", some 11⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/III", some 12⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/IV", some 13⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/V", some 14⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/VI", some 15⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/VII", some 16⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/VIII", some 17⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/IX", some 18⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/X", some 19⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/XI", some 20⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/XII", some 21⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/XIII", some 22⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iii/XIV", some 23⟩, [], false⟩,
    ⟨⟨x32, "1/b/D/iv", some 24⟩, [], false⟩,
    ⟨⟨x32, "1/c", some 25⟩, [], false⟩,
    ⟨⟨x32, "2", some 26⟩, [], false⟩,
    ⟨⟨x32, "2/a", some 27⟩, [], false⟩,
    ⟨⟨x32, "2/b", some 28⟩, [], false⟩,
    ⟨⟨x32, "2/c", some 29⟩, [], false⟩,
    ⟨⟨x32, "2/d", some 30⟩, [], false⟩,
    ⟨⟨x32, "2/e", some 31⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s809_030_0022 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "2", some 1⟩, [], false⟩,
    ⟨⟨x33, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x33, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x33, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x33, "3", some 5⟩, [], false⟩,
    ⟨⟨x33, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x33, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x33, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x33, "3/c/A", some 9⟩, [], false⟩,
    ⟨⟨x33, "3/c/B", some 10⟩, [], false⟩,
    ⟨⟨x33, "3/d", some 11⟩, [], false⟩,
    ⟨⟨x33, "4", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s809_030_0025 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x34, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x34, "2", some 3⟩, [], false⟩,
    ⟨⟨x34, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x34, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x34, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x34, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x34, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x34, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x34, "2/g", some 10⟩, [], false⟩,
    ⟨⟨x34, "2/h", some 11⟩, [], false⟩,
    ⟨⟨x34, "2/i", some 12⟩, [], false⟩,
    ⟨⟨x34, "2/j", some 13⟩, [], false⟩,
    ⟨⟨x34, "2/k", some 14⟩, [], false⟩,
    ⟨⟨x34, "2/l", some 15⟩, [], false⟩,
    ⟨⟨x34, "2/m", some 16⟩, [], false⟩,
    ⟨⟨x34, "2/n", some 17⟩, [], false⟩,
    ⟨⟨x34, "2/o", some 18⟩, [], false⟩,
    ⟨⟨x34, "2/p", some 19⟩, [], false⟩,
    ⟨⟨x34, "2/q", some 20⟩, [], false⟩,
    ⟨⟨x34, "2/r", some 21⟩, [], false⟩,
    ⟨⟨x34, "2/s", some 22⟩, [], false⟩,
    ⟨⟨x34, "2/t", some 23⟩, [], false⟩,
    ⟨⟨x34, "2/u", some 24⟩, [], false⟩,
    ⟨⟨x34, "2/v", some 25⟩, [], false⟩,
    ⟨⟨x34, "2/w", some 26⟩, [], false⟩,
    ⟨⟨x34, "2/x", some 27⟩, [], false⟩,
    ⟨⟨x34, "2/y", some 28⟩, [], false⟩,
    ⟨⟨x34, "2/z", some 29⟩, [], false⟩,
    ⟨⟨x34, "2/aa", some 30⟩, [], false⟩,
    ⟨⟨x34, "2/bb", some 31⟩, [], false⟩,
    ⟨⟨x34, "2/cc", some 32⟩, [], false⟩,
    ⟨⟨x34, "2/dd", some 33⟩, [], false⟩,
    ⟨⟨x34, "2/ee", some 34⟩, [], false⟩,
    ⟨⟨x34, "2/ff", some 35⟩, [], false⟩,
    ⟨⟨x34, "2/gg", some 36⟩, [], false⟩,
    ⟨⟨x34, "2/hh", some 37⟩, [], false⟩,
    ⟨⟨x34, "2/ii", some 38⟩, [], false⟩,
    ⟨⟨x34, "3", some 39⟩, [], false⟩,
    ⟨⟨x34, "4", some 40⟩, [], false⟩,
    ⟨⟨x34, "4/a", some 41⟩, [], false⟩,
    ⟨⟨x34, "4/b", some 44⟩, [], false⟩,
    ⟨⟨x34, "4/c", some 45⟩, [], false⟩,
    ⟨⟨x34, "5", some 46⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 44, some 45, some 46]⟩

noncomputable def c_s809_040_0000 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s809_040_0001 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "3", some 2⟩, [], false⟩,
    ⟨⟨x36, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s809_040_0002 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "2", some 1⟩, [], false⟩,
    ⟨⟨x37, "3", some 2⟩, [], false⟩,
    ⟨⟨x37, "4", some 3⟩, [], false⟩,
    ⟨⟨x37, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x37, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x37, "4/b/A", some 6⟩, [], false⟩,
    ⟨⟨x37, "4/b/B", some 7⟩, [], false⟩,
    ⟨⟨x37, "5", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s809_040_0003 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x38, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x38, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s809_040_0004 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "2", some 1⟩, [], false⟩,
    ⟨⟨x39, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s809_040_0005 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩,
    ⟨⟨x40, "3", some 2⟩, [], false⟩,
    ⟨⟨x40, "4", some 3⟩, [], false⟩,
    ⟨⟨x40, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x40, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x40, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x40, "4/d", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s809_040_0006 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [], false⟩,
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s809_040_0008 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_040_0009 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], false⟩,
    ⟨⟨x43, "2", some 1⟩, [], false⟩,
    ⟨⟨x43, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s809_040_0010 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_040_0011 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_040_0020 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_040_0021 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], false⟩,
    ⟨⟨x47, "2", some 1⟩, [], false⟩,
    ⟨⟨x47, "3", some 2⟩, [], false⟩,
    ⟨⟨x47, "4", some 3⟩, [], false⟩,
    ⟨⟨x47, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s809_040_0022 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [], false⟩,
    ⟨⟨x48, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x48, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x48, "2", some 3⟩, [], false⟩,
    ⟨⟨x48, "3", some 4⟩, [], false⟩,
    ⟨⟨x48, "4", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s809_040_0023 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [], false⟩,
    ⟨⟨x49, "2", some 1⟩, [], false⟩,
    ⟨⟨x49, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x49, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x49, "3", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s809_040_0030 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [], false⟩,
    ⟨⟨x50, "2", some 1⟩, [], false⟩,
    ⟨⟨x50, "3", some 2⟩, [], false⟩,
    ⟨⟨x50, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x50, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x50, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x50, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x50, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x50, "3/e/A", some 8⟩, [], false⟩,
    ⟨⟨x50, "3/e/B", some 9⟩, [], false⟩,
    ⟨⟨x50, "4", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s809_050_0000 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [], false⟩,
    ⟨⟨x51, "1", some 0⟩, [], false⟩,
    ⟨⟨x51, "2", some 1⟩, [], false⟩,
    ⟨⟨x51, "3", some 2⟩, [], false⟩,
    ⟨⟨x51, "4", some 3⟩, [], false⟩,
    ⟨⟨x51, "5", some 4⟩, [], false⟩,
    ⟨⟨x51, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s809_050_0005 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [], false⟩,
    ⟨⟨x52, "2", some 1⟩, [], false⟩,
    ⟨⟨x52, "3", some 2⟩, [], false⟩,
    ⟨⟨x52, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x52, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x52, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x52, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x52, "4", some 7⟩, [], false⟩,
    ⟨⟨x52, "5", some 8⟩, [], false⟩,
    ⟨⟨x52, "6", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s809_050_0010 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [], false⟩,
    ⟨⟨x53, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x53, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x53, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x53, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x53, "2", some 5⟩, [], false⟩,
    ⟨⟨x53, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x53, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x53, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x53, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x53, "3", some 10⟩, [], false⟩,
    ⟨⟨x53, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x53, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x53, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x53, "3/d", some 14⟩, [], false⟩,
    ⟨⟨x53, "3/e", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s809_050_0015 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [], false⟩,
    ⟨⟨x54, "2", some 1⟩, [], false⟩,
    ⟨⟨x54, "3", some 2⟩, [], false⟩,
    ⟨⟨x54, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x54, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x54, "4", some 5⟩, [], false⟩,
    ⟨⟨x54, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x54, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x54, "5", some 8⟩, [], false⟩,
    ⟨⟨x54, "6", some 9⟩, [], false⟩,
    ⟨⟨x54, "7", some 10⟩, [], false⟩,
    ⟨⟨x54, "7/a", some 11⟩, [], false⟩,
    ⟨⟨x54, "7/b", some 12⟩, [], false⟩,
    ⟨⟨x54, "7/c", some 13⟩, [], false⟩,
    ⟨⟨x54, "7/d", some 14⟩, [], false⟩,
    ⟨⟨x54, "7/e", some 15⟩, [], false⟩,
    ⟨⟨x54, "7/f", some 16⟩, [], false⟩,
    ⟨⟨x54, "7/g", some 17⟩, [], false⟩,
    ⟨⟨x54, "8", some 18⟩, [], false⟩,
    ⟨⟨x54, "9", some 19⟩, [], false⟩,
    ⟨⟨x54, "9/a", some 20⟩, [], false⟩,
    ⟨⟨x54, "9/b", some 21⟩, [], false⟩,
    ⟨⟨x54, "9/c", some 22⟩, [], false⟩,
    ⟨⟨x54, "9/d", some 23⟩, [], false⟩,
    ⟨⟨x54, "10", some 24⟩, [], false⟩,
    ⟨⟨x54, "10/a", some 25⟩, [], false⟩,
    ⟨⟨x54, "10/b", some 26⟩, [], false⟩,
    ⟨⟨x54, "10/c", some 27⟩, [], false⟩,
    ⟨⟨x54, "10/d", some 28⟩, [], false⟩,
    ⟨⟨x54, "11", some 29⟩, [], false⟩,
    ⟨⟨x54, "12", some 30⟩, [], false⟩,
    ⟨⟨x54, "12/a", some 31⟩, [], false⟩,
    ⟨⟨x54, "12/b", some 32⟩, [], false⟩,
    ⟨⟨x54, "12/c", some 33⟩, [], false⟩,
    ⟨⟨x54, "12/d", some 34⟩, [], false⟩,
    ⟨⟨x54, "13", some 35⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s809_050_0025 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [], false⟩,
    ⟨⟨x55, "2", some 1⟩, [], false⟩,
    ⟨⟨x55, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x55, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x55, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x55, "2/c/A", some 5⟩, [], false⟩,
    ⟨⟨x55, "2/c/B", some 6⟩, [], false⟩,
    ⟨⟨x55, "2/c/C", some 7⟩, [], false⟩,
    ⟨⟨x55, "2/c/D", some 8⟩, [], false⟩,
    ⟨⟨x55, "2/c/E", some 9⟩, [], false⟩,
    ⟨⟨x55, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x55, "3", some 11⟩, [], false⟩,
    ⟨⟨x55, "4", some 12⟩, [], false⟩,
    ⟨⟨x55, "5", some 13⟩, [], false⟩,
    ⟨⟨x55, "6", some 14⟩, [], false⟩,
    ⟨⟨x55, "7", some 15⟩, [], false⟩,
    ⟨⟨x55, "8", some 16⟩, [], false⟩,
    ⟨⟨x55, "8/a", some 17⟩, [], false⟩,
    ⟨⟨x55, "8/b", some 18⟩, [], false⟩,
    ⟨⟨x55, "8/c", some 19⟩, [], false⟩,
    ⟨⟨x55, "8/d", some 20⟩, [], false⟩,
    ⟨⟨x55, "9", some 21⟩, [], false⟩,
    ⟨⟨x55, "10", some 22⟩, [], false⟩,
    ⟨⟨x55, "11", some 23⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s809_050_0050 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "1", some 0⟩, [], false⟩,
    ⟨⟨x56, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x56, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x56, "2", some 3⟩, [], false⟩,
    ⟨⟨x56, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x56, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x56, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x56, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x56, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s809_055_0000 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [], false⟩,
    ⟨⟨x57, "2", some 1⟩, [], false⟩,
    ⟨⟨x57, "3", some 2⟩, [], false⟩,
    ⟨⟨x57, "4", some 3⟩, [], false⟩,
    ⟨⟨x57, "5", some 4⟩, [], false⟩,
    ⟨⟨x57, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x57, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x57, "5/b/A", some 7⟩, [], false⟩,
    ⟨⟨x57, "5/b/B", some 8⟩, [], false⟩,
    ⟨⟨x57, "5/b/C", some 9⟩, [], false⟩,
    ⟨⟨x57, "5/b/D", some 10⟩, [], false⟩,
    ⟨⟨x57, "5/b/D/i", some 11⟩, [], false⟩,
    ⟨⟨x57, "5/b/D/ii", some 12⟩, [], false⟩,
    ⟨⟨x57, "5/c", some 13⟩, [], false⟩,
    ⟨⟨x57, "5/d", some 14⟩, [], false⟩,
    ⟨⟨x57, "5/e", some 15⟩, [], false⟩,
    ⟨⟨x57, "5/f", some 16⟩, [], false⟩,
    ⟨⟨x57, "6", some 17⟩, [], false⟩,
    ⟨⟨x57, "6/a", some 18⟩, [], false⟩,
    ⟨⟨x57, "6/b", some 19⟩, [], false⟩,
    ⟨⟨x57, "6/b/A", some 20⟩, [], false⟩,
    ⟨⟨x57, "6/b/B", some 21⟩, [], false⟩,
    ⟨⟨x57, "6/c", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s809_055_0010 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s809_055_0020 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "1", some 0⟩, [], false⟩,
    ⟨⟨x59, "2", some 1⟩, [], false⟩,
    ⟨⟨x59, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x59, "2/b", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s809_060_0001 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "1", some 0⟩, [], false⟩,
    ⟨⟨x60, "2", some 1⟩, [], false⟩,
    ⟨⟨x60, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s809_060_0002 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1", some 0⟩, [], false⟩,
    ⟨⟨x61, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s809_060_0003 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [], false⟩,
    ⟨⟨x62, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x62, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x62, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x62, "2", some 4⟩, [], false⟩,
    ⟨⟨x62, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s809_001_0000, c_s809_001_0005, c_s809_001_0010, c_s809_001_0015, c_s809_001_0035, c_s809_003_0000, c_s809_005_0000, c_s809_005_0005, c_s809_010_0001, c_s809_010_0025, c_s809_015_0000, c_s809_015_0005, c_s809_015_0010, c_s809_015_0020, c_s809_020_0001, c_s809_020_0006, c_s809_020_0011, c_s809_020_0025, c_s809_020_0030, c_s809_025_0000, c_s809_025_0010, c_s809_025_0015, c_s809_025_0020, c_s809_025_0025, c_s809_025_0030, c_s809_025_0035, c_s809_025_0040, c_s809_025_0045, c_s809_030_0000, c_s809_030_0005, c_s809_030_0010, c_s809_030_0015, c_s809_030_0020, c_s809_030_0022, c_s809_030_0025, c_s809_040_0000, c_s809_040_0001, c_s809_040_0002, c_s809_040_0003, c_s809_040_0004, c_s809_040_0005, c_s809_040_0006, c_s809_040_0008, c_s809_040_0009, c_s809_040_0010, c_s809_040_0011, c_s809_040_0020, c_s809_040_0021, c_s809_040_0022, c_s809_040_0023, c_s809_040_0030, c_s809_050_0000, c_s809_050_0005, c_s809_050_0010, c_s809_050_0015, c_s809_050_0025, c_s809_050_0050, c_s809_055_0000, c_s809_055_0010, c_s809_055_0020, c_s809_060_0001, c_s809_060_0002, c_s809_060_0003]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s809_001_0000, c_s809_001_0005, c_s809_001_0010, c_s809_001_0015, c_s809_001_0035, c_s809_003_0000, c_s809_005_0000, c_s809_005_0005, c_s809_010_0001, c_s809_010_0025, c_s809_015_0000, c_s809_015_0005, c_s809_015_0010, c_s809_015_0020, c_s809_020_0001, c_s809_020_0006, c_s809_020_0011, c_s809_020_0025, c_s809_020_0030, c_s809_025_0000, c_s809_025_0010, c_s809_025_0015, c_s809_025_0020, c_s809_025_0025, c_s809_025_0030, c_s809_025_0035].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s809_025_0040, c_s809_025_0045, c_s809_030_0000, c_s809_030_0005, c_s809_030_0010, c_s809_030_0015, c_s809_030_0020, c_s809_030_0022, c_s809_030_0025, c_s809_040_0000, c_s809_040_0001, c_s809_040_0002, c_s809_040_0003, c_s809_040_0004, c_s809_040_0005, c_s809_040_0006, c_s809_040_0008, c_s809_040_0009, c_s809_040_0010, c_s809_040_0011, c_s809_040_0020, c_s809_040_0021, c_s809_040_0022, c_s809_040_0023, c_s809_040_0030, c_s809_050_0000, c_s809_050_0005, c_s809_050_0010, c_s809_050_0015, c_s809_050_0025].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s809_050_0050, c_s809_055_0000, c_s809_055_0010, c_s809_055_0020, c_s809_060_0001, c_s809_060_0002, c_s809_060_0003].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T809.N0
