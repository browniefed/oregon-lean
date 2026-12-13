import UsLaw.Kernel.Norm
import States.OR.Admin.T162.S0

namespace States.OR.Rules.Admin.T162.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T162.«s162-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T162.«s162-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T162.«s162-010-0000»
noncomputable abbrev x3 : Sec := States.OR.Admin.T162.«s162-010-0010»
noncomputable abbrev x4 : Sec := States.OR.Admin.T162.«s162-010-0020»
noncomputable abbrev x5 : Sec := States.OR.Admin.T162.«s162-010-0030»
noncomputable abbrev x6 : Sec := States.OR.Admin.T162.«s162-010-0050»
noncomputable abbrev x7 : Sec := States.OR.Admin.T162.«s162-010-0115»
noncomputable abbrev x8 : Sec := States.OR.Admin.T162.«s162-010-0120»
noncomputable abbrev x9 : Sec := States.OR.Admin.T162.«s162-010-0130»
noncomputable abbrev x10 : Sec := States.OR.Admin.T162.«s162-010-0140»
noncomputable abbrev x11 : Sec := States.OR.Admin.T162.«s162-010-0190»
noncomputable abbrev x12 : Sec := States.OR.Admin.T162.«s162-010-0200»
noncomputable abbrev x13 : Sec := States.OR.Admin.T162.«s162-010-0230»
noncomputable abbrev x14 : Sec := States.OR.Admin.T162.«s162-010-0240»
noncomputable abbrev x15 : Sec := States.OR.Admin.T162.«s162-010-0250»
noncomputable abbrev x16 : Sec := States.OR.Admin.T162.«s162-010-0260»
noncomputable abbrev x17 : Sec := States.OR.Admin.T162.«s162-010-0270»
noncomputable abbrev x18 : Sec := States.OR.Admin.T162.«s162-010-0280»
noncomputable abbrev x19 : Sec := States.OR.Admin.T162.«s162-010-0295»
noncomputable abbrev x20 : Sec := States.OR.Admin.T162.«s162-010-0300»
noncomputable abbrev x21 : Sec := States.OR.Admin.T162.«s162-010-0310»
noncomputable abbrev x22 : Sec := States.OR.Admin.T162.«s162-010-0315»
noncomputable abbrev x23 : Sec := States.OR.Admin.T162.«s162-010-0316»
noncomputable abbrev x24 : Sec := States.OR.Admin.T162.«s162-010-0320»
noncomputable abbrev x25 : Sec := States.OR.Admin.T162.«s162-010-0330»
noncomputable abbrev x26 : Sec := States.OR.Admin.T162.«s162-040-0001»
noncomputable abbrev x27 : Sec := States.OR.Admin.T162.«s162-040-0002»
noncomputable abbrev x28 : Sec := States.OR.Admin.T162.«s162-040-0005»
noncomputable abbrev x29 : Sec := States.OR.Admin.T162.«s162-040-0010»
noncomputable abbrev x30 : Sec := States.OR.Admin.T162.«s162-040-0020»
noncomputable abbrev x31 : Sec := States.OR.Admin.T162.«s162-040-0054»
noncomputable abbrev x32 : Sec := States.OR.Admin.T162.«s162-040-0055»
noncomputable abbrev x33 : Sec := States.OR.Admin.T162.«s162-040-0060»
noncomputable abbrev x34 : Sec := States.OR.Admin.T162.«s162-040-0085»
noncomputable abbrev x35 : Sec := States.OR.Admin.T162.«s162-040-0095»
noncomputable abbrev x36 : Sec := States.OR.Admin.T162.«s162-040-0096»
noncomputable abbrev x37 : Sec := States.OR.Admin.T162.«s162-040-0165»
noncomputable abbrev x38 : Sec := States.OR.Admin.T162.«s162-040-0170»
noncomputable abbrev x39 : Sec := States.OR.Admin.T162.«s162-050-0020»
noncomputable abbrev x40 : Sec := States.OR.Admin.T162.«s162-050-0030»

