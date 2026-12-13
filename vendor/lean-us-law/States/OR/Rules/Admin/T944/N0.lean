import UsLaw.Kernel.Norm
import States.OR.Admin.T944.S0

namespace States.OR.Rules.Admin.T944.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T944.«s944-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T944.«s944-001-0010»
noncomputable abbrev x2 : Sec := States.OR.Admin.T944.«s944-001-0020»
noncomputable abbrev x3 : Sec := States.OR.Admin.T944.«s944-001-0030»
noncomputable abbrev x4 : Sec := States.OR.Admin.T944.«s944-001-0040»
noncomputable abbrev x5 : Sec := States.OR.Admin.T944.«s944-010-0000»
noncomputable abbrev x6 : Sec := States.OR.Admin.T944.«s944-010-0010»
noncomputable abbrev x7 : Sec := States.OR.Admin.T944.«s944-010-0020»
noncomputable abbrev x8 : Sec := States.OR.Admin.T944.«s944-010-0030»
noncomputable abbrev x9 : Sec := States.OR.Admin.T944.«s944-010-0040»
noncomputable abbrev x10 : Sec := States.OR.Admin.T944.«s944-010-0050»
noncomputable abbrev x11 : Sec := States.OR.Admin.T944.«s944-010-0060»
noncomputable abbrev x12 : Sec := States.OR.Admin.T944.«s944-010-0070»
noncomputable abbrev x13 : Sec := States.OR.Admin.T944.«s944-010-0080»
noncomputable abbrev x14 : Sec := States.OR.Admin.T944.«s944-010-0090»
noncomputable abbrev x15 : Sec := States.OR.Admin.T944.«s944-020-0000»
noncomputable abbrev x16 : Sec := States.OR.Admin.T944.«s944-020-0010»
noncomputable abbrev x17 : Sec := States.OR.Admin.T944.«s944-020-0020»
noncomputable abbrev x18 : Sec := States.OR.Admin.T944.«s944-020-0030»

