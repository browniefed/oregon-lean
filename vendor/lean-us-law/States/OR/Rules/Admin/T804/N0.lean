import UsLaw.Kernel.Norm
import States.OR.Admin.T804.S0

namespace States.OR.Rules.Admin.T804.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T804.«s804-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T804.«s804-001-0002»
noncomputable abbrev x2 : Sec := States.OR.Admin.T804.«s804-001-0005»
noncomputable abbrev x3 : Sec := States.OR.Admin.T804.«s804-001-0014»
noncomputable abbrev x4 : Sec := States.OR.Admin.T804.«s804-001-0015»
noncomputable abbrev x5 : Sec := States.OR.Admin.T804.«s804-001-0020»
noncomputable abbrev x6 : Sec := States.OR.Admin.T804.«s804-001-0025»
noncomputable abbrev x7 : Sec := States.OR.Admin.T804.«s804-003-0000»
noncomputable abbrev x8 : Sec := States.OR.Admin.T804.«s804-010-0000»
noncomputable abbrev x9 : Sec := States.OR.Admin.T804.«s804-010-0010»
noncomputable abbrev x10 : Sec := States.OR.Admin.T804.«s804-010-0020»
noncomputable abbrev x11 : Sec := States.OR.Admin.T804.«s804-020-0001»
noncomputable abbrev x12 : Sec := States.OR.Admin.T804.«s804-020-0030»
noncomputable abbrev x13 : Sec := States.OR.Admin.T804.«s804-020-0040»
noncomputable abbrev x14 : Sec := States.OR.Admin.T804.«s804-020-0045»
noncomputable abbrev x15 : Sec := States.OR.Admin.T804.«s804-020-0065»
noncomputable abbrev x16 : Sec := States.OR.Admin.T804.«s804-022-0000»
noncomputable abbrev x17 : Sec := States.OR.Admin.T804.«s804-022-0005»
noncomputable abbrev x18 : Sec := States.OR.Admin.T804.«s804-022-0010»
noncomputable abbrev x19 : Sec := States.OR.Admin.T804.«s804-022-0015»
noncomputable abbrev x20 : Sec := States.OR.Admin.T804.«s804-022-0020»
noncomputable abbrev x21 : Sec := States.OR.Admin.T804.«s804-022-0025»
noncomputable abbrev x22 : Sec := States.OR.Admin.T804.«s804-022-0030»
noncomputable abbrev x23 : Sec := States.OR.Admin.T804.«s804-022-0035»
noncomputable abbrev x24 : Sec := States.OR.Admin.T804.«s804-025-0000»
noncomputable abbrev x25 : Sec := States.OR.Admin.T804.«s804-025-0010»
noncomputable abbrev x26 : Sec := States.OR.Admin.T804.«s804-025-0015»
noncomputable abbrev x27 : Sec := States.OR.Admin.T804.«s804-025-0020»
noncomputable abbrev x28 : Sec := States.OR.Admin.T804.«s804-025-0030»
noncomputable abbrev x29 : Sec := States.OR.Admin.T804.«s804-025-0035»
noncomputable abbrev x30 : Sec := States.OR.Admin.T804.«s804-027-0005»
noncomputable abbrev x31 : Sec := States.OR.Admin.T804.«s804-027-0010»
noncomputable abbrev x32 : Sec := States.OR.Admin.T804.«s804-030-0000»
noncomputable abbrev x33 : Sec := States.OR.Admin.T804.«s804-030-0003»
noncomputable abbrev x34 : Sec := States.OR.Admin.T804.«s804-030-0011»
noncomputable abbrev x35 : Sec := States.OR.Admin.T804.«s804-030-0020»
noncomputable abbrev x36 : Sec := States.OR.Admin.T804.«s804-035-0000»
noncomputable abbrev x37 : Sec := States.OR.Admin.T804.«s804-035-0010»
noncomputable abbrev x38 : Sec := States.OR.Admin.T804.«s804-035-0020»
noncomputable abbrev x39 : Sec := States.OR.Admin.T804.«s804-035-0030»
noncomputable abbrev x40 : Sec := States.OR.Admin.T804.«s804-035-0035»
noncomputable abbrev x41 : Sec := States.OR.Admin.T804.«s804-035-0040»
noncomputable abbrev x42 : Sec := States.OR.Admin.T804.«s804-040-0000»
noncomputable abbrev x43 : Sec := States.OR.Admin.T804.«s804-050-0005»
noncomputable abbrev x44 : Sec := States.OR.Admin.T804.«s804-050-0010»
noncomputable abbrev x45 : Sec := States.OR.Admin.T804.«s804-050-0015»

