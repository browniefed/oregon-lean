import UsLaw.Kernel.Norm
import States.OR.Admin.T816.S0

namespace States.OR.Rules.Admin.T816.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T816.«s816-005-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T816.«s816-005-0010»
noncomputable abbrev x2 : Sec := States.OR.Admin.T816.«s816-005-0020»
noncomputable abbrev x3 : Sec := States.OR.Admin.T816.«s816-005-0030»
noncomputable abbrev x4 : Sec := States.OR.Admin.T816.«s816-015-0000»
noncomputable abbrev x5 : Sec := States.OR.Admin.T816.«s816-025-0000»
noncomputable abbrev x6 : Sec := States.OR.Admin.T816.«s816-025-0010»
noncomputable abbrev x7 : Sec := States.OR.Admin.T816.«s816-025-0020»
noncomputable abbrev x8 : Sec := States.OR.Admin.T816.«s816-025-0030»
noncomputable abbrev x9 : Sec := States.OR.Admin.T816.«s816-025-0040»
noncomputable abbrev x10 : Sec := States.OR.Admin.T816.«s816-025-0050»
noncomputable abbrev x11 : Sec := States.OR.Admin.T816.«s816-025-0060»
noncomputable abbrev x12 : Sec := States.OR.Admin.T816.«s816-025-0070»
noncomputable abbrev x13 : Sec := States.OR.Admin.T816.«s816-025-0080»
noncomputable abbrev x14 : Sec := States.OR.Admin.T816.«s816-025-0090»
noncomputable abbrev x15 : Sec := States.OR.Admin.T816.«s816-025-0100»
noncomputable abbrev x16 : Sec := States.OR.Admin.T816.«s816-025-0110»
noncomputable abbrev x17 : Sec := States.OR.Admin.T816.«s816-045-0000»
noncomputable abbrev x18 : Sec := States.OR.Admin.T816.«s816-065-0000»
noncomputable abbrev x19 : Sec := States.OR.Admin.T816.«s816-085-0000»