noncomputable def c_s944_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s944_001_0010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x1, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x1, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x1, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x1, "2", some 7⟩, [], false⟩,
    ⟨⟨x1, "3", some 8⟩, [], false⟩,
    ⟨⟨x1, "4", some 9⟩, [], false⟩,
    ⟨⟨x1, "5", some 10⟩, [], false⟩,
    ⟨⟨x1, "6", some 11⟩, [], false⟩,
    ⟨⟨x1, "7", some 12⟩, [], false⟩,
    ⟨⟨x1, "8", some 13⟩, [], false⟩,
    ⟨⟨x1, "9", some 14⟩, [], false⟩,
    ⟨⟨x1, "10", some 15⟩, [], false⟩,
    ⟨⟨x1, "11", some 16⟩, [], false⟩,
    ⟨⟨x1, "12", some 17⟩, [], false⟩,
    ⟨⟨x1, "13", some 18⟩, [], false⟩,
    ⟨⟨x1, "14", some 19⟩, [], false⟩,
    ⟨⟨x1, "14/a", some 20⟩, [], false⟩,
    ⟨⟨x1, "14/b", some 21⟩, [], false⟩,
    ⟨⟨x1, "14/c", some 22⟩, [], false⟩,
    ⟨⟨x1, "14/d", some 23⟩, [], false⟩,
    ⟨⟨x1, "14/e", some 24⟩, [], false⟩,
    ⟨⟨x1, "14/f", some 25⟩, [], false⟩,
    ⟨⟨x1, "15", some 26⟩, [], false⟩,
    ⟨⟨x1, "16", some 27⟩, [], false⟩,
    ⟨⟨x1, "17", some 28⟩, [], false⟩,
    ⟨⟨x1, "17/a", some 29⟩, [], false⟩,
    ⟨⟨x1, "17/b", some 30⟩, [], false⟩,
    ⟨⟨x1, "17/c", some 31⟩, [], false⟩,
    ⟨⟨x1, "17/d", some 32⟩, [], false⟩,
    ⟨⟨x1, "17/e", some 33⟩, [], false⟩,
    ⟨⟨x1, "17/f", some 34⟩, [], false⟩,
    ⟨⟨x1, "17/g", some 35⟩, [], false⟩,
    ⟨⟨x1, "17/h", some 36⟩, [], false⟩,
    ⟨⟨x1, "17/i", some 37⟩, [], false⟩,
    ⟨⟨x1, "17/j", some 38⟩, [], false⟩,
    ⟨⟨x1, "17/k", some 39⟩, [], false⟩,
    ⟨⟨x1, "17/l", some 40⟩, [], false⟩,
    ⟨⟨x1, "17/m", some 41⟩, [], false⟩,
    ⟨⟨x1, "17/n", some 42⟩, [], false⟩,
    ⟨⟨x1, "18", some 43⟩, [], false⟩,
    ⟨⟨x1, "19", some 44⟩, [], false⟩,
    ⟨⟨x1, "19/a", some 45⟩, [], false⟩,
    ⟨⟨x1, "19/b", some 46⟩, [], false⟩,
    ⟨⟨x1, "19/c", some 47⟩, [], false⟩,
    ⟨⟨x1, "19/d", some 48⟩, [], false⟩,
    ⟨⟨x1, "20", some 49⟩, [], false⟩,
    ⟨⟨x1, "21", some 50⟩, [], false⟩,
    ⟨⟨x1, "21/a", some 51⟩, [], false⟩,
    ⟨⟨x1, "21/b", some 52⟩, [], false⟩,
    ⟨⟨x1, "21/c", some 53⟩, [], false⟩,
    ⟨⟨x1, "22", some 54⟩, [], false⟩,
    ⟨⟨x1, "22/a", some 55⟩, [], false⟩,
    ⟨⟨x1, "22/b", some 56⟩, [], false⟩,
    ⟨⟨x1, "22/c", some 57⟩, [], false⟩,
    ⟨⟨x1, "22/d", some 58⟩, [], false⟩,
    ⟨⟨x1, "22/e", some 59⟩, [], false⟩,
    ⟨⟨x1, "22/f", some 60⟩, [], false⟩,
    ⟨⟨x1, "22/g", some 61⟩, [], false⟩,
    ⟨⟨x1, "22/h", some 62⟩, [], false⟩,
    ⟨⟨x1, "22/i", some 63⟩, [], false⟩,
    ⟨⟨x1, "23", some 64⟩, [], false⟩,
    ⟨⟨x1, "24", some 65⟩, [], false⟩,
    ⟨⟨x1, "25", some 66⟩, [], false⟩,
    ⟨⟨x1, "25/a", some 67⟩, [], false⟩,
    ⟨⟨x1, "25/b", some 68⟩, [], false⟩,
    ⟨⟨x1, "25/c", some 69⟩, [], false⟩,
    ⟨⟨x1, "25/d", some 70⟩, [], false⟩,
    ⟨⟨x1, "25/e", some 71⟩, [], false⟩,
    ⟨⟨x1, "25/f", some 72⟩, [], false⟩,
    ⟨⟨x1, "25/g", some 73⟩, [], false⟩,
    ⟨⟨x1, "25/h", some 74⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74]⟩

