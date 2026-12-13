import UsLaw.Kernel.Norm
import States.OR.Admin.T340.S6

namespace States.OR.Rules.Admin.T340.N17
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T340.«s340-272-0465»
noncomputable abbrev x1 : Sec := States.OR.Admin.T340.«s340-272-0470»
noncomputable abbrev x2 : Sec := States.OR.Admin.T340.«s340-272-0495»
noncomputable abbrev x3 : Sec := States.OR.Admin.T340.«s340-272-0500»
noncomputable abbrev x4 : Sec := States.OR.Admin.T340.«s340-273-0010»
noncomputable abbrev x5 : Sec := States.OR.Admin.T340.«s340-273-0020»
noncomputable abbrev x6 : Sec := States.OR.Admin.T340.«s340-273-0030»
noncomputable abbrev x7 : Sec := States.OR.Admin.T340.«s340-273-0090»
noncomputable abbrev x8 : Sec := States.OR.Admin.T340.«s340-273-0100»
noncomputable abbrev x9 : Sec := States.OR.Admin.T340.«s340-273-0110»
noncomputable abbrev x10 : Sec := States.OR.Admin.T340.«s340-273-0120»
noncomputable abbrev x11 : Sec := States.OR.Admin.T340.«s340-273-0130»
noncomputable abbrev x12 : Sec := States.OR.Admin.T340.«s340-273-0150»
noncomputable abbrev x13 : Sec := States.OR.Admin.T340.«s340-273-0400»
noncomputable abbrev x14 : Sec := States.OR.Admin.T340.«s340-273-0410»
noncomputable abbrev x15 : Sec := States.OR.Admin.T340.«s340-273-0420»
noncomputable abbrev x16 : Sec := States.OR.Admin.T340.«s340-273-0430»
noncomputable abbrev x17 : Sec := States.OR.Admin.T340.«s340-273-0440»
noncomputable abbrev x18 : Sec := States.OR.Admin.T340.«s340-273-0450»
noncomputable abbrev x19 : Sec := States.OR.Admin.T340.«s340-273-0490»
noncomputable abbrev x20 : Sec := States.OR.Admin.T340.«s340-273-0500»
noncomputable abbrev x21 : Sec := States.OR.Admin.T340.«s340-273-0510»
noncomputable abbrev x22 : Sec := States.OR.Admin.T340.«s340-273-0590»
noncomputable abbrev x23 : Sec := States.OR.Admin.T340.«s340-273-0810»
noncomputable abbrev x24 : Sec := States.OR.Admin.T340.«s340-273-0820»
noncomputable abbrev x25 : Sec := States.OR.Admin.T340.«s340-273-0830»
noncomputable abbrev x26 : Sec := States.OR.Admin.T340.«s340-273-0890»
noncomputable abbrev x27 : Sec := States.OR.Admin.T340.«s340-273-0900»
noncomputable abbrev x28 : Sec := States.OR.Admin.T340.«s340-273-0910»
noncomputable abbrev x29 : Sec := States.OR.Admin.T340.«s340-273-0920»
noncomputable abbrev x30 : Sec := States.OR.Admin.T340.«s340-273-0930»
noncomputable abbrev x31 : Sec := States.OR.Admin.T340.«s340-273-0950»
noncomputable abbrev x32 : Sec := States.OR.Admin.T340.«s340-273-0960»
noncomputable abbrev x33 : Sec := States.OR.Admin.T340.«s340-273-0990»
noncomputable abbrev x34 : Sec := States.OR.Admin.T340.«s340-273-8100»
noncomputable abbrev x35 : Sec := States.OR.Admin.T340.«s340-273-8110»
noncomputable abbrev x36 : Sec := States.OR.Admin.T340.«s340-273-8120»
noncomputable abbrev x37 : Sec := States.OR.Admin.T340.«s340-273-9000»
noncomputable abbrev x38 : Sec := States.OR.Admin.T340.«s340-300-0000»
noncomputable abbrev x39 : Sec := States.OR.Admin.T340.«s340-300-0001»
noncomputable abbrev x40 : Sec := States.OR.Admin.T340.«s340-300-0002»
noncomputable abbrev x41 : Sec := States.OR.Admin.T340.«s340-300-0003»
noncomputable abbrev x42 : Sec := States.OR.Admin.T340.«s340-300-0004»
noncomputable abbrev x43 : Sec := States.OR.Admin.T340.«s340-300-0005»
noncomputable abbrev x44 : Sec := States.OR.Admin.T340.«s340-300-0006»
noncomputable abbrev x45 : Sec := States.OR.Admin.T340.«s340-300-0007»

noncomputable def c_s340_272_0465 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x0, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s340_272_0470 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x1, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x1, "3", some 5⟩, [], false⟩,
    ⟨⟨x1, "4", some 6⟩, [], false⟩,
    ⟨⟨x1, "5", some 7⟩, [], false⟩,
    ⟨⟨x1, "5/a", some 8⟩, [], false⟩,
    ⟨⟨x1, "5/a/A", some 9⟩, [], false⟩,
    ⟨⟨x1, "5/a/B", some 10⟩, [], false⟩,
    ⟨⟨x1, "5/a/C", some 11⟩, [], false⟩,
    ⟨⟨x1, "5/a/D", some 12⟩, [], false⟩,
    ⟨⟨x1, "5/a/E", some 13⟩, [], false⟩,
    ⟨⟨x1, "5/a/F", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s340_272_0495 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "2", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/a/A", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/a/B", some 6⟩, [], false⟩,
    ⟨⟨x2, "2/a/C", some 7⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x2, "3", some 10⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x2, "3/a/A", some 12⟩, [], false⟩,
    ⟨⟨x2, "3/a/A/i", some 13⟩, [], false⟩,
    ⟨⟨x2, "3/a/A/ii", some 14⟩, [], false⟩,
    ⟨⟨x2, "3/a/A/iii", some 16⟩, [], false⟩,
    ⟨⟨x2, "3/a/A/iv", some 17⟩, [], false⟩,
    ⟨⟨x2, "3/a/A/v", some 18⟩, [], false⟩,
    ⟨⟨x2, "3/a/A/vi", some 19⟩, [], false⟩,
    ⟨⟨x2, "3/a/A/vii", some 20⟩, [], false⟩,
    ⟨⟨x2, "3/a/A/viii", some 21⟩, [], false⟩,
    ⟨⟨x2, "3/a/B", some 22⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 23⟩, [], false⟩,
    ⟨⟨x2, "4", some 24⟩, [], false⟩,
    ⟨⟨x2, "4/a", some 25⟩, [], false⟩,
    ⟨⟨x2, "4/b", some 26⟩, [], false⟩,
    ⟨⟨x2, "4/c", some 27⟩, [], false⟩,
    ⟨⟨x2, "5", some 28⟩, [], false⟩,
    ⟨⟨x2, "5/a", some 29⟩, [], false⟩,
    ⟨⟨x2, "5/a/A", some 30⟩, [], false⟩,
    ⟨⟨x2, "5/a/B", some 31⟩, [], false⟩,
    ⟨⟨x2, "5/a/C", some 32⟩, [], false⟩,
    ⟨⟨x2, "5/b", some 33⟩, [], false⟩,
    ⟨⟨x2, "5/b/A", some 34⟩, [], false⟩,
    ⟨⟨x2, "5/b/B", some 35⟩, [], false⟩,
    ⟨⟨x2, "5/b/C", some 36⟩, [], false⟩,
    ⟨⟨x2, "5/b/D", some 37⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37]⟩

