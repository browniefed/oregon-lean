import UsLaw.Kernel.Norm
import States.OR.Admin.T160.S0

namespace States.OR.Rules.Admin.T160.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T160.«s160-100-0330»
noncomputable abbrev x1 : Sec := States.OR.Admin.T160.«s160-100-0340»
noncomputable abbrev x2 : Sec := States.OR.Admin.T160.«s160-100-0350»
noncomputable abbrev x3 : Sec := States.OR.Admin.T160.«s160-100-0360»
noncomputable abbrev x4 : Sec := States.OR.Admin.T160.«s160-100-0400»
noncomputable abbrev x5 : Sec := States.OR.Admin.T160.«s160-100-0410»
noncomputable abbrev x6 : Sec := States.OR.Admin.T160.«s160-100-0420»
noncomputable abbrev x7 : Sec := States.OR.Admin.T160.«s160-100-0430»
noncomputable abbrev x8 : Sec := States.OR.Admin.T160.«s160-100-0500»
noncomputable abbrev x9 : Sec := States.OR.Admin.T160.«s160-100-0510»
noncomputable abbrev x10 : Sec := States.OR.Admin.T160.«s160-100-0600»
noncomputable abbrev x11 : Sec := States.OR.Admin.T160.«s160-100-0610»
noncomputable abbrev x12 : Sec := States.OR.Admin.T160.«s160-100-0620»
noncomputable abbrev x13 : Sec := States.OR.Admin.T160.«s160-100-0700»
noncomputable abbrev x14 : Sec := States.OR.Admin.T160.«s160-100-0805»
noncomputable abbrev x15 : Sec := States.OR.Admin.T160.«s160-100-0855»
noncomputable abbrev x16 : Sec := States.OR.Admin.T160.«s160-100-1000»
noncomputable abbrev x17 : Sec := States.OR.Admin.T160.«s160-100-1010»
noncomputable abbrev x18 : Sec := States.OR.Admin.T160.«s160-100-1020»
noncomputable abbrev x19 : Sec := States.OR.Admin.T160.«s160-100-1030»
noncomputable abbrev x20 : Sec := States.OR.Admin.T160.«s160-100-1040»
noncomputable abbrev x21 : Sec := States.OR.Admin.T160.«s160-100-1050»
noncomputable abbrev x22 : Sec := States.OR.Admin.T160.«s160-100-1060»
noncomputable abbrev x23 : Sec := States.OR.Admin.T160.«s160-100-1070»
noncomputable abbrev x24 : Sec := States.OR.Admin.T160.«s160-100-1080»
noncomputable abbrev x25 : Sec := States.OR.Admin.T160.«s160-100-1090»
noncomputable abbrev x26 : Sec := States.OR.Admin.T160.«s160-100-1100»
noncomputable abbrev x27 : Sec := States.OR.Admin.T160.«s160-100-1105»
noncomputable abbrev x28 : Sec := States.OR.Admin.T160.«s160-100-1110»
noncomputable abbrev x29 : Sec := States.OR.Admin.T160.«s160-100-1120»
noncomputable abbrev x30 : Sec := States.OR.Admin.T160.«s160-100-1130»
noncomputable abbrev x31 : Sec := States.OR.Admin.T160.«s160-100-1140»
noncomputable abbrev x32 : Sec := States.OR.Admin.T160.«s160-100-1150»