noncomputable def c_s944_001_0020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/a/D", some 6⟩, [], false⟩,
    ⟨⟨x2, "2/a/E", some 7⟩, [], false⟩,
    ⟨⟨x2, "2/a/F", some 8⟩, [], false⟩,
    ⟨⟨x2, "2/a/G", some 9⟩, [], false⟩,
    ⟨⟨x2, "2/a/H", some 10⟩, [], false⟩,
    ⟨⟨x2, "2/a/I", some 11⟩, [], false⟩,
    ⟨⟨x2, "2/a/J", some 12⟩, [], false⟩,
    ⟨⟨x2, "2/a/K", some 13⟩, [], false⟩,
    ⟨⟨x2, "2/a/L", some 14⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 15⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 16⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 17⟩, [], false⟩,
    ⟨⟨x2, "2/e", some 18⟩, [], false⟩,
    ⟨⟨x2, "2/f", some 19⟩, [], false⟩,
    ⟨⟨x2, "2/g", some 20⟩, [], false⟩,
    ⟨⟨x2, "3", some 21⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 22⟩, [], false⟩,
    ⟨⟨x2, "3/a/A", some 23⟩, [], false⟩,
    ⟨⟨x2, "3/a/B", some 24⟩, [], false⟩,
    ⟨⟨x2, "3/a/C", some 25⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 26⟩, [], false⟩,
    ⟨⟨x2, "3/b/A", some 27⟩, [], false⟩,
    ⟨⟨x2, "3/b/B", some 28⟩, [], false⟩,
    ⟨⟨x2, "3/b/C", some 29⟩, [], false⟩,
    ⟨⟨x2, "3/c", some 30⟩, [], false⟩,
    ⟨⟨x2, "3/d", some 31⟩, [], false⟩,
    ⟨⟨x2, "3/e", some 32⟩, [], false⟩,
    ⟨⟨x2, "3/e/A", some 33⟩, [], false⟩,
    ⟨⟨x2, "3/e/B", some 34⟩, [], false⟩,
    ⟨⟨x2, "3/e/B/i", some 35⟩, [], false⟩,
    ⟨⟨x2, "3/e/B/ii", some 36⟩, [], false⟩,
    ⟨⟨x2, "3/e/B/iii", some 37⟩, [], false⟩,
    ⟨⟨x2, "3/e/B/iv", some 38⟩, [], false⟩,
    ⟨⟨x2, "3/f", some 39⟩, [], false⟩,
    ⟨⟨x2, "3/f/A", some 40⟩, [], false⟩,
    ⟨⟨x2, "3/f/B", some 41⟩, [], false⟩,
    ⟨⟨x2, "3/f/B/i", some 42⟩, [], false⟩,
    ⟨⟨x2, "3/f/B/ii", some 43⟩, [], false⟩,
    ⟨⟨x2, "3/f/B/iii", some 44⟩, [], false⟩,
    ⟨⟨x2, "3/f/B/iv", some 45⟩, [], false⟩,
    ⟨⟨x2, "3/f/B/v", some 46⟩, [], false⟩,
    ⟨⟨x2, "3/f/B/vi", some 47⟩, [], false⟩,
    ⟨⟨x2, "3/f/C", some 48⟩, [], false⟩,
    ⟨⟨x2, "3/f/C/i", some 49⟩, [], false⟩,
    ⟨⟨x2, "3/f/C/ii", some 50⟩, [], false⟩,
    ⟨⟨x2, "3/f/C/iii", some 51⟩, [], false⟩,
    ⟨⟨x2, "3/f/D", some 52⟩, [], false⟩,
    ⟨⟨x2, "3/g", some 53⟩, [], false⟩,
    ⟨⟨x2, "3/h", some 54⟩, [], false⟩,
    ⟨⟨x2, "3/i", some 55⟩, [], false⟩,
    ⟨⟨x2, "4", some 56⟩, [], false⟩,
    ⟨⟨x2, "4/a", some 57⟩, [], false⟩,
    ⟨⟨x2, "4/b", some 58⟩, [], false⟩,
    ⟨⟨x2, "4/c", some 59⟩, [], false⟩,
    ⟨⟨x2, "4/d", some 60⟩, [], false⟩,
    ⟨⟨x2, "5", some 61⟩, [], false⟩,
    ⟨⟨x2, "5/a", some 62⟩, [], false⟩,
    ⟨⟨x2, "5/b", some 63⟩, [], false⟩,
    ⟨⟨x2, "6", some 64⟩, [], false⟩,
    ⟨⟨x2, "7", some 65⟩, [], false⟩,
    ⟨⟨x2, "7/a", some 66⟩, [], false⟩,
    ⟨⟨x2, "7/b", some 67⟩, [], false⟩,
    ⟨⟨x2, "7/c", some 68⟩, [], false⟩,
    ⟨⟨x2, "7/d", some 69⟩, [], false⟩,
    ⟨⟨x2, "7/e", some 70⟩, [], false⟩,
    ⟨⟨x2, "7/f", some 71⟩, [], false⟩,
    ⟨⟨x2, "7/g", some 72⟩, [], false⟩,
    ⟨⟨x2, "7/h", some 73⟩, [], false⟩,
    ⟨⟨x2, "7/i", some 74⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74]⟩

