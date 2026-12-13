import UsLaw.Kernel.Norm
import States.OR.Admin.T128.S0

namespace States.OR.Rules.Admin.T128.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T128.«s128-010-0005»
noncomputable abbrev x1 : Sec := States.OR.Admin.T128.«s128-010-0010»
noncomputable abbrev x2 : Sec := States.OR.Admin.T128.«s128-010-0015»
noncomputable abbrev x3 : Sec := States.OR.Admin.T128.«s128-010-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T128.«s128-010-0025»
noncomputable abbrev x5 : Sec := States.OR.Admin.T128.«s128-010-0030»
noncomputable abbrev x6 : Sec := States.OR.Admin.T128.«s128-010-0035»
noncomputable abbrev x7 : Sec := States.OR.Admin.T128.«s128-010-0040»
noncomputable abbrev x8 : Sec := States.OR.Admin.T128.«s128-010-0045»
noncomputable abbrev x9 : Sec := States.OR.Admin.T128.«s128-010-0050»
noncomputable abbrev x10 : Sec := States.OR.Admin.T128.«s128-020-0005»
noncomputable abbrev x11 : Sec := States.OR.Admin.T128.«s128-020-0010»
noncomputable abbrev x12 : Sec := States.OR.Admin.T128.«s128-020-0015»
noncomputable abbrev x13 : Sec := States.OR.Admin.T128.«s128-020-0020»
noncomputable abbrev x14 : Sec := States.OR.Admin.T128.«s128-020-0025»
noncomputable abbrev x15 : Sec := States.OR.Admin.T128.«s128-020-0030»
noncomputable abbrev x16 : Sec := States.OR.Admin.T128.«s128-020-0035»
noncomputable abbrev x17 : Sec := States.OR.Admin.T128.«s128-030-0005»
noncomputable abbrev x18 : Sec := States.OR.Admin.T128.«s128-030-0010»
noncomputable abbrev x19 : Sec := States.OR.Admin.T128.«s128-030-0020»
noncomputable abbrev x20 : Sec := States.OR.Admin.T128.«s128-040-0005»
noncomputable abbrev x21 : Sec := States.OR.Admin.T128.«s128-050-0005»