noncomputable def c_s340_272_0500 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/i", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/ii", some 6⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/iii", some 7⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/iv", some 8⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/v", some 9⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/vi", some 10⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/vii", some 11⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/viii", some 12⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/ix", some 13⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/x", some 14⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/xi", some 15⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/xii", some 16⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/xiii", some 17⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/xiv", some 18⟩, [], false⟩,
    ⟨⟨x3, "2/b/A/xv", some 19⟩, [], false⟩,
    ⟨⟨x3, "2/b/B", some 20⟩, [], false⟩,
    ⟨⟨x3, "2/b/B/i", some 21⟩, [], false⟩,
    ⟨⟨x3, "2/b/B/ii", some 22⟩, [], false⟩,
    ⟨⟨x3, "2/b/B/iii", some 23⟩, [], false⟩,
    ⟨⟨x3, "2/b/B/iv", some 24⟩, [], false⟩,
    ⟨⟨x3, "2/b/B/v", some 25⟩, [], false⟩,
    ⟨⟨x3, "2/b/B/vi", some 26⟩, [], false⟩,
    ⟨⟨x3, "2/b/C", some 27⟩, [], false⟩,
    ⟨⟨x3, "2/b/C/i", some 28⟩, [], false⟩,
    ⟨⟨x3, "2/b/C/ii", some 29⟩, [], false⟩,
    ⟨⟨x3, "2/b/C/iii", some 30⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 31⟩, [], false⟩,
    ⟨⟨x3, "2/d", some 32⟩, [], false⟩,
    ⟨⟨x3, "3", some 33⟩, [], false⟩,
    ⟨⟨x3, "3/a", some 34⟩, [], false⟩,
    ⟨⟨x3, "3/b", some 35⟩, [], false⟩,
    ⟨⟨x3, "3/c", some 36⟩, [], false⟩,
    ⟨⟨x3, "4", some 37⟩, [], false⟩,
    ⟨⟨x3, "4/a", some 38⟩, [], false⟩,
    ⟨⟨x3, "4/b", some 39⟩, [], false⟩,
    ⟨⟨x3, "5", some 40⟩, [], false⟩,
    ⟨⟨x3, "5/a", some 41⟩, [], false⟩,
    ⟨⟨x3, "5/b", some 42⟩, [], false⟩,
    ⟨⟨x3, "5/c", some 43⟩, [], false⟩,
    ⟨⟨x3, "6", some 44⟩, [], false⟩,
    ⟨⟨x3, "6/a", some 45⟩, [], false⟩,
    ⟨⟨x3, "6/b", some 46⟩, [], false⟩,
    ⟨⟨x3, "6/c", some 47⟩, [], false⟩,
    ⟨⟨x3, "6/c/A", some 48⟩, [], false⟩,
    ⟨⟨x3, "6/c/B", some 49⟩, [], false⟩,
    ⟨⟨x3, "6/c/B/i", some 50⟩, [], false⟩,
    ⟨⟨x3, "6/c/B/ii", some 51⟩, [], false⟩,
    ⟨⟨x3, "6/c/B/iii", some 52⟩, [], false⟩,
    ⟨⟨x3, "6/c/B/iv", some 53⟩, [], false⟩,
    ⟨⟨x3, "6/c/B/v", some 54⟩, [], false⟩,
    ⟨⟨x3, "6/c/C", some 55⟩, [], false⟩,
    ⟨⟨x3, "6/d", some 56⟩, [], false⟩,
    ⟨⟨x3, "6/e", some 57⟩, [], false⟩,
    ⟨⟨x3, "6/f", some 58⟩, [], false⟩,
    ⟨⟨x3, "7", some 59⟩, [], false⟩,
    ⟨⟨x3, "7/a", some 60⟩, [], false⟩,
    ⟨⟨x3, "7/b", some 61⟩, [], false⟩,
    ⟨⟨x3, "7/c", some 62⟩, [], false⟩,
    ⟨⟨x3, "7/d", some 63⟩, [], false⟩,
    ⟨⟨x3, "8", some 64⟩, [], false⟩,
    ⟨⟨x3, "8/a", some 65⟩, [], false⟩,
    ⟨⟨x3, "8/a/A", some 66⟩, [], false⟩,
    ⟨⟨x3, "8/a/B", some 67⟩, [], false⟩,
    ⟨⟨x3, "8/a/C", some 68⟩, [], false⟩,
    ⟨⟨x3, "8/a/C/i", some 69⟩, [], false⟩,
    ⟨⟨x3, "8/a/C/ii", some 70⟩, [], false⟩,
    ⟨⟨x3, "8/b", some 71⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71]⟩

