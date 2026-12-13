import UsLaw.Kernel.Norm
import States.OR.Admin.T325.S0

namespace States.OR.Rules.Admin.T325.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T325.«s325-001-0001»
noncomputable abbrev x1 : Sec := States.OR.Admin.T325.«s325-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T325.«s325-005-0015»
noncomputable abbrev x3 : Sec := States.OR.Admin.T325.«s325-011-0001»
noncomputable abbrev x4 : Sec := States.OR.Admin.T325.«s325-011-0002»
noncomputable abbrev x5 : Sec := States.OR.Admin.T325.«s325-011-0005»
noncomputable abbrev x6 : Sec := States.OR.Admin.T325.«s325-011-0010»
noncomputable abbrev x7 : Sec := States.OR.Admin.T325.«s325-011-0015»
noncomputable abbrev x8 : Sec := States.OR.Admin.T325.«s325-011-0020»
noncomputable abbrev x9 : Sec := States.OR.Admin.T325.«s325-011-0025»
noncomputable abbrev x10 : Sec := States.OR.Admin.T325.«s325-011-0030»
noncomputable abbrev x11 : Sec := States.OR.Admin.T325.«s325-011-0035»
noncomputable abbrev x12 : Sec := States.OR.Admin.T325.«s325-011-0040»
noncomputable abbrev x13 : Sec := States.OR.Admin.T325.«s325-011-0045»
noncomputable abbrev x14 : Sec := States.OR.Admin.T325.«s325-011-0046»
noncomputable abbrev x15 : Sec := States.OR.Admin.T325.«s325-011-0050»
noncomputable abbrev x16 : Sec := States.OR.Admin.T325.«s325-011-0055»
noncomputable abbrev x17 : Sec := States.OR.Admin.T325.«s325-011-0060»
noncomputable abbrev x18 : Sec := States.OR.Admin.T325.«s325-035-0001»
noncomputable abbrev x19 : Sec := States.OR.Admin.T325.«s325-035-0005»
noncomputable abbrev x20 : Sec := States.OR.Admin.T325.«s325-035-0010»
noncomputable abbrev x21 : Sec := States.OR.Admin.T325.«s325-035-0015»
noncomputable abbrev x22 : Sec := States.OR.Admin.T325.«s325-035-0020»
noncomputable abbrev x23 : Sec := States.OR.Admin.T325.«s325-035-0025»
noncomputable abbrev x24 : Sec := States.OR.Admin.T325.«s325-035-0030»
noncomputable abbrev x25 : Sec := States.OR.Admin.T325.«s325-035-0035»
noncomputable abbrev x26 : Sec := States.OR.Admin.T325.«s325-035-0040»
noncomputable abbrev x27 : Sec := States.OR.Admin.T325.«s325-035-0045»