noncomputable def c_s804_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x0, "3/b", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s804_001_0002 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_001_0005 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_001_0014 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "2", some 4⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x3, "3", some 7⟩, [], false⟩,
    ⟨⟨x3, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x3, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x3, "4", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s804_001_0015 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_001_0020 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x5, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x5, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x5, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x5, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x5, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x5, "3", some 8⟩, [], false⟩,
    ⟨⟨x5, "4", some 9⟩, [], false⟩,
    ⟨⟨x5, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x5, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x5, "4/b/A", some 12⟩, [], false⟩,
    ⟨⟨x5, "4/b/B", some 13⟩, [], false⟩,
    ⟨⟨x5, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x5, "4/d", some 15⟩, [], false⟩,
    ⟨⟨x5, "4/d/A", some 16⟩, [], false⟩,
    ⟨⟨x5, "4/d/B", some 17⟩, [], false⟩,
    ⟨⟨x5, "4/d/C", some 18⟩, [], false⟩,
    ⟨⟨x5, "4/e", some 19⟩, [], false⟩,
    ⟨⟨x5, "4/e/A", some 20⟩, [], false⟩,
    ⟨⟨x5, "4/e/B", some 21⟩, [], false⟩,
    ⟨⟨x5, "4/e/C", some 22⟩, [], false⟩,
    ⟨⟨x5, "4/f", some 23⟩, [], false⟩,
    ⟨⟨x5, "4/g", some 24⟩, [], false⟩,
    ⟨⟨x5, "5", some 25⟩, [], false⟩,
    ⟨⟨x5, "5/a", some 26⟩, [], false⟩,
    ⟨⟨x5, "5/b", some 27⟩, [], false⟩,
    ⟨⟨x5, "5/c", some 28⟩, [], false⟩,
    ⟨⟨x5, "6", some 29⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 30⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 31⟩, [], false⟩,
    ⟨⟨x5, "6/c", some 32⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s804_001_0025 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x6, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x6, "2/c/A", some 5⟩, [], false⟩,
    ⟨⟨x6, "2/c/B", some 6⟩, [], false⟩,
    ⟨⟨x6, "2/c/C", some 7⟩, [], false⟩,
    ⟨⟨x6, "2/c/D", some 8⟩, [], false⟩,
    ⟨⟨x6, "2/c/E", some 9⟩, [], false⟩,
    ⟨⟨x6, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x6, "3", some 11⟩, [], false⟩,
    ⟨⟨x6, "4", some 12⟩, [], false⟩,
    ⟨⟨x6, "5", some 13⟩, [], false⟩,
    ⟨⟨x6, "6", some 14⟩, [], false⟩,
    ⟨⟨x6, "7", some 15⟩, [], false⟩,
    ⟨⟨x6, "8", some 16⟩, [], false⟩,
    ⟨⟨x6, "8/a", some 17⟩, [], false⟩,
    ⟨⟨x6, "8/b", some 18⟩, [], false⟩,
    ⟨⟨x6, "8/c", some 19⟩, [], false⟩,
    ⟨⟨x6, "8/d", some 20⟩, [], false⟩,
    ⟨⟨x6, "9", some 21⟩, [], false⟩,
    ⟨⟨x6, "10", some 22⟩, [], false⟩,
    ⟨⟨x6, "11", some 23⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s804_003_0000 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩,
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "5", some 4⟩, [], false⟩,
    ⟨⟨x7, "6", some 5⟩, [], false⟩,
    ⟨⟨x7, "7", some 6⟩, [], false⟩,
    ⟨⟨x7, "8", some 7⟩, [], false⟩,
    ⟨⟨x7, "9", some 8⟩, [], false⟩,
    ⟨⟨x7, "9/a", some 9⟩, [], false⟩,
    ⟨⟨x7, "9/a/A", some 10⟩, [], false⟩,
    ⟨⟨x7, "9/a/B", some 11⟩, [], false⟩,
    ⟨⟨x7, "9/a/C", some 12⟩, [], false⟩,
    ⟨⟨x7, "9/a/D", some 13⟩, [], false⟩,
    ⟨⟨x7, "9/a/E", some 14⟩, [], false⟩,
    ⟨⟨x7, "9/b", some 15⟩, [], false⟩,
    ⟨⟨x7, "10", some 16⟩, [], false⟩,
    ⟨⟨x7, "11", some 17⟩, [], false⟩,
    ⟨⟨x7, "12", some 18⟩, [], false⟩,
    ⟨⟨x7, "12/a", some 19⟩, [], false⟩,
    ⟨⟨x7, "12/b", some 20⟩, [], false⟩,
    ⟨⟨x7, "13", some 21⟩, [], false⟩,
    ⟨⟨x7, "14", some 22⟩, [], false⟩,
    ⟨⟨x7, "15", some 23⟩, [], false⟩,
    ⟨⟨x7, "16", some 24⟩, [], false⟩,
    ⟨⟨x7, "17", some 25⟩, [], false⟩,
    ⟨⟨x7, "18", some 26⟩, [], false⟩,
    ⟨⟨x7, "19", some 27⟩, [], false⟩,
    ⟨⟨x7, "20", some 28⟩, [], false⟩,
    ⟨⟨x7, "21", some 29⟩, [], false⟩,
    ⟨⟨x7, "22", some 30⟩, [], false⟩,
    ⟨⟨x7, "23", some 31⟩, [], false⟩,
    ⟨⟨x7, "24", some 32⟩, [], false⟩,
    ⟨⟨x7, "24/a", some 33⟩, [], false⟩,
    ⟨⟨x7, "24/b", some 34⟩, [], false⟩,
    ⟨⟨x7, "24/c", some 35⟩, [], false⟩,
    ⟨⟨x7, "24/d", some 36⟩, [], false⟩,
    ⟨⟨x7, "24/e", some 37⟩, [], false⟩,
    ⟨⟨x7, "24/f", some 38⟩, [], false⟩,
    ⟨⟨x7, "24/g", some 39⟩, [], false⟩,
    ⟨⟨x7, "25", some 40⟩, [], false⟩,
    ⟨⟨x7, "26", some 41⟩, [], false⟩,
    ⟨⟨x7, "27", some 42⟩, [], false⟩,
    ⟨⟨x7, "28", some 43⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43]⟩