noncomputable def c_s340_273_0010 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x4, "3", some 5⟩, [], false⟩,
    ⟨⟨x4, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x4, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x4, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x4, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x4, "3/e", some 10⟩, [], false⟩,
    ⟨⟨x4, "3/f", some 11⟩, [], false⟩,
    ⟨⟨x4, "4", some 12⟩, [], false⟩,
    ⟨⟨x4, "5/a", some 14⟩, [], false⟩,
    ⟨⟨x4, "5/b", some 15⟩, [], false⟩,
    ⟨⟨x4, "5/c", some 16⟩, [], false⟩,
    ⟨⟨x4, "6", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s340_273_0020 : Coverage :=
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
    ⟨⟨x5, "15/a", some 15⟩, [], false⟩,
    ⟨⟨x5, "15/b", some 16⟩, [], false⟩,
    ⟨⟨x5, "16", some 17⟩, [], false⟩,
    ⟨⟨x5, "17", some 18⟩, [], false⟩,
    ⟨⟨x5, "18", some 19⟩, [], false⟩,
    ⟨⟨x5, "19", some 20⟩, [], false⟩,
    ⟨⟨x5, "20", some 21⟩, [], false⟩,
    ⟨⟨x5, "21", some 22⟩, [], false⟩,
    ⟨⟨x5, "22", some 23⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s340_273_0030 : Coverage :=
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
    ⟨⟨x6, "12", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s340_273_0090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "5", some 4⟩, [], false⟩,
    ⟨⟨x7, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s340_273_0100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "4", some 3⟩, [], false⟩,
    ⟨⟨x8, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s340_273_0110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x9, "3/a/A", some 4⟩, [], false⟩,
    ⟨⟨x9, "3/a/B", some 5⟩, [], false⟩,
    ⟨⟨x9, "3/a/C", some 6⟩, [], false⟩,
    ⟨⟨x9, "3/a/D", some 7⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x9, "3/b/A", some 9⟩, [], false⟩,
    ⟨⟨x9, "3/b/B", some 10⟩, [], false⟩,
    ⟨⟨x9, "3/b/B/i", some 11⟩, [], false⟩,
    ⟨⟨x9, "3/b/B/ii", some 12⟩, [], false⟩,
    ⟨⟨x9, "3/b/B/iii", some 13⟩, [], false⟩,
    ⟨⟨x9, "3/b/B/iv", some 14⟩, [], false⟩,
    ⟨⟨x9, "4", some 15⟩, [], false⟩,
    ⟨⟨x9, "4/a", some 16⟩, [], false⟩,
    ⟨⟨x9, "4/b", some 17⟩, [], false⟩,
    ⟨⟨x9, "4/b/A", some 18⟩, [], false⟩,
    ⟨⟨x9, "4/b/B", some 19⟩, [], false⟩,
    ⟨⟨x9, "4/b/B/i", some 20⟩, [], false⟩,
    ⟨⟨x9, "4/b/B/ii", some 21⟩, [], false⟩,
    ⟨⟨x9, "4/b/B/iii", some 22⟩, [], false⟩,
    ⟨⟨x9, "4/b/B/iv", some 23⟩, [], false⟩,
    ⟨⟨x9, "4/b/B/v", some 24⟩, [], false⟩,
    ⟨⟨x9, "5", some 25⟩, [], false⟩,
    ⟨⟨x9, "5/a", some 26⟩, [], false⟩,
    ⟨⟨x9, "5/b", some 27⟩, [], false⟩,
    ⟨⟨x9, "5/b/A", some 28⟩, [], false⟩,
    ⟨⟨x9, "5/b/B", some 29⟩, [], false⟩,
    ⟨⟨x9, "5/b/B/i", some 30⟩, [], false⟩,
    ⟨⟨x9, "5/b/B/ii", some 31⟩, [], false⟩,
    ⟨⟨x9, "5/b/B/iii", some 32⟩, [], false⟩,
    ⟨⟨x9, "5/b/B/iv", some 33⟩, [], false⟩,
    ⟨⟨x9, "5/b/B/v", some 34⟩, [], false⟩,
    ⟨⟨x9, "5/b/B/vi", some 35⟩, [], false⟩,
    ⟨⟨x9, "5/b/B/vii", some 36⟩, [], false⟩,
    ⟨⟨x9, "6", some 37⟩, [], false⟩,
    ⟨⟨x9, "6/a", some 38⟩, [], false⟩,
    ⟨⟨x9, "6/a/A", some 39⟩, [], false⟩,
    ⟨⟨x9, "6/a/B", some 40⟩, [], false⟩,
    ⟨⟨x9, "6/b", some 41⟩, [], false⟩,
    ⟨⟨x9, "6/b/A", some 42⟩, [], false⟩,
    ⟨⟨x9, "6/b/B", some 43⟩, [], false⟩,
    ⟨⟨x9, "6/b/B/i", some 44⟩, [], false⟩,
    ⟨⟨x9, "6/b/B/ii", some 45⟩, [], false⟩,
    ⟨⟨x9, "6/b/B/iii", some 46⟩, [], false⟩,
    ⟨⟨x9, "6/b/B/iv", some 47⟩, [], false⟩,
    ⟨⟨x9, "6/b/B/v", some 48⟩, [], false⟩,
    ⟨⟨x9, "6/b/B/vi", some 49⟩, [], false⟩,
    ⟨⟨x9, "6/b/B/vii", some 50⟩, [], false⟩,
    ⟨⟨x9, "6/b/B/viii", some 51⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51]⟩

noncomputable def c_s340_273_0120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x10, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x10, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x10, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x10, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x10, "1/a/E", some 6⟩, [], false⟩,
    ⟨⟨x10, "1/a/F", some 7⟩, [], false⟩,
    ⟨⟨x10, "1/b", some 8⟩, [], false⟩,
    ⟨⟨x10, "1/c", some 9⟩, [], false⟩,
    ⟨⟨x10, "2", some 10⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x10, "2/a/A", some 12⟩, [], false⟩,
    ⟨⟨x10, "2/a/B", some 13⟩, [], false⟩,
    ⟨⟨x10, "2/a/C", some 14⟩, [], false⟩,
    ⟨⟨x10, "2/a/D", some 15⟩, [], false⟩,
    ⟨⟨x10, "2/a/E", some 16⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 17⟩, [], false⟩,
    ⟨⟨x10, "2/b/A", some 18⟩, [], false⟩,
    ⟨⟨x10, "2/b/B", some 19⟩, [], false⟩,
    ⟨⟨x10, "2/b/C", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s340_273_0130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x11, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x11, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x11, "1/b", some 4⟩, [], false⟩,
    ⟨⟨x11, "1/c", some 5⟩, [], false⟩,
    ⟨⟨x11, "1/c/A", some 6⟩, [], false⟩,
    ⟨⟨x11, "1/c/A/i", some 7⟩, [], false⟩,
    ⟨⟨x11, "1/c/A/ii", some 8⟩, [], false⟩,
    ⟨⟨x11, "1/c/B", some 9⟩, [], false⟩,
    ⟨⟨x11, "1/c/C", some 10⟩, [], false⟩,
    ⟨⟨x11, "1/c/D", some 11⟩, [], false⟩,
    ⟨⟨x11, "1/d", some 12⟩, [], false⟩,
    ⟨⟨x11, "1/e", some 13⟩, [], false⟩,
    ⟨⟨x11, "1/f", some 14⟩, [], false⟩,
    ⟨⟨x11, "1/f/A", some 15⟩, [], false⟩,
    ⟨⟨x11, "1/f/B", some 16⟩, [], false⟩,
    ⟨⟨x11, "1/f/C", some 17⟩, [], false⟩,
    ⟨⟨x11, "2", some 18⟩, [], false⟩,
    ⟨⟨x11, "2/a", some 19⟩, [], false⟩,
    ⟨⟨x11, "2/a/A", some 20⟩, [], false⟩,
    ⟨⟨x11, "2/a/B", some 21⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 22⟩, [], false⟩,
    ⟨⟨x11, "2/c", some 23⟩, [], false⟩,
    ⟨⟨x11, "2/c/A", some 24⟩, [], false⟩,
    ⟨⟨x11, "2/c/A/i", some 25⟩, [], false⟩,
    ⟨⟨x11, "2/c/A/ii", some 26⟩, [], false⟩,
    ⟨⟨x11, "2/c/B", some 27⟩, [], false⟩,
    ⟨⟨x11, "2/c/C", some 28⟩, [], false⟩,
    ⟨⟨x11, "2/d", some 29⟩, [], false⟩,
    ⟨⟨x11, "2/e", some 30⟩, [], false⟩,
    ⟨⟨x11, "2/f", some 31⟩, [], false⟩,
    ⟨⟨x11, "2/f/A", some 32⟩, [], false⟩,
    ⟨⟨x11, "2/f/B", some 33⟩, [], false⟩,
    ⟨⟨x11, "2/f/C", some 34⟩, [], false⟩,
    ⟨⟨x11, "3", some 35⟩, [], false⟩,
    ⟨⟨x11, "3/a", some 36⟩, [], false⟩,
    ⟨⟨x11, "3/a/A", some 37⟩, [], false⟩,
    ⟨⟨x11, "3/a/B", some 38⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 39⟩, [], false⟩,
    ⟨⟨x11, "3/c", some 40⟩, [], false⟩,
    ⟨⟨x11, "3/c/A", some 41⟩, [], false⟩,
    ⟨⟨x11, "3/c/A/i", some 42⟩, [], false⟩,
    ⟨⟨x11, "3/c/A/ii", some 43⟩, [], false⟩,
    ⟨⟨x11, "3/c/B", some 44⟩, [], false⟩,
    ⟨⟨x11, "3/c/C", some 45⟩, [], false⟩,
    ⟨⟨x11, "3/d", some 46⟩, [], false⟩,
    ⟨⟨x11, "3/e", some 47⟩, [], false⟩,
    ⟨⟨x11, "3/f", some 48⟩, [], false⟩,
    ⟨⟨x11, "3/f/A", some 49⟩, [], false⟩,
    ⟨⟨x11, "3/f/B", some 50⟩, [], false⟩,
    ⟨⟨x11, "3/f/C", some 51⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51]⟩

