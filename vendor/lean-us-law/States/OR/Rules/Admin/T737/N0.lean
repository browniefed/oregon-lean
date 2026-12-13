import UsLaw.Kernel.Norm
import States.OR.Admin.T737.S0

namespace States.OR.Rules.Admin.T737.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T737.«s737-010-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T737.«s737-010-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T737.«s737-010-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T737.«s737-010-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T737.«s737-015-0010»
noncomputable abbrev x5 : Sec := States.OR.Admin.T737.«s737-015-0020»
noncomputable abbrev x6 : Sec := States.OR.Admin.T737.«s737-015-0030»
noncomputable abbrev x7 : Sec := States.OR.Admin.T737.«s737-015-0035»
noncomputable abbrev x8 : Sec := States.OR.Admin.T737.«s737-015-0050»
noncomputable abbrev x9 : Sec := States.OR.Admin.T737.«s737-015-0060»
noncomputable abbrev x10 : Sec := States.OR.Admin.T737.«s737-015-0070»
noncomputable abbrev x11 : Sec := States.OR.Admin.T737.«s737-015-0074»
noncomputable abbrev x12 : Sec := States.OR.Admin.T737.«s737-015-0076»
noncomputable abbrev x13 : Sec := States.OR.Admin.T737.«s737-015-0085»
noncomputable abbrev x14 : Sec := States.OR.Admin.T737.«s737-015-0090»
noncomputable abbrev x15 : Sec := States.OR.Admin.T737.«s737-015-0095»
noncomputable abbrev x16 : Sec := States.OR.Admin.T737.«s737-015-0100»
noncomputable abbrev x17 : Sec := States.OR.Admin.T737.«s737-015-0105»
noncomputable abbrev x18 : Sec := States.OR.Admin.T737.«s737-015-0110»
noncomputable abbrev x19 : Sec := States.OR.Admin.T737.«s737-015-0120»
noncomputable abbrev x20 : Sec := States.OR.Admin.T737.«s737-015-0130»
noncomputable abbrev x21 : Sec := States.OR.Admin.T737.«s737-020-0010»
noncomputable abbrev x22 : Sec := States.OR.Admin.T737.«s737-020-0020»
noncomputable abbrev x23 : Sec := States.OR.Admin.T737.«s737-020-0030»
noncomputable abbrev x24 : Sec := States.OR.Admin.T737.«s737-020-0040»
noncomputable abbrev x25 : Sec := States.OR.Admin.T737.«s737-020-0050»
noncomputable abbrev x26 : Sec := States.OR.Admin.T737.«s737-020-0060»
noncomputable abbrev x27 : Sec := States.OR.Admin.T737.«s737-020-0070»
noncomputable abbrev x28 : Sec := States.OR.Admin.T737.«s737-020-0080»
noncomputable abbrev x29 : Sec := States.OR.Admin.T737.«s737-020-0090»
noncomputable abbrev x30 : Sec := States.OR.Admin.T737.«s737-025-0000»
noncomputable abbrev x31 : Sec := States.OR.Admin.T737.«s737-025-0010»
noncomputable abbrev x32 : Sec := States.OR.Admin.T737.«s737-025-0011»
noncomputable abbrev x33 : Sec := States.OR.Admin.T737.«s737-025-0012»
noncomputable abbrev x34 : Sec := States.OR.Admin.T737.«s737-025-0020»
noncomputable abbrev x35 : Sec := States.OR.Admin.T737.«s737-025-0030»
noncomputable abbrev x36 : Sec := States.OR.Admin.T737.«s737-025-0040»
noncomputable abbrev x37 : Sec := States.OR.Admin.T737.«s737-025-0050»
noncomputable abbrev x38 : Sec := States.OR.Admin.T737.«s737-025-0070»
noncomputable abbrev x39 : Sec := States.OR.Admin.T737.«s737-025-0080»
noncomputable abbrev x40 : Sec := States.OR.Admin.T737.«s737-025-0090»
noncomputable abbrev x41 : Sec := States.OR.Admin.T737.«s737-025-0091»
noncomputable abbrev x42 : Sec := States.OR.Admin.T737.«s737-025-0092»
noncomputable abbrev x43 : Sec := States.OR.Admin.T737.«s737-025-0093»
noncomputable abbrev x44 : Sec := States.OR.Admin.T737.«s737-025-0094»
noncomputable abbrev x45 : Sec := States.OR.Admin.T737.«s737-100-0010»
noncomputable abbrev x46 : Sec := States.OR.Admin.T737.«s737-100-0030»
noncomputable abbrev x47 : Sec := States.OR.Admin.T737.«s737-100-0040»

