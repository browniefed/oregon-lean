import UsLaw.Kernel.Norm
import States.OR.Admin.T339.S0

namespace States.OR.Rules.Admin.T339.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T339.«s339-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T339.«s339-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T339.«s339-001-0006»
noncomputable abbrev x3 : Sec := States.OR.Admin.T339.«s339-001-0011»
noncomputable abbrev x4 : Sec := States.OR.Admin.T339.«s339-001-0016»
noncomputable abbrev x5 : Sec := States.OR.Admin.T339.«s339-001-0018»
noncomputable abbrev x6 : Sec := States.OR.Admin.T339.«s339-005-0000»
noncomputable abbrev x7 : Sec := States.OR.Admin.T339.«s339-010-0005»
noncomputable abbrev x8 : Sec := States.OR.Admin.T339.«s339-010-0006»
noncomputable abbrev x9 : Sec := States.OR.Admin.T339.«s339-010-0007»
noncomputable abbrev x10 : Sec := States.OR.Admin.T339.«s339-010-0010»
noncomputable abbrev x11 : Sec := States.OR.Admin.T339.«s339-010-0012»
noncomputable abbrev x12 : Sec := States.OR.Admin.T339.«s339-010-0013»
noncomputable abbrev x13 : Sec := States.OR.Admin.T339.«s339-010-0015»
noncomputable abbrev x14 : Sec := States.OR.Admin.T339.«s339-010-0016»
noncomputable abbrev x15 : Sec := States.OR.Admin.T339.«s339-010-0018»
noncomputable abbrev x16 : Sec := States.OR.Admin.T339.«s339-010-0020»
noncomputable abbrev x17 : Sec := States.OR.Admin.T339.«s339-010-0021»
noncomputable abbrev x18 : Sec := States.OR.Admin.T339.«s339-010-0022»
noncomputable abbrev x19 : Sec := States.OR.Admin.T339.«s339-010-0023»
noncomputable abbrev x20 : Sec := States.OR.Admin.T339.«s339-010-0030»
noncomputable abbrev x21 : Sec := States.OR.Admin.T339.«s339-010-0035»
noncomputable abbrev x22 : Sec := States.OR.Admin.T339.«s339-010-0040»
noncomputable abbrev x23 : Sec := States.OR.Admin.T339.«s339-010-0045»
noncomputable abbrev x24 : Sec := States.OR.Admin.T339.«s339-010-0047»
noncomputable abbrev x25 : Sec := States.OR.Admin.T339.«s339-010-0050»
noncomputable abbrev x26 : Sec := States.OR.Admin.T339.«s339-010-0055»
noncomputable abbrev x27 : Sec := States.OR.Admin.T339.«s339-010-0057»
noncomputable abbrev x28 : Sec := States.OR.Admin.T339.«s339-010-0058»
noncomputable abbrev x29 : Sec := States.OR.Admin.T339.«s339-020-0000»
noncomputable abbrev x30 : Sec := States.OR.Admin.T339.«s339-020-0010»
noncomputable abbrev x31 : Sec := States.OR.Admin.T339.«s339-020-0015»
noncomputable abbrev x32 : Sec := States.OR.Admin.T339.«s339-020-0020»
noncomputable abbrev x33 : Sec := States.OR.Admin.T339.«s339-020-0025»
noncomputable abbrev x34 : Sec := States.OR.Admin.T339.«s339-020-0080»
noncomputable abbrev x35 : Sec := States.OR.Admin.T339.«s339-020-0090»
noncomputable abbrev x36 : Sec := States.OR.Admin.T339.«s339-020-0100»

