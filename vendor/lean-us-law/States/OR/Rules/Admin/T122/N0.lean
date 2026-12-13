import UsLaw.Kernel.Norm
import States.OR.Admin.T122.S0

namespace States.OR.Rules.Admin.T122.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T122.«s122-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T122.«s122-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T122.«s122-040-0040»
noncomputable abbrev x3 : Sec := States.OR.Admin.T122.«s122-040-0050»
noncomputable abbrev x4 : Sec := States.OR.Admin.T122.«s122-040-0060»
noncomputable abbrev x5 : Sec := States.OR.Admin.T122.«s122-050-0000»
noncomputable abbrev x6 : Sec := States.OR.Admin.T122.«s122-050-0010»
noncomputable abbrev x7 : Sec := States.OR.Admin.T122.«s122-050-0020»
noncomputable abbrev x8 : Sec := States.OR.Admin.T122.«s122-050-0030»
noncomputable abbrev x9 : Sec := States.OR.Admin.T122.«s122-050-0040»
noncomputable abbrev x10 : Sec := States.OR.Admin.T122.«s122-050-0050»
noncomputable abbrev x11 : Sec := States.OR.Admin.T122.«s122-060-0000»
noncomputable abbrev x12 : Sec := States.OR.Admin.T122.«s122-060-0010»
noncomputable abbrev x13 : Sec := States.OR.Admin.T122.«s122-070-0100»
noncomputable abbrev x14 : Sec := States.OR.Admin.T122.«s122-070-0110»
noncomputable abbrev x15 : Sec := States.OR.Admin.T122.«s122-070-0120»
noncomputable abbrev x16 : Sec := States.OR.Admin.T122.«s122-070-0130»
noncomputable abbrev x17 : Sec := States.OR.Admin.T122.«s122-070-0140»
noncomputable abbrev x18 : Sec := States.OR.Admin.T122.«s122-070-0150»
noncomputable abbrev x19 : Sec := States.OR.Admin.T122.«s122-070-0160»
noncomputable abbrev x20 : Sec := States.OR.Admin.T122.«s122-075-0100»
noncomputable abbrev x21 : Sec := States.OR.Admin.T122.«s122-075-0110»
noncomputable abbrev x22 : Sec := States.OR.Admin.T122.«s122-075-0120»
noncomputable abbrev x23 : Sec := States.OR.Admin.T122.«s122-075-0150»
noncomputable abbrev x24 : Sec := States.OR.Admin.T122.«s122-075-0160»
noncomputable abbrev x25 : Sec := States.OR.Admin.T122.«s122-085-0100»
noncomputable abbrev x26 : Sec := States.OR.Admin.T122.«s122-085-0110»
noncomputable abbrev x27 : Sec := States.OR.Admin.T122.«s122-085-0120»
noncomputable abbrev x28 : Sec := States.OR.Admin.T122.«s122-085-0130»
noncomputable abbrev x29 : Sec := States.OR.Admin.T122.«s122-085-0140»
noncomputable abbrev x30 : Sec := States.OR.Admin.T122.«s122-085-0150»
noncomputable abbrev x31 : Sec := States.OR.Admin.T122.«s122-085-0160»
noncomputable abbrev x32 : Sec := States.OR.Admin.T122.«s122-085-0200»