noncomputable def c_s804_010_0000 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s804_010_0010 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x9, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x9, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x9, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x9, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x9, "2", some 8⟩, [], false⟩,
    ⟨⟨x9, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x9, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x9, "2/c", some 11⟩, [], false⟩,
    ⟨⟨x9, "2/d", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s804_010_0020 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s804_020_0001 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s804_020_0030 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_020_0040 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_020_0045 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_020_0065 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_022_0000 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x16, "4", some 5⟩, [], false⟩,
    ⟨⟨x16, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s804_022_0005 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "4", some 3⟩, [], false⟩,
    ⟨⟨x17, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x17, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x17, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x17, "4/c/A", some 7⟩, [], false⟩,
    ⟨⟨x17, "4/c/B", some 8⟩, [], false⟩,
    ⟨⟨x17, "4/c/C", some 9⟩, [], false⟩,
    ⟨⟨x17, "5", some 10⟩, [], false⟩,
    ⟨⟨x17, "6", some 11⟩, [], false⟩,
    ⟨⟨x17, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x17, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x17, "6/c", some 14⟩, [], false⟩,
    ⟨⟨x17, "6/c/A", some 15⟩, [], false⟩,
    ⟨⟨x17, "6/c/B", some 16⟩, [], false⟩,
    ⟨⟨x17, "7", some 17⟩, [], false⟩,
    ⟨⟨x17, "7/a", some 18⟩, [], false⟩,
    ⟨⟨x17, "7/b", some 19⟩, [], false⟩,
    ⟨⟨x17, "7/b/A", some 20⟩, [], false⟩,
    ⟨⟨x17, "7/b/B", some 21⟩, [], false⟩,
    ⟨⟨x17, "7/c", some 22⟩, [], false⟩,
    ⟨⟨x17, "7/c/A", some 23⟩, [], false⟩,
    ⟨⟨x17, "7/c/B", some 24⟩, [], false⟩,
    ⟨⟨x17, "8", some 25⟩, [], false⟩,
    ⟨⟨x17, "8/a", some 26⟩, [], false⟩,
    ⟨⟨x17, "8/b", some 27⟩, [], false⟩,
    ⟨⟨x17, "8/b/A", some 28⟩, [], false⟩,
    ⟨⟨x17, "8/b/B", some 29⟩, [], false⟩,
    ⟨⟨x17, "8/c", some 30⟩, [], false⟩,
    ⟨⟨x17, "8/c/A", some 31⟩, [], false⟩,
    ⟨⟨x17, "8/c/B", some 32⟩, [], false⟩,
    ⟨⟨x17, "9", some 33⟩, [], false⟩,
    ⟨⟨x17, "10", some 34⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s804_022_0010 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x18, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x18, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x18, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x18, "2/d/A", some 6⟩, [], false⟩,
    ⟨⟨x18, "2/d/B", some 7⟩, [], false⟩,
    ⟨⟨x18, "2/d/C", some 8⟩, [], false⟩,
    ⟨⟨x18, "3", some 9⟩, [], false⟩,
    ⟨⟨x18, "4", some 10⟩, [], false⟩,
    ⟨⟨x18, "4/a", some 11⟩, [], false⟩,
    ⟨⟨x18, "4/b", some 12⟩, [], false⟩,
    ⟨⟨x18, "4/c", some 13⟩, [], false⟩,
    ⟨⟨x18, "4/c/A", some 14⟩, [], false⟩,
    ⟨⟨x18, "4/c/B", some 15⟩, [], false⟩,
    ⟨⟨x18, "4/c/B/i", some 16⟩, [], false⟩,
    ⟨⟨x18, "4/c/B/ii", some 17⟩, [], false⟩,
    ⟨⟨x18, "5", some 18⟩, [], false⟩,
    ⟨⟨x18, "5/a", some 19⟩, [], false⟩,
    ⟨⟨x18, "5/b", some 20⟩, [], false⟩,
    ⟨⟨x18, "5/b/A", some 21⟩, [], false⟩,
    ⟨⟨x18, "5/b/B", some 22⟩, [], false⟩,
    ⟨⟨x18, "5/b/C", some 23⟩, [], false⟩,
    ⟨⟨x18, "5/c", some 24⟩, [], false⟩,
    ⟨⟨x18, "5/c/A", some 25⟩, [], false⟩,
    ⟨⟨x18, "5/c/B", some 26⟩, [], false⟩,
    ⟨⟨x18, "5/c/B/i", some 27⟩, [], false⟩,
    ⟨⟨x18, "5/c/B/ii", some 28⟩, [], false⟩,
    ⟨⟨x18, "6", some 29⟩, [], false⟩,
    ⟨⟨x18, "6/a", some 30⟩, [], false⟩,
    ⟨⟨x18, "6/b", some 31⟩, [], false⟩,
    ⟨⟨x18, "6/c", some 32⟩, [], false⟩,
    ⟨⟨x18, "6/c/A", some 33⟩, [], false⟩,
    ⟨⟨x18, "6/c/B", some 34⟩, [], false⟩,
    ⟨⟨x18, "6/c/B/i", some 35⟩, [], false⟩,
    ⟨⟨x18, "6/c/B/ii", some 36⟩, [], false⟩,
    ⟨⟨x18, "7", some 37⟩, [], false⟩,
    ⟨⟨x18, "8", some 38⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38]⟩