noncomputable def c_s325_001_0001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s325_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s325_005_0015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s325_011_0001 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "2", some 3⟩, [], false⟩,
    ⟨⟨x3, "3", some 4⟩, [], false⟩,
    ⟨⟨x3, "4", some 5⟩, [], false⟩,
    ⟨⟨x3, "5", some 6⟩, [], false⟩,
    ⟨⟨x3, "6", some 7⟩, [], false⟩,
    ⟨⟨x3, "7", some 8⟩, [], false⟩,
    ⟨⟨x3, "7/a", some 9⟩, [], false⟩,
    ⟨⟨x3, "7/b", some 10⟩, [], false⟩,
    ⟨⟨x3, "7/c", some 11⟩, [], false⟩,
    ⟨⟨x3, "7/d", some 12⟩, [], false⟩,
    ⟨⟨x3, "7/e", some 13⟩, [], false⟩,
    ⟨⟨x3, "7/f", some 14⟩, [], false⟩,
    ⟨⟨x3, "8", some 15⟩, [], false⟩,
    ⟨⟨x3, "8/a", some 16⟩, [], false⟩,
    ⟨⟨x3, "8/b", some 17⟩, [], false⟩,
    ⟨⟨x3, "8/c", some 18⟩, [], false⟩,
    ⟨⟨x3, "9", some 19⟩, [], false⟩,
    ⟨⟨x3, "10", some 20⟩, [], false⟩,
    ⟨⟨x3, "10/a", some 21⟩, [], false⟩,
    ⟨⟨x3, "10/b", some 22⟩, [], false⟩,
    ⟨⟨x3, "11", some 23⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s325_011_0002 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s325_011_0005 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s325_011_0010 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s325_011_0015 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s325_011_0020 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s325_011_0025 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s325_011_0030 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s325_011_0035 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s325_011_0040 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s325_011_0045 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x13, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x13, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x13, "3", some 6⟩, [], false⟩,
    ⟨⟨x13, "4", some 7⟩, [], false⟩,
    ⟨⟨x13, "5", some 8⟩, [], false⟩,
    ⟨⟨x13, "6", some 9⟩, [], false⟩,
    ⟨⟨x13, "6/a", some 10⟩, [], false⟩,
    ⟨⟨x13, "6/b", some 11⟩, [], false⟩,
    ⟨⟨x13, "6/c", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s325_011_0046 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x14, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x14, "3/b/A", some 5⟩, [], false⟩,
    ⟨⟨x14, "3/b/B", some 6⟩, [], false⟩,
    ⟨⟨x14, "3/b/C", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s325_011_0050 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s325_011_0055 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s325_011_0060 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩,
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s325_035_0001 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩,
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "4", some 3⟩, [], false⟩,
    ⟨⟨x18, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x18, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x18, "5", some 6⟩, [], false⟩,
    ⟨⟨x18, "6", some 7⟩, [], false⟩,
    ⟨⟨x18, "7", some 8⟩, [], false⟩,
    ⟨⟨x18, "7/a", some 9⟩, [], false⟩,
    ⟨⟨x18, "7/b", some 10⟩, [], false⟩,
    ⟨⟨x18, "7/c", some 11⟩, [], false⟩,
    ⟨⟨x18, "7/d", some 12⟩, [], false⟩,
    ⟨⟨x18, "7/e", some 13⟩, [], false⟩,
    ⟨⟨x18, "7/f", some 14⟩, [], false⟩,
    ⟨⟨x18, "7/g", some 15⟩, [], false⟩,
    ⟨⟨x18, "7/h", some 16⟩, [], false⟩,
    ⟨⟨x18, "7/i", some 17⟩, [], false⟩,
    ⟨⟨x18, "7/j", some 18⟩, [], false⟩,
    ⟨⟨x18, "7/k", some 19⟩, [], false⟩,
    ⟨⟨x18, "7/l", some 20⟩, [], false⟩,
    ⟨⟨x18, "7/m", some 21⟩, [], false⟩,
    ⟨⟨x18, "7/n", some 22⟩, [], false⟩,
    ⟨⟨x18, "7/o", some 23⟩, [], false⟩,
    ⟨⟨x18, "7/p", some 24⟩, [], false⟩,
    ⟨⟨x18, "7/q", some 25⟩, [], false⟩,
    ⟨⟨x18, "7/r", some 26⟩, [], false⟩,
    ⟨⟨x18, "7/s", some 27⟩, [], false⟩,
    ⟨⟨x18, "7/t", some 28⟩, [], false⟩,
    ⟨⟨x18, "8", some 29⟩, [], false⟩,
    ⟨⟨x18, "9", some 30⟩, [], false⟩,
    ⟨⟨x18, "10", some 31⟩, [], false⟩,
    ⟨⟨x18, "11", some 32⟩, [], false⟩,
    ⟨⟨x18, "12", some 33⟩, [], false⟩,
    ⟨⟨x18, "13", some 34⟩, [], false⟩,
    ⟨⟨x18, "13/a", some 35⟩, [], false⟩,
    ⟨⟨x18, "13/b", some 36⟩, [], false⟩,
    ⟨⟨x18, "14", some 37⟩, [], false⟩,
    ⟨⟨x18, "14/a", some 38⟩, [], false⟩,
    ⟨⟨x18, "14/b", some 39⟩, [], false⟩,
    ⟨⟨x18, "14/c", some 40⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s325_035_0005 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩,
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
    ⟨⟨x19, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x19, "4", some 11⟩, [], false⟩,
    ⟨⟨x19, "5", some 12⟩, [], false⟩,
    ⟨⟨x19, "5/a", some 13⟩, [], false⟩,
    ⟨⟨x19, "5/b", some 14⟩, [], false⟩,
    ⟨⟨x19, "5/c", some 15⟩, [], false⟩,
    ⟨⟨x19, "5/d", some 16⟩, [], false⟩,
    ⟨⟨x19, "5/e", some 17⟩, [], false⟩,
    ⟨⟨x19, "5/f", some 18⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s325_035_0010 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "2", some 3⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x20, "3", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s325_035_0015 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "6", some 5⟩, [], false⟩,
    ⟨⟨x21, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x21, "6/b", some 7⟩, [], false⟩,
    ⟨⟨x21, "6/c", some 8⟩, [], false⟩,
    ⟨⟨x21, "6/d", some 9⟩, [], false⟩,
    ⟨⟨x21, "6/e", some 10⟩, [], false⟩,
    ⟨⟨x21, "7", some 11⟩, [], false⟩,
    ⟨⟨x21, "8", some 12⟩, [], false⟩,
    ⟨⟨x21, "9", some 13⟩, [], false⟩,
    ⟨⟨x21, "9/a", some 14⟩, [], false⟩,
    ⟨⟨x21, "9/b", some 15⟩, [], false⟩,
    ⟨⟨x21, "9/c", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s325_035_0020 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x22, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x22, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x22, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x22, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x22, "3", some 9⟩, [], false⟩,
    ⟨⟨x22, "4", some 10⟩, [], false⟩,
    ⟨⟨x22, "5", some 11⟩, [], false⟩,
    ⟨⟨x22, "6", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s325_035_0025 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "3", some 2⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x23, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x23, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x23, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s325_035_0030 : Coverage :=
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
    ⟨⟨x24, "2/k", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s325_035_0035 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x25, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x25, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x25, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x25, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x25, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x25, "2", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s325_035_0040 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s325_035_0045 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x27, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x27, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x27, "2", some 4⟩, [], false⟩,
    ⟨⟨x27, "3", some 5⟩, [], false⟩,
    ⟨⟨x27, "4", some 6⟩, [], false⟩,
    ⟨⟨x27, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s325_001_0001, c_s325_001_0005, c_s325_005_0015, c_s325_011_0001, c_s325_011_0002, c_s325_011_0005, c_s325_011_0010, c_s325_011_0015, c_s325_011_0020, c_s325_011_0025, c_s325_011_0030, c_s325_011_0035, c_s325_011_0040, c_s325_011_0045, c_s325_011_0046, c_s325_011_0050, c_s325_011_0055, c_s325_011_0060, c_s325_035_0001, c_s325_035_0005, c_s325_035_0010, c_s325_035_0015, c_s325_035_0020, c_s325_035_0025, c_s325_035_0030, c_s325_035_0035, c_s325_035_0040, c_s325_035_0045]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s325_001_0001, c_s325_001_0005, c_s325_005_0015, c_s325_011_0001, c_s325_011_0002, c_s325_011_0005, c_s325_011_0010, c_s325_011_0015, c_s325_011_0020, c_s325_011_0025, c_s325_011_0030, c_s325_011_0035, c_s325_011_0040, c_s325_011_0045, c_s325_011_0046, c_s325_011_0050, c_s325_011_0055, c_s325_011_0060, c_s325_035_0001, c_s325_035_0005, c_s325_035_0010, c_s325_035_0015, c_s325_035_0020, c_s325_035_0025, c_s325_035_0030, c_s325_035_0035, c_s325_035_0040, c_s325_035_0045].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T325.N0