noncomputable def c_s340_273_0150 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x12, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x12, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x12, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x12, "1/b", some 5⟩, [], false⟩,
    ⟨⟨x12, "1/b/A", some 6⟩, [], false⟩,
    ⟨⟨x12, "1/b/B", some 7⟩, [], false⟩,
    ⟨⟨x12, "1/b/C", some 8⟩, [], false⟩,
    ⟨⟨x12, "1/c", some 9⟩, [], false⟩,
    ⟨⟨x12, "2", some 10⟩, [], false⟩,
    ⟨⟨x12, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x12, "2/a/A", some 12⟩, [], false⟩,
    ⟨⟨x12, "2/a/B", some 13⟩, [], false⟩,
    ⟨⟨x12, "2/b", some 14⟩, [], false⟩,
    ⟨⟨x12, "2/b/A", some 15⟩, [], false⟩,
    ⟨⟨x12, "2/b/B", some 16⟩, [], false⟩,
    ⟨⟨x12, "2/b/C", some 17⟩, [], false⟩,
    ⟨⟨x12, "2/b/C/i", some 18⟩, [], false⟩,
    ⟨⟨x12, "2/b/C/ii", some 19⟩, [], false⟩,
    ⟨⟨x12, "2/b/C/iii", some 20⟩, [], false⟩,
    ⟨⟨x12, "2/b/D", some 21⟩, [], false⟩,
    ⟨⟨x12, "2/c", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s340_273_0400 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s340_273_0410 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x14, "3", some 4⟩, [], false⟩,
    ⟨⟨x14, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x14, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x14, "4", some 7⟩, [], false⟩,
    ⟨⟨x14, "5", some 8⟩, [], false⟩,
    ⟨⟨x14, "6", some 9⟩, [], false⟩,
    ⟨⟨x14, "6/a", some 10⟩, [], false⟩,
    ⟨⟨x14, "6/b", some 11⟩, [], false⟩,
    ⟨⟨x14, "6/c", some 12⟩, [], false⟩,
    ⟨⟨x14, "6/d", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s340_273_0420 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩,
    ⟨⟨x15, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x15, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x15, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x15, "4", some 6⟩, [], false⟩,
    ⟨⟨x15, "4/a", some 7⟩, [], false⟩,
    ⟨⟨x15, "4/b", some 8⟩, [], false⟩,
    ⟨⟨x15, "4/b/A", some 9⟩, [], false⟩,
    ⟨⟨x15, "4/b/B", some 10⟩, [], false⟩,
    ⟨⟨x15, "4/b/C", some 11⟩, [], false⟩,
    ⟨⟨x15, "4/b/C/i", some 12⟩, [], false⟩,
    ⟨⟨x15, "4/b/C/ii/I", some 14⟩, [], false⟩,
    ⟨⟨x15, "4/b/C/ii/II", some 15⟩, [], false⟩,
    ⟨⟨x15, "4/b/C/iii/I", some 17⟩, [], false⟩,
    ⟨⟨x15, "4/b/C/iii/II", some 18⟩, [], false⟩,
    ⟨⟨x15, "4/b/C/iv", some 19⟩, [], false⟩,
    ⟨⟨x15, "4/b/C/v", some 20⟩, [], false⟩,
    ⟨⟨x15, "4/b/C/vi", some 21⟩, [], false⟩,
    ⟨⟨x15, "4/b/D", some 22⟩, [], false⟩,
    ⟨⟨x15, "4/b/E", some 23⟩, [], false⟩,
    ⟨⟨x15, "5", some 24⟩, [], false⟩,
    ⟨⟨x15, "5/a", some 25⟩, [], false⟩,
    ⟨⟨x15, "5/b", some 26⟩, [], false⟩,
    ⟨⟨x15, "5/b/A", some 27⟩, [], false⟩,
    ⟨⟨x15, "5/b/B", some 28⟩, [], false⟩,
    ⟨⟨x15, "5/b/C", some 29⟩, [], false⟩,
    ⟨⟨x15, "6", some 30⟩, [], false⟩,
    ⟨⟨x15, "6/a", some 31⟩, [], false⟩,
    ⟨⟨x15, "6/b", some 32⟩, [], false⟩,
    ⟨⟨x15, "6/c", some 33⟩, [], false⟩,
    ⟨⟨x15, "6/c/A", some 36⟩, [], false⟩,
    ⟨⟨x15, "6/c/A/i", some 37⟩, [], false⟩,
    ⟨⟨x15, "6/c/A/ii", some 38⟩, [], false⟩,
    ⟨⟨x15, "6/c/B", some 39⟩, [], false⟩,
    ⟨⟨x15, "6/c/C", some 40⟩, [], false⟩,
    ⟨⟨x15, "6/c/D", some 41⟩, [], false⟩,
    ⟨⟨x15, "6/d", some 42⟩, [], false⟩,
    ⟨⟨x15, "6/e", some 43⟩, [], false⟩,
    ⟨⟨x15, "6/e/A", some 44⟩, [], false⟩,
    ⟨⟨x15, "6/e/B", some 45⟩, [], false⟩,
    ⟨⟨x15, "7", some 46⟩, [], false⟩,
    ⟨⟨x15, "8", some 47⟩, [], false⟩,
    ⟨⟨x15, "9", some 48⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48]⟩

