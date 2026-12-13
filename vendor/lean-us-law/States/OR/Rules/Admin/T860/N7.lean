import UsLaw.Kernel.Norm
import States.OR.Admin.T860.S2

namespace States.OR.Rules.Admin.T860.N7
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T860.«s860-150-0010»
noncomputable abbrev x1 : Sec := States.OR.Admin.T860.«s860-150-0050»
noncomputable abbrev x2 : Sec := States.OR.Admin.T860.«s860-150-0100»
noncomputable abbrev x3 : Sec := States.OR.Admin.T860.«s860-150-0200»
noncomputable abbrev x4 : Sec := States.OR.Admin.T860.«s860-150-0300»
noncomputable abbrev x5 : Sec := States.OR.Admin.T860.«s860-150-0400»
noncomputable abbrev x6 : Sec := States.OR.Admin.T860.«s860-150-0500»
noncomputable abbrev x7 : Sec := States.OR.Admin.T860.«s860-150-0600»
noncomputable abbrev x8 : Sec := States.OR.Admin.T860.«s860-250-0005»
noncomputable abbrev x9 : Sec := States.OR.Admin.T860.«s860-250-0010»
noncomputable abbrev x10 : Sec := States.OR.Admin.T860.«s860-250-0020»
noncomputable abbrev x11 : Sec := States.OR.Admin.T860.«s860-250-0030»
noncomputable abbrev x12 : Sec := States.OR.Admin.T860.«s860-250-0035»
noncomputable abbrev x13 : Sec := States.OR.Admin.T860.«s860-250-0040»
noncomputable abbrev x14 : Sec := States.OR.Admin.T860.«s860-250-0045»
noncomputable abbrev x15 : Sec := States.OR.Admin.T860.«s860-250-0050»
noncomputable abbrev x16 : Sec := States.OR.Admin.T860.«s860-300-0001»
noncomputable abbrev x17 : Sec := States.OR.Admin.T860.«s860-300-0010»
noncomputable abbrev x18 : Sec := States.OR.Admin.T860.«s860-300-0020»
noncomputable abbrev x19 : Sec := States.OR.Admin.T860.«s860-300-0030»
noncomputable abbrev x20 : Sec := States.OR.Admin.T860.«s860-300-0040»
noncomputable abbrev x21 : Sec := States.OR.Admin.T860.«s860-300-0050»
noncomputable abbrev x22 : Sec := States.OR.Admin.T860.«s860-300-0060»
noncomputable abbrev x23 : Sec := States.OR.Admin.T860.«s860-300-0070»
noncomputable abbrev x24 : Sec := States.OR.Admin.T860.«s860-300-0080»
noncomputable abbrev x25 : Sec := States.OR.Admin.T860.«s860-300-0090»