noncomputable def c_s160_100_0330 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s160_100_0340 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x1, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x1, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x1, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x1, "3", some 7⟩, [], false⟩,
    ⟨⟨x1, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s160_100_0350 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x2, "3", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s160_100_0360 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s160_100_0400 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s160_100_0410 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s160_100_0420 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x6, "3", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s160_100_0430 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x7, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x7, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x7, "5", some 7⟩, [], false⟩,
    ⟨⟨x7, "5/a", some 10⟩, [], false⟩,
    ⟨⟨x7, "5/b", some 11⟩, [], false⟩,
    ⟨⟨x7, "5/c", some 12⟩, [], false⟩,
    ⟨⟨x7, "6", some 13⟩, [], false⟩,
    ⟨⟨x7, "7", some 14⟩, [], false⟩,
    ⟨⟨x7, "8", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s160_100_0500 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s160_100_0510 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩,
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩,
    ⟨⟨x9, "6", some 5⟩, [], false⟩,
    ⟨⟨x9, "7", some 6⟩, [], false⟩,
    ⟨⟨x9, "8", some 7⟩, [], false⟩,
    ⟨⟨x9, "9", some 8⟩, [], false⟩,
    ⟨⟨x9, "10", some 9⟩, [], false⟩,
    ⟨⟨x9, "11", some 10⟩, [], false⟩,
    ⟨⟨x9, "12", some 11⟩, [], false⟩,
    ⟨⟨x9, "13", some 12⟩, [], false⟩,
    ⟨⟨x9, "14", some 13⟩, [], false⟩,
    ⟨⟨x9, "15", some 14⟩, [], false⟩,
    ⟨⟨x9, "16", some 15⟩, [], false⟩,
    ⟨⟨x9, "17", some 16⟩, [], false⟩,
    ⟨⟨x9, "18", some 17⟩, [], false⟩,
    ⟨⟨x9, "19", some 18⟩, [], false⟩,
    ⟨⟨x9, "20", some 19⟩, [], false⟩,
    ⟨⟨x9, "21", some 20⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s160_100_0600 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s160_100_0610 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩,
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩,
    ⟨⟨x11, "6", some 5⟩, [], false⟩,
    ⟨⟨x11, "7", some 6⟩, [], false⟩,
    ⟨⟨x11, "8", some 7⟩, [], false⟩,
    ⟨⟨x11, "9", some 8⟩, [], false⟩,
    ⟨⟨x11, "10", some 9⟩, [], false⟩,
    ⟨⟨x11, "11", some 10⟩, [], false⟩,
    ⟨⟨x11, "12", some 11⟩, [], false⟩,
    ⟨⟨x11, "13", some 12⟩, [], false⟩,
    ⟨⟨x11, "14", some 13⟩, [], false⟩,
    ⟨⟨x11, "15", some 14⟩, [], false⟩,
    ⟨⟨x11, "16", some 15⟩, [], false⟩,
    ⟨⟨x11, "17", some 16⟩, [], false⟩,
    ⟨⟨x11, "18", some 17⟩, [], false⟩,
    ⟨⟨x11, "19", some 18⟩, [], false⟩,
    ⟨⟨x11, "20", some 19⟩, [], false⟩,
    ⟨⟨x11, "21", some 20⟩, [], false⟩,
    ⟨⟨x11, "22", some 21⟩, [], false⟩,
    ⟨⟨x11, "23", some 22⟩, [], false⟩,
    ⟨⟨x11, "24", some 23⟩, [], false⟩,
    ⟨⟨x11, "25", some 24⟩, [], false⟩,
    ⟨⟨x11, "26", some 25⟩, [], false⟩,
    ⟨⟨x11, "27", some 26⟩, [], false⟩,
    ⟨⟨x11, "28", some 27⟩, [], false⟩,
    ⟨⟨x11, "29", some 28⟩, [], false⟩,
    ⟨⟨x11, "30", some 29⟩, [], false⟩,
    ⟨⟨x11, "31", some 30⟩, [], false⟩,
    ⟨⟨x11, "32", some 31⟩, [], false⟩,
    ⟨⟨x11, "33", some 32⟩, [], false⟩,
    ⟨⟨x11, "34", some 33⟩, [], false⟩,
    ⟨⟨x11, "35", some 34⟩, [], false⟩,
    ⟨⟨x11, "36", some 35⟩, [], false⟩,
    ⟨⟨x11, "37", some 36⟩, [], false⟩,
    ⟨⟨x11, "38", some 37⟩, [], false⟩,
    ⟨⟨x11, "39", some 38⟩, [], false⟩,
    ⟨⟨x11, "40", some 39⟩, [], false⟩,
    ⟨⟨x11, "41", some 40⟩, [], false⟩,
    ⟨⟨x11, "42", some 41⟩, [], false⟩,
    ⟨⟨x11, "43", some 42⟩, [], false⟩,
    ⟨⟨x11, "44", some 43⟩, [], false⟩,
    ⟨⟨x11, "45", some 44⟩, [], false⟩,
    ⟨⟨x11, "46", some 45⟩, [], false⟩,
    ⟨⟨x11, "47", some 46⟩, [], false⟩,
    ⟨⟨x11, "48", some 47⟩, [], false⟩,
    ⟨⟨x11, "49", some 48⟩, [], false⟩,
    ⟨⟨x11, "50", some 49⟩, [], false⟩,
    ⟨⟨x11, "51", some 50⟩, [], false⟩,
    ⟨⟨x11, "52", some 51⟩, [], false⟩,
    ⟨⟨x11, "53", some 52⟩, [], false⟩,
    ⟨⟨x11, "54", some 53⟩, [], false⟩,
    ⟨⟨x11, "55", some 54⟩, [], false⟩,
    ⟨⟨x11, "56", some 55⟩, [], false⟩,
    ⟨⟨x11, "57", some 56⟩, [], false⟩,
    ⟨⟨x11, "58", some 57⟩, [], false⟩,
    ⟨⟨x11, "59", some 58⟩, [], false⟩,
    ⟨⟨x11, "60", some 59⟩, [], false⟩,
    ⟨⟨x11, "61", some 60⟩, [], false⟩,
    ⟨⟨x11, "62", some 61⟩, [], false⟩,
    ⟨⟨x11, "63", some 62⟩, [], false⟩,
    ⟨⟨x11, "64", some 63⟩, [], false⟩,
    ⟨⟨x11, "65", some 64⟩, [], false⟩,
    ⟨⟨x11, "66", some 65⟩, [], false⟩,
    ⟨⟨x11, "67", some 66⟩, [], false⟩,
    ⟨⟨x11, "67/a", some 67⟩, [], false⟩,
    ⟨⟨x11, "67/b", some 68⟩, [], false⟩,
    ⟨⟨x11, "67/c", some 69⟩, [], false⟩,
    ⟨⟨x11, "67/d", some 70⟩, [], false⟩,
    ⟨⟨x11, "67/e", some 71⟩, [], false⟩,
    ⟨⟨x11, "67/f", some 72⟩, [], false⟩,
    ⟨⟨x11, "67/g", some 73⟩, [], false⟩,
    ⟨⟨x11, "67/h", some 74⟩, [], false⟩,
    ⟨⟨x11, "68", some 75⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75]⟩