noncomputable def c_s944_001_0030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "2", some 4⟩, [], false⟩,
    ⟨⟨x3, "3", some 5⟩, [], false⟩,
    ⟨⟨x3, "4", some 6⟩, [], false⟩,
    ⟨⟨x3, "5", some 7⟩, [], false⟩,
    ⟨⟨x3, "6", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s944_001_0040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x4, "2", some 3⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x4, "2/a/A", some 5⟩, [], false⟩,
    ⟨⟨x4, "2/a/B", some 6⟩, [], false⟩,
    ⟨⟨x4, "2/a/C", some 7⟩, [], false⟩,
    ⟨⟨x4, "2/a/D", some 8⟩, [], false⟩,
    ⟨⟨x4, "2/a/E", some 9⟩, [], false⟩,
    ⟨⟨x4, "2/a/F", some 10⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x4, "2/d", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s944_010_0000 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s944_010_0010 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "6", some 5⟩, [], false⟩,
    ⟨⟨x6, "7", some 6⟩, [], false⟩,
    ⟨⟨x6, "8", some 7⟩, [], false⟩,
    ⟨⟨x6, "9", some 8⟩, [], false⟩,
    ⟨⟨x6, "10", some 9⟩, [], false⟩,
    ⟨⟨x6, "11", some 10⟩, [], false⟩,
    ⟨⟨x6, "11/a", some 11⟩, [], false⟩,
    ⟨⟨x6, "11/b", some 12⟩, [], false⟩,
    ⟨⟨x6, "11/c", some 13⟩, [], false⟩,
    ⟨⟨x6, "11/d", some 14⟩, [], false⟩,
    ⟨⟨x6, "11/e", some 15⟩, [], false⟩,
    ⟨⟨x6, "11/f", some 16⟩, [], false⟩,
    ⟨⟨x6, "11/g", some 17⟩, [], false⟩,
    ⟨⟨x6, "11/h", some 18⟩, [], false⟩,
    ⟨⟨x6, "12", some 19⟩, [], false⟩,
    ⟨⟨x6, "13", some 20⟩, [], false⟩,
    ⟨⟨x6, "14", some 21⟩, [], false⟩,
    ⟨⟨x6, "15", some 22⟩, [], false⟩,
    ⟨⟨x6, "16", some 23⟩, [], false⟩,
    ⟨⟨x6, "17", some 24⟩, [], false⟩,
    ⟨⟨x6, "17/a", some 25⟩, [], false⟩,
    ⟨⟨x6, "17/b", some 26⟩, [], false⟩,
    ⟨⟨x6, "17/c", some 27⟩, [], false⟩,
    ⟨⟨x6, "18", some 28⟩, [], false⟩,
    ⟨⟨x6, "18/a", some 29⟩, [], false⟩,
    ⟨⟨x6, "18/b", some 30⟩, [], false⟩,
    ⟨⟨x6, "18/c", some 31⟩, [], false⟩,
    ⟨⟨x6, "18/d", some 32⟩, [], false⟩,
    ⟨⟨x6, "19", some 33⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s944_010_0020 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x7, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x7, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x7, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x7, "1/b/E", some 7⟩, [], false⟩,
    ⟨⟨x7, "1/b/F", some 8⟩, [], false⟩,
    ⟨⟨x7, "1/b/G", some 9⟩, [], false⟩,
    ⟨⟨x7, "1/b/H", some 10⟩, [], false⟩,
    ⟨⟨x7, "1/b/I", some 11⟩, [], false⟩,
    ⟨⟨x7, "1/b/J", some 12⟩, [], false⟩,
    ⟨⟨x7, "1/b/K", some 13⟩, [], false⟩,
    ⟨⟨x7, "1/b/L", some 14⟩, [], false⟩,
    ⟨⟨x7, "1/c", some 15⟩, [], false⟩,
    ⟨⟨x7, "2", some 16⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 17⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 18⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 19⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 20⟩, [], false⟩,
    ⟨⟨x7, "2/e", some 21⟩, [], false⟩,
    ⟨⟨x7, "2/f", some 22⟩, [], false⟩,
    ⟨⟨x7, "2/g", some 23⟩, [], false⟩,
    ⟨⟨x7, "3", some 24⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 25⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 26⟩, [], false⟩,
    ⟨⟨x7, "3/c", some 27⟩, [], false⟩,
    ⟨⟨x7, "3/d", some 28⟩, [], false⟩,
    ⟨⟨x7, "3/e", some 29⟩, [], false⟩,
    ⟨⟨x7, "3/f", some 30⟩, [], false⟩,
    ⟨⟨x7, "3/g", some 31⟩, [], false⟩,
    ⟨⟨x7, "3/h", some 32⟩, [], false⟩,
    ⟨⟨x7, "3/i", some 33⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s944_010_0030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x8, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x8, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x8, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x8, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x8, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x8, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x8, "2", some 11⟩, [], false⟩,
    ⟨⟨x8, "3", some 12⟩, [], false⟩,
    ⟨⟨x8, "3/a", some 13⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x8, "4", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s944_010_0040 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x9, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x9, "4", some 6⟩, [], false⟩,
    ⟨⟨x9, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s944_010_0050 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x10, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x10, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x10, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x10, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x10, "2", some 8⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 11⟩, [], false⟩,
    ⟨⟨x10, "2/c/A", some 12⟩, [], false⟩,
    ⟨⟨x10, "2/c/B", some 13⟩, [], false⟩,
    ⟨⟨x10, "2/c/C", some 14⟩, [], false⟩,
    ⟨⟨x10, "2/c/D", some 15⟩, [], false⟩,
    ⟨⟨x10, "3", some 16⟩, [], false⟩,
    ⟨⟨x10, "4", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s944_010_0060 : Coverage :=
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
    ⟨⟨x11, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x11, "2/i", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s944_010_0070 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x12, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x12, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x12, "1/b", some 4⟩, [], false⟩,
    ⟨⟨x12, "1/b/A", some 5⟩, [], false⟩,
    ⟨⟨x12, "1/b/B", some 6⟩, [], false⟩,
    ⟨⟨x12, "1/b/C", some 7⟩, [], false⟩,
    ⟨⟨x12, "1/c", some 8⟩, [], false⟩,
    ⟨⟨x12, "1/d", some 9⟩, [], false⟩,
    ⟨⟨x12, "1/d/A", some 10⟩, [], false⟩,
    ⟨⟨x12, "1/d/B", some 11⟩, [], false⟩,
    ⟨⟨x12, "1/d/C", some 12⟩, [], false⟩,
    ⟨⟨x12, "2", some 13⟩, [], false⟩,
    ⟨⟨x12, "2/a", some 14⟩, [], false⟩,
    ⟨⟨x12, "2/b", some 15⟩, [], false⟩,
    ⟨⟨x12, "2/c", some 16⟩, [], false⟩,
    ⟨⟨x12, "2/d", some 17⟩, [], false⟩,
    ⟨⟨x12, "2/e", some 18⟩, [], false⟩,
    ⟨⟨x12, "2/f", some 19⟩, [], false⟩,
    ⟨⟨x12, "2/g", some 20⟩, [], false⟩,
    ⟨⟨x12, "3", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s944_010_0080 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x13, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x13, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x13, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x13, "3", some 8⟩, [], false⟩,
    ⟨⟨x13, "3/a", some 9⟩, [], false⟩,
    ⟨⟨x13, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x13, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x13, "3/d", some 12⟩, [], false⟩,
    ⟨⟨x13, "3/e", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s944_010_0090 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x14, "2", some 3⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x14, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x14, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x14, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x14, "2/g", some 10⟩, [], false⟩,
    ⟨⟨x14, "3", some 11⟩, [], false⟩,
    ⟨⟨x14, "4", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s944_020_0000 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x15, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x15, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x15, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x15, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x15, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x15, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x15, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x15, "2/i", some 10⟩, [], false⟩,
    ⟨⟨x15, "2/j", some 11⟩, [], false⟩,
    ⟨⟨x15, "2/k", some 12⟩, [], false⟩,
    ⟨⟨x15, "3", some 13⟩, [], false⟩,
    ⟨⟨x15, "3/a", some 14⟩, [], false⟩,
    ⟨⟨x15, "3/b", some 15⟩, [], false⟩,
    ⟨⟨x15, "3/c", some 16⟩, [], false⟩,
    ⟨⟨x15, "3/c/A", some 17⟩, [], false⟩,
    ⟨⟨x15, "3/c/B", some 18⟩, [], false⟩,
    ⟨⟨x15, "3/c/C", some 19⟩, [], false⟩,
    ⟨⟨x15, "3/c/D", some 20⟩, [], false⟩,
    ⟨⟨x15, "3/c/E", some 21⟩, [], false⟩,
    ⟨⟨x15, "3/c/F", some 22⟩, [], false⟩,
    ⟨⟨x15, "3/c/G", some 23⟩, [], false⟩,
    ⟨⟨x15, "3/c/H", some 24⟩, [], false⟩,
    ⟨⟨x15, "3/c/I", some 25⟩, [], false⟩,
    ⟨⟨x15, "3/c/J", some 26⟩, [], false⟩,
    ⟨⟨x15, "3/d", some 27⟩, [], false⟩,
    ⟨⟨x15, "3/e", some 28⟩, [], false⟩,
    ⟨⟨x15, "3/f", some 29⟩, [], false⟩,
    ⟨⟨x15, "3/g", some 30⟩, [], false⟩,
    ⟨⟨x15, "3/h", some 31⟩, [], false⟩,
    ⟨⟨x15, "3/i", some 32⟩, [], false⟩,
    ⟨⟨x15, "3/j", some 33⟩, [], false⟩,
    ⟨⟨x15, "3/k", some 34⟩, [], false⟩,
    ⟨⟨x15, "3/l", some 35⟩, [], false⟩,
    ⟨⟨x15, "3/m", some 36⟩, [], false⟩,
    ⟨⟨x15, "3/n", some 37⟩, [], false⟩,
    ⟨⟨x15, "3/o", some 38⟩, [], false⟩,
    ⟨⟨x15, "3/p", some 39⟩, [], false⟩,
    ⟨⟨x15, "3/q", some 40⟩, [], false⟩,
    ⟨⟨x15, "4", some 41⟩, [], false⟩,
    ⟨⟨x15, "5", some 42⟩, [], false⟩,
    ⟨⟨x15, "6", some 43⟩, [], false⟩,
    ⟨⟨x15, "7", some 44⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44]⟩