noncomputable def c_s737_010_0000 : Coverage :=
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
    ⟨⟨x0, "9", some 8⟩, [], false⟩,
    ⟨⟨x0, "10", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s737_010_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s737_010_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_010_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x3, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x3, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x3, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x3, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x3, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x3, "2", some 10⟩, [], false⟩,
    ⟨⟨x3, "3", some 11⟩, [], false⟩,
    ⟨⟨x3, "4", some 12⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s737_015_0010 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s737_015_0020 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩,
    ⟨⟨x5, "6", some 5⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x5, "7", some 8⟩, [], false⟩,
    ⟨⟨x5, "8", some 9⟩, [], false⟩,
    ⟨⟨x5, "9", some 10⟩, [], false⟩,
    ⟨⟨x5, "10", some 11⟩, [], false⟩,
    ⟨⟨x5, "11", some 12⟩, [], false⟩,
    ⟨⟨x5, "12", some 13⟩, [], false⟩,
    ⟨⟨x5, "13", some 14⟩, [], false⟩,
    ⟨⟨x5, "14", some 15⟩, [], false⟩,
    ⟨⟨x5, "15", some 16⟩, [], false⟩,
    ⟨⟨x5, "16", some 17⟩, [], false⟩,
    ⟨⟨x5, "17", some 18⟩, [], false⟩,
    ⟨⟨x5, "17/a", some 19⟩, [], false⟩,
    ⟨⟨x5, "17/b", some 20⟩, [], false⟩,
    ⟨⟨x5, "18", some 21⟩, [], false⟩,
    ⟨⟨x5, "19", some 22⟩, [], false⟩,
    ⟨⟨x5, "20", some 23⟩, [], false⟩,
    ⟨⟨x5, "21", some 24⟩, [], false⟩,
    ⟨⟨x5, "22", some 25⟩, [], false⟩,
    ⟨⟨x5, "23", some 26⟩, [], false⟩,
    ⟨⟨x5, "24", some 27⟩, [], false⟩,
    ⟨⟨x5, "25", some 28⟩, [], false⟩,
    ⟨⟨x5, "26", some 29⟩, [], false⟩,
    ⟨⟨x5, "27", some 30⟩, [], false⟩,
    ⟨⟨x5, "28", some 31⟩, [], false⟩,
    ⟨⟨x5, "29", some 32⟩, [], false⟩,
    ⟨⟨x5, "30", some 33⟩, [], false⟩,
    ⟨⟨x5, "31", some 34⟩, [], false⟩,
    ⟨⟨x5, "32", some 35⟩, [], false⟩,
    ⟨⟨x5, "33", some 36⟩, [], false⟩,
    ⟨⟨x5, "34", some 37⟩, [], false⟩,
    ⟨⟨x5, "35", some 38⟩, [], false⟩,
    ⟨⟨x5, "36", some 39⟩, [], false⟩,
    ⟨⟨x5, "37", some 40⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s737_015_0030 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x6, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x6, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x6, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x6, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x6, "1/a/E", some 6⟩, [], false⟩,
    ⟨⟨x6, "1/a/F", some 7⟩, [], false⟩,
    ⟨⟨x6, "1/a/G", some 8⟩, [], false⟩,
    ⟨⟨x6, "1/a/H", some 9⟩, [], false⟩,
    ⟨⟨x6, "1/a/I", some 10⟩, [], false⟩,
    ⟨⟨x6, "1/a/J", some 11⟩, [], false⟩,
    ⟨⟨x6, "1/a/K", some 12⟩, [], false⟩,
    ⟨⟨x6, "1/a/L", some 13⟩, [], false⟩,
    ⟨⟨x6, "1/a/M", some 14⟩, [], false⟩,
    ⟨⟨x6, "1/b", some 15⟩, [], false⟩,
    ⟨⟨x6, "1/c", some 16⟩, [], false⟩,
    ⟨⟨x6, "1/d", some 17⟩, [], false⟩,
    ⟨⟨x6, "1/d/A", some 18⟩, [], false⟩,
    ⟨⟨x6, "1/d/B", some 19⟩, [], false⟩,
    ⟨⟨x6, "1/d/C", some 20⟩, [], false⟩,
    ⟨⟨x6, "1/d/D", some 21⟩, [], false⟩,
    ⟨⟨x6, "1/e", some 22⟩, [], false⟩,
    ⟨⟨x6, "1/e/A", some 23⟩, [], false⟩,
    ⟨⟨x6, "1/e/B", some 24⟩, [], false⟩,
    ⟨⟨x6, "1/e/C", some 25⟩, [], false⟩,
    ⟨⟨x6, "2", some 26⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 27⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 28⟩, [], false⟩,
    ⟨⟨x6, "3", some 29⟩, [], false⟩,
    ⟨⟨x6, "3/a", some 30⟩, [], false⟩,
    ⟨⟨x6, "3/a/A", some 31⟩, [], false⟩,
    ⟨⟨x6, "3/a/B", some 32⟩, [], false⟩,
    ⟨⟨x6, "3/a/C", some 33⟩, [], false⟩,
    ⟨⟨x6, "3/a/D", some 34⟩, [], false⟩,
    ⟨⟨x6, "3/a/E", some 35⟩, [], false⟩,
    ⟨⟨x6, "3/a/F", some 36⟩, [], false⟩,
    ⟨⟨x6, "3/a/G", some 37⟩, [], false⟩,
    ⟨⟨x6, "3/a/H", some 38⟩, [], false⟩,
    ⟨⟨x6, "3/a/I", some 39⟩, [], false⟩,
    ⟨⟨x6, "3/b", some 40⟩, [], false⟩,
    ⟨⟨x6, "3/c", some 41⟩, [], false⟩,
    ⟨⟨x6, "3/d", some 42⟩, [], false⟩,
    ⟨⟨x6, "4", some 43⟩, [], false⟩,
    ⟨⟨x6, "4/a", some 44⟩, [], false⟩,
    ⟨⟨x6, "4/b", some 45⟩, [], false⟩,
    ⟨⟨x6, "5", some 46⟩, [], false⟩,
    ⟨⟨x6, "6", some 47⟩, [], false⟩,
    ⟨⟨x6, "7", some 48⟩, [], false⟩,
    ⟨⟨x6, "8", some 49⟩, [], false⟩,
    ⟨⟨x6, "9", some 50⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50]⟩