noncomputable def c_s340_273_0430 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x16, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x16, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x16, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x16, "2", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s340_273_0440 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s340_273_0450 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "4", some 3⟩, [], false⟩,
    ⟨⟨x18, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x18, "4/a/A", some 5⟩, [], false⟩,
    ⟨⟨x18, "4/a/B", some 6⟩, [], false⟩,
    ⟨⟨x18, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x18, "4/b/A", some 8⟩, [], false⟩,
    ⟨⟨x18, "4/b/B", some 9⟩, [], false⟩,
    ⟨⟨x18, "4/b/C", some 10⟩, [], false⟩,
    ⟨⟨x18, "4/b/D", some 11⟩, [], false⟩,
    ⟨⟨x18, "4/b/E", some 12⟩, [], false⟩,
    ⟨⟨x18, "4/b/F", some 13⟩, [], false⟩,
    ⟨⟨x18, "4/b/G", some 14⟩, [], false⟩,
    ⟨⟨x18, "5", some 15⟩, [], false⟩,
    ⟨⟨x18, "6", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s340_273_0490 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x19, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 5⟩, [], false⟩,
    ⟨⟨x19, "2", some 6⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x19, "3", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s340_273_0500 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩,
    ⟨⟨x20, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x20, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x20, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x20, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x20, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x20, "3/f", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s340_273_0510 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x21, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x21, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x21, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x21, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x21, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x21, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x21, "1/c/E", some 8⟩, [], false⟩,
    ⟨⟨x21, "1/c/E/i", some 9⟩, [], false⟩,
    ⟨⟨x21, "1/c/E/ii", some 10⟩, [], false⟩,
    ⟨⟨x21, "1/c/E/iii", some 11⟩, [], false⟩,
    ⟨⟨x21, "1/c/F", some 12⟩, [], false⟩,
    ⟨⟨x21, "1/c/F/i", some 13⟩, [], false⟩,
    ⟨⟨x21, "1/c/F/iii", some 15⟩, [], false⟩,
    ⟨⟨x21, "2", some 16⟩, [], false⟩,
    ⟨⟨x21, "3", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17]⟩

noncomputable def c_s340_273_0590 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x22, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x22, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x22, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x22, "2", some 6⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x22, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x22, "2/e", some 11⟩, [], false⟩,
    ⟨⟨x22, "3", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s340_273_0810 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "2", some 3⟩, [], false⟩,
    ⟨⟨x23, "3", some 4⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x23, "3/a/A", some 6⟩, [], false⟩,
    ⟨⟨x23, "3/a/B", some 7⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x23, "3/d", some 10⟩, [], false⟩,
    ⟨⟨x23, "3/e", some 11⟩, [], false⟩,
    ⟨⟨x23, "4/a", some 13⟩, [], false⟩,
    ⟨⟨x23, "4/b", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14]⟩