noncomputable def c_s944_020_0010 : Coverage :=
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
    ⟨⟨x16, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x16, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x16, "2", some 11⟩, [], false⟩,
    ⟨⟨x16, "3", some 12⟩, [], false⟩,
    ⟨⟨x16, "4", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s944_020_0020 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s944_020_0030 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x18, "2", some 3⟩, [], false⟩,
    ⟨⟨x18, "3", some 4⟩, [], false⟩,
    ⟨⟨x18, "4", some 5⟩, [], false⟩,
    ⟨⟨x18, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x18, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x18, "4/c", some 8⟩, [], false⟩,
    ⟨⟨x18, "4/d", some 9⟩, [], false⟩,
    ⟨⟨x18, "5", some 10⟩, [], false⟩,
    ⟨⟨x18, "6", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def all : List Coverage := [c_s944_001_0000, c_s944_001_0010, c_s944_001_0020, c_s944_001_0030, c_s944_001_0040, c_s944_010_0000, c_s944_010_0010, c_s944_010_0020, c_s944_010_0030, c_s944_010_0040, c_s944_010_0050, c_s944_010_0060, c_s944_010_0070, c_s944_010_0080, c_s944_010_0090, c_s944_020_0000, c_s944_020_0010, c_s944_020_0020, c_s944_020_0030]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s944_001_0000, c_s944_001_0010, c_s944_001_0020, c_s944_001_0030, c_s944_001_0040, c_s944_010_0000, c_s944_010_0010, c_s944_010_0020, c_s944_010_0030, c_s944_010_0040, c_s944_010_0050, c_s944_010_0060].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s944_010_0070, c_s944_010_0080, c_s944_010_0090, c_s944_020_0000, c_s944_020_0010, c_s944_020_0020, c_s944_020_0030].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T944.N0