noncomputable def c_s737_015_0035 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "5", some 4⟩, [], false⟩,
    ⟨⟨x7, "6", some 5⟩, [], false⟩,
    ⟨⟨x7, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s737_015_0050 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x8, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x8, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x8, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x8, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x8, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x8, "2/i", some 10⟩, [], false⟩,
    ⟨⟨x8, "2/j", some 11⟩, [], false⟩,
    ⟨⟨x8, "2/j/A", some 12⟩, [], false⟩,
    ⟨⟨x8, "2/j/B", some 13⟩, [], false⟩,
    ⟨⟨x8, "2/j/C", some 14⟩, [], false⟩,
    ⟨⟨x8, "2/j/D", some 15⟩, [], false⟩,
    ⟨⟨x8, "3", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s737_015_0060 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_015_0070 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x10, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x10, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x10, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x10, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x10, "3/e/A", some 8⟩, [], false⟩,
    ⟨⟨x10, "3/e/B", some 9⟩, [], false⟩,
    ⟨⟨x10, "3/e/C", some 10⟩, [], false⟩,
    ⟨⟨x10, "3/f", some 11⟩, [], false⟩,
    ⟨⟨x10, "3/g", some 12⟩, [], false⟩,
    ⟨⟨x10, "3/h", some 13⟩, [], false⟩,
    ⟨⟨x10, "3/h/A", some 14⟩, [], false⟩,
    ⟨⟨x10, "3/h/B", some 15⟩, [], false⟩,
    ⟨⟨x10, "3/h/C", some 16⟩, [], false⟩,
    ⟨⟨x10, "3/h/D", some 17⟩, [], false⟩,
    ⟨⟨x10, "3/h/E", some 18⟩, [], false⟩,
    ⟨⟨x10, "3/h/F", some 19⟩, [], false⟩,
    ⟨⟨x10, "3/i", some 20⟩, [], false⟩,
    ⟨⟨x10, "4", some 21⟩, [], false⟩,
    ⟨⟨x10, "4/a", some 22⟩, [], false⟩,
    ⟨⟨x10, "4/b", some 23⟩, [], false⟩,
    ⟨⟨x10, "4/c", some 24⟩, [], false⟩,
    ⟨⟨x10, "4/d", some 25⟩, [], false⟩,
    ⟨⟨x10, "4/d/A", some 26⟩, [], false⟩,
    ⟨⟨x10, "4/d/B", some 27⟩, [], false⟩,
    ⟨⟨x10, "5", some 28⟩, [], false⟩,
    ⟨⟨x10, "5/a", some 29⟩, [], false⟩,
    ⟨⟨x10, "5/b", some 30⟩, [], false⟩,
    ⟨⟨x10, "5/c", some 31⟩, [], false⟩,
    ⟨⟨x10, "5/d", some 32⟩, [], false⟩,
    ⟨⟨x10, "5/e", some 33⟩, [], false⟩,
    ⟨⟨x10, "5/f", some 34⟩, [], false⟩,
    ⟨⟨x10, "5/g", some 35⟩, [], false⟩,
    ⟨⟨x10, "5/h", some 36⟩, [], false⟩,
    ⟨⟨x10, "5/i", some 37⟩, [], false⟩,
    ⟨⟨x10, "6", some 38⟩, [], false⟩,
    ⟨⟨x10, "7", some 39⟩, [], false⟩,
    ⟨⟨x10, "8", some 40⟩, [], false⟩,
    ⟨⟨x10, "9", some 41⟩, [], false⟩,
    ⟨⟨x10, "10", some 42⟩, [], false⟩,
    ⟨⟨x10, "11", some 43⟩, [], false⟩,
    ⟨⟨x10, "12", some 44⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44]⟩