noncomputable def c_s340_273_0820 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "3", some 2⟩, [], false⟩,
    ⟨⟨x24, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x24, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x24, "4", some 5⟩, [], false⟩,
    ⟨⟨x24, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s340_273_0830 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x25, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x25, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x25, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s340_273_0890 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x26, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x26, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x26, "2", some 5⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x26, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s340_273_0900 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x27, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x27, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x27, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x27, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x27, "2", some 6⟩, [], false⟩,
    ⟨⟨x27, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x27, "2/a/A", some 8⟩, [], false⟩,
    ⟨⟨x27, "2/a/B", some 9⟩, [], false⟩,
    ⟨⟨x27, "2/a/C", some 10⟩, [], false⟩,
    ⟨⟨x27, "2/a/D", some 11⟩, [], false⟩,
    ⟨⟨x27, "2/b", some 12⟩, [], false⟩,
    ⟨⟨x27, "3", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s340_273_0910 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x28, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x28, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x28, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x28, "2", some 6⟩, [], false⟩,
    ⟨⟨x28, "3", some 7⟩, [], false⟩,
    ⟨⟨x28, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x28, "3/a/A", some 9⟩, [], false⟩,
    ⟨⟨x28, "3/a/B", some 10⟩, [], false⟩,
    ⟨⟨x28, "3/a/C", some 11⟩, [], false⟩,
    ⟨⟨x28, "3/a/D", some 12⟩, [], false⟩,
    ⟨⟨x28, "3/a/E", some 13⟩, [], false⟩,
    ⟨⟨x28, "3/a/F", some 14⟩, [], false⟩,
    ⟨⟨x28, "3/a/G", some 15⟩, [], false⟩,
    ⟨⟨x28, "3/a/H", some 16⟩, [], false⟩,
    ⟨⟨x28, "3/a/I", some 17⟩, [], false⟩,
    ⟨⟨x28, "3/b", some 18⟩, [], false⟩,
    ⟨⟨x28, "3/b/A", some 19⟩, [], false⟩,
    ⟨⟨x28, "3/b/B", some 20⟩, [], false⟩,
    ⟨⟨x28, "3/b/C", some 21⟩, [], false⟩,
    ⟨⟨x28, "3/b/D", some 22⟩, [], false⟩,
    ⟨⟨x28, "3/b/E", some 23⟩, [], false⟩,
    ⟨⟨x28, "3/b/F", some 24⟩, [], false⟩,
    ⟨⟨x28, "3/b/G", some 25⟩, [], false⟩,
    ⟨⟨x28, "3/c", some 26⟩, [], false⟩,
    ⟨⟨x28, "3/d", some 27⟩, [], false⟩,
    ⟨⟨x28, "3/d/A", some 28⟩, [], false⟩,
    ⟨⟨x28, "3/d/B", some 29⟩, [], false⟩,
    ⟨⟨x28, "3/e", some 30⟩, [], false⟩,
    ⟨⟨x28, "3/f", some 31⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s340_273_0920 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x29, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x29, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x29, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x29, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x29, "1/c/D", some 7⟩, [], false⟩,
    ⟨⟨x29, "1/c/E", some 8⟩, [], false⟩,
    ⟨⟨x29, "1/c/F", some 9⟩, [], false⟩,
    ⟨⟨x29, "1/d", some 10⟩, [], false⟩,
    ⟨⟨x29, "2", some 11⟩, [], false⟩,
    ⟨⟨x29, "2/a", some 12⟩, [], false⟩,
    ⟨⟨x29, "2/b", some 13⟩, [], false⟩,
    ⟨⟨x29, "2/c", some 14⟩, [], false⟩,
    ⟨⟨x29, "2/d", some 15⟩, [], false⟩,
    ⟨⟨x29, "2/e", some 16⟩, [], false⟩,
    ⟨⟨x29, "2/f", some 17⟩, [], false⟩,
    ⟨⟨x29, "3", some 18⟩, [], false⟩,
    ⟨⟨x29, "3/a", some 19⟩, [], false⟩,
    ⟨⟨x29, "3/b", some 20⟩, [], false⟩,
    ⟨⟨x29, "3/c", some 21⟩, [], false⟩,
    ⟨⟨x29, "4", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s340_273_0930 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x30, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x30, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x30, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x30, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x30, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x30, "1/b/E", some 7⟩, [], false⟩,
    ⟨⟨x30, "1/c", some 8⟩, [], false⟩,
    ⟨⟨x30, "2", some 9⟩, [], false⟩,
    ⟨⟨x30, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x30, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x30, "3", some 12⟩, [], false⟩,
    ⟨⟨x30, "4", some 13⟩, [], false⟩,
    ⟨⟨x30, "4/a", some 14⟩, [], false⟩,
    ⟨⟨x30, "4/b", some 15⟩, [], false⟩,
    ⟨⟨x30, "4/b/A", some 16⟩, [], false⟩,
    ⟨⟨x30, "4/b/B", some 17⟩, [], false⟩,
    ⟨⟨x30, "4/b/C", some 18⟩, [], false⟩,
    ⟨⟨x30, "4/b/D", some 19⟩, [], false⟩,
    ⟨⟨x30, "4/b/E", some 20⟩, [], false⟩,
    ⟨⟨x30, "4/b/F", some 21⟩, [], false⟩,
    ⟨⟨x30, "4/b/G", some 22⟩, [], false⟩,
    ⟨⟨x30, "4/b/H", some 23⟩, [], false⟩,
    ⟨⟨x30, "4/b/H/i", some 24⟩, [], false⟩,
    ⟨⟨x30, "4/b/H/ii", some 25⟩, [], false⟩,
    ⟨⟨x30, "4/c", some 26⟩, [], false⟩,
    ⟨⟨x30, "4/d", some 27⟩, [], false⟩,
    ⟨⟨x30, "4/d/A", some 28⟩, [], false⟩,
    ⟨⟨x30, "4/d/B", some 29⟩, [], false⟩,
    ⟨⟨x30, "4/d/C", some 30⟩, [], false⟩,
    ⟨⟨x30, "4/d/D", some 31⟩, [], false⟩,
    ⟨⟨x30, "5", some 32⟩, [], false⟩,
    ⟨⟨x30, "5/a", some 33⟩, [], false⟩,
    ⟨⟨x30, "5/a/A", some 34⟩, [], false⟩,
    ⟨⟨x30, "5/a/B", some 35⟩, [], false⟩,
    ⟨⟨x30, "5/a/C", some 36⟩, [], false⟩,
    ⟨⟨x30, "5/a/D", some 37⟩, [], false⟩,
    ⟨⟨x30, "5/a/D/i", some 38⟩, [], false⟩,
    ⟨⟨x30, "5/a/D/ii", some 39⟩, [], false⟩,
    ⟨⟨x30, "5/a/E", some 40⟩, [], false⟩,
    ⟨⟨x30, "5/a/F", some 41⟩, [], false⟩,
    ⟨⟨x30, "5/b", some 42⟩, [], false⟩,
    ⟨⟨x30, "5/b/A", some 43⟩, [], false⟩,
    ⟨⟨x30, "5/b/B", some 44⟩, [], false⟩,
    ⟨⟨x30, "5/b/C", some 45⟩, [], false⟩,
    ⟨⟨x30, "5/c", some 46⟩, [], false⟩,
    ⟨⟨x30, "6", some 47⟩, [], false⟩,
    ⟨⟨x30, "7", some 48⟩, [], false⟩,
    ⟨⟨x30, "7/a", some 49⟩, [], false⟩,
    ⟨⟨x30, "7/b", some 50⟩, [], false⟩,
    ⟨⟨x30, "7/c", some 51⟩, [], false⟩,
    ⟨⟨x30, "7/d", some 52⟩, [], false⟩,
    ⟨⟨x30, "7/e", some 53⟩, [], false⟩,
    ⟨⟨x30, "8", some 54⟩, [], false⟩,
    ⟨⟨x30, "9", some 55⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55]⟩