noncomputable def c_s128_010_0005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s128_010_0010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "5", some 4⟩, [], false⟩,
    ⟨⟨x1, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x1, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x1, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x1, "6", some 8⟩, [], false⟩,
    ⟨⟨x1, "7", some 9⟩, [], false⟩,
    ⟨⟨x1, "8", some 10⟩, [], false⟩,
    ⟨⟨x1, "9", some 11⟩, [], false⟩,
    ⟨⟨x1, "10", some 12⟩, [], false⟩,
    ⟨⟨x1, "11", some 13⟩, [], false⟩,
    ⟨⟨x1, "12", some 14⟩, [], false⟩,
    ⟨⟨x1, "13", some 15⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s128_010_0015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x2, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x2, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x2, "1/e/A", some 6⟩, [], false⟩,
    ⟨⟨x2, "1/e/B", some 7⟩, [], false⟩,
    ⟨⟨x2, "1/e/C", some 8⟩, [], false⟩,
    ⟨⟨x2, "1/f", some 9⟩, [], false⟩,
    ⟨⟨x2, "1/g", some 10⟩, [], false⟩,
    ⟨⟨x2, "1/h", some 11⟩, [], false⟩,
    ⟨⟨x2, "2", some 12⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 13⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s128_010_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s128_010_0025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x4, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x4, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x4, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x4, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x4, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x4, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x4, "3/h", some 10⟩, [], false⟩,
    ⟨⟨x4, "4", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s128_010_0030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x5, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x5, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x5, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x5, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x5, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x5, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x5, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x5, "2/g", some 10⟩, [], false⟩,
    ⟨⟨x5, "2/h", some 11⟩, [], false⟩,
    ⟨⟨x5, "2/i", some 12⟩, [], false⟩,
    ⟨⟨x5, "3", some 13⟩, [], false⟩,
    ⟨⟨x5, "4", some 14⟩, [], false⟩,
    ⟨⟨x5, "5", some 15⟩, [], false⟩,
    ⟨⟨x5, "6", some 16⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 17⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 18⟩, [], false⟩,
    ⟨⟨x5, "6/c", some 19⟩, [], false⟩,
    ⟨⟨x5, "6/d", some 20⟩, [], false⟩,
    ⟨⟨x5, "6/e", some 21⟩, [], false⟩,
    ⟨⟨x5, "6/f", some 22⟩, [], false⟩,
    ⟨⟨x5, "6/g", some 23⟩, [], false⟩,
    ⟨⟨x5, "7", some 24⟩, [], false⟩,
    ⟨⟨x5, "8", some 25⟩, [], false⟩,
    ⟨⟨x5, "9", some 26⟩, [], false⟩,
    ⟨⟨x5, "9/a", some 27⟩, [], false⟩,
    ⟨⟨x5, "9/b", some 28⟩, [], false⟩,
    ⟨⟨x5, "9/c", some 29⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s128_010_0035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "6", some 5⟩, [], false⟩,
    ⟨⟨x6, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s128_010_0040 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x7, "3", some 5⟩, [], false⟩,
    ⟨⟨x7, "4", some 6⟩, [], false⟩,
    ⟨⟨x7, "4/a", some 7⟩, [], false⟩,
    ⟨⟨x7, "4/b", some 8⟩, [], false⟩,
    ⟨⟨x7, "5", some 9⟩, [], false⟩,
    ⟨⟨x7, "6", some 10⟩, [], false⟩,
    ⟨⟨x7, "7", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s128_010_0045 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x8, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x8, "1/e/A", some 6⟩, [], false⟩,
    ⟨⟨x8, "1/e/B", some 7⟩, [], false⟩,
    ⟨⟨x8, "1/e/C", some 8⟩, [], false⟩,
    ⟨⟨x8, "1/e/D", some 9⟩, [], false⟩,
    ⟨⟨x8, "1/e/E", some 10⟩, [], false⟩,
    ⟨⟨x8, "1/e/F", some 11⟩, [], false⟩,
    ⟨⟨x8, "1/f", some 12⟩, [], false⟩,
    ⟨⟨x8, "1/g", some 13⟩, [], false⟩,
    ⟨⟨x8, "1/h", some 14⟩, [], false⟩,
    ⟨⟨x8, "2", some 15⟩, [], false⟩,
    ⟨⟨x8, "3", some 16⟩, [], false⟩,
    ⟨⟨x8, "3/a", some 17⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 18⟩, [], false⟩,
    ⟨⟨x8, "4", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s128_010_0050 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s128_020_0005 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s128_020_0010 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩,
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x11, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x11, "2", some 4⟩, [], false⟩,
    ⟨⟨x11, "3", some 5⟩, [], false⟩,
    ⟨⟨x11, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x11, "4", some 8⟩, [], false⟩,
    ⟨⟨x11, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x11, "4/a/A", some 10⟩, [], false⟩,
    ⟨⟨x11, "4/a/B", some 11⟩, [], false⟩,
    ⟨⟨x11, "4/a/C", some 12⟩, [], false⟩,
    ⟨⟨x11, "4/a/D", some 13⟩, [], false⟩,
    ⟨⟨x11, "4/a/E", some 14⟩, [], false⟩,
    ⟨⟨x11, "4/a/F", some 15⟩, [], false⟩,
    ⟨⟨x11, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x11, "4/c", some 17⟩, [], false⟩,
    ⟨⟨x11, "5", some 18⟩, [], false⟩,
    ⟨⟨x11, "6", some 19⟩, [], false⟩,
    ⟨⟨x11, "7", some 20⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s128_020_0015 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s128_020_0020 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩,
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩,
    ⟨⟨x13, "5", some 4⟩, [], false⟩,
    ⟨⟨x13, "6", some 5⟩, [], false⟩,
    ⟨⟨x13, "7", some 6⟩, [], false⟩,
    ⟨⟨x13, "8", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s128_020_0025 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s128_020_0030 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s128_020_0035 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s128_030_0005 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s128_030_0010 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "4", some 3⟩, [], false⟩,
    ⟨⟨x18, "5", some 4⟩, [], false⟩,
    ⟨⟨x18, "6", some 5⟩, [], false⟩,
    ⟨⟨x18, "7", some 6⟩, [], false⟩,
    ⟨⟨x18, "8", some 7⟩, [], false⟩,
    ⟨⟨x18, "9", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s128_030_0020 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x19, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x19, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x19, "1/a/E", some 6⟩, [], false⟩,
    ⟨⟨x19, "1/a/F", some 7⟩, [], false⟩,
    ⟨⟨x19, "1/a/G", some 8⟩, [], false⟩,
    ⟨⟨x19, "1/a/H", some 9⟩, [], false⟩,
    ⟨⟨x19, "1/a/I", some 10⟩, [], false⟩,
    ⟨⟨x19, "1/a/J", some 11⟩, [], false⟩,
    ⟨⟨x19, "1/a/K", some 12⟩, [], false⟩,
    ⟨⟨x19, "1/a/L", some 13⟩, [], false⟩,
    ⟨⟨x19, "1/a/M", some 14⟩, [], false⟩,
    ⟨⟨x19, "1/a/N", some 15⟩, [], false⟩,
    ⟨⟨x19, "1/a/O", some 16⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 17⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 18⟩, [], false⟩,
    ⟨⟨x19, "1/d", some 19⟩, [], false⟩,
    ⟨⟨x19, "1/e", some 20⟩, [], false⟩,
    ⟨⟨x19, "2", some 21⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 22⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 23⟩, [], false⟩,
    ⟨⟨x19, "2/c", some 24⟩, [], false⟩,
    ⟨⟨x19, "3/a", some 26⟩, [], false⟩,
    ⟨⟨x19, "3/b", some 27⟩, [], false⟩,
    ⟨⟨x19, "4", some 28⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28]⟩