noncomputable def c_s737_015_0074 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x11, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x11, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x11, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x11, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x11, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x11, "2/g/A", some 9⟩, [], false⟩,
    ⟨⟨x11, "2/g/B", some 10⟩, [], false⟩,
    ⟨⟨x11, "2/g/C", some 11⟩, [], false⟩,
    ⟨⟨x11, "3", some 12⟩, [], false⟩,
    ⟨⟨x11, "3/a", some 13⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x11, "3/c", some 15⟩, [], false⟩,
    ⟨⟨x11, "3/d", some 16⟩, [], false⟩,
    ⟨⟨x11, "3/e", some 17⟩, [], false⟩,
    ⟨⟨x11, "3/f", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s737_015_0076 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x12, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x12, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x12, "2", some 5⟩, [], false⟩,
    ⟨⟨x12, "3", some 6⟩, [], false⟩,
    ⟨⟨x12, "4", some 7⟩, [], false⟩,
    ⟨⟨x12, "5", some 8⟩, [], false⟩,
    ⟨⟨x12, "6", some 9⟩, [], false⟩,
    ⟨⟨x12, "6/a", some 10⟩, [], false⟩,
    ⟨⟨x12, "6/b", some 11⟩, [], false⟩,
    ⟨⟨x12, "6/c", some 12⟩, [], false⟩,
    ⟨⟨x12, "6/d", some 13⟩, [], false⟩,
    ⟨⟨x12, "7", some 14⟩, [], false⟩,
    ⟨⟨x12, "8", some 15⟩, [], false⟩,
    ⟨⟨x12, "8/a", some 16⟩, [], false⟩,
    ⟨⟨x12, "8/a/A", some 17⟩, [], false⟩,
    ⟨⟨x12, "8/a/B", some 18⟩, [], false⟩,
    ⟨⟨x12, "8/b", some 19⟩, [], false⟩,
    ⟨⟨x12, "8/c", some 20⟩, [], false⟩,
    ⟨⟨x12, "8/d", some 21⟩, [], false⟩,
    ⟨⟨x12, "8/e", some 22⟩, [], false⟩,
    ⟨⟨x12, "8/f", some 23⟩, [], false⟩,
    ⟨⟨x12, "8/g", some 24⟩, [], false⟩,
    ⟨⟨x12, "8/h", some 25⟩, [], false⟩,
    ⟨⟨x12, "8/i", some 26⟩, [], false⟩,
    ⟨⟨x12, "8/j", some 27⟩, [], false⟩,
    ⟨⟨x12, "8/k", some 28⟩, [], false⟩,
    ⟨⟨x12, "9", some 29⟩, [], false⟩,
    ⟨⟨x12, "9/a", some 30⟩, [], false⟩,
    ⟨⟨x12, "9/b", some 31⟩, [], false⟩,
    ⟨⟨x12, "9/c", some 32⟩, [], false⟩,
    ⟨⟨x12, "9/d", some 33⟩, [], false⟩,
    ⟨⟨x12, "10", some 34⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s737_015_0085 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x13, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x13, "3", some 6⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x13, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x13, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x13, "3/d", some 10⟩, [], false⟩,
    ⟨⟨x13, "3/e", some 11⟩, [], false⟩,
    ⟨⟨x13, "3/f", some 12⟩, [], false⟩,
    ⟨⟨x13, "3/g", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s737_015_0090 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x14, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x14, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x14, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x14, "1/a/E", some 6⟩, [], false⟩,
    ⟨⟨x14, "1/a/F", some 7⟩, [], false⟩,
    ⟨⟨x14, "1/a/G", some 8⟩, [], false⟩,
    ⟨⟨x14, "1/a/H", some 9⟩, [], false⟩,
    ⟨⟨x14, "1/a/I", some 10⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 11⟩, [], false⟩,
    ⟨⟨x14, "1/b/A", some 12⟩, [], false⟩,
    ⟨⟨x14, "1/b/B", some 13⟩, [], false⟩,
    ⟨⟨x14, "1/b/C", some 14⟩, [], false⟩,
    ⟨⟨x14, "1/c", some 15⟩, [], false⟩,
    ⟨⟨x14, "1/d", some 16⟩, [], false⟩,
    ⟨⟨x14, "1/e", some 17⟩, [], false⟩,
    ⟨⟨x14, "1/f", some 18⟩, [], false⟩,
    ⟨⟨x14, "1/g", some 19⟩, [], false⟩,
    ⟨⟨x14, "2", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s737_015_0095 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩,
    ⟨⟨x15, "4", some 3⟩, [], false⟩,
    ⟨⟨x15, "5", some 4⟩, [], false⟩,
    ⟨⟨x15, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s737_015_0100 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩,
    ⟨⟨x16, "5", some 4⟩, [], false⟩,
    ⟨⟨x16, "6", some 5⟩, [], false⟩,
    ⟨⟨x16, "7", some 6⟩, [], false⟩,
    ⟨⟨x16, "8", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s737_015_0105 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "4", some 3⟩, [], false⟩,
    ⟨⟨x17, "5", some 4⟩, [], false⟩,
    ⟨⟨x17, "6", some 5⟩, [], false⟩,
    ⟨⟨x17, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s737_015_0110 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x18, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x18, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x18, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x18, "2/a/D", some 6⟩, [], false⟩,
    ⟨⟨x18, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x18, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x18, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x18, "3", some 10⟩, [], false⟩,
    ⟨⟨x18, "4", some 11⟩, [], false⟩,
    ⟨⟨x18, "5", some 12⟩, [], false⟩,
    ⟨⟨x18, "6", some 13⟩, [], false⟩,
    ⟨⟨x18, "7", some 14⟩, [], false⟩,
    ⟨⟨x18, "8", some 15⟩, [], false⟩,
    ⟨⟨x18, "8/a", some 16⟩, [], false⟩,
    ⟨⟨x18, "8/b", some 17⟩, [], false⟩,
    ⟨⟨x18, "8/c", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s737_015_0120 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x19, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x19, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x19, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x19, "3", some 7⟩, [], false⟩,
    ⟨⟨x19, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x19, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x19, "3/b/A", some 10⟩, [], false⟩,
    ⟨⟨x19, "3/b/B", some 11⟩, [], false⟩,
    ⟨⟨x19, "3/b/C", some 12⟩, [], false⟩,
    ⟨⟨x19, "3/b/D", some 13⟩, [], false⟩,
    ⟨⟨x19, "4", some 14⟩, [], false⟩,
    ⟨⟨x19, "4/a", some 15⟩, [], false⟩,
    ⟨⟨x19, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x19, "5", some 17⟩, [], false⟩,
    ⟨⟨x19, "5/a", some 18⟩, [], false⟩,
    ⟨⟨x19, "5/a/A", some 19⟩, [], false⟩,
    ⟨⟨x19, "5/a/B", some 20⟩, [], false⟩,
    ⟨⟨x19, "5/a/C", some 21⟩, [], false⟩,
    ⟨⟨x19, "5/a/D", some 22⟩, [], false⟩,
    ⟨⟨x19, "5/b", some 23⟩, [], false⟩,
    ⟨⟨x19, "5/b/A", some 24⟩, [], false⟩,
    ⟨⟨x19, "5/b/B", some 25⟩, [], false⟩,
    ⟨⟨x19, "5/b/C", some 26⟩, [], false⟩,
    ⟨⟨x19, "5/b/D", some 27⟩, [], false⟩,
    ⟨⟨x19, "5/c", some 28⟩, [], false⟩,
    ⟨⟨x19, "5/d", some 29⟩, [], false⟩,
    ⟨⟨x19, "5/e", some 30⟩, [], false⟩,
    ⟨⟨x19, "5/f", some 31⟩, [], false⟩,
    ⟨⟨x19, "5/g", some 32⟩, [], false⟩,
    ⟨⟨x19, "5/h", some 33⟩, [], false⟩,
    ⟨⟨x19, "5/i", some 34⟩, [], false⟩,
    ⟨⟨x19, "5/j", some 35⟩, [], false⟩,
    ⟨⟨x19, "5/k", some 36⟩, [], false⟩,
    ⟨⟨x19, "5/L", some 37⟩, [], false⟩,
    ⟨⟨x19, "5/m", some 38⟩, [], false⟩,
    ⟨⟨x19, "5/n", some 39⟩, [], false⟩,
    ⟨⟨x19, "6", some 40⟩, [], false⟩,
    ⟨⟨x19, "7", some 41⟩, [], false⟩,
    ⟨⟨x19, "8", some 42⟩, [], false⟩,
    ⟨⟨x19, "9", some 43⟩, [], false⟩,
    ⟨⟨x19, "10", some 44⟩, [], false⟩,
    ⟨⟨x19, "11", some 45⟩, [], false⟩,
    ⟨⟨x19, "12", some 46⟩, [], false⟩,
    ⟨⟨x19, "13", some 47⟩, [], false⟩,
    ⟨⟨x19, "14", some 48⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48]⟩