noncomputable def c_s804_022_0015 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x19, "3", some 4⟩, [], false⟩,
    ⟨⟨x19, "4", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s804_022_0020 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩,
    ⟨⟨x20, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x20, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x20, "4", some 5⟩, [], false⟩,
    ⟨⟨x20, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x20, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x20, "5", some 8⟩, [], false⟩,
    ⟨⟨x20, "5/a", some 9⟩, [], false⟩,
    ⟨⟨x20, "5/b", some 10⟩, [], false⟩,
    ⟨⟨x20, "5/c", some 11⟩, [], false⟩,
    ⟨⟨x20, "6", some 12⟩, [], false⟩,
    ⟨⟨x20, "7", some 13⟩, [], false⟩,
    ⟨⟨x20, "8", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s804_022_0025 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "6", some 5⟩, [], false⟩,
    ⟨⟨x21, "7", some 6⟩, [], false⟩,
    ⟨⟨x21, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x21, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x21, "7/c", some 9⟩, [], false⟩,
    ⟨⟨x21, "8", some 10⟩, [], false⟩,
    ⟨⟨x21, "9", some 11⟩, [], false⟩,
    ⟨⟨x21, "10", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s804_022_0030 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x22, "2", some 3⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x22, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x22, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s804_022_0035 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x23, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x23, "3", some 5⟩, [], false⟩,
    ⟨⟨x23, "4", some 6⟩, [], false⟩,
    ⟨⟨x23, "5", some 7⟩, [], false⟩,
    ⟨⟨x23, "5/a", some 8⟩, [], false⟩,
    ⟨⟨x23, "5/b", some 9⟩, [], false⟩,
    ⟨⟨x23, "5/c", some 10⟩, [], false⟩,
    ⟨⟨x23, "5/d", some 11⟩, [], false⟩,
    ⟨⟨x23, "5/e", some 12⟩, [], false⟩,
    ⟨⟨x23, "5/f", some 13⟩, [], false⟩,
    ⟨⟨x23, "5/g", some 14⟩, [], false⟩,
    ⟨⟨x23, "5/h", some 15⟩, [], false⟩,
    ⟨⟨x23, "6", some 16⟩, [], false⟩,
    ⟨⟨x23, "7", some 17⟩, [], false⟩,
    ⟨⟨x23, "7/a", some 18⟩, [], false⟩,
    ⟨⟨x23, "7/b", some 19⟩, [], false⟩,
    ⟨⟨x23, "7/c", some 20⟩, [], false⟩,
    ⟨⟨x23, "7/d", some 21⟩, [], false⟩,
    ⟨⟨x23, "8", some 22⟩, [], false⟩,
    ⟨⟨x23, "8/a", some 23⟩, [], false⟩,
    ⟨⟨x23, "8/b", some 24⟩, [], false⟩,
    ⟨⟨x23, "8/c", some 25⟩, [], false⟩,
    ⟨⟨x23, "8/d", some 26⟩, [], false⟩,
    ⟨⟨x23, "9", some 27⟩, [], false⟩,
    ⟨⟨x23, "10", some 28⟩, [], false⟩,
    ⟨⟨x23, "10/a", some 29⟩, [], false⟩,
    ⟨⟨x23, "10/b", some 30⟩, [], false⟩,
    ⟨⟨x23, "10/c", some 31⟩, [], false⟩,
    ⟨⟨x23, "10/d", some 32⟩, [], false⟩,
    ⟨⟨x23, "11", some 33⟩, [], false⟩,
    ⟨⟨x23, "12", some 34⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s804_025_0000 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_025_0010 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x25, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x25, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x25, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x25, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x25, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x25, "2", some 7⟩, [], false⟩,
    ⟨⟨x25, "3", some 8⟩, [], false⟩,
    ⟨⟨x25, "4", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s804_025_0015 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s804_025_0020 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x27, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x27, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x27, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x27, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x27, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x27, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x27, "1/c/E", some 8⟩, [], false⟩,
    ⟨⟨x27, "1/c/F", some 9⟩, [], false⟩,
    ⟨⟨x27, "1/c/G", some 10⟩, [], false⟩,
    ⟨⟨x27, "1/c/H", some 11⟩, [], false⟩,
    ⟨⟨x27, "1/c/I", some 12⟩, [], false⟩,
    ⟨⟨x27, "1/c/J", some 13⟩, [], false⟩,
    ⟨⟨x27, "1/c/K", some 14⟩, [], false⟩,
    ⟨⟨x27, "1/c/L", some 15⟩, [], false⟩,
    ⟨⟨x27, "1/c/M", some 16⟩, [], false⟩,
    ⟨⟨x27, "1/c/N", some 17⟩, [], false⟩,
    ⟨⟨x27, "1/c/O", some 18⟩, [], false⟩,
    ⟨⟨x27, "1/c/P", some 19⟩, [], false⟩,
    ⟨⟨x27, "1/c/Q", some 20⟩, [], false⟩,
    ⟨⟨x27, "1/c/R", some 21⟩, [], false⟩,
    ⟨⟨x27, "1/c/S", some 22⟩, [], false⟩,
    ⟨⟨x27, "1/c/T", some 23⟩, [], false⟩,
    ⟨⟨x27, "1/c/U", some 24⟩, [], false⟩,
    ⟨⟨x27, "1/d", some 25⟩, [], false⟩,
    ⟨⟨x27, "1/e", some 26⟩, [], false⟩,
    ⟨⟨x27, "1/f", some 27⟩, [], false⟩,
    ⟨⟨x27, "1/g", some 28⟩, [], false⟩,
    ⟨⟨x27, "1/h", some 29⟩, [], false⟩,
    ⟨⟨x27, "1/h/A", some 30⟩, [], false⟩,
    ⟨⟨x27, "1/h/B", some 31⟩, [], false⟩,
    ⟨⟨x27, "1/h/C", some 32⟩, [], false⟩,
    ⟨⟨x27, "1/i", some 33⟩, [], false⟩,
    ⟨⟨x27, "1/i/A", some 34⟩, [], false⟩,
    ⟨⟨x27, "1/i/B", some 35⟩, [], false⟩,
    ⟨⟨x27, "1/i/C", some 36⟩, [], false⟩,
    ⟨⟨x27, "1/i/D", some 37⟩, [], false⟩,
    ⟨⟨x27, "1/i/D/i", some 38⟩, [], false⟩,
    ⟨⟨x27, "1/i/D/ii", some 39⟩, [], false⟩,
    ⟨⟨x27, "1/i/E", some 40⟩, [], false⟩,
    ⟨⟨x27, "2", some 41⟩, [], false⟩,
    ⟨⟨x27, "2/a", some 42⟩, [], false⟩,
    ⟨⟨x27, "2/b", some 43⟩, [], false⟩,
    ⟨⟨x27, "2/b/A", some 44⟩, [], false⟩,
    ⟨⟨x27, "2/b/B", some 45⟩, [], false⟩,
    ⟨⟨x27, "2/b/C", some 46⟩, [], false⟩,
    ⟨⟨x27, "3", some 47⟩, [], false⟩,
    ⟨⟨x27, "3/a", some 48⟩, [], false⟩,
    ⟨⟨x27, "3/b", some 49⟩, [], false⟩,
    ⟨⟨x27, "3/b/A", some 50⟩, [], false⟩,
    ⟨⟨x27, "3/b/B", some 51⟩, [], false⟩,
    ⟨⟨x27, "3/b/C", some 52⟩, [], false⟩,
    ⟨⟨x27, "3/b/D", some 53⟩, [], false⟩,
    ⟨⟨x27, "3/b/E", some 54⟩, [], false⟩,
    ⟨⟨x27, "3/b/F", some 55⟩, [], false⟩,
    ⟨⟨x27, "3/b/G", some 56⟩, [], false⟩,
    ⟨⟨x27, "3/b/H", some 57⟩, [], false⟩,
    ⟨⟨x27, "3/b/I", some 58⟩, [], false⟩,
    ⟨⟨x27, "3/b/J", some 59⟩, [], false⟩,
    ⟨⟨x27, "3/b/K", some 60⟩, [], false⟩,
    ⟨⟨x27, "3/b/L", some 61⟩, [], false⟩,
    ⟨⟨x27, "4", some 62⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62]⟩