noncomputable def c_s339_001_0000 : Coverage :=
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
    ⟨⟨x0, "3/g", some 8⟩, [], false⟩,
    ⟨⟨x0, "3/h", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s339_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s339_001_0006 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_001_0011 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_001_0016 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_001_0018 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩,
    ⟨⟨x5, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x5, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x5, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x5, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x5, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x5, "6", some 10⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x5, "7", some 13⟩, [], false⟩,
    ⟨⟨x5, "8", some 14⟩, [], false⟩,
    ⟨⟨x5, "9", some 15⟩, [], false⟩,
    ⟨⟨x5, "9/a", some 16⟩, [], false⟩,
    ⟨⟨x5, "9/b", some 17⟩, [], false⟩,
    ⟨⟨x5, "9/c", some 18⟩, [], false⟩,
    ⟨⟨x5, "9/d", some 19⟩, [], false⟩,
    ⟨⟨x5, "9/e", some 20⟩, [], false⟩,
    ⟨⟨x5, "9/f", some 21⟩, [], false⟩,
    ⟨⟨x5, "9/g", some 22⟩, [], false⟩,
    ⟨⟨x5, "9/h", some 23⟩, [], false⟩,
    ⟨⟨x5, "9/i", some 24⟩, [], false⟩,
    ⟨⟨x5, "9/j", some 25⟩, [], false⟩,
    ⟨⟨x5, "9/k", some 26⟩, [], false⟩,
    ⟨⟨x5, "9/k/A", some 27⟩, [], false⟩,
    ⟨⟨x5, "9/k/B", some 28⟩, [], false⟩,
    ⟨⟨x5, "9/k/C", some 29⟩, [], false⟩,
    ⟨⟨x5, "9/k/D", some 30⟩, [], false⟩,
    ⟨⟨x5, "9/l", some 31⟩, [], false⟩,
    ⟨⟨x5, "9/m", some 32⟩, [], false⟩,
    ⟨⟨x5, "9/m/A", some 33⟩, [], false⟩,
    ⟨⟨x5, "9/m/B", some 34⟩, [], false⟩,
    ⟨⟨x5, "9/m/C", some 35⟩, [], false⟩,
    ⟨⟨x5, "9/m/D", some 36⟩, [], false⟩,
    ⟨⟨x5, "9/m/E", some 37⟩, [], false⟩,
    ⟨⟨x5, "9/n", some 38⟩, [], false⟩,
    ⟨⟨x5, "9/o", some 39⟩, [], false⟩,
    ⟨⟨x5, "9/p", some 40⟩, [], false⟩,
    ⟨⟨x5, "10", some 41⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s339_005_0000 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "6", some 5⟩, [], false⟩,
    ⟨⟨x6, "7", some 6⟩, [], false⟩,
    ⟨⟨x6, "8", some 7⟩, [], false⟩,
    ⟨⟨x6, "9", some 8⟩, [], false⟩,
    ⟨⟨x6, "10", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s339_010_0005 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x7, "2", some 4⟩, [], false⟩,
    ⟨⟨x7, "3", some 5⟩, [], false⟩,
    ⟨⟨x7, "4", some 6⟩, [], false⟩,
    ⟨⟨x7, "5", some 7⟩, [], false⟩,
    ⟨⟨x7, "6", some 8⟩, [], false⟩,
    ⟨⟨x7, "6/a", some 9⟩, [], false⟩,
    ⟨⟨x7, "6/a/A", some 10⟩, [], false⟩,
    ⟨⟨x7, "6/a/B", some 11⟩, [], false⟩,
    ⟨⟨x7, "6/a/C", some 12⟩, [], false⟩,
    ⟨⟨x7, "6/a/D", some 13⟩, [], false⟩,
    ⟨⟨x7, "6/a/E", some 14⟩, [], false⟩,
    ⟨⟨x7, "6/b", some 15⟩, [], false⟩,
    ⟨⟨x7, "6/b/A", some 16⟩, [], false⟩,
    ⟨⟨x7, "6/b/B", some 17⟩, [], false⟩,
    ⟨⟨x7, "6/b/C", some 18⟩, [], false⟩,
    ⟨⟨x7, "6/b/D", some 19⟩, [], false⟩,
    ⟨⟨x7, "6/c", some 20⟩, [], false⟩,
    ⟨⟨x7, "6/c/A", some 21⟩, [], false⟩,
    ⟨⟨x7, "6/c/B", some 22⟩, [], false⟩,
    ⟨⟨x7, "6/c/C", some 23⟩, [], false⟩,
    ⟨⟨x7, "6/c/D", some 24⟩, [], false⟩,
    ⟨⟨x7, "6/c/E", some 25⟩, [], false⟩,
    ⟨⟨x7, "6/c/F", some 26⟩, [], false⟩,
    ⟨⟨x7, "6/c/G", some 27⟩, [], false⟩,
    ⟨⟨x7, "6/c/H", some 28⟩, [], false⟩,
    ⟨⟨x7, "6/c/I", some 29⟩, [], false⟩,
    ⟨⟨x7, "6/c/J", some 30⟩, [], false⟩,
    ⟨⟨x7, "6/c/K", some 31⟩, [], false⟩,
    ⟨⟨x7, "6/c/L", some 32⟩, [], false⟩,
    ⟨⟨x7, "6/c/M", some 33⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s339_010_0006 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "4", some 3⟩, [], false⟩,
    ⟨⟨x8, "5", some 4⟩, [], false⟩,
    ⟨⟨x8, "6", some 5⟩, [], false⟩,
    ⟨⟨x8, "7", some 6⟩, [], false⟩,
    ⟨⟨x8, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x8, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x8, "7/c", some 9⟩, [], false⟩,
    ⟨⟨x8, "7/d", some 10⟩, [], false⟩,
    ⟨⟨x8, "7/e", some 11⟩, [], false⟩,
    ⟨⟨x8, "7/f", some 12⟩, [], false⟩,
    ⟨⟨x8, "8", some 13⟩, [], false⟩,
    ⟨⟨x8, "8/a", some 14⟩, [], false⟩,
    ⟨⟨x8, "8/b", some 15⟩, [], false⟩,
    ⟨⟨x8, "9", some 16⟩, [], false⟩,
    ⟨⟨x8, "10", some 17⟩, [], false⟩,
    ⟨⟨x8, "11", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s339_010_0007 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩,
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x9, "2", some 4⟩, [], false⟩,
    ⟨⟨x9, "3", some 5⟩, [], false⟩,
    ⟨⟨x9, "4", some 6⟩, [], false⟩,
    ⟨⟨x9, "5", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s339_010_0010 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s339_010_0012 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_010_0013 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_010_0015 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s339_010_0016 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x14, "3", some 4⟩, [], false⟩,
    ⟨⟨x14, "4", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s339_010_0018 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x15, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x15, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x15, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x15, "2", some 6⟩, [], false⟩,
    ⟨⟨x15, "3", some 7⟩, [], false⟩,
    ⟨⟨x15, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s339_010_0020 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x16, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x16, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x16, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x16, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x16, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x16, "2", some 9⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x16, "2/d", some 13⟩, [], false⟩,
    ⟨⟨x16, "2/e", some 14⟩, [], false⟩,
    ⟨⟨x16, "2/f", some 15⟩, [], false⟩,
    ⟨⟨x16, "3", some 16⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 17⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 18⟩, [], false⟩,
    ⟨⟨x16, "3/c", some 19⟩, [], false⟩,
    ⟨⟨x16, "3/d", some 20⟩, [], false⟩,
    ⟨⟨x16, "3/e", some 21⟩, [], false⟩,
    ⟨⟨x16, "3/f", some 22⟩, [], false⟩,
    ⟨⟨x16, "3/g", some 23⟩, [], false⟩,
    ⟨⟨x16, "4", some 24⟩, [], false⟩,
    ⟨⟨x16, "4/a", some 25⟩, [], false⟩,
    ⟨⟨x16, "4/b", some 26⟩, [], false⟩,
    ⟨⟨x16, "4/c", some 27⟩, [], false⟩,
    ⟨⟨x16, "5", some 28⟩, [], false⟩,
    ⟨⟨x16, "5/a", some 29⟩, [], false⟩,
    ⟨⟨x16, "5/b", some 30⟩, [], false⟩,
    ⟨⟨x16, "5/c", some 31⟩, [], false⟩,
    ⟨⟨x16, "5/d", some 32⟩, [], false⟩,
    ⟨⟨x16, "5/e", some 33⟩, [], false⟩,
    ⟨⟨x16, "5/f", some 34⟩, [], false⟩,
    ⟨⟨x16, "5/g", some 35⟩, [], false⟩,
    ⟨⟨x16, "5/h", some 36⟩, [], false⟩,
    ⟨⟨x16, "5/i", some 37⟩, [], false⟩,
    ⟨⟨x16, "6", some 38⟩, [], false⟩,
    ⟨⟨x16, "6/a", some 39⟩, [], false⟩,
    ⟨⟨x16, "6/a/A", some 40⟩, [], false⟩,
    ⟨⟨x16, "6/a/B", some 41⟩, [], false⟩,
    ⟨⟨x16, "6/b", some 42⟩, [], false⟩,
    ⟨⟨x16, "6/c", some 43⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43]⟩