noncomputable def c_s737_015_0130 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩,
    ⟨⟨x20, "4", some 3⟩, [], false⟩,
    ⟨⟨x20, "5", some 4⟩, [], false⟩,
    ⟨⟨x20, "6", some 5⟩, [], false⟩,
    ⟨⟨x20, "7", some 6⟩, [], false⟩,
    ⟨⟨x20, "8", some 7⟩, [], false⟩,
    ⟨⟨x20, "9", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s737_020_0010 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩,
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_020_0020 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩,
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "3", some 2⟩, [], false⟩,
    ⟨⟨x22, "4", some 3⟩, [], false⟩,
    ⟨⟨x22, "5", some 4⟩, [], false⟩,
    ⟨⟨x22, "6", some 5⟩, [], false⟩,
    ⟨⟨x22, "7", some 6⟩, [], false⟩,
    ⟨⟨x22, "8", some 7⟩, [], false⟩,
    ⟨⟨x22, "9", some 8⟩, [], false⟩,
    ⟨⟨x22, "10", some 9⟩, [], false⟩,
    ⟨⟨x22, "11", some 10⟩, [], false⟩,
    ⟨⟨x22, "12", some 11⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s737_020_0030 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x23, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x23, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x23, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x23, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x23, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x23, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x23, "2", some 10⟩, [], false⟩,
    ⟨⟨x23, "3", some 11⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 12⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 13⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 14⟩, [], false⟩,
    ⟨⟨x23, "3/d", some 15⟩, [], false⟩,
    ⟨⟨x23, "4", some 16⟩, [], false⟩,
    ⟨⟨x23, "5", some 17⟩, [], false⟩,
    ⟨⟨x23, "6", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s737_020_0040 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x24, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x24, "2", some 4⟩, [], false⟩,
    ⟨⟨x24, "3", some 5⟩, [], false⟩,
    ⟨⟨x24, "4", some 6⟩, [], false⟩,
    ⟨⟨x24, "5", some 7⟩, [], false⟩,
    ⟨⟨x24, "6", some 8⟩, [], false⟩,
    ⟨⟨x24, "7", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s737_020_0050 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x25, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x25, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x25, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x25, "2", some 5⟩, [], false⟩,
    ⟨⟨x25, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x25, "2/a/A", some 7⟩, [], false⟩,
    ⟨⟨x25, "2/a/B", some 8⟩, [], false⟩,
    ⟨⟨x25, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x25, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x25, "2/d", some 11⟩, [], false⟩,
    ⟨⟨x25, "2/e", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s737_020_0060 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x26, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x26, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x26, "3", some 6⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x26, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x26, "3/d", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s737_020_0070 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x27, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x27, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x27, "1/b", some 4⟩, [], false⟩,
    ⟨⟨x27, "1/c", some 5⟩, [], false⟩,
    ⟨⟨x27, "2", some 6⟩, [], false⟩,
    ⟨⟨x27, "3", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s737_020_0080 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x28, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x28, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x28, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x28, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x28, "3", some 7⟩, [], false⟩,
    ⟨⟨x28, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x28, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x28, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x28, "4", some 11⟩, [], false⟩,
    ⟨⟨x28, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x28, "4/a/A", some 13⟩, [], false⟩,
    ⟨⟨x28, "4/a/B", some 14⟩, [], false⟩,
    ⟨⟨x28, "4/a/C", some 15⟩, [], false⟩,
    ⟨⟨x28, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x28, "4/c", some 17⟩, [], false⟩,
    ⟨⟨x28, "4/d", some 18⟩, [], false⟩,
    ⟨⟨x28, "4/e", some 19⟩, [], false⟩,
    ⟨⟨x28, "4/f", some 20⟩, [], false⟩,
    ⟨⟨x28, "4/g", some 21⟩, [], false⟩,
    ⟨⟨x28, "4/h", some 22⟩, [], false⟩,
    ⟨⟨x28, "5", some 23⟩, [], false⟩,
    ⟨⟨x28, "6", some 24⟩, [], false⟩,
    ⟨⟨x28, "7", some 25⟩, [], false⟩,
    ⟨⟨x28, "8", some 26⟩, [], false⟩,
    ⟨⟨x28, "9", some 27⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s737_020_0090 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "3", some 2⟩, [], false⟩,
    ⟨⟨x29, "4", some 3⟩, [], false⟩,
    ⟨⟨x29, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s737_025_0000 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s737_025_0010 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩,
    ⟨⟨x31, "3", some 2⟩, [], false⟩,
    ⟨⟨x31, "4", some 3⟩, [], false⟩,
    ⟨⟨x31, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x31, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x31, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x31, "5", some 7⟩, [], false⟩,
    ⟨⟨x31, "6", some 8⟩, [], false⟩,
    ⟨⟨x31, "7", some 9⟩, [], false⟩,
    ⟨⟨x31, "8", some 10⟩, [], false⟩,
    ⟨⟨x31, "9", some 11⟩, [], false⟩,
    ⟨⟨x31, "10", some 12⟩, [], false⟩,
    ⟨⟨x31, "11", some 13⟩, [], false⟩,
    ⟨⟨x31, "12", some 14⟩, [], false⟩,
    ⟨⟨x31, "13", some 15⟩, [], false⟩,
    ⟨⟨x31, "14", some 16⟩, [], false⟩,
    ⟨⟨x31, "15", some 17⟩, [], false⟩,
    ⟨⟨x31, "16", some 18⟩, [], false⟩,
    ⟨⟨x31, "17", some 19⟩, [], false⟩,
    ⟨⟨x31, "18", some 20⟩, [], false⟩,
    ⟨⟨x31, "19", some 21⟩, [], false⟩,
    ⟨⟨x31, "19/a", some 22⟩, [], false⟩,
    ⟨⟨x31, "19/a/A", some 23⟩, [], false⟩,
    ⟨⟨x31, "19/a/B", some 24⟩, [], false⟩,
    ⟨⟨x31, "19/a/B/i", some 25⟩, [], false⟩,
    ⟨⟨x31, "19/a/B/ii", some 26⟩, [], false⟩,
    ⟨⟨x31, "19/a/B/iii", some 27⟩, [], false⟩,
    ⟨⟨x31, "19/a/C", some 28⟩, [], false⟩,
    ⟨⟨x31, "19/b", some 29⟩, [], false⟩,
    ⟨⟨x31, "20", some 30⟩, [], false⟩,
    ⟨⟨x31, "21", some 31⟩, [], false⟩,
    ⟨⟨x31, "22", some 32⟩, [], false⟩,
    ⟨⟨x31, "23", some 33⟩, [], false⟩,
    ⟨⟨x31, "23/a", some 34⟩, [], false⟩,
    ⟨⟨x31, "23/b", some 35⟩, [], false⟩,
    ⟨⟨x31, "23/c", some 36⟩, [], false⟩,
    ⟨⟨x31, "23/d", some 37⟩, [], false⟩,
    ⟨⟨x31, "23/e", some 38⟩, [], false⟩,
    ⟨⟨x31, "24", some 39⟩, [], false⟩,
    ⟨⟨x31, "25", some 40⟩, [], false⟩,
    ⟨⟨x31, "26", some 41⟩, [], false⟩,
    ⟨⟨x31, "27", some 42⟩, [], false⟩,
    ⟨⟨x31, "27/a", some 43⟩, [], false⟩,
    ⟨⟨x31, "27/b", some 44⟩, [], false⟩,
    ⟨⟨x31, "28", some 45⟩, [], false⟩,
    ⟨⟨x31, "29", some 46⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46]⟩