noncomputable def c_s804_025_0030 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x28, "2", some 3⟩, [], false⟩,
    ⟨⟨x28, "3", some 4⟩, [], false⟩,
    ⟨⟨x28, "4", some 5⟩, [], false⟩,
    ⟨⟨x28, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x28, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x28, "4/c", some 8⟩, [], false⟩,
    ⟨⟨x28, "4/d", some 9⟩, [], false⟩,
    ⟨⟨x28, "5", some 10⟩, [], false⟩,
    ⟨⟨x28, "6", some 11⟩, [], false⟩,
    ⟨⟨x28, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x28, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x28, "6/c", some 14⟩, [], false⟩,
    ⟨⟨x28, "6/d", some 15⟩, [], false⟩,
    ⟨⟨x28, "6/e", some 16⟩, [], false⟩,
    ⟨⟨x28, "6/f", some 17⟩, [], false⟩,
    ⟨⟨x28, "6/f/A", some 18⟩, [], false⟩,
    ⟨⟨x28, "6/f/B", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s804_025_0035 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "3", some 2⟩, [], false⟩,
    ⟨⟨x29, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x29, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x29, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x29, "4", some 6⟩, [], false⟩,
    ⟨⟨x29, "5", some 7⟩, [], false⟩,
    ⟨⟨x29, "6", some 8⟩, [], false⟩,
    ⟨⟨x29, "7", some 9⟩, [], false⟩,
    ⟨⟨x29, "8", some 10⟩, [], false⟩,
    ⟨⟨x29, "9", some 11⟩, [], false⟩,
    ⟨⟨x29, "10", some 12⟩, [], false⟩,
    ⟨⟨x29, "11", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s804_027_0005 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s804_027_0010 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩,
    ⟨⟨x31, "3", some 2⟩, [], false⟩,
    ⟨⟨x31, "4", some 3⟩, [], false⟩,
    ⟨⟨x31, "5", some 4⟩, [], false⟩,
    ⟨⟨x31, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s804_030_0000 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩,
    ⟨⟨x32, "3", some 2⟩, [], false⟩,
    ⟨⟨x32, "4", some 3⟩, [], false⟩,
    ⟨⟨x32, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x32, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x32, "4/b/A", some 6⟩, [], false⟩,
    ⟨⟨x32, "4/b/B", some 7⟩, [], false⟩,
    ⟨⟨x32, "4/b/C", some 8⟩, [], false⟩,
    ⟨⟨x32, "5", some 9⟩, [], false⟩,
    ⟨⟨x32, "6", some 10⟩, [], false⟩,
    ⟨⟨x32, "7", some 11⟩, [], false⟩,
    ⟨⟨x32, "7/a", some 12⟩, [], false⟩,
    ⟨⟨x32, "7/b", some 13⟩, [], false⟩,
    ⟨⟨x32, "7/c", some 14⟩, [], false⟩,
    ⟨⟨x32, "8", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s804_030_0003 : Coverage :=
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
    ⟨⟨x33, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x33, "3/e", some 10⟩, [], false⟩,
    ⟨⟨x33, "4", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s804_030_0011 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_030_0020 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], false⟩,
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s804_035_0000 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s804_035_0010 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "2", some 1⟩, [], false⟩,
    ⟨⟨x37, "3", some 2⟩, [], false⟩,
    ⟨⟨x37, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x37, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x37, "3/b/A", some 5⟩, [], false⟩,
    ⟨⟨x37, "3/b/B", some 6⟩, [], false⟩,
    ⟨⟨x37, "3/b/C", some 7⟩, [], false⟩,
    ⟨⟨x37, "3/b/D", some 8⟩, [], false⟩,
    ⟨⟨x37, "3/b/E", some 9⟩, [], false⟩,
    ⟨⟨x37, "4", some 10⟩, [], false⟩,
    ⟨⟨x37, "4/a", some 11⟩, [], false⟩,
    ⟨⟨x37, "4/b", some 12⟩, [], false⟩,
    ⟨⟨x37, "4/c", some 13⟩, [], false⟩,
    ⟨⟨x37, "4/d", some 14⟩, [], false⟩,
    ⟨⟨x37, "5", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s804_035_0020 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "2", some 1⟩, [], false⟩,
    ⟨⟨x38, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x38, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x38, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x38, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x38, "2/b/C", some 6⟩, [], false⟩,
    ⟨⟨x38, "2/b/D", some 7⟩, [], false⟩,
    ⟨⟨x38, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x38, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x38, "2/e", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s804_035_0030 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "2", some 3⟩, [], false⟩,
    ⟨⟨x39, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x39, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x39, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x39, "3", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s804_035_0035 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x40, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x40, "2", some 3⟩, [], false⟩,
    ⟨⟨x40, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x40, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x40, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x40, "2/d", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s804_035_0040 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [], false⟩,
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "2", some 1⟩, [], false⟩,
    ⟨⟨x41, "3", some 2⟩, [], false⟩,
    ⟨⟨x41, "4", some 3⟩, [], false⟩,
    ⟨⟨x41, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s804_040_0000 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [], false⟩,
    ⟨⟨x42, "1", some 0⟩, [], false⟩,
    ⟨⟨x42, "2", some 1⟩, [], false⟩,
    ⟨⟨x42, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x42, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x42, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x42, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x42, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x42, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x42, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x42, "3", some 9⟩, [], false⟩,
    ⟨⟨x42, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x42, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x42, "3/c", some 12⟩, [], false⟩,
    ⟨⟨x42, "3/d", some 13⟩, [], false⟩,
    ⟨⟨x42, "4", some 14⟩, [], false⟩,
    ⟨⟨x42, "4/a", some 15⟩, [], false⟩,
    ⟨⟨x42, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x42, "4/c", some 17⟩, [], false⟩,
    ⟨⟨x42, "4/d", some 18⟩, [], false⟩,
    ⟨⟨x42, "4/e", some 19⟩, [], false⟩,
    ⟨⟨x42, "4/f", some 20⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s804_050_0005 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], false⟩,
    ⟨⟨x43, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x43, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x43, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x43, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x43, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x43, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x43, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x43, "2", some 8⟩, [], false⟩,
    ⟨⟨x43, "3", some 9⟩, [], false⟩,
    ⟨⟨x43, "4", some 10⟩, [], false⟩,
    ⟨⟨x43, "5", some 11⟩, [], false⟩,
    ⟨⟨x43, "6", some 12⟩, [], false⟩,
    ⟨⟨x43, "7", some 13⟩, [], false⟩,
    ⟨⟨x43, "7/a", some 14⟩, [], false⟩,
    ⟨⟨x43, "7/b", some 15⟩, [], false⟩,
    ⟨⟨x43, "8", some 16⟩, [], false⟩,
    ⟨⟨x43, "8/a", some 17⟩, [], false⟩,
    ⟨⟨x43, "8/b", some 18⟩, [], false⟩,
    ⟨⟨x43, "8/c", some 19⟩, [], false⟩,
    ⟨⟨x43, "8/d", some 20⟩, [], false⟩,
    ⟨⟨x43, "9", some 21⟩, [], false⟩,
    ⟨⟨x43, "10", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s804_050_0010 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [], false⟩,
    ⟨⟨x44, "2", some 1⟩, [], false⟩,
    ⟨⟨x44, "3", some 2⟩, [], false⟩,
    ⟨⟨x44, "4", some 3⟩, [], false⟩,
    ⟨⟨x44, "5", some 4⟩, [], false⟩,
    ⟨⟨x44, "6", some 5⟩, [], false⟩,
    ⟨⟨x44, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x44, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x44, "7", some 8⟩, [], false⟩,
    ⟨⟨x44, "8", some 9⟩, [], false⟩,
    ⟨⟨x44, "9", some 10⟩, [], false⟩,
    ⟨⟨x44, "10", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s804_050_0015 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [], false⟩,
    ⟨⟨x45, "2", some 1⟩, [], false⟩,
    ⟨⟨x45, "3", some 2⟩, [], false⟩,
    ⟨⟨x45, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s804_001_0000, c_s804_001_0002, c_s804_001_0005, c_s804_001_0014, c_s804_001_0015, c_s804_001_0020, c_s804_001_0025, c_s804_003_0000, c_s804_010_0000, c_s804_010_0010, c_s804_010_0020, c_s804_020_0001, c_s804_020_0030, c_s804_020_0040, c_s804_020_0045, c_s804_020_0065, c_s804_022_0000, c_s804_022_0005, c_s804_022_0010, c_s804_022_0015, c_s804_022_0020, c_s804_022_0025, c_s804_022_0030, c_s804_022_0035, c_s804_025_0000, c_s804_025_0010, c_s804_025_0015, c_s804_025_0020, c_s804_025_0030, c_s804_025_0035, c_s804_027_0005, c_s804_027_0010, c_s804_030_0000, c_s804_030_0003, c_s804_030_0011, c_s804_030_0020, c_s804_035_0000, c_s804_035_0010, c_s804_035_0020, c_s804_035_0030, c_s804_035_0035, c_s804_035_0040, c_s804_040_0000, c_s804_050_0005, c_s804_050_0010, c_s804_050_0015]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s804_001_0000, c_s804_001_0002, c_s804_001_0005, c_s804_001_0014, c_s804_001_0015, c_s804_001_0020, c_s804_001_0025, c_s804_003_0000, c_s804_010_0000, c_s804_010_0010, c_s804_010_0020, c_s804_020_0001, c_s804_020_0030, c_s804_020_0040, c_s804_020_0045, c_s804_020_0065, c_s804_022_0000, c_s804_022_0005, c_s804_022_0010, c_s804_022_0015, c_s804_022_0020, c_s804_022_0025, c_s804_022_0030, c_s804_022_0035].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s804_025_0000, c_s804_025_0010, c_s804_025_0015, c_s804_025_0020, c_s804_025_0030, c_s804_025_0035, c_s804_027_0005, c_s804_027_0010, c_s804_030_0000, c_s804_030_0003, c_s804_030_0011, c_s804_030_0020, c_s804_035_0000, c_s804_035_0010, c_s804_035_0020, c_s804_035_0030, c_s804_035_0035, c_s804_035_0040, c_s804_040_0000, c_s804_050_0005, c_s804_050_0010, c_s804_050_0015].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T804.N0