noncomputable def c_s122_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x0, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x0, "4/c", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s122_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s122_040_0040 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x2, "2", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s122_040_0050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s122_040_0060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s122_050_0000 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s122_050_0010 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s122_050_0020 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s122_050_0030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x8, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x8, "3/d", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s122_050_0040 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s122_050_0050 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x10, "2", some 4⟩, [], false⟩,
    ⟨⟨x10, "3", some 5⟩, [], false⟩,
    ⟨⟨x10, "4", some 6⟩, [], false⟩,
    ⟨⟨x10, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s122_060_0000 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩,
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x11, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x11, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x11, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x11, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x11, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x11, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x11, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x11, "2", some 10⟩, [], false⟩,
    ⟨⟨x11, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 12⟩, [], false⟩,
    ⟨⟨x11, "2/c", some 13⟩, [], false⟩,
    ⟨⟨x11, "2/d", some 14⟩, [], false⟩,
    ⟨⟨x11, "3", some 15⟩, [], false⟩,
    ⟨⟨x11, "3/a", some 16⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 17⟩, [], false⟩,
    ⟨⟨x11, "3/c", some 18⟩, [], false⟩,
    ⟨⟨x11, "3/d", some 19⟩, [], false⟩,
    ⟨⟨x11, "3/e", some 20⟩, [], false⟩,
    ⟨⟨x11, "3/f", some 21⟩, [], false⟩,
    ⟨⟨x11, "3/g", some 22⟩, [], false⟩,
    ⟨⟨x11, "4", some 23⟩, [], false⟩,
    ⟨⟨x11, "4/a", some 24⟩, [], false⟩,
    ⟨⟨x11, "4/b", some 25⟩, [], false⟩,
    ⟨⟨x11, "4/c", some 26⟩, [], false⟩,
    ⟨⟨x11, "4/d", some 27⟩, [], false⟩,
    ⟨⟨x11, "4/e", some 28⟩, [], false⟩,
    ⟨⟨x11, "4/f", some 29⟩, [], false⟩,
    ⟨⟨x11, "4/g", some 30⟩, [], false⟩,
    ⟨⟨x11, "4/h", some 31⟩, [], false⟩,
    ⟨⟨x11, "4/i", some 32⟩, [], false⟩,
    ⟨⟨x11, "4/j", some 33⟩, [], false⟩,
    ⟨⟨x11, "5", some 34⟩, [], false⟩,
    ⟨⟨x11, "5/a", some 35⟩, [], false⟩,
    ⟨⟨x11, "5/b", some 36⟩, [], false⟩,
    ⟨⟨x11, "5/c", some 37⟩, [], false⟩,
    ⟨⟨x11, "5/d", some 38⟩, [], false⟩,
    ⟨⟨x11, "5/e", some 39⟩, [], false⟩,
    ⟨⟨x11, "5/f", some 40⟩, [], false⟩,
    ⟨⟨x11, "5/g", some 41⟩, [], false⟩,
    ⟨⟨x11, "5/h", some 42⟩, [], false⟩,
    ⟨⟨x11, "5/i", some 43⟩, [], false⟩,
    ⟨⟨x11, "5/j", some 44⟩, [], false⟩,
    ⟨⟨x11, "6", some 45⟩, [], false⟩,
    ⟨⟨x11, "6/a", some 46⟩, [], false⟩,
    ⟨⟨x11, "6/b", some 47⟩, [], false⟩,
    ⟨⟨x11, "6/c", some 48⟩, [], false⟩,
    ⟨⟨x11, "6/d", some 49⟩, [], false⟩,
    ⟨⟨x11, "6/e", some 50⟩, [], false⟩,
    ⟨⟨x11, "6/f", some 51⟩, [], false⟩,
    ⟨⟨x11, "6/g", some 52⟩, [], false⟩,
    ⟨⟨x11, "7", some 53⟩, [], false⟩,
    ⟨⟨x11, "7/a", some 54⟩, [], false⟩,
    ⟨⟨x11, "7/b", some 55⟩, [], false⟩,
    ⟨⟨x11, "7/c", some 56⟩, [], false⟩,
    ⟨⟨x11, "7/d", some 57⟩, [], false⟩,
    ⟨⟨x11, "8", some 58⟩, [], false⟩,
    ⟨⟨x11, "8/a", some 59⟩, [], false⟩,
    ⟨⟨x11, "8/b", some 60⟩, [], false⟩,
    ⟨⟨x11, "8/b/A", some 61⟩, [], false⟩,
    ⟨⟨x11, "8/b/B", some 62⟩, [], false⟩,
    ⟨⟨x11, "8/b/C", some 63⟩, [], false⟩,
    ⟨⟨x11, "8/b/D", some 64⟩, [], false⟩,
    ⟨⟨x11, "8/b/E", some 65⟩, [], false⟩,
    ⟨⟨x11, "9", some 66⟩, [], false⟩,
    ⟨⟨x11, "9/a", some 67⟩, [], false⟩,
    ⟨⟨x11, "9/b", some 68⟩, [], false⟩,
    ⟨⟨x11, "9/c", some 69⟩, [], false⟩,
    ⟨⟨x11, "9/d", some 70⟩, [], false⟩,
    ⟨⟨x11, "9/e", some 71⟩, [], false⟩,
    ⟨⟨x11, "9/f", some 72⟩, [], false⟩,
    ⟨⟨x11, "9/g", some 73⟩, [], false⟩,
    ⟨⟨x11, "10", some 74⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74]⟩