noncomputable def c_s162_001_0000 : Coverage :=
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
    ⟨⟨x0, "3/f", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s162_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0000 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s162_010_0010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩,
    ⟨⟨x3, "5", some 4⟩, [], false⟩,
    ⟨⟨x3, "6", some 5⟩, [], false⟩,
    ⟨⟨x3, "7", some 6⟩, [], false⟩,
    ⟨⟨x3, "8", some 7⟩, [], false⟩,
    ⟨⟨x3, "9", some 8⟩, [], false⟩,
    ⟨⟨x3, "10", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s162_010_0020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩,
    ⟨⟨x4, "6", some 5⟩, [], false⟩,
    ⟨⟨x4, "7", some 6⟩, [], false⟩,
    ⟨⟨x4, "8", some 7⟩, [], false⟩,
    ⟨⟨x4, "9", some 8⟩, [], false⟩,
    ⟨⟨x4, "10", some 14⟩, [], false⟩,
    ⟨⟨x4, "11", some 15⟩, [], false⟩,
    ⟨⟨x4, "12", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 14, some 15, some 16]⟩

noncomputable def c_s162_010_0030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_010_0115 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0120 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0130 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0140 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0190 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0200 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0230 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0240 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0250 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0260 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0270 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0280 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_010_0295 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0300 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0310 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0315 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_010_0316 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], false⟩,
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s162_010_0320 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_010_0330 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩,
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 7⟩, [], false⟩],
    [none, some 0, some 7]⟩

