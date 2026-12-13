import UsLaw.Kernel.Norm
import States.OR.Admin.T309.S2

namespace States.OR.Rules.Admin.T309.N5
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T309.«s309-118-0050»
noncomputable abbrev x1 : Sec := States.OR.Admin.T309.«s309-120-0070»
noncomputable abbrev x2 : Sec := States.OR.Admin.T309.«s309-120-0075»
noncomputable abbrev x3 : Sec := States.OR.Admin.T309.«s309-120-0080»
noncomputable abbrev x4 : Sec := States.OR.Admin.T309.«s309-120-0200»
noncomputable abbrev x5 : Sec := States.OR.Admin.T309.«s309-120-0205»
noncomputable abbrev x6 : Sec := States.OR.Admin.T309.«s309-120-0210»
noncomputable abbrev x7 : Sec := States.OR.Admin.T309.«s309-120-0215»
noncomputable abbrev x8 : Sec := States.OR.Admin.T309.«s309-120-0220»
noncomputable abbrev x9 : Sec := States.OR.Admin.T309.«s309-120-0225»
noncomputable abbrev x10 : Sec := States.OR.Admin.T309.«s309-120-0230»
noncomputable abbrev x11 : Sec := States.OR.Admin.T309.«s309-120-0235»
noncomputable abbrev x12 : Sec := States.OR.Admin.T309.«s309-120-0240»
noncomputable abbrev x13 : Sec := States.OR.Admin.T309.«s309-120-0245»
noncomputable abbrev x14 : Sec := States.OR.Admin.T309.«s309-120-0250»
noncomputable abbrev x15 : Sec := States.OR.Admin.T309.«s309-120-0255»
noncomputable abbrev x16 : Sec := States.OR.Admin.T309.«s309-120-0260»
noncomputable abbrev x17 : Sec := States.OR.Admin.T309.«s309-120-0265»
noncomputable abbrev x18 : Sec := States.OR.Admin.T309.«s309-120-0270»
noncomputable abbrev x19 : Sec := States.OR.Admin.T309.«s309-120-0275»
noncomputable abbrev x20 : Sec := States.OR.Admin.T309.«s309-120-0280»
noncomputable abbrev x21 : Sec := States.OR.Admin.T309.«s309-120-0285»
noncomputable abbrev x22 : Sec := States.OR.Admin.T309.«s309-120-0290»
noncomputable abbrev x23 : Sec := States.OR.Admin.T309.«s309-120-0295»

noncomputable def c_s309_118_0050 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s309_120_0070 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s309_120_0075 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩,
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩,
    ⟨⟨x2, "4", some 3⟩, [], false⟩,
    ⟨⟨x2, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x2, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x2, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x2, "5", some 7⟩, [], false⟩,
    ⟨⟨x2, "6", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s309_120_0080 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "l", some 0⟩, [], false⟩,
    ⟨⟨x3, "l/2", some 1⟩, [], false⟩,
    ⟨⟨x3, "l/3", some 2⟩, [], false⟩,
    ⟨⟨x3, "l/4", some 3⟩, [], false⟩,
    ⟨⟨x3, "l/5", some 4⟩, [], false⟩,
    ⟨⟨x3, "l/5/a", some 5⟩, [], false⟩,
    ⟨⟨x3, "l/5/b", some 6⟩, [], false⟩,
    ⟨⟨x3, "l/6", some 7⟩, [], false⟩,
    ⟨⟨x3, "l/6/a", some 8⟩, [], false⟩,
    ⟨⟨x3, "l/6/b", some 9⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/A", some 10⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/B", some 11⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/C", some 12⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/D", some 13⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/E", some 14⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/F", some 15⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/G", some 16⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/H", some 17⟩, [], false⟩,
    ⟨⟨x3, "l/6/b/I", some 18⟩, [], false⟩,
    ⟨⟨x3, "l/6/c", some 19⟩, [], false⟩,
    ⟨⟨x3, "l/6/c/A", some 20⟩, [], false⟩,
    ⟨⟨x3, "l/6/c/B", some 21⟩, [], false⟩,
    ⟨⟨x3, "l/6/c/C", some 22⟩, [], false⟩,
    ⟨⟨x3, "l/6/d", some 23⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/A", some 24⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/B", some 25⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/C", some 26⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/C/i", some 27⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/C/ii", some 28⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/D", some 29⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/E", some 30⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/F", some 31⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/G", some 32⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/H", some 33⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/H/i", some 34⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/H/ii", some 35⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/H/iii", some 36⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/H/iv", some 37⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/I", some 38⟩, [], false⟩,
    ⟨⟨x3, "l/6/d/J", some 39⟩, [], false⟩,
    ⟨⟨x3, "l/7", some 40⟩, [], false⟩,
    ⟨⟨x3, "a", some 41⟩, [], false⟩,
    ⟨⟨x3, "b", some 42⟩, [], false⟩,
    ⟨⟨x3, "b/8", some 43⟩, [], false⟩,
    ⟨⟨x3, "b/8/a", some 44⟩, [], false⟩,
    ⟨⟨x3, "b/8/b", some 45⟩, [], false⟩,
    ⟨⟨x3, "b/8/c", some 46⟩, [], false⟩,
    ⟨⟨x3, "b/8/c/A", some 47⟩, [], false⟩,
    ⟨⟨x3, "b/8/c/B", some 48⟩, [], false⟩,
    ⟨⟨x3, "b/9", some 49⟩, [], false⟩,
    ⟨⟨x3, "b/9/a", some 50⟩, [], false⟩,
    ⟨⟨x3, "b/9/b", some 51⟩, [], false⟩,
    ⟨⟨x3, "b/9/b/A", some 52⟩, [], false⟩,
    ⟨⟨x3, "b/9/b/B", some 53⟩, [], false⟩,
    ⟨⟨x3, "b/9/b/C", some 54⟩, [], false⟩,
    ⟨⟨x3, "b/9/b/D", some 55⟩, [], false⟩,
    ⟨⟨x3, "b/9/b/E", some 56⟩, [], false⟩,
    ⟨⟨x3, "b/10", some 57⟩, [], false⟩,
    ⟨⟨x3, "b/10/a", some 58⟩, [], false⟩,
    ⟨⟨x3, "b/10/b", some 59⟩, [], false⟩,
    ⟨⟨x3, "b/10/c", some 60⟩, [], false⟩,
    ⟨⟨x3, "b/11", some 61⟩, [], false⟩,
    ⟨⟨x3, "b/11/a", some 62⟩, [], false⟩,
    ⟨⟨x3, "b/11/b", some 63⟩, [], false⟩,
    ⟨⟨x3, "b/11/c", some 64⟩, [], false⟩,
    ⟨⟨x3, "b/11/d", some 65⟩, [], false⟩,
    ⟨⟨x3, "b/12", some 66⟩, [], false⟩,
    ⟨⟨x3, "b/13", some 67⟩, [], false⟩,
    ⟨⟨x3, "b/14", some 68⟩, [], false⟩,
    ⟨⟨x3, "b/15", some 69⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69]⟩