noncomputable def c_s816_005_0000 : Coverage :=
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
    ⟨⟨x0, "10", some 9⟩, [], false⟩,
    ⟨⟨x0, "11", some 10⟩, [], false⟩,
    ⟨⟨x0, "12", some 11⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s816_005_0010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s816_005_0020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s816_005_0030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s816_015_0000 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s816_025_0000 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x5, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x5, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x5, "2", some 6⟩, [], false⟩,
    ⟨⟨x5, "3", some 7⟩, [], false⟩,
    ⟨⟨x5, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s816_025_0010 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x6, "5/a/A", some 6⟩, [], false⟩,
    ⟨⟨x6, "5/a/B", some 7⟩, [], false⟩,
    ⟨⟨x6, "5/a/C", some 8⟩, [], false⟩,
    ⟨⟨x6, "5/a/D", some 9⟩, [], false⟩,
    ⟨⟨x6, "5/a/E", some 10⟩, [], false⟩,
    ⟨⟨x6, "5/a/F", some 11⟩, [], false⟩,
    ⟨⟨x6, "5/a/G", some 12⟩, [], false⟩,
    ⟨⟨x6, "5/a/H", some 13⟩, [], false⟩,
    ⟨⟨x6, "5/a/I", some 14⟩, [], false⟩,
    ⟨⟨x6, "5/a/J", some 15⟩, [], false⟩,
    ⟨⟨x6, "5/a/K", some 16⟩, [], false⟩,
    ⟨⟨x6, "5/a/L", some 17⟩, [], false⟩,
    ⟨⟨x6, "5/a/M", some 18⟩, [], false⟩,
    ⟨⟨x6, "5/a/N", some 19⟩, [], false⟩,
    ⟨⟨x6, "5/a/O", some 20⟩, [], false⟩,
    ⟨⟨x6, "5/a/P", some 21⟩, [], false⟩,
    ⟨⟨x6, "5/a/Q", some 22⟩, [], false⟩,
    ⟨⟨x6, "5/a/R", some 23⟩, [], false⟩,
    ⟨⟨x6, "5/a/S", some 24⟩, [], false⟩,
    ⟨⟨x6, "5/a/T", some 25⟩, [], false⟩,
    ⟨⟨x6, "5/a/U", some 26⟩, [], false⟩,
    ⟨⟨x6, "5/a/V", some 27⟩, [], false⟩,
    ⟨⟨x6, "5/b", some 28⟩, [], false⟩,
    ⟨⟨x6, "5/b/A", some 29⟩, [], false⟩,
    ⟨⟨x6, "5/b/B", some 30⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s816_025_0020 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x7, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x7, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x7, "2", some 6⟩, [], false⟩,
    ⟨⟨x7, "3", some 7⟩, [], false⟩,
    ⟨⟨x7, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s816_025_0030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩,
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "4", some 3⟩, [], false⟩,
    ⟨⟨x8, "5", some 4⟩, [], false⟩,
    ⟨⟨x8, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x8, "5/a/A", some 6⟩, [], false⟩,
    ⟨⟨x8, "5/a/B", some 7⟩, [], false⟩,
    ⟨⟨x8, "5/a/C", some 8⟩, [], false⟩,
    ⟨⟨x8, "5/a/D", some 9⟩, [], false⟩,
    ⟨⟨x8, "5/a/E", some 10⟩, [], false⟩,
    ⟨⟨x8, "5/a/F", some 11⟩, [], false⟩,
    ⟨⟨x8, "5/a/G", some 12⟩, [], false⟩,
    ⟨⟨x8, "5/a/H", some 13⟩, [], false⟩,
    ⟨⟨x8, "5/a/I", some 14⟩, [], false⟩,
    ⟨⟨x8, "5/a/J", some 15⟩, [], false⟩,
    ⟨⟨x8, "5/a/K", some 16⟩, [], false⟩,
    ⟨⟨x8, "5/a/L", some 17⟩, [], false⟩,
    ⟨⟨x8, "5/a/M", some 18⟩, [], false⟩,
    ⟨⟨x8, "5/a/N", some 19⟩, [], false⟩,
    ⟨⟨x8, "5/a/O", some 20⟩, [], false⟩,
    ⟨⟨x8, "5/a/P", some 21⟩, [], false⟩,
    ⟨⟨x8, "5/a/Q", some 22⟩, [], false⟩,
    ⟨⟨x8, "5/a/R", some 23⟩, [], false⟩,
    ⟨⟨x8, "5/a/S", some 24⟩, [], false⟩,
    ⟨⟨x8, "5/a/T", some 25⟩, [], false⟩,
    ⟨⟨x8, "5/a/U", some 26⟩, [], false⟩,
    ⟨⟨x8, "5/a/V", some 27⟩, [], false⟩,
    ⟨⟨x8, "5/b", some 28⟩, [], false⟩,
    ⟨⟨x8, "5/b/A", some 29⟩, [], false⟩,
    ⟨⟨x8, "5/b/B", some 30⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s816_025_0040 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s816_025_0050 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩,
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩,
    ⟨⟨x10, "5", some 4⟩, [], false⟩,
    ⟨⟨x10, "6", some 5⟩, [], false⟩,
    ⟨⟨x10, "6/a", some 6⟩, [], false⟩,
    ⟨⟨x10, "6/b", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s816_025_0060 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s816_025_0070 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩,
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x12, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x12, "4/c", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s816_025_0080 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩,
    ⟨⟨x13, "5", some 4⟩, [], false⟩,
    ⟨⟨x13, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s816_025_0090 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩,
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "4", some 3⟩, [], false⟩,
    ⟨⟨x14, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x14, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x14, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x14, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x14, "4/e", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s816_025_0100 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x15, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x15, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x15, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x15, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x15, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x15, "2", some 8⟩, [], false⟩,
    ⟨⟨x15, "3", some 9⟩, [], false⟩,
    ⟨⟨x15, "4", some 10⟩, [], false⟩,
    ⟨⟨x15, "5", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s816_025_0110 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], false⟩,
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩,
    ⟨⟨x16, "5", some 4⟩, [], false⟩,
    ⟨⟨x16, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x16, "5/a/A", some 6⟩, [], false⟩,
    ⟨⟨x16, "5/a/B", some 7⟩, [], false⟩,
    ⟨⟨x16, "5/a/C", some 8⟩, [], false⟩,
    ⟨⟨x16, "5/a/D", some 9⟩, [], false⟩,
    ⟨⟨x16, "5/b", some 10⟩, [], false⟩,
    ⟨⟨x16, "5/b/A", some 11⟩, [], false⟩,
    ⟨⟨x16, "5/b/B", some 12⟩, [], false⟩,
    ⟨⟨x16, "5/b/C", some 13⟩, [], false⟩,
    ⟨⟨x16, "5/b/D", some 14⟩, [], false⟩,
    ⟨⟨x16, "6", some 15⟩, [], false⟩,
    ⟨⟨x16, "7", some 16⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s816_045_0000 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x17, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x17, "4", some 5⟩, [], false⟩,
    ⟨⟨x17, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x17, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x17, "5", some 8⟩, [], false⟩,
    ⟨⟨x17, "5/a", some 9⟩, [], false⟩,
    ⟨⟨x17, "5/b", some 10⟩, [], false⟩,
    ⟨⟨x17, "5/c", some 11⟩, [], false⟩,
    ⟨⟨x17, "5/d", some 12⟩, [], false⟩,
    ⟨⟨x17, "5/e", some 13⟩, [], false⟩,
    ⟨⟨x17, "5/f", some 14⟩, [], false⟩,
    ⟨⟨x17, "6", some 15⟩, [], false⟩,
    ⟨⟨x17, "7", some 16⟩, [], false⟩,
    ⟨⟨x17, "8", some 17⟩, [], false⟩,
    ⟨⟨x17, "9", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s816_065_0000 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s816_085_0000 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x19, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x19, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x19, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x19, "2/a/D", some 6⟩, [], false⟩,
    ⟨⟨x19, "2/a/E", some 7⟩, [], false⟩,
    ⟨⟨x19, "2/a/F", some 8⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x19, "2/b/A", some 10⟩, [], false⟩,
    ⟨⟨x19, "2/b/B", some 11⟩, [], false⟩,
    ⟨⟨x19, "2/b/C", some 12⟩, [], false⟩,
    ⟨⟨x19, "2/b/D", some 13⟩, [], false⟩,
    ⟨⟨x19, "2/b/E", some 14⟩, [], false⟩,
    ⟨⟨x19, "2/b/F", some 15⟩, [], false⟩,
    ⟨⟨x19, "2/c", some 16⟩, [], false⟩,
    ⟨⟨x19, "2/c/A", some 17⟩, [], false⟩,
    ⟨⟨x19, "2/c/B", some 18⟩, [], false⟩,
    ⟨⟨x19, "2/c/C", some 19⟩, [], false⟩,
    ⟨⟨x19, "2/c/D", some 20⟩, [], false⟩,
    ⟨⟨x19, "2/c/E", some 21⟩, [], false⟩,
    ⟨⟨x19, "3", some 22⟩, [], false⟩,
    ⟨⟨x19, "3/a", some 23⟩, [], false⟩,
    ⟨⟨x19, "3/b", some 24⟩, [], false⟩,
    ⟨⟨x19, "3/c", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def all : List Coverage := [c_s816_005_0000, c_s816_005_0010, c_s816_005_0020, c_s816_005_0030, c_s816_015_0000, c_s816_025_0000, c_s816_025_0010, c_s816_025_0020, c_s816_025_0030, c_s816_025_0040, c_s816_025_0050, c_s816_025_0060, c_s816_025_0070, c_s816_025_0080, c_s816_025_0090, c_s816_025_0100, c_s816_025_0110, c_s816_045_0000, c_s816_065_0000, c_s816_085_0000]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s816_005_0000, c_s816_005_0010, c_s816_005_0020, c_s816_005_0030, c_s816_015_0000, c_s816_025_0000, c_s816_025_0010, c_s816_025_0020, c_s816_025_0030, c_s816_025_0040, c_s816_025_0050, c_s816_025_0060, c_s816_025_0070, c_s816_025_0080, c_s816_025_0090, c_s816_025_0100, c_s816_025_0110, c_s816_045_0000, c_s816_065_0000, c_s816_085_0000].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T816.N0