noncomputable def c_s162_040_0001 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s162_040_0002 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], false⟩,
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s162_040_0005 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "3", some 2⟩, [], false⟩,
    ⟨⟨x28, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x28, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x28, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x28, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x28, "4", some 7⟩, [], false⟩,
    ⟨⟨x28, "5", some 8⟩, [], false⟩,
    ⟨⟨x28, "6", some 9⟩, [], false⟩,
    ⟨⟨x28, "7", some 10⟩, [], false⟩,
    ⟨⟨x28, "8", some 11⟩, [], false⟩,
    ⟨⟨x28, "9", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s162_040_0010 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_040_0020 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s162_040_0054 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_040_0055 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_040_0060 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_040_0085 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_040_0095 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_040_0096 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x36, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x36, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x36, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x36, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x36, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x36, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x36, "2/h", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s162_040_0165 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], false⟩,
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x37, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x37, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x37, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x37, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x37, "2", some 7⟩, [], false⟩,
    ⟨⟨x37, "2/a", some 8⟩, [], false⟩,
    ⟨⟨x37, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x37, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x37, "3", some 11⟩, [], false⟩,
    ⟨⟨x37, "3/a", some 12⟩, [], false⟩,
    ⟨⟨x37, "3/b", some 13⟩, [], false⟩,
    ⟨⟨x37, "3/c", some 14⟩, [], false⟩,
    ⟨⟨x37, "3/d", some 15⟩, [], false⟩,
    ⟨⟨x37, "3/e", some 16⟩, [], false⟩,
    ⟨⟨x37, "3/f", some 17⟩, [], false⟩,
    ⟨⟨x37, "3/g", some 18⟩, [], false⟩,
    ⟨⟨x37, "3/h", some 19⟩, [], false⟩,
    ⟨⟨x37, "4", some 20⟩, [], false⟩,
    ⟨⟨x37, "4/a", some 21⟩, [], false⟩,
    ⟨⟨x37, "4/b", some 22⟩, [], false⟩,
    ⟨⟨x37, "4/b/A", some 23⟩, [], false⟩,
    ⟨⟨x37, "4/b/B", some 24⟩, [], false⟩,
    ⟨⟨x37, "4/b/C", some 25⟩, [], false⟩,
    ⟨⟨x37, "4/b/D", some 26⟩, [], false⟩,
    ⟨⟨x37, "4/b/E", some 27⟩, [], false⟩,
    ⟨⟨x37, "4/b/F", some 28⟩, [], false⟩,
    ⟨⟨x37, "4/b/G", some 29⟩, [], false⟩,
    ⟨⟨x37, "4/b/H", some 30⟩, [], false⟩,
    ⟨⟨x37, "4/b/I", some 31⟩, [], false⟩,
    ⟨⟨x37, "4/b/J", some 32⟩, [], false⟩,
    ⟨⟨x37, "4/c", some 33⟩, [], false⟩,
    ⟨⟨x37, "5", some 34⟩, [], false⟩,
    ⟨⟨x37, "5/a", some 35⟩, [], false⟩,
    ⟨⟨x37, "5/b", some 36⟩, [], false⟩,
    ⟨⟨x37, "5/c", some 37⟩, [], false⟩,
    ⟨⟨x37, "5/c/A", some 38⟩, [], false⟩,
    ⟨⟨x37, "5/c/B", some 39⟩, [], false⟩,
    ⟨⟨x37, "5/c/C", some 40⟩, [], false⟩,
    ⟨⟨x37, "5/c/D", some 41⟩, [], false⟩,
    ⟨⟨x37, "5/c/D/i", some 42⟩, [], false⟩,
    ⟨⟨x37, "5/c/D/ii", some 43⟩, [], false⟩,
    ⟨⟨x37, "6", some 44⟩, [], false⟩,
    ⟨⟨x37, "6/a", some 45⟩, [], false⟩,
    ⟨⟨x37, "6/b", some 46⟩, [], false⟩,
    ⟨⟨x37, "6/c", some 47⟩, [], false⟩,
    ⟨⟨x37, "7", some 48⟩, [], false⟩,
    ⟨⟨x37, "7/a", some 49⟩, [], false⟩,
    ⟨⟨x37, "7/b", some 50⟩, [], false⟩,
    ⟨⟨x37, "7/c", some 51⟩, [], false⟩,
    ⟨⟨x37, "8", some 52⟩, [], false⟩,
    ⟨⟨x37, "8/a", some 53⟩, [], false⟩,
    ⟨⟨x37, "8/b", some 54⟩, [], false⟩,
    ⟨⟨x37, "8/b/A", some 55⟩, [], false⟩,
    ⟨⟨x37, "8/b/B", some 56⟩, [], false⟩,
    ⟨⟨x37, "9", some 57⟩, [], false⟩,
    ⟨⟨x37, "9/a", some 58⟩, [], false⟩,
    ⟨⟨x37, "9/b", some 59⟩, [], false⟩,
    ⟨⟨x37, "9/c", some 60⟩, [], false⟩,
    ⟨⟨x37, "9/d", some 61⟩, [], false⟩,
    ⟨⟨x37, "10", some 62⟩, [], false⟩,
    ⟨⟨x37, "10/a", some 63⟩, [], false⟩,
    ⟨⟨x37, "10/b", some 64⟩, [], false⟩,
    ⟨⟨x37, "10/c", some 65⟩, [], false⟩,
    ⟨⟨x37, "10/d", some 66⟩, [], false⟩,
    ⟨⟨x37, "10/e", some 67⟩, [], false⟩,
    ⟨⟨x37, "11", some 68⟩, [], false⟩,
    ⟨⟨x37, "11/a", some 69⟩, [], false⟩,
    ⟨⟨x37, "11/b", some 70⟩, [], false⟩,
    ⟨⟨x37, "11/c", some 71⟩, [], false⟩,
    ⟨⟨x37, "11/d", some 72⟩, [], false⟩,
    ⟨⟨x37, "12", some 73⟩, [], false⟩,
    ⟨⟨x37, "12/a", some 74⟩, [], false⟩,
    ⟨⟨x37, "12/b", some 75⟩, [], false⟩,
    ⟨⟨x37, "13", some 76⟩, [], false⟩,
    ⟨⟨x37, "13/a", some 77⟩, [], false⟩,
    ⟨⟨x37, "13/b", some 78⟩, [], false⟩,
    ⟨⟨x37, "13/c", some 79⟩, [], false⟩,
    ⟨⟨x37, "13/d", some 80⟩, [], false⟩,
    ⟨⟨x37, "14", some 81⟩, [], false⟩,
    ⟨⟨x37, "14/a", some 82⟩, [], false⟩,
    ⟨⟨x37, "14/b", some 83⟩, [], false⟩,
    ⟨⟨x37, "14/b/A", some 84⟩, [], false⟩,
    ⟨⟨x37, "14/b/B", some 85⟩, [], false⟩,
    ⟨⟨x37, "14/b/B/i", some 86⟩, [], false⟩,
    ⟨⟨x37, "14/b/B/ii", some 87⟩, [], false⟩,
    ⟨⟨x37, "15", some 88⟩, [], false⟩,
    ⟨⟨x37, "15/a", some 89⟩, [], false⟩,
    ⟨⟨x37, "15/b", some 90⟩, [], false⟩,
    ⟨⟨x37, "15/c", some 91⟩, [], false⟩,
    ⟨⟨x37, "15/d", some 92⟩, [], false⟩,
    ⟨⟨x37, "15/d/A", some 93⟩, [], false⟩,
    ⟨⟨x37, "15/d/B", some 94⟩, [], false⟩,
    ⟨⟨x37, "15/d/C", some 95⟩, [], false⟩,
    ⟨⟨x37, "15/d/D", some 96⟩, [], false⟩,
    ⟨⟨x37, "15/e", some 97⟩, [], false⟩,
    ⟨⟨x37, "15/f", some 98⟩, [], false⟩,
    ⟨⟨x37, "15/g", some 99⟩, [], false⟩,
    ⟨⟨x37, "15/h", some 100⟩, [], false⟩,
    ⟨⟨x37, "16", some 101⟩, [], false⟩,
    ⟨⟨x37, "16/a", some 102⟩, [], false⟩,
    ⟨⟨x37, "16/b", some 103⟩, [], false⟩,
    ⟨⟨x37, "16/c", some 104⟩, [], false⟩,
    ⟨⟨x37, "16/d", some 105⟩, [], false⟩,
    ⟨⟨x37, "16/d/A", some 106⟩, [], false⟩,
    ⟨⟨x37, "16/d/B", some 107⟩, [], false⟩,
    ⟨⟨x37, "17", some 108⟩, [], false⟩,
    ⟨⟨x37, "17/a", some 109⟩, [], false⟩,
    ⟨⟨x37, "17/b", some 110⟩, [], false⟩,
    ⟨⟨x37, "17/b/A", some 111⟩, [], false⟩,
    ⟨⟨x37, "17/b/B", some 112⟩, [], false⟩,
    ⟨⟨x37, "17/b/C", some 113⟩, [], false⟩,
    ⟨⟨x37, "17/b/D", some 114⟩, [], false⟩,
    ⟨⟨x37, "17/b/E", some 115⟩, [], false⟩,
    ⟨⟨x37, "17/c", some 116⟩, [], false⟩,
    ⟨⟨x37, "17/d", some 117⟩, [], false⟩,
    ⟨⟨x37, "17/d/A", some 118⟩, [], false⟩,
    ⟨⟨x37, "17/d/B", some 119⟩, [], false⟩,
    ⟨⟨x37, "17/e", some 120⟩, [], false⟩,
    ⟨⟨x37, "17/e/A", some 121⟩, [], false⟩,
    ⟨⟨x37, "17/e/B", some 122⟩, [], false⟩,
    ⟨⟨x37, "17/f", some 123⟩, [], false⟩,
    ⟨⟨x37, "17/f/A", some 124⟩, [], false⟩,
    ⟨⟨x37, "17/f/B", some 125⟩, [], false⟩,
    ⟨⟨x37, "17/f/C", some 126⟩, [], false⟩,
    ⟨⟨x37, "18", some 127⟩, [], false⟩,
    ⟨⟨x37, "18/a", some 128⟩, [], false⟩,
    ⟨⟨x37, "18/b", some 129⟩, [], false⟩,
    ⟨⟨x37, "18/c", some 130⟩, [], false⟩,
    ⟨⟨x37, "19", some 131⟩, [], false⟩,
    ⟨⟨x37, "19/a", some 132⟩, [], false⟩,
    ⟨⟨x37, "19/b", some 133⟩, [], false⟩,
    ⟨⟨x37, "20", some 134⟩, [], false⟩,
    ⟨⟨x37, "20/a", some 135⟩, [], false⟩,
    ⟨⟨x37, "20/b", some 136⟩, [], false⟩,
    ⟨⟨x37, "21", some 137⟩, [], false⟩,
    ⟨⟨x37, "21/a", some 138⟩, [], false⟩,
    ⟨⟨x37, "21/b", some 139⟩, [], false⟩,
    ⟨⟨x37, "21/c", some 140⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75, some 76, some 77, some 78, some 79, some 80, some 81, some 82, some 83, some 84, some 85, some 86, some 87, some 88, some 89, some 90, some 91, some 92, some 93, some 94, some 95, some 96, some 97, some 98, some 99, some 100, some 101, some 102, some 103, some 104, some 105, some 106, some 107, some 108, some 109, some 110, some 111, some 112, some 113, some 114, some 115, some 116, some 117, some 118, some 119, some 120, some 121, some 122, some 123, some 124, some 125, some 126, some 127, some 128, some 129, some 130, some 131, some 132, some 133, some 134, some 135, some 136, some 137, some 138, some 139, some 140]⟩