noncomputable def c_s309_120_0200 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s309_120_0205 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x5, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x5, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x5, "3/c/A", some 6⟩, [], false⟩,
    ⟨⟨x5, "3/c/B", some 7⟩, [], false⟩,
    ⟨⟨x5, "3/c/C", some 8⟩, [], false⟩,
    ⟨⟨x5, "3/c/D", some 9⟩, [], false⟩,
    ⟨⟨x5, "4", some 10⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s309_120_0210 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s309_120_0215 : Coverage :=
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
    ⟨⟨x7, "7", some 9⟩, [], false⟩,
    ⟨⟨x7, "8", some 10⟩, [], false⟩,
    ⟨⟨x7, "9", some 11⟩, [], false⟩,
    ⟨⟨x7, "10", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s309_120_0220 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s309_120_0225 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s309_120_0230 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s309_120_0235 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s309_120_0240 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "5", some 4⟩, [], false⟩,
    ⟨⟨x12, "6", some 5⟩, [], false⟩,
    ⟨⟨x12, "7", some 6⟩, [], false⟩,
    ⟨⟨x12, "8", some 7⟩, [], false⟩,
    ⟨⟨x12, "9", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s309_120_0245 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x13, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s309_120_0250 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s309_120_0255 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x15, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x15, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x15, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x15, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x15, "3", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s309_120_0260 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x16, "3", some 5⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x16, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x16, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x16, "4", some 10⟩, [], false⟩,
    ⟨⟨x16, "5", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s309_120_0265 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s309_120_0270 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s309_120_0275 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s309_120_0280 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s309_120_0285 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩,
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s309_120_0290 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s309_120_0295 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s309_118_0050, c_s309_120_0070, c_s309_120_0075, c_s309_120_0080, c_s309_120_0200, c_s309_120_0205, c_s309_120_0210, c_s309_120_0215, c_s309_120_0220, c_s309_120_0225, c_s309_120_0230, c_s309_120_0235, c_s309_120_0240, c_s309_120_0245, c_s309_120_0250, c_s309_120_0255, c_s309_120_0260, c_s309_120_0265, c_s309_120_0270, c_s309_120_0275, c_s309_120_0280, c_s309_120_0285, c_s309_120_0290, c_s309_120_0295]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s309_118_0050, c_s309_120_0070, c_s309_120_0075, c_s309_120_0080, c_s309_120_0200, c_s309_120_0205, c_s309_120_0210, c_s309_120_0215, c_s309_120_0220, c_s309_120_0225, c_s309_120_0230, c_s309_120_0235, c_s309_120_0240, c_s309_120_0245, c_s309_120_0250, c_s309_120_0255, c_s309_120_0260, c_s309_120_0265, c_s309_120_0270, c_s309_120_0275, c_s309_120_0280, c_s309_120_0285, c_s309_120_0290, c_s309_120_0295].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T309.N5