noncomputable def c_s860_150_0010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩,
    ⟨⟨x0, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x0, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x0, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x0, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x0, "6", some 9⟩, [], false⟩,
    ⟨⟨x0, "7", some 10⟩, [], false⟩,
    ⟨⟨x0, "8", some 11⟩, [], false⟩,
    ⟨⟨x0, "9", some 12⟩, [], false⟩,
    ⟨⟨x0, "10", some 13⟩, [], false⟩,
    ⟨⟨x0, "11", some 14⟩, [], false⟩,
    ⟨⟨x0, "12", some 15⟩, [], false⟩,
    ⟨⟨x0, "13", some 16⟩, [], false⟩,
    ⟨⟨x0, "14", some 17⟩, [], false⟩,
    ⟨⟨x0, "15", some 18⟩, [], false⟩,
    ⟨⟨x0, "16", some 19⟩, [], false⟩,
    ⟨⟨x0, "17", some 20⟩, [], false⟩,
    ⟨⟨x0, "18", some 21⟩, [], false⟩,
    ⟨⟨x0, "19", some 22⟩, [], false⟩,
    ⟨⟨x0, "20", some 23⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s860_150_0050 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x1, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x1, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x1, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x1, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x1, "5", some 9⟩, [], false⟩,
    ⟨⟨x1, "6", some 10⟩, [], false⟩,
    ⟨⟨x1, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x1, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x1, "7", some 13⟩, [], false⟩,
    ⟨⟨x1, "8", some 14⟩, [], false⟩,
    ⟨⟨x1, "9", some 15⟩, [], false⟩,
    ⟨⟨x1, "10", some 16⟩, [], false⟩,
    ⟨⟨x1, "11", some 17⟩, [], false⟩,
    ⟨⟨x1, "11/a", some 18⟩, [], false⟩,
    ⟨⟨x1, "11/b", some 19⟩, [], false⟩,
    ⟨⟨x1, "11/c", some 20⟩, [], false⟩,
    ⟨⟨x1, "12", some 21⟩, [], false⟩,
    ⟨⟨x1, "13", some 22⟩, [], false⟩,
    ⟨⟨x1, "14", some 23⟩, [], false⟩,
    ⟨⟨x1, "15", some 24⟩, [], false⟩,
    ⟨⟨x1, "16", some 25⟩, [], false⟩,
    ⟨⟨x1, "17", some 26⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s860_150_0100 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x2, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x2, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s860_150_0200 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x3, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x3, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x3, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x3, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x3, "2", some 8⟩, [], false⟩,
    ⟨⟨x3, "3", some 9⟩, [], false⟩,
    ⟨⟨x3, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x3, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x3, "3/d", some 12⟩, [], false⟩,
    ⟨⟨x3, "3/e", some 13⟩, [], false⟩,
    ⟨⟨x3, "3/f", some 14⟩, [], false⟩,
    ⟨⟨x3, "4", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s860_150_0300 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩,
    ⟨⟨x4, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s860_150_0400 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x5, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x5, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x5, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x5, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x5, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x5, "2", some 9⟩, [], false⟩,
    ⟨⟨x5, "3", some 10⟩, [], false⟩,
    ⟨⟨x5, "4", some 11⟩, [], false⟩,
    ⟨⟨x5, "5", some 12⟩, [], false⟩,
    ⟨⟨x5, "6", some 13⟩, [], false⟩,
    ⟨⟨x5, "7", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s860_150_0500 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x6, "3/a/A", some 4⟩, [], false⟩,
    ⟨⟨x6, "3/a/B", some 5⟩, [], false⟩,
    ⟨⟨x6, "3/a/C", some 6⟩, [], false⟩,
    ⟨⟨x6, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x6, "3/b/A", some 8⟩, [], false⟩,
    ⟨⟨x6, "3/b/B", some 9⟩, [], false⟩,
    ⟨⟨x6, "3/b/C", some 10⟩, [], false⟩,
    ⟨⟨x6, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x6, "3/d", some 12⟩, [], false⟩,
    ⟨⟨x6, "3/e", some 13⟩, [], false⟩,
    ⟨⟨x6, "3/f", some 14⟩, [], false⟩,
    ⟨⟨x6, "3/g", some 15⟩, [], false⟩,
    ⟨⟨x6, "3/h", some 16⟩, [], false⟩,
    ⟨⟨x6, "3/i", some 17⟩, [], false⟩,
    ⟨⟨x6, "3/j", some 18⟩, [], false⟩,
    ⟨⟨x6, "3/k", some 19⟩, [], false⟩,
    ⟨⟨x6, "4", some 20⟩, [], false⟩,
    ⟨⟨x6, "5", some 21⟩, [], false⟩,
    ⟨⟨x6, "6", some 22⟩, [], false⟩,
    ⟨⟨x6, "7", some 23⟩, [], false⟩,
    ⟨⟨x6, "8", some 24⟩, [], false⟩,
    ⟨⟨x6, "8/a", some 25⟩, [], false⟩,
    ⟨⟨x6, "8/b", some 26⟩, [], false⟩,
    ⟨⟨x6, "8/b/A", some 27⟩, [], false⟩,
    ⟨⟨x6, "8/b/B", some 28⟩, [], false⟩,
    ⟨⟨x6, "8/b/C", some 29⟩, [], false⟩,
    ⟨⟨x6, "8/b/D", some 30⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s860_150_0600 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x7, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x7, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x7, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x7, "2/g/A", some 9⟩, [], false⟩,
    ⟨⟨x7, "2/g/B", some 10⟩, [], false⟩,
    ⟨⟨x7, "2/g/C", some 11⟩, [], false⟩,
    ⟨⟨x7, "2/g/D", some 12⟩, [], false⟩,
    ⟨⟨x7, "2/g/E", some 13⟩, [], false⟩,
    ⟨⟨x7, "2/g/F", some 14⟩, [], false⟩,
    ⟨⟨x7, "2/g/G", some 15⟩, [], false⟩,
    ⟨⟨x7, "2/g/H", some 16⟩, [], false⟩,
    ⟨⟨x7, "2/g/I", some 17⟩, [], false⟩,
    ⟨⟨x7, "3", some 18⟩, [], false⟩,
    ⟨⟨x7, "4", some 19⟩, [], false⟩,
    ⟨⟨x7, "5", some 20⟩, [], false⟩,
    ⟨⟨x7, "6", some 21⟩, [], false⟩,
    ⟨⟨x7, "7", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s860_250_0005 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s860_250_0010 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩,
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "4", some 3⟩, [], false⟩,
    ⟨⟨x9, "5", some 4⟩, [], false⟩,
    ⟨⟨x9, "6", some 5⟩, [], false⟩,
    ⟨⟨x9, "7", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s860_250_0020 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s860_250_0030 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x11, "2/b/A", some 6⟩, [], false⟩,
    ⟨⟨x11, "2/b/B", some 7⟩, [], false⟩,
    ⟨⟨x11, "2/b/C", some 8⟩, [], false⟩,
    ⟨⟨x11, "2/b/D", some 9⟩, [], false⟩,
    ⟨⟨x11, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x11, "2/d", some 11⟩, [], false⟩,
    ⟨⟨x11, "2/e", some 12⟩, [], false⟩,
    ⟨⟨x11, "3", some 13⟩, [], false⟩],
    [some 0, some 1, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s860_250_0035 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x12, "2", some 3⟩, [], false⟩,
    ⟨⟨x12, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x12, "2/a/A", some 7⟩, [], false⟩,
    ⟨⟨x12, "2/a/B", some 8⟩, [], false⟩,
    ⟨⟨x12, "2/a/C", some 9⟩, [], false⟩,
    ⟨⟨x12, "2/a/D", some 10⟩, [], false⟩,
    ⟨⟨x12, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x12, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x12, "2/d", some 13⟩, [], false⟩,
    ⟨⟨x12, "2/e", some 14⟩, [], false⟩,
    ⟨⟨x12, "3", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s860_250_0040 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x13, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x13, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x13, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x13, "2/g", some 10⟩, [], false⟩,
    ⟨⟨x13, "3", some 11⟩, [], false⟩],
    [some 0, some 1, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s860_250_0045 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x14, "2/b/A", some 6⟩, [], false⟩,
    ⟨⟨x14, "2/b/B", some 7⟩, [], false⟩,
    ⟨⟨x14, "2/b/C", some 8⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x14, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x14, "2/e", some 11⟩, [], false⟩,
    ⟨⟨x14, "2/f", some 12⟩, [], false⟩,
    ⟨⟨x14, "2/g", some 13⟩, [], false⟩,
    ⟨⟨x14, "3", some 14⟩, [], false⟩],
    [some 0, some 1, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s860_250_0050 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x15, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x15, "2/b/A", some 6⟩, [], false⟩,
    ⟨⟨x15, "2/b/B", some 7⟩, [], false⟩,
    ⟨⟨x15, "2/b/C", some 8⟩, [], false⟩,
    ⟨⟨x15, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x15, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x15, "2/e", some 11⟩, [], false⟩,
    ⟨⟨x15, "2/f", some 12⟩, [], false⟩,
    ⟨⟨x15, "2/g", some 13⟩, [], false⟩,
    ⟨⟨x15, "3", some 14⟩, [], false⟩],
    [some 0, some 1, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s860_300_0001 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s860_300_0010 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "4", some 3⟩, [], false⟩,
    ⟨⟨x17, "5", some 4⟩, [], false⟩,
    ⟨⟨x17, "6", some 5⟩, [], false⟩,
    ⟨⟨x17, "7", some 6⟩, [], false⟩,
    ⟨⟨x17, "8", some 7⟩, [], false⟩,
    ⟨⟨x17, "9", some 8⟩, [], false⟩,
    ⟨⟨x17, "10", some 9⟩, [], false⟩,
    ⟨⟨x17, "11", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s860_300_0020 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x18, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x18, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x18, "1/b", some 4⟩, [], false⟩,
    ⟨⟨x18, "1/c", some 5⟩, [], false⟩,
    ⟨⟨x18, "1/d", some 6⟩, [], false⟩,
    ⟨⟨x18, "1/e", some 7⟩, [], false⟩,
    ⟨⟨x18, "1/f", some 8⟩, [], false⟩,
    ⟨⟨x18, "1/g", some 9⟩, [], false⟩,
    ⟨⟨x18, "1/h", some 10⟩, [], false⟩,
    ⟨⟨x18, "1/i", some 11⟩, [], false⟩,
    ⟨⟨x18, "1/j", some 12⟩, [], false⟩,
    ⟨⟨x18, "1/k", some 13⟩, [], false⟩,
    ⟨⟨x18, "2", some 14⟩, [], false⟩,
    ⟨⟨x18, "3", some 15⟩, [], false⟩,
    ⟨⟨x18, "4", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s860_300_0030 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x19, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x19, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 6⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 7⟩, [], false⟩,
    ⟨⟨x19, "1/c/A", some 8⟩, [], false⟩,
    ⟨⟨x19, "1/c/B", some 9⟩, [], false⟩,
    ⟨⟨x19, "1/d", some 10⟩, [], false⟩,
    ⟨⟨x19, "1/d/A", some 11⟩, [], false⟩,
    ⟨⟨x19, "1/d/B", some 12⟩, [], false⟩,
    ⟨⟨x19, "1/d/C", some 13⟩, [], false⟩,
    ⟨⟨x19, "1/d/D", some 14⟩, [], false⟩,
    ⟨⟨x19, "1/d/E", some 15⟩, [], false⟩,
    ⟨⟨x19, "1/e", some 16⟩, [], false⟩,
    ⟨⟨x19, "2", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s860_300_0040 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x20, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 4⟩, [], false⟩,
    ⟨⟨x20, "2", some 5⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x20, "2/a/A", some 7⟩, [], false⟩,
    ⟨⟨x20, "2/a/B", some 8⟩, [], false⟩,
    ⟨⟨x20, "2/a/C", some 9⟩, [], false⟩,
    ⟨⟨x20, "2/a/D", some 10⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x20, "2/b/A", some 12⟩, [], false⟩,
    ⟨⟨x20, "2/b/B", some 13⟩, [], false⟩,
    ⟨⟨x20, "2/b/C", some 14⟩, [], false⟩,
    ⟨⟨x20, "2/b/C/i", some 15⟩, [], false⟩,
    ⟨⟨x20, "2/b/C/ii", some 16⟩, [], false⟩,
    ⟨⟨x20, "3", some 17⟩, [], false⟩,
    ⟨⟨x20, "4", some 18⟩, [], false⟩,
    ⟨⟨x20, "4/a", some 19⟩, [], false⟩,
    ⟨⟨x20, "4/b", some 20⟩, [], false⟩,
    ⟨⟨x20, "4/c", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s860_300_0050 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x21, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x21, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x21, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x21, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x21, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x21, "1/b/E", some 7⟩, [], false⟩,
    ⟨⟨x21, "1/b/F", some 8⟩, [], false⟩,
    ⟨⟨x21, "1/b/G", some 9⟩, [], false⟩,
    ⟨⟨x21, "1/b/H", some 10⟩, [], false⟩,
    ⟨⟨x21, "1/c", some 11⟩, [], false⟩,
    ⟨⟨x21, "1/c/A", some 12⟩, [], false⟩,
    ⟨⟨x21, "1/c/B", some 13⟩, [], false⟩,
    ⟨⟨x21, "1/c/C", some 14⟩, [], false⟩,
    ⟨⟨x21, "1/c/D", some 15⟩, [], false⟩,
    ⟨⟨x21, "1/c/E", some 16⟩, [], false⟩,
    ⟨⟨x21, "1/d", some 17⟩, [], false⟩,
    ⟨⟨x21, "2", some 18⟩, [], false⟩,
    ⟨⟨x21, "2/a", some 19⟩, [], false⟩,
    ⟨⟨x21, "2/a/A", some 20⟩, [], false⟩,
    ⟨⟨x21, "2/a/B", some 21⟩, [], false⟩,
    ⟨⟨x21, "2/a/C", some 22⟩, [], false⟩,
    ⟨⟨x21, "2/b", some 23⟩, [], false⟩,
    ⟨⟨x21, "2/b/A", some 24⟩, [], false⟩,
    ⟨⟨x21, "2/b/B", some 25⟩, [], false⟩,
    ⟨⟨x21, "2/b/C", some 26⟩, [], false⟩,
    ⟨⟨x21, "2/b/D", some 27⟩, [], false⟩,
    ⟨⟨x21, "2/b/E", some 28⟩, [], false⟩,
    ⟨⟨x21, "2/b/F", some 29⟩, [], false⟩,
    ⟨⟨x21, "2/b/G", some 30⟩, [], false⟩,
    ⟨⟨x21, "3", some 31⟩, [], false⟩,
    ⟨⟨x21, "3/a", some 32⟩, [], false⟩,
    ⟨⟨x21, "3/b", some 33⟩, [], false⟩,
    ⟨⟨x21, "3/c", some 34⟩, [], false⟩,
    ⟨⟨x21, "4", some 35⟩, [], false⟩,
    ⟨⟨x21, "5", some 36⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36]⟩