noncomputable def c_s160_100_0620 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s160_100_0700 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩,
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x13, "2", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s160_100_0805 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x14, "3", some 4⟩, [], false⟩,
    ⟨⟨x14, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x14, "3/a/A", some 6⟩, [], false⟩,
    ⟨⟨x14, "3/a/B", some 7⟩, [], false⟩,
    ⟨⟨x14, "3/a/C", some 8⟩, [], false⟩,
    ⟨⟨x14, "3/a/D", some 9⟩, [], false⟩,
    ⟨⟨x14, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x14, "3/b/A", some 11⟩, [], false⟩,
    ⟨⟨x14, "3/b/B", some 12⟩, [], false⟩,
    ⟨⟨x14, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x14, "3/d", some 14⟩, [], false⟩,
    ⟨⟨x14, "3/e", some 15⟩, [], false⟩,
    ⟨⟨x14, "3/e/A", some 16⟩, [], false⟩,
    ⟨⟨x14, "3/e/B", some 17⟩, [], false⟩,
    ⟨⟨x14, "3/e/C", some 18⟩, [], false⟩,
    ⟨⟨x14, "3/f", some 19⟩, [], false⟩,
    ⟨⟨x14, "3/f/A", some 20⟩, [], false⟩,
    ⟨⟨x14, "3/f/B", some 21⟩, [], false⟩,
    ⟨⟨x14, "4", some 22⟩, [], false⟩,
    ⟨⟨x14, "4/a", some 23⟩, [], false⟩,
    ⟨⟨x14, "4/a/A", some 24⟩, [], false⟩,
    ⟨⟨x14, "4/a/B", some 25⟩, [], false⟩,
    ⟨⟨x14, "4/a/C", some 26⟩, [], false⟩,
    ⟨⟨x14, "4/b", some 27⟩, [], false⟩,
    ⟨⟨x14, "4/b/A", some 28⟩, [], false⟩,
    ⟨⟨x14, "4/b/B", some 29⟩, [], false⟩,
    ⟨⟨x14, "4/c", some 30⟩, [], false⟩,
    ⟨⟨x14, "5", some 31⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s160_100_0855 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩,
    ⟨⟨x15, "4", some 3⟩, [], false⟩,
    ⟨⟨x15, "5", some 4⟩, [], false⟩,
    ⟨⟨x15, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x15, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x15, "6", some 7⟩, [], false⟩,
    ⟨⟨x15, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x15, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x15, "6/c", some 10⟩, [], false⟩,
    ⟨⟨x15, "7", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s160_100_1000 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩,
    ⟨⟨x16, "5", some 4⟩, [], false⟩,
    ⟨⟨x16, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s160_100_1010 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩,
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "4", some 3⟩, [], false⟩,
    ⟨⟨x17, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x17, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x17, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x17, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x17, "5", some 8⟩, [], false⟩,
    ⟨⟨x17, "6", some 9⟩, [], false⟩,
    ⟨⟨x17, "7", some 10⟩, [], false⟩,
    ⟨⟨x17, "8", some 11⟩, [], false⟩,
    ⟨⟨x17, "9", some 12⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s160_100_1020 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩,
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "4", some 3⟩, [], false⟩,
    ⟨⟨x18, "5", some 4⟩, [], false⟩,
    ⟨⟨x18, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x18, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x18, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x18, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x18, "6", some 9⟩, [], false⟩,
    ⟨⟨x18, "7", some 10⟩, [], false⟩,
    ⟨⟨x18, "8", some 11⟩, [], false⟩,
    ⟨⟨x18, "9", some 12⟩, [], false⟩,
    ⟨⟨x18, "10", some 13⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s160_100_1030 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩,
    ⟨⟨x19, "4", some 3⟩, [], false⟩,
    ⟨⟨x19, "5", some 4⟩, [], false⟩,
    ⟨⟨x19, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s160_100_1040 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s160_100_1050 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s160_100_1060 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "3", some 2⟩, [], false⟩,
    ⟨⟨x22, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x22, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x22, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x22, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x22, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x22, "3/e/A", some 8⟩, [], false⟩,
    ⟨⟨x22, "3/e/B", some 9⟩, [], false⟩,
    ⟨⟨x22, "4", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s160_100_1070 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "3", some 2⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x23, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x23, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x23, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x23, "4", some 9⟩, [], false⟩,
    ⟨⟨x23, "5", some 10⟩, [], false⟩,
    ⟨⟨x23, "6", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s160_100_1080 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s160_100_1090 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s160_100_1100 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x26, "2/c", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s160_100_1105 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩,
    ⟨⟨x27, "4", some 3⟩, [], false⟩,
    ⟨⟨x27, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x27, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x27, "4/c", some 8⟩, [], false⟩,
    ⟨⟨x27, "5", some 9⟩, [], false⟩,
    ⟨⟨x27, "6", some 10⟩, [], false⟩,
    ⟨⟨x27, "7", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s160_100_1110 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x28, "2", some 3⟩, [], false⟩,
    ⟨⟨x28, "3", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s160_100_1120 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s160_100_1130 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], false⟩,
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩,
    ⟨⟨x30, "4", some 3⟩, [], false⟩,
    ⟨⟨x30, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s160_100_1140 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "2", some 1⟩, [], false⟩,
    ⟨⟨x31, "3", some 2⟩, [], false⟩,
    ⟨⟨x31, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s160_100_1150 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s160_100_0330, c_s160_100_0340, c_s160_100_0350, c_s160_100_0360, c_s160_100_0400, c_s160_100_0410, c_s160_100_0420, c_s160_100_0430, c_s160_100_0500, c_s160_100_0510, c_s160_100_0600, c_s160_100_0610, c_s160_100_0620, c_s160_100_0700, c_s160_100_0805, c_s160_100_0855, c_s160_100_1000, c_s160_100_1010, c_s160_100_1020, c_s160_100_1030, c_s160_100_1040, c_s160_100_1050, c_s160_100_1060, c_s160_100_1070, c_s160_100_1080, c_s160_100_1090, c_s160_100_1100, c_s160_100_1105, c_s160_100_1110, c_s160_100_1120, c_s160_100_1130, c_s160_100_1140, c_s160_100_1150]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s160_100_0330, c_s160_100_0340, c_s160_100_0350, c_s160_100_0360, c_s160_100_0400, c_s160_100_0410, c_s160_100_0420, c_s160_100_0430, c_s160_100_0500, c_s160_100_0510, c_s160_100_0600, c_s160_100_0610, c_s160_100_0620, c_s160_100_0700, c_s160_100_0805, c_s160_100_0855, c_s160_100_1000, c_s160_100_1010, c_s160_100_1020, c_s160_100_1030, c_s160_100_1040, c_s160_100_1050, c_s160_100_1060, c_s160_100_1070, c_s160_100_1080, c_s160_100_1090, c_s160_100_1100, c_s160_100_1105, c_s160_100_1110, c_s160_100_1120].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s160_100_1130, c_s160_100_1140, c_s160_100_1150].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T160.N1