noncomputable def c_s122_060_0010 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩,
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "5", some 4⟩, [], false⟩,
    ⟨⟨x12, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s122_070_0100 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s122_070_0110 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩,
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x14, "3", some 4⟩, [], false⟩,
    ⟨⟨x14, "4", some 5⟩, [], false⟩,
    ⟨⟨x14, "5", some 6⟩, [], false⟩,
    ⟨⟨x14, "6", some 7⟩, [], false⟩,
    ⟨⟨x14, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x14, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x14, "6/c", some 10⟩, [], false⟩,
    ⟨⟨x14, "7", some 11⟩, [], false⟩,
    ⟨⟨x14, "8", some 12⟩, [], false⟩,
    ⟨⟨x14, "9", some 13⟩, [], false⟩,
    ⟨⟨x14, "9/a", some 14⟩, [], false⟩,
    ⟨⟨x14, "9/b", some 15⟩, [], false⟩,
    ⟨⟨x14, "10", some 16⟩, [], false⟩,
    ⟨⟨x14, "11", some 17⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s122_070_0120 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩,
    ⟨⟨x15, "4", some 3⟩, [], false⟩,
    ⟨⟨x15, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x15, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x15, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s122_070_0130 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x16, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x16, "4", some 6⟩, [], false⟩,
    ⟨⟨x16, "5", some 7⟩, [], false⟩,
    ⟨⟨x16, "6", some 8⟩, [], false⟩,
    ⟨⟨x16, "7", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s122_070_0140 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x17, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x17, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x17, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x17, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x17, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x17, "2", some 7⟩, [], false⟩,
    ⟨⟨x17, "3", some 8⟩, [], false⟩,
    ⟨⟨x17, "4", some 9⟩, [], false⟩,
    ⟨⟨x17, "5", some 10⟩, [], false⟩,
    ⟨⟨x17, "5/a", some 11⟩, [], false⟩,
    ⟨⟨x17, "5/b", some 12⟩, [], false⟩,
    ⟨⟨x17, "5/c", some 13⟩, [], false⟩,
    ⟨⟨x17, "5/d", some 14⟩, [], false⟩,
    ⟨⟨x17, "6", some 15⟩, [], false⟩,
    ⟨⟨x17, "7", some 16⟩, [], false⟩,
    ⟨⟨x17, "7/a", some 17⟩, [], false⟩,
    ⟨⟨x17, "7/b", some 18⟩, [], false⟩,
    ⟨⟨x17, "7/c", some 19⟩, [], false⟩,
    ⟨⟨x17, "7/d", some 20⟩, [], false⟩,
    ⟨⟨x17, "7/e", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s122_070_0150 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s122_070_0160 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x19, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x19, "2", some 5⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x19, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x19, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x19, "3", some 10⟩, [], false⟩,
    ⟨⟨x19, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x19, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x19, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x19, "3/d", some 14⟩, [], false⟩,
    ⟨⟨x19, "4", some 15⟩, [], false⟩,
    ⟨⟨x19, "4/a", some 16⟩, [], false⟩,
    ⟨⟨x19, "4/b", some 17⟩, [], false⟩,
    ⟨⟨x19, "5", some 18⟩, [], false⟩,
    ⟨⟨x19, "6", some 19⟩, [], false⟩,
    ⟨⟨x19, "6/a", some 20⟩, [], false⟩,
    ⟨⟨x19, "6/b", some 21⟩, [], false⟩,
    ⟨⟨x19, "6/c", some 22⟩, [], false⟩,
    ⟨⟨x19, "6/d", some 23⟩, [], false⟩,
    ⟨⟨x19, "6/e", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s122_075_0100 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩,
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩,
    ⟨⟨x20, "4", some 3⟩, [], false⟩,
    ⟨⟨x20, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s122_075_0110 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩,
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "6", some 5⟩, [], false⟩,
    ⟨⟨x21, "7", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s122_075_0120 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x22, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x22, "2/e", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s122_075_0150 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s122_075_0160 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x24, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x24, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x24, "2", some 5⟩, [], false⟩,
    ⟨⟨x24, "3", some 6⟩, [], false⟩,
    ⟨⟨x24, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x24, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x24, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x24, "3/d", some 10⟩, [], false⟩,
    ⟨⟨x24, "4", some 11⟩, [], false⟩,
    ⟨⟨x24, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x24, "4/b", some 13⟩, [], false⟩,
    ⟨⟨x24, "5", some 14⟩, [], false⟩,
    ⟨⟨x24, "6", some 15⟩, [], false⟩,
    ⟨⟨x24, "6/a", some 16⟩, [], false⟩,
    ⟨⟨x24, "6/b", some 17⟩, [], false⟩,
    ⟨⟨x24, "6/c", some 18⟩, [], false⟩,
    ⟨⟨x24, "6/d", some 19⟩, [], false⟩,
    ⟨⟨x24, "6/e", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s122_085_0100 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s122_085_0110 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "3", some 2⟩, [], false⟩,
    ⟨⟨x26, "4", some 3⟩, [], false⟩,
    ⟨⟨x26, "5", some 4⟩, [], false⟩,
    ⟨⟨x26, "6", some 5⟩, [], false⟩,
    ⟨⟨x26, "7", some 6⟩, [], false⟩,
    ⟨⟨x26, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x26, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x26, "7/c", some 9⟩, [], false⟩,
    ⟨⟨x26, "8", some 10⟩, [], false⟩,
    ⟨⟨x26, "8/a", some 11⟩, [], false⟩,
    ⟨⟨x26, "8/b", some 12⟩, [], false⟩,
    ⟨⟨x26, "8/c", some 13⟩, [], false⟩,
    ⟨⟨x26, "9", some 14⟩, [], false⟩,
    ⟨⟨x26, "9/a", some 15⟩, [], false⟩,
    ⟨⟨x26, "9/b", some 16⟩, [], false⟩,
    ⟨⟨x26, "9/c", some 17⟩, [], false⟩,
    ⟨⟨x26, "10", some 18⟩, [], false⟩,
    ⟨⟨x26, "10/a", some 19⟩, [], false⟩,
    ⟨⟨x26, "10/b", some 20⟩, [], false⟩,
    ⟨⟨x26, "11", some 21⟩, [], false⟩,
    ⟨⟨x26, "12", some 22⟩, [], false⟩,
    ⟨⟨x26, "13", some 23⟩, [], false⟩,
    ⟨⟨x26, "14", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s122_085_0120 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩,
    ⟨⟨x27, "4", some 3⟩, [], false⟩,
    ⟨⟨x27, "5", some 4⟩, [], false⟩,
    ⟨⟨x27, "6", some 5⟩, [], false⟩,
    ⟨⟨x27, "7", some 6⟩, [], false⟩,
    ⟨⟨x27, "8", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s122_085_0130 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x28, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x28, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x28, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x28, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x28, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x28, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x28, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x28, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x28, "1/k", some 11⟩, [], false⟩,
    ⟨⟨x28, "1/l", some 12⟩, [], false⟩,
    ⟨⟨x28, "1/m", some 13⟩, [], false⟩,
    ⟨⟨x28, "1/n", some 14⟩, [], false⟩,
    ⟨⟨x28, "1/o", some 15⟩, [], false⟩,
    ⟨⟨x28, "1/p", some 16⟩, [], false⟩,
    ⟨⟨x28, "1/q", some 17⟩, [], false⟩,
    ⟨⟨x28, "1/r", some 18⟩, [], false⟩,
    ⟨⟨x28, "1/s", some 19⟩, [], false⟩,
    ⟨⟨x28, "1/t", some 20⟩, [], false⟩,
    ⟨⟨x28, "2", some 21⟩, [], false⟩,
    ⟨⟨x28, "3", some 22⟩, [], false⟩,
    ⟨⟨x28, "4", some 23⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s122_085_0140 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "3", some 2⟩, [], false⟩,
    ⟨⟨x29, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s122_085_0150 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s122_085_0160 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s122_085_0200 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩,
    ⟨⟨x32, "3", some 2⟩, [], false⟩,
    ⟨⟨x32, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x32, "3/a/A", some 4⟩, [], false⟩,
    ⟨⟨x32, "3/a/B", some 5⟩, [], false⟩,
    ⟨⟨x32, "3/a/C", some 6⟩, [], false⟩,
    ⟨⟨x32, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x32, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x32, "3/c/A", some 9⟩, [], false⟩,
    ⟨⟨x32, "3/c/B", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s122_001_0000, c_s122_001_0005, c_s122_040_0040, c_s122_040_0050, c_s122_040_0060, c_s122_050_0000, c_s122_050_0010, c_s122_050_0020, c_s122_050_0030, c_s122_050_0040, c_s122_050_0050, c_s122_060_0000, c_s122_060_0010, c_s122_070_0100, c_s122_070_0110, c_s122_070_0120, c_s122_070_0130, c_s122_070_0140, c_s122_070_0150, c_s122_070_0160, c_s122_075_0100, c_s122_075_0110, c_s122_075_0120, c_s122_075_0150, c_s122_075_0160, c_s122_085_0100, c_s122_085_0110, c_s122_085_0120, c_s122_085_0130, c_s122_085_0140, c_s122_085_0150, c_s122_085_0160, c_s122_085_0200]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s122_001_0000, c_s122_001_0005, c_s122_040_0040, c_s122_040_0050, c_s122_040_0060, c_s122_050_0000, c_s122_050_0010, c_s122_050_0020, c_s122_050_0030, c_s122_050_0040, c_s122_050_0050, c_s122_060_0000, c_s122_060_0010, c_s122_070_0100, c_s122_070_0110, c_s122_070_0120, c_s122_070_0130, c_s122_070_0140, c_s122_070_0150, c_s122_070_0160, c_s122_075_0100, c_s122_075_0110, c_s122_075_0120, c_s122_075_0150, c_s122_075_0160, c_s122_085_0100, c_s122_085_0110, c_s122_085_0120, c_s122_085_0130].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s122_085_0140, c_s122_085_0150, c_s122_085_0160, c_s122_085_0200].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T122.N0