noncomputable def c_s340_273_0950 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x31, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x31, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x31, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x31, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x31, "1/e/A", some 6⟩, [], false⟩,
    ⟨⟨x31, "1/e/B", some 7⟩, [], false⟩,
    ⟨⟨x31, "1/e/C", some 8⟩, [], false⟩,
    ⟨⟨x31, "2", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s340_273_0960 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x32, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x32, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x32, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x32, "1/b", some 5⟩, [], false⟩,
    ⟨⟨x32, "2", some 6⟩, [], false⟩,
    ⟨⟨x32, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x32, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x32, "2/b/A", some 9⟩, [], false⟩,
    ⟨⟨x32, "2/b/B", some 10⟩, [], false⟩,
    ⟨⟨x32, "2/b/C", some 11⟩, [], false⟩,
    ⟨⟨x32, "2/b/D", some 12⟩, [], false⟩,
    ⟨⟨x32, "2/c", some 13⟩, [], false⟩,
    ⟨⟨x32, "2/d", some 14⟩, [], false⟩,
    ⟨⟨x32, "2/e", some 15⟩, [], false⟩,
    ⟨⟨x32, "3", some 16⟩, [], false⟩,
    ⟨⟨x32, "4", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s340_273_0990 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x33, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x33, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x33, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x33, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x33, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x33, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x33, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x33, "2", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s340_273_8100 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x34, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x34, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x34, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x34, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x34, "1/a/E", some 6⟩, [], false⟩,
    ⟨⟨x34, "1/a/F", some 7⟩, [], false⟩,
    ⟨⟨x34, "1/b", some 8⟩, [], false⟩,
    ⟨⟨x34, "2", some 9⟩, [], false⟩,
    ⟨⟨x34, "3", some 10⟩, [], false⟩,
    ⟨⟨x34, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x34, "3/a/A", some 12⟩, [], false⟩,
    ⟨⟨x34, "3/a/A/i", some 13⟩, [], false⟩,
    ⟨⟨x34, "3/a/A/ii", some 14⟩, [], false⟩,
    ⟨⟨x34, "3/a/A/iii", some 15⟩, [], false⟩,
    ⟨⟨x34, "3/a/A/iv", some 16⟩, [], false⟩,
    ⟨⟨x34, "3/a/B", some 17⟩, [], false⟩,
    ⟨⟨x34, "3/a/C", some 18⟩, [], false⟩,
    ⟨⟨x34, "3/a/D", some 19⟩, [], false⟩,
    ⟨⟨x34, "3/a/E", some 20⟩, [], false⟩,
    ⟨⟨x34, "3/b", some 21⟩, [], false⟩,
    ⟨⟨x34, "4", some 22⟩, [], false⟩,
    ⟨⟨x34, "5", some 23⟩, [], false⟩,
    ⟨⟨x34, "6", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s340_273_8110 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s340_273_8120 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s340_273_9000 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "2", some 1⟩, [], false⟩,
    ⟨⟨x37, "3", some 2⟩, [], false⟩,
    ⟨⟨x37, "4", some 3⟩, [], false⟩,
    ⟨⟨x37, "5", some 4⟩, [], false⟩,
    ⟨⟨x37, "6", some 5⟩, [], false⟩,
    ⟨⟨x37, "7", some 6⟩, [], false⟩,
    ⟨⟨x37, "8", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s340_300_0000 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s340_300_0001 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x39, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x39, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x39, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x39, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x39, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x39, "2", some 9⟩, [], false⟩,
    ⟨⟨x39, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x39, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x39, "2/b/A", some 12⟩, [], false⟩,
    ⟨⟨x39, "2/b/B", some 13⟩, [], false⟩,
    ⟨⟨x39, "2/c", some 14⟩, [], false⟩,
    ⟨⟨x39, "2/d", some 15⟩, [], false⟩,
    ⟨⟨x39, "2/e", some 16⟩, [], false⟩,
    ⟨⟨x39, "2/f", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s340_300_0002 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩,
    ⟨⟨x40, "3", some 2⟩, [], false⟩,
    ⟨⟨x40, "4", some 3⟩, [], false⟩,
    ⟨⟨x40, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x40, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x40, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x40, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x40, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x40, "4/f", some 9⟩, [], false⟩,
    ⟨⟨x40, "4/g", some 10⟩, [], false⟩,
    ⟨⟨x40, "4/h", some 11⟩, [], false⟩,
    ⟨⟨x40, "5", some 12⟩, [], false⟩,
    ⟨⟨x40, "6", some 13⟩, [], false⟩,
    ⟨⟨x40, "7", some 14⟩, [], false⟩,
    ⟨⟨x40, "8", some 15⟩, [], false⟩,
    ⟨⟨x40, "9", some 16⟩, [], false⟩,
    ⟨⟨x40, "10", some 17⟩, [], false⟩,
    ⟨⟨x40, "11", some 18⟩, [], false⟩,
    ⟨⟨x40, "12", some 19⟩, [], false⟩,
    ⟨⟨x40, "13", some 20⟩, [], false⟩,
    ⟨⟨x40, "14", some 21⟩, [], false⟩,
    ⟨⟨x40, "15", some 22⟩, [], false⟩,
    ⟨⟨x40, "16", some 23⟩, [], false⟩,
    ⟨⟨x40, "17", some 24⟩, [], false⟩,
    ⟨⟨x40, "19", some 25⟩, [], false⟩,
    ⟨⟨x40, "20", some 26⟩, [], false⟩,
    ⟨⟨x40, "21", some 27⟩, [], false⟩,
    ⟨⟨x40, "22", some 28⟩, [], false⟩,
    ⟨⟨x40, "23", some 29⟩, [], false⟩,
    ⟨⟨x40, "24", some 30⟩, [], false⟩,
    ⟨⟨x40, "25", some 31⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s340_300_0003 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x41, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x41, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x41, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x41, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x41, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x41, "1/f/A", some 7⟩, [], false⟩,
    ⟨⟨x41, "1/f/B", some 8⟩, [], false⟩,
    ⟨⟨x41, "1/f/C", some 9⟩, [], false⟩,
    ⟨⟨x41, "1/f/D", some 10⟩, [], false⟩,
    ⟨⟨x41, "1/f/E", some 11⟩, [], false⟩,
    ⟨⟨x41, "1/f/F", some 12⟩, [], false⟩,
    ⟨⟨x41, "1/f/G", some 13⟩, [], false⟩,
    ⟨⟨x41, "1/g", some 14⟩, [], false⟩,
    ⟨⟨x41, "1/h", some 15⟩, [], false⟩,
    ⟨⟨x41, "1/i", some 16⟩, [], false⟩,
    ⟨⟨x41, "1/j", some 17⟩, [], false⟩,
    ⟨⟨x41, "1/k", some 18⟩, [], false⟩,
    ⟨⟨x41, "2", some 19⟩, [], false⟩,
    ⟨⟨x41, "2/a", some 20⟩, [], false⟩,
    ⟨⟨x41, "2/b", some 21⟩, [], false⟩,
    ⟨⟨x41, "2/c", some 22⟩, [], false⟩,
    ⟨⟨x41, "3", some 23⟩, [], false⟩,
    ⟨⟨x41, "3/a", some 24⟩, [], false⟩,
    ⟨⟨x41, "3/b", some 25⟩, [], false⟩,
    ⟨⟨x41, "3/b/A", some 26⟩, [], false⟩,
    ⟨⟨x41, "3/b/B", some 27⟩, [], false⟩,
    ⟨⟨x41, "3/c", some 28⟩, [], false⟩,
    ⟨⟨x41, "4", some 29⟩, [], false⟩,
    ⟨⟨x41, "5", some 32⟩, [], false⟩,
    ⟨⟨x41, "6", some 33⟩, [], false⟩,
    ⟨⟨x41, "6/a", some 34⟩, [], false⟩,
    ⟨⟨x41, "6/a/A", some 35⟩, [], false⟩,
    ⟨⟨x41, "6/a/A/i", some 36⟩, [], false⟩,
    ⟨⟨x41, "6/a/A/ii", some 37⟩, [], false⟩,
    ⟨⟨x41, "6/a/A/iii", some 38⟩, [], false⟩,
    ⟨⟨x41, "6/a/A/v", some 39⟩, [], false⟩,
    ⟨⟨x41, "6/a/B", some 40⟩, [], false⟩,
    ⟨⟨x41, "6/a/B/i", some 41⟩, [], false⟩,
    ⟨⟨x41, "6/a/B/ii", some 42⟩, [], false⟩,
    ⟨⟨x41, "6/a/B/iii", some 43⟩, [], false⟩,
    ⟨⟨x41, "6/a/C", some 44⟩, [], false⟩,
    ⟨⟨x41, "6/b", some 45⟩, [], false⟩,
    ⟨⟨x41, "6/c", some 46⟩, [], false⟩,
    ⟨⟨x41, "6/c/A", some 47⟩, [], false⟩,
    ⟨⟨x41, "6/c/B", some 48⟩, [], false⟩,
    ⟨⟨x41, "6/c/C", some 49⟩, [], false⟩,
    ⟨⟨x41, "7", some 50⟩, [], false⟩,
    ⟨⟨x41, "8", some 51⟩, [], false⟩,
    ⟨⟨x41, "8/a", some 52⟩, [], false⟩,
    ⟨⟨x41, "8/b", some 53⟩, [], false⟩,
    ⟨⟨x41, "9", some 54⟩, [], false⟩,
    ⟨⟨x41, "9/a", some 55⟩, [], false⟩,
    ⟨⟨x41, "9/b", some 56⟩, [], false⟩,
    ⟨⟨x41, "10", some 57⟩, [], false⟩,
    ⟨⟨x41, "11", some 58⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58]⟩