noncomputable def c_s128_040_0005 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x20, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x20, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x20, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x20, "1/b/E", some 7⟩, [], false⟩,
    ⟨⟨x20, "1/c", some 8⟩, [], false⟩,
    ⟨⟨x20, "1/d", some 9⟩, [], false⟩,
    ⟨⟨x20, "1/e", some 10⟩, [], false⟩,
    ⟨⟨x20, "2", some 11⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 12⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 13⟩, [], false⟩,
    ⟨⟨x20, "2/c", some 14⟩, [], false⟩,
    ⟨⟨x20, "2/d", some 15⟩, [], false⟩,
    ⟨⟨x20, "2/d/A", some 16⟩, [], false⟩,
    ⟨⟨x20, "2/d/B", some 17⟩, [], false⟩,
    ⟨⟨x20, "2/d/C", some 18⟩, [], false⟩,
    ⟨⟨x20, "2/d/D", some 19⟩, [], false⟩,
    ⟨⟨x20, "2/d/E", some 20⟩, [], false⟩,
    ⟨⟨x20, "3", some 21⟩, [], false⟩,
    ⟨⟨x20, "3/a", some 22⟩, [], false⟩,
    ⟨⟨x20, "3/b", some 23⟩, [], false⟩,
    ⟨⟨x20, "4/a", some 25⟩, [], false⟩,
    ⟨⟨x20, "4/b", some 26⟩, [], false⟩,
    ⟨⟨x20, "5/a", some 28⟩, [], false⟩,
    ⟨⟨x20, "5/b", some 29⟩, [], false⟩,
    ⟨⟨x20, "5/b/A", some 30⟩, [], false⟩,
    ⟨⟨x20, "5/b/B", some 31⟩, [], false⟩,
    ⟨⟨x20, "5/b/C", some 32⟩, [], false⟩,
    ⟨⟨x20, "5/b/D", some 33⟩, [], false⟩,
    ⟨⟨x20, "5/c", some 34⟩, [], false⟩,
    ⟨⟨x20, "5/d", some 35⟩, [], false⟩,
    ⟨⟨x20, "5/d/A", some 36⟩, [], false⟩,
    ⟨⟨x20, "5/d/A/i", some 37⟩, [], false⟩,
    ⟨⟨x20, "5/d/A/ii", some 38⟩, [], false⟩,
    ⟨⟨x20, "5/d/A/iii", some 39⟩, [], false⟩,
    ⟨⟨x20, "5/d/A/iv", some 40⟩, [], false⟩,
    ⟨⟨x20, "5/d/B", some 41⟩, [], false⟩,
    ⟨⟨x20, "5/d/C", some 42⟩, [], false⟩,
    ⟨⟨x20, "5/e", some 43⟩, [], false⟩,
    ⟨⟨x20, "5/f", some 44⟩, [], false⟩,
    ⟨⟨x20, "6", some 45⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 25, some 26, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45]⟩

noncomputable def c_s128_050_0005 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s128_010_0005, c_s128_010_0010, c_s128_010_0015, c_s128_010_0020, c_s128_010_0025, c_s128_010_0030, c_s128_010_0035, c_s128_010_0040, c_s128_010_0045, c_s128_010_0050, c_s128_020_0005, c_s128_020_0010, c_s128_020_0015, c_s128_020_0020, c_s128_020_0025, c_s128_020_0030, c_s128_020_0035, c_s128_030_0005, c_s128_030_0010, c_s128_030_0020, c_s128_040_0005, c_s128_050_0005]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s128_010_0005, c_s128_010_0010, c_s128_010_0015, c_s128_010_0020, c_s128_010_0025, c_s128_010_0030, c_s128_010_0035, c_s128_010_0040, c_s128_010_0045, c_s128_010_0050, c_s128_020_0005, c_s128_020_0010, c_s128_020_0015, c_s128_020_0020, c_s128_020_0025, c_s128_020_0030, c_s128_020_0035, c_s128_030_0005, c_s128_030_0010, c_s128_030_0020, c_s128_040_0005, c_s128_050_0005].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T128.N0