noncomputable def c_s162_040_0170 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_050_0020 : Coverage :=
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
    ⟨⟨x39, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x39, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x39, "2", some 11⟩, [], false⟩,
    ⟨⟨x39, "3", some 12⟩, [], false⟩,
    ⟨⟨x39, "3/a", some 13⟩, [], false⟩,
    ⟨⟨x39, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x39, "3/c", some 15⟩, [], false⟩,
    ⟨⟨x39, "3/d", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s162_050_0030 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], false⟩,
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩,
    ⟨⟨x40, "3", some 2⟩, [], false⟩,
    ⟨⟨x40, "4", some 3⟩, [], false⟩,
    ⟨⟨x40, "5", some 4⟩, [], false⟩,
    ⟨⟨x40, "6", some 5⟩, [], false⟩,
    ⟨⟨x40, "7", some 6⟩, [], false⟩,
    ⟨⟨x40, "8", some 7⟩, [], false⟩,
    ⟨⟨x40, "9", some 8⟩, [], false⟩,
    ⟨⟨x40, "10", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def all : List Coverage := [c_s162_001_0000, c_s162_001_0005, c_s162_010_0000, c_s162_010_0010, c_s162_010_0020, c_s162_010_0030, c_s162_010_0050, c_s162_010_0115, c_s162_010_0120, c_s162_010_0130, c_s162_010_0140, c_s162_010_0190, c_s162_010_0200, c_s162_010_0230, c_s162_010_0240, c_s162_010_0250, c_s162_010_0260, c_s162_010_0270, c_s162_010_0280, c_s162_010_0295, c_s162_010_0300, c_s162_010_0310, c_s162_010_0315, c_s162_010_0316, c_s162_010_0320, c_s162_010_0330, c_s162_040_0001, c_s162_040_0002, c_s162_040_0005, c_s162_040_0010, c_s162_040_0020, c_s162_040_0054, c_s162_040_0055, c_s162_040_0060, c_s162_040_0085, c_s162_040_0095, c_s162_040_0096, c_s162_040_0165, c_s162_040_0170, c_s162_050_0020, c_s162_050_0030]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s162_001_0000, c_s162_001_0005, c_s162_010_0000, c_s162_010_0010, c_s162_010_0020, c_s162_010_0030, c_s162_010_0050, c_s162_010_0115, c_s162_010_0120, c_s162_010_0130, c_s162_010_0140, c_s162_010_0190, c_s162_010_0200, c_s162_010_0230, c_s162_010_0240, c_s162_010_0250, c_s162_010_0260, c_s162_010_0270, c_s162_010_0280, c_s162_010_0295, c_s162_010_0300, c_s162_010_0310, c_s162_010_0315, c_s162_010_0316, c_s162_010_0320, c_s162_010_0330, c_s162_040_0001, c_s162_040_0002, c_s162_040_0005, c_s162_040_0010, c_s162_040_0020, c_s162_040_0054, c_s162_040_0055, c_s162_040_0060, c_s162_040_0085, c_s162_040_0095, c_s162_040_0096, c_s162_040_0165, c_s162_040_0170, c_s162_050_0020, c_s162_050_0030].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T162.N0