noncomputable def c_s860_300_0060 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "3", some 2⟩, [], false⟩,
    ⟨⟨x22, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s860_300_0070 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s860_300_0080 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s860_300_0090 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s860_150_0010, c_s860_150_0050, c_s860_150_0100, c_s860_150_0200, c_s860_150_0300, c_s860_150_0400, c_s860_150_0500, c_s860_150_0600, c_s860_250_0005, c_s860_250_0010, c_s860_250_0020, c_s860_250_0030, c_s860_250_0035, c_s860_250_0040, c_s860_250_0045, c_s860_250_0050, c_s860_300_0001, c_s860_300_0010, c_s860_300_0020, c_s860_300_0030, c_s860_300_0040, c_s860_300_0050, c_s860_300_0060, c_s860_300_0070, c_s860_300_0080, c_s860_300_0090]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s860_150_0010, c_s860_150_0050, c_s860_150_0100, c_s860_150_0200, c_s860_150_0300, c_s860_150_0400, c_s860_150_0500, c_s860_150_0600, c_s860_250_0005, c_s860_250_0010, c_s860_250_0020, c_s860_250_0030, c_s860_250_0035, c_s860_250_0040, c_s860_250_0045, c_s860_250_0050, c_s860_300_0001, c_s860_300_0010, c_s860_300_0020, c_s860_300_0030, c_s860_300_0040, c_s860_300_0050].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s860_300_0060, c_s860_300_0070, c_s860_300_0080, c_s860_300_0090].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T860.N7