noncomputable def c_s340_300_0004 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], false⟩,
    ⟨⟨x42, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x42, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x42, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x42, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x42, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x42, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x42, "2", some 7⟩, [], false⟩,
    ⟨⟨x42, "2/a", some 8⟩, [], false⟩,
    ⟨⟨x42, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x42, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x42, "2/d", some 11⟩, [], false⟩,
    ⟨⟨x42, "2/e", some 12⟩, [], false⟩,
    ⟨⟨x42, "2/f", some 13⟩, [], false⟩,
    ⟨⟨x42, "2/g", some 14⟩, [], false⟩,
    ⟨⟨x42, "2/g/A", some 15⟩, [], false⟩,
    ⟨⟨x42, "2/g/B", some 16⟩, [], false⟩,
    ⟨⟨x42, "2/g/C", some 17⟩, [], false⟩,
    ⟨⟨x42, "2/g/C/i", some 18⟩, [], false⟩,
    ⟨⟨x42, "2/g/C/ii", some 19⟩, [], false⟩,
    ⟨⟨x42, "2/h", some 20⟩, [], false⟩,
    ⟨⟨x42, "3", some 21⟩, [], false⟩,
    ⟨⟨x42, "4", some 22⟩, [], false⟩,
    ⟨⟨x42, "5", some 23⟩, [], false⟩,
    ⟨⟨x42, "6", some 24⟩, [], false⟩,
    ⟨⟨x42, "7", some 25⟩, [], false⟩,
    ⟨⟨x42, "8", some 26⟩, [], false⟩,
    ⟨⟨x42, "9", some 27⟩, [], false⟩,
    ⟨⟨x42, "10", some 28⟩, [], false⟩,
    ⟨⟨x42, "10/a", some 29⟩, [], false⟩,
    ⟨⟨x42, "10/b", some 30⟩, [], false⟩,
    ⟨⟨x42, "11", some 31⟩, [], false⟩,
    ⟨⟨x42, "11/a", some 32⟩, [], false⟩,
    ⟨⟨x42, "11/b", some 33⟩, [], false⟩,
    ⟨⟨x42, "12", some 34⟩, [], false⟩,
    ⟨⟨x42, "12/a", some 35⟩, [], false⟩,
    ⟨⟨x42, "12/a/A", some 36⟩, [], false⟩,
    ⟨⟨x42, "12/a/B", some 37⟩, [], false⟩,
    ⟨⟨x42, "12/b", some 38⟩, [], false⟩,
    ⟨⟨x42, "13", some 39⟩, [], false⟩,
    ⟨⟨x42, "14", some 40⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s340_300_0005 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], false⟩,
    ⟨⟨x43, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x43, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x43, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x43, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x43, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x43, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x43, "2", some 7⟩, [], false⟩,
    ⟨⟨x43, "3", some 8⟩, [], false⟩,
    ⟨⟨x43, "3/a", some 9⟩, [], false⟩,
    ⟨⟨x43, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x43, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x43, "4", some 12⟩, [], false⟩,
    ⟨⟨x43, "4/a", some 13⟩, [], false⟩,
    ⟨⟨x43, "4/b", some 14⟩, [], false⟩,
    ⟨⟨x43, "5", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s340_300_0006 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [], false⟩,
    ⟨⟨x44, "2", some 1⟩, [], false⟩,
    ⟨⟨x44, "3", some 2⟩, [], false⟩,
    ⟨⟨x44, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x44, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x44, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x44, "4", some 6⟩, [], false⟩,
    ⟨⟨x44, "5", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s340_300_0007 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [], false⟩,
    ⟨⟨x45, "2", some 1⟩, [], false⟩,
    ⟨⟨x45, "3", some 2⟩, [], false⟩,
    ⟨⟨x45, "4", some 3⟩, [], false⟩,
    ⟨⟨x45, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x45, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x45, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x45, "5", some 7⟩, [], false⟩,
    ⟨⟨x45, "5/a", some 8⟩, [], false⟩,
    ⟨⟨x45, "5/b", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def all : List Coverage := [c_s340_272_0465, c_s340_272_0470, c_s340_272_0495, c_s340_272_0500, c_s340_273_0010, c_s340_273_0020, c_s340_273_0030, c_s340_273_0090, c_s340_273_0100, c_s340_273_0110, c_s340_273_0120, c_s340_273_0130, c_s340_273_0150, c_s340_273_0400, c_s340_273_0410, c_s340_273_0420, c_s340_273_0430, c_s340_273_0440, c_s340_273_0450, c_s340_273_0490, c_s340_273_0500, c_s340_273_0510, c_s340_273_0590, c_s340_273_0810, c_s340_273_0820, c_s340_273_0830, c_s340_273_0890, c_s340_273_0900, c_s340_273_0910, c_s340_273_0920, c_s340_273_0930, c_s340_273_0950, c_s340_273_0960, c_s340_273_0990, c_s340_273_8100, c_s340_273_8110, c_s340_273_8120, c_s340_273_9000, c_s340_300_0000, c_s340_300_0001, c_s340_300_0002, c_s340_300_0003, c_s340_300_0004, c_s340_300_0005, c_s340_300_0006, c_s340_300_0007]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s340_272_0465, c_s340_272_0470, c_s340_272_0495, c_s340_272_0500, c_s340_273_0010, c_s340_273_0020, c_s340_273_0030, c_s340_273_0090, c_s340_273_0100, c_s340_273_0110, c_s340_273_0120, c_s340_273_0130].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s340_273_0150, c_s340_273_0400, c_s340_273_0410, c_s340_273_0420, c_s340_273_0430, c_s340_273_0440, c_s340_273_0450, c_s340_273_0490, c_s340_273_0500, c_s340_273_0510, c_s340_273_0590, c_s340_273_0810, c_s340_273_0820, c_s340_273_0830, c_s340_273_0890, c_s340_273_0900, c_s340_273_0910, c_s340_273_0920, c_s340_273_0930].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s340_273_0950, c_s340_273_0960, c_s340_273_0990, c_s340_273_8100, c_s340_273_8110, c_s340_273_8120, c_s340_273_9000, c_s340_300_0000, c_s340_300_0001, c_s340_300_0002, c_s340_300_0003, c_s340_300_0004, c_s340_300_0005, c_s340_300_0006, c_s340_300_0007].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T340.N17