noncomputable def c_s737_025_0011 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], false⟩,
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x32, "2", some 3⟩, [], false⟩,
    ⟨⟨x32, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x32, "2/b", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s737_025_0012 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], false⟩,
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "2", some 1⟩, [], false⟩,
    ⟨⟨x33, "3", some 2⟩, [], false⟩,
    ⟨⟨x33, "4", some 3⟩, [], false⟩,
    ⟨⟨x33, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s737_025_0020 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩,
    ⟨⟨x34, "3", some 2⟩, [], false⟩,
    ⟨⟨x34, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_025_0030 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], false⟩,
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩,
    ⟨⟨x35, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s737_025_0040 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], false⟩,
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x36, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x36, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x36, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x36, "2", some 5⟩, [], false⟩,
    ⟨⟨x36, "3", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s737_025_0050 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s737_025_0070 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [], false⟩,
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x38, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x38, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x38, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x38, "2", some 5⟩, [], false⟩,
    ⟨⟨x38, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x38, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x38, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x38, "3", some 9⟩, [], false⟩,
    ⟨⟨x38, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x38, "3/b", some 11⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s737_025_0080 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "2", some 3⟩, [], false⟩,
    ⟨⟨x39, "3", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s737_025_0090 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], false⟩,
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩,
    ⟨⟨x40, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s737_025_0091 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x41, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x41, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x41, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x41, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x41, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x41, "1/b/E", some 7⟩, [], false⟩,
    ⟨⟨x41, "1/b/F", some 8⟩, [], false⟩,
    ⟨⟨x41, "2", some 9⟩, [], false⟩,
    ⟨⟨x41, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x41, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x41, "2/b/i", some 12⟩, [], false⟩,
    ⟨⟨x41, "2/b/ii", some 13⟩, [], false⟩,
    ⟨⟨x41, "2/b/iii", some 14⟩, [], false⟩,
    ⟨⟨x41, "2/c", some 15⟩, [], false⟩,
    ⟨⟨x41, "2/c/i", some 16⟩, [], false⟩,
    ⟨⟨x41, "2/c/ii", some 17⟩, [], false⟩,
    ⟨⟨x41, "2/c/iii", some 18⟩, [], false⟩,
    ⟨⟨x41, "2/d", some 19⟩, [], false⟩,
    ⟨⟨x41, "2/d/i", some 20⟩, [], false⟩,
    ⟨⟨x41, "2/d/ii", some 21⟩, [], false⟩,
    ⟨⟨x41, "2/d/iii", some 22⟩, [], false⟩,
    ⟨⟨x41, "3", some 23⟩, [], false⟩,
    ⟨⟨x41, "3/a", some 24⟩, [], false⟩,
    ⟨⟨x41, "3/b", some 25⟩, [], false⟩,
    ⟨⟨x41, "3/c", some 26⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s737_025_0092 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], false⟩,
    ⟨⟨x42, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x42, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x42, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x42, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x42, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x42, "1/b", some 6⟩, [], false⟩,
    ⟨⟨x42, "1/b/A", some 7⟩, [], false⟩,
    ⟨⟨x42, "1/b/B", some 8⟩, [], false⟩,
    ⟨⟨x42, "1/b/C", some 9⟩, [], false⟩,
    ⟨⟨x42, "1/c", some 10⟩, [], false⟩,
    ⟨⟨x42, "1/c/A", some 11⟩, [], false⟩,
    ⟨⟨x42, "1/c/B", some 12⟩, [], false⟩,
    ⟨⟨x42, "1/d", some 13⟩, [], false⟩,
    ⟨⟨x42, "1/d/A", some 14⟩, [], false⟩,
    ⟨⟨x42, "1/d/B", some 15⟩, [], false⟩,
    ⟨⟨x42, "2", some 16⟩, [], false⟩,
    ⟨⟨x42, "2/a", some 17⟩, [], false⟩,
    ⟨⟨x42, "2/b", some 18⟩, [], false⟩,
    ⟨⟨x42, "2/c", some 19⟩, [], false⟩,
    ⟨⟨x42, "2/d", some 20⟩, [], false⟩,
    ⟨⟨x42, "2/d/A", some 21⟩, [], false⟩,
    ⟨⟨x42, "2/d/B", some 22⟩, [], false⟩,
    ⟨⟨x42, "3", some 23⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s737_025_0093 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], false⟩,
    ⟨⟨x43, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x43, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x43, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x43, "2", some 4⟩, [], false⟩,
    ⟨⟨x43, "3", some 5⟩, [], false⟩,
    ⟨⟨x43, "4", some 6⟩, [], false⟩,
    ⟨⟨x43, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s737_025_0094 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [], false⟩,
    ⟨⟨x44, "1", some 0⟩, [], false⟩,
    ⟨⟨x44, "2", some 1⟩, [], false⟩,
    ⟨⟨x44, "3", some 2⟩, [], false⟩,
    ⟨⟨x44, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x44, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x44, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x44, "3/d", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s737_100_0010 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [], false⟩,
    ⟨⟨x45, "2", some 1⟩, [], false⟩,
    ⟨⟨x45, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x45, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x45, "3", some 4⟩, [], false⟩,
    ⟨⟨x45, "4", some 5⟩, [], false⟩,
    ⟨⟨x45, "5", some 6⟩, [], false⟩,
    ⟨⟨x45, "6", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s737_100_0030 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], false⟩,
    ⟨⟨x46, "2", some 1⟩, [], false⟩,
    ⟨⟨x46, "3", some 2⟩, [], false⟩,
    ⟨⟨x46, "4", some 3⟩, [], false⟩,
    ⟨⟨x46, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x46, "4/a/A", some 5⟩, [], false⟩,
    ⟨⟨x46, "4/a/B", some 6⟩, [], false⟩,
    ⟨⟨x46, "4/a/C", some 7⟩, [], false⟩,
    ⟨⟨x46, "4/a/D", some 8⟩, [], false⟩,
    ⟨⟨x46, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x46, "4/c", some 10⟩, [], false⟩,
    ⟨⟨x46, "4/d", some 11⟩, [], false⟩,
    ⟨⟨x46, "4/e", some 12⟩, [], false⟩,
    ⟨⟨x46, "5", some 13⟩, [], false⟩,
    ⟨⟨x46, "5/a", some 14⟩, [], false⟩,
    ⟨⟨x46, "5/b", some 15⟩, [], false⟩,
    ⟨⟨x46, "6", some 16⟩, [], false⟩,
    ⟨⟨x46, "7", some 17⟩, [], false⟩,
    ⟨⟨x46, "7/a", some 18⟩, [], false⟩,
    ⟨⟨x46, "7/b", some 19⟩, [], false⟩,
    ⟨⟨x46, "8", some 20⟩, [], false⟩,
    ⟨⟨x46, "9", some 21⟩, [], false⟩,
    ⟨⟨x46, "10", some 22⟩, [], false⟩,
    ⟨⟨x46, "10/a", some 23⟩, [], false⟩,
    ⟨⟨x46, "10/b", some 24⟩, [], false⟩,
    ⟨⟨x46, "10/c", some 25⟩, [], false⟩,
    ⟨⟨x46, "11", some 26⟩, [], false⟩,
    ⟨⟨x46, "11/a", some 27⟩, [], false⟩,
    ⟨⟨x46, "11/b", some 28⟩, [], false⟩,
    ⟨⟨x46, "11/c", some 29⟩, [], false⟩,
    ⟨⟨x46, "11/d", some 30⟩, [], false⟩,
    ⟨⟨x46, "11/e", some 31⟩, [], false⟩,
    ⟨⟨x46, "11/f", some 32⟩, [], false⟩,
    ⟨⟨x46, "11/g", some 33⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s737_100_0040 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], false⟩,
    ⟨⟨x47, "2", some 1⟩, [], false⟩,
    ⟨⟨x47, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x47, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x47, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x47, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x47, "3", some 6⟩, [], false⟩,
    ⟨⟨x47, "4", some 7⟩, [], false⟩,
    ⟨⟨x47, "4/a", some 8⟩, [], false⟩,
    ⟨⟨x47, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x47, "5", some 10⟩, [], false⟩,
    ⟨⟨x47, "6", some 11⟩, [], false⟩,
    ⟨⟨x47, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x47, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x47, "6/c", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def all : List Coverage := [c_s737_010_0000, c_s737_010_0005, c_s737_010_0010, c_s737_010_0020, c_s737_015_0010, c_s737_015_0020, c_s737_015_0030, c_s737_015_0035, c_s737_015_0050, c_s737_015_0060, c_s737_015_0070, c_s737_015_0074, c_s737_015_0076, c_s737_015_0085, c_s737_015_0090, c_s737_015_0095, c_s737_015_0100, c_s737_015_0105, c_s737_015_0110, c_s737_015_0120, c_s737_015_0130, c_s737_020_0010, c_s737_020_0020, c_s737_020_0030, c_s737_020_0040, c_s737_020_0050, c_s737_020_0060, c_s737_020_0070, c_s737_020_0080, c_s737_020_0090, c_s737_025_0000, c_s737_025_0010, c_s737_025_0011, c_s737_025_0012, c_s737_025_0020, c_s737_025_0030, c_s737_025_0040, c_s737_025_0050, c_s737_025_0070, c_s737_025_0080, c_s737_025_0090, c_s737_025_0091, c_s737_025_0092, c_s737_025_0093, c_s737_025_0094, c_s737_100_0010, c_s737_100_0030, c_s737_100_0040]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s737_010_0000, c_s737_010_0005, c_s737_010_0010, c_s737_010_0020, c_s737_015_0010, c_s737_015_0020, c_s737_015_0030, c_s737_015_0035, c_s737_015_0050, c_s737_015_0060, c_s737_015_0070, c_s737_015_0074, c_s737_015_0076, c_s737_015_0085, c_s737_015_0090, c_s737_015_0095, c_s737_015_0100].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s737_015_0105, c_s737_015_0110, c_s737_015_0120, c_s737_015_0130, c_s737_020_0010, c_s737_020_0020, c_s737_020_0030, c_s737_020_0040, c_s737_020_0050, c_s737_020_0060, c_s737_020_0070, c_s737_020_0080, c_s737_020_0090, c_s737_025_0000, c_s737_025_0010, c_s737_025_0011, c_s737_025_0012, c_s737_025_0020, c_s737_025_0030, c_s737_025_0040, c_s737_025_0050, c_s737_025_0070, c_s737_025_0080, c_s737_025_0090, c_s737_025_0091].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s737_025_0092, c_s737_025_0093, c_s737_025_0094, c_s737_100_0010, c_s737_100_0030, c_s737_100_0040].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T737.N0