noncomputable def c_s339_010_0021 : Coverage :=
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
    ⟨⟨x17, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x17, "3/h", some 10⟩, [], false⟩,
    ⟨⟨x17, "3/i", some 11⟩, [], false⟩,
    ⟨⟨x17, "3/j", some 12⟩, [], false⟩,
    ⟨⟨x17, "3/k", some 13⟩, [], false⟩,
    ⟨⟨x17, "3/l", some 14⟩, [], false⟩,
    ⟨⟨x17, "3/m", some 15⟩, [], false⟩,
    ⟨⟨x17, "4", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s339_010_0022 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩,
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "4", some 3⟩, [], false⟩,
    ⟨⟨x18, "5", some 4⟩, [], false⟩,
    ⟨⟨x18, "6", some 5⟩, [], false⟩,
    ⟨⟨x18, "7", some 6⟩, [], false⟩,
    ⟨⟨x18, "8", some 7⟩, [], false⟩,
    ⟨⟨x18, "9", some 8⟩, [], false⟩,
    ⟨⟨x18, "10", some 9⟩, [], false⟩,
    ⟨⟨x18, "11", some 10⟩, [], false⟩,
    ⟨⟨x18, "12", some 11⟩, [], false⟩,
    ⟨⟨x18, "13", some 12⟩, [], false⟩,
    ⟨⟨x18, "14", some 13⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s339_010_0023 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_010_0030 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_010_0035 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x21, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x21, "3", some 4⟩, [], false⟩,
    ⟨⟨x21, "4", some 5⟩, [], false⟩,
    ⟨⟨x21, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s339_010_0040 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "3", some 2⟩, [], false⟩,
    ⟨⟨x22, "4", some 3⟩, [], false⟩,
    ⟨⟨x22, "5", some 4⟩, [], false⟩,
    ⟨⟨x22, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x22, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x22, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x22, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x22, "6", some 9⟩, [], false⟩,
    ⟨⟨x22, "7", some 10⟩, [], false⟩,
    ⟨⟨x22, "8", some 11⟩, [], false⟩,
    ⟨⟨x22, "9", some 12⟩, [], false⟩,
    ⟨⟨x22, "10", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s339_010_0045 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x23, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x23, "3", some 5⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x23, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x23, "3/d/A", some 10⟩, [], false⟩,
    ⟨⟨x23, "3/d/B", some 11⟩, [], false⟩,
    ⟨⟨x23, "4", some 12⟩, [], false⟩,
    ⟨⟨x23, "4/a", some 13⟩, [], false⟩,
    ⟨⟨x23, "4/b", some 14⟩, [], false⟩,
    ⟨⟨x23, "5", some 15⟩, [], false⟩,
    ⟨⟨x23, "5/a", some 16⟩, [], false⟩,
    ⟨⟨x23, "5/b", some 17⟩, [], false⟩,
    ⟨⟨x23, "5/c", some 18⟩, [], false⟩,
    ⟨⟨x23, "5/d", some 19⟩, [], false⟩,
    ⟨⟨x23, "5/d/A", some 20⟩, [], false⟩,
    ⟨⟨x23, "5/d/B", some 21⟩, [], false⟩,
    ⟨⟨x23, "6", some 22⟩, [], false⟩,
    ⟨⟨x23, "6/a", some 23⟩, [], false⟩,
    ⟨⟨x23, "6/b", some 24⟩, [], false⟩,
    ⟨⟨x23, "6/c", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s339_010_0047 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x24, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x24, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x24, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x24, "2/d/A", some 6⟩, [], false⟩,
    ⟨⟨x24, "2/d/B", some 7⟩, [], false⟩,
    ⟨⟨x24, "2/d/C", some 8⟩, [], false⟩,
    ⟨⟨x24, "2/d/D", some 9⟩, [], false⟩,
    ⟨⟨x24, "2/d/E", some 10⟩, [], false⟩,
    ⟨⟨x24, "2/d/F", some 11⟩, [], false⟩,
    ⟨⟨x24, "3", some 12⟩, [], false⟩,
    ⟨⟨x24, "3/a", some 13⟩, [], false⟩,
    ⟨⟨x24, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x24, "3/c", some 15⟩, [], false⟩,
    ⟨⟨x24, "3/d", some 16⟩, [], false⟩,
    ⟨⟨x24, "4", some 17⟩, [], false⟩,
    ⟨⟨x24, "5", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s339_010_0050 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x25, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x25, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x25, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x25, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x25, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x25, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x25, "2", some 8⟩, [], false⟩,
    ⟨⟨x25, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x25, "2/a/A", some 10⟩, [], false⟩,
    ⟨⟨x25, "2/a/B", some 11⟩, [], false⟩,
    ⟨⟨x25, "2/a/C", some 12⟩, [], false⟩,
    ⟨⟨x25, "2/a/D", some 13⟩, [], false⟩,
    ⟨⟨x25, "2/b", some 14⟩, [], false⟩,
    ⟨⟨x25, "2/b/A", some 15⟩, [], false⟩,
    ⟨⟨x25, "2/b/B", some 16⟩, [], false⟩,
    ⟨⟨x25, "2/b/C", some 17⟩, [], false⟩,
    ⟨⟨x25, "2/c", some 18⟩, [], false⟩,
    ⟨⟨x25, "3", some 19⟩, [], false⟩,
    ⟨⟨x25, "3/a", some 20⟩, [], false⟩,
    ⟨⟨x25, "3/b", some 21⟩, [], false⟩,
    ⟨⟨x25, "3/c", some 22⟩, [], false⟩,
    ⟨⟨x25, "3/d", some 23⟩, [], false⟩,
    ⟨⟨x25, "4", some 24⟩, [], false⟩,
    ⟨⟨x25, "4/a", some 25⟩, [], false⟩,
    ⟨⟨x25, "4/b", some 26⟩, [], false⟩,
    ⟨⟨x25, "4/c", some 27⟩, [], false⟩,
    ⟨⟨x25, "4/d", some 28⟩, [], false⟩,
    ⟨⟨x25, "4/e", some 29⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s339_010_0055 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "3", some 2⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x26, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x26, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x26, "4", some 7⟩, [], false⟩,
    ⟨⟨x26, "4/a", some 8⟩, [], false⟩,
    ⟨⟨x26, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x26, "4/c", some 10⟩, [], false⟩,
    ⟨⟨x26, "4/d", some 11⟩, [], false⟩,
    ⟨⟨x26, "4/e", some 12⟩, [], false⟩,
    ⟨⟨x26, "4/f", some 13⟩, [], false⟩,
    ⟨⟨x26, "4/g", some 14⟩, [], false⟩,
    ⟨⟨x26, "4/h", some 15⟩, [], false⟩,
    ⟨⟨x26, "5", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s339_010_0057 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x27, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x27, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x27, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x27, "1/b", some 5⟩, [], false⟩,
    ⟨⟨x27, "1/c", some 6⟩, [], false⟩,
    ⟨⟨x27, "1/c/A", some 7⟩, [], false⟩,
    ⟨⟨x27, "1/c/B", some 8⟩, [], false⟩,
    ⟨⟨x27, "1/c/C", some 9⟩, [], false⟩,
    ⟨⟨x27, "2", some 10⟩, [], false⟩,
    ⟨⟨x27, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x27, "2/b", some 12⟩, [], false⟩,
    ⟨⟨x27, "2/c", some 13⟩, [], false⟩,
    ⟨⟨x27, "2/d", some 14⟩, [], false⟩,
    ⟨⟨x27, "2/e", some 15⟩, [], false⟩,
    ⟨⟨x27, "2/f", some 16⟩, [], false⟩,
    ⟨⟨x27, "2/g", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s339_010_0058 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x28, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x28, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x28, "2/c/A", some 5⟩, [], false⟩,
    ⟨⟨x28, "2/c/B", some 6⟩, [], false⟩,
    ⟨⟨x28, "2/c/C", some 7⟩, [], false⟩,
    ⟨⟨x28, "2/c/D", some 8⟩, [], false⟩,
    ⟨⟨x28, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x28, "2/e", some 10⟩, [], false⟩,
    ⟨⟨x28, "3", some 11⟩, [], false⟩,
    ⟨⟨x28, "4", some 12⟩, [], false⟩,
    ⟨⟨x28, "5", some 13⟩, [], false⟩,
    ⟨⟨x28, "6", some 14⟩, [], false⟩,
    ⟨⟨x28, "7", some 15⟩, [], false⟩,
    ⟨⟨x28, "7/a", some 16⟩, [], false⟩,
    ⟨⟨x28, "7/b", some 17⟩, [], false⟩,
    ⟨⟨x28, "7/c", some 18⟩, [], false⟩,
    ⟨⟨x28, "7/d", some 19⟩, [], false⟩,
    ⟨⟨x28, "8", some 20⟩, [], false⟩,
    ⟨⟨x28, "9", some 21⟩, [], false⟩,
    ⟨⟨x28, "10", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s339_020_0000 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_020_0010 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s339_020_0015 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩,
    ⟨⟨x31, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s339_020_0020 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], false⟩,
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩,
    ⟨⟨x32, "3", some 2⟩, [], false⟩,
    ⟨⟨x32, "4", some 3⟩, [], false⟩,
    ⟨⟨x32, "5", some 4⟩, [], false⟩,
    ⟨⟨x32, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x32, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x32, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x32, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x32, "6", some 9⟩, [], false⟩,
    ⟨⟨x32, "7", some 10⟩, [], false⟩,
    ⟨⟨x32, "8", some 11⟩, [], false⟩,
    ⟨⟨x32, "9", some 12⟩, [], false⟩,
    ⟨⟨x32, "10", some 13⟩, [], false⟩,
    ⟨⟨x32, "11", some 14⟩, [], false⟩,
    ⟨⟨x32, "12", some 15⟩, [], false⟩,
    ⟨⟨x32, "13", some 16⟩, [], false⟩,
    ⟨⟨x32, "14", some 17⟩, [], false⟩,
    ⟨⟨x32, "15", some 18⟩, [], false⟩,
    ⟨⟨x32, "16", some 19⟩, [], false⟩,
    ⟨⟨x32, "17", some 20⟩, [], false⟩,
    ⟨⟨x32, "18", some 21⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s339_020_0025 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "2", some 1⟩, [], false⟩,
    ⟨⟨x33, "3", some 2⟩, [], false⟩,
    ⟨⟨x33, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s339_020_0080 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s339_020_0090 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s339_020_0100 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], false⟩,
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s339_001_0000, c_s339_001_0005, c_s339_001_0006, c_s339_001_0011, c_s339_001_0016, c_s339_001_0018, c_s339_005_0000, c_s339_010_0005, c_s339_010_0006, c_s339_010_0007, c_s339_010_0010, c_s339_010_0012, c_s339_010_0013, c_s339_010_0015, c_s339_010_0016, c_s339_010_0018, c_s339_010_0020, c_s339_010_0021, c_s339_010_0022, c_s339_010_0023, c_s339_010_0030, c_s339_010_0035, c_s339_010_0040, c_s339_010_0045, c_s339_010_0047, c_s339_010_0050, c_s339_010_0055, c_s339_010_0057, c_s339_010_0058, c_s339_020_0000, c_s339_020_0010, c_s339_020_0015, c_s339_020_0020, c_s339_020_0025, c_s339_020_0080, c_s339_020_0090, c_s339_020_0100]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s339_001_0000, c_s339_001_0005, c_s339_001_0006, c_s339_001_0011, c_s339_001_0016, c_s339_001_0018, c_s339_005_0000, c_s339_010_0005, c_s339_010_0006, c_s339_010_0007, c_s339_010_0010, c_s339_010_0012, c_s339_010_0013, c_s339_010_0015, c_s339_010_0016, c_s339_010_0018, c_s339_010_0020, c_s339_010_0021, c_s339_010_0022, c_s339_010_0023, c_s339_010_0030, c_s339_010_0035, c_s339_010_0040, c_s339_010_0045, c_s339_010_0047, c_s339_010_0050].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s339_010_0055, c_s339_010_0057, c_s339_010_0058, c_s339_020_0000, c_s339_020_0010, c_s339_020_0015, c_s339_020_0020, c_s339_020_0025, c_s339_020_0080, c_s339_020_0090, c_s339_020_0100].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T339.N0
