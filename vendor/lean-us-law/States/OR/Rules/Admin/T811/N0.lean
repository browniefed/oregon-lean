import UsLaw.Kernel.Norm
import States.OR.Admin.T811.S0

namespace States.OR.Rules.Admin.T811.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T811.«s811-001-0001»
noncomputable abbrev x1 : Sec := States.OR.Admin.T811.«s811-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T811.«s811-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T811.«s811-001-0025»
noncomputable abbrev x4 : Sec := States.OR.Admin.T811.«s811-001-0060»
noncomputable abbrev x5 : Sec := States.OR.Admin.T811.«s811-001-0070»
noncomputable abbrev x6 : Sec := States.OR.Admin.T811.«s811-010-0005»
noncomputable abbrev x7 : Sec := States.OR.Admin.T811.«s811-010-0008»
noncomputable abbrev x8 : Sec := States.OR.Admin.T811.«s811-010-0015»
noncomputable abbrev x9 : Sec := States.OR.Admin.T811.«s811-010-0021»
noncomputable abbrev x10 : Sec := States.OR.Admin.T811.«s811-010-0025»
noncomputable abbrev x11 : Sec := States.OR.Admin.T811.«s811-010-0040»
noncomputable abbrev x12 : Sec := States.OR.Admin.T811.«s811-010-0045»
noncomputable abbrev x13 : Sec := States.OR.Admin.T811.«s811-010-0066»
noncomputable abbrev x14 : Sec := States.OR.Admin.T811.«s811-010-0068»
noncomputable abbrev x15 : Sec := States.OR.Admin.T811.«s811-010-0071»
noncomputable abbrev x16 : Sec := States.OR.Admin.T811.«s811-010-0080»
noncomputable abbrev x17 : Sec := States.OR.Admin.T811.«s811-010-0084»
noncomputable abbrev x18 : Sec := States.OR.Admin.T811.«s811-010-0085»
noncomputable abbrev x19 : Sec := States.OR.Admin.T811.«s811-010-0086»
noncomputable abbrev x20 : Sec := States.OR.Admin.T811.«s811-010-0089»
noncomputable abbrev x21 : Sec := States.OR.Admin.T811.«s811-010-0090»
noncomputable abbrev x22 : Sec := States.OR.Admin.T811.«s811-010-0093»
noncomputable abbrev x23 : Sec := States.OR.Admin.T811.«s811-010-0095»
noncomputable abbrev x24 : Sec := States.OR.Admin.T811.«s811-010-0110»
noncomputable abbrev x25 : Sec := States.OR.Admin.T811.«s811-010-0112»
noncomputable abbrev x26 : Sec := States.OR.Admin.T811.«s811-010-0115»
noncomputable abbrev x27 : Sec := States.OR.Admin.T811.«s811-010-0120»
noncomputable abbrev x28 : Sec := States.OR.Admin.T811.«s811-010-0130»
noncomputable abbrev x29 : Sec := States.OR.Admin.T811.«s811-010-0140»
noncomputable abbrev x30 : Sec := States.OR.Admin.T811.«s811-015-0000»
noncomputable abbrev x31 : Sec := States.OR.Admin.T811.«s811-015-0002»
noncomputable abbrev x32 : Sec := States.OR.Admin.T811.«s811-015-0005»
noncomputable abbrev x33 : Sec := States.OR.Admin.T811.«s811-015-0006»
noncomputable abbrev x34 : Sec := States.OR.Admin.T811.«s811-015-0010»
noncomputable abbrev x35 : Sec := States.OR.Admin.T811.«s811-015-0011»
noncomputable abbrev x36 : Sec := States.OR.Admin.T811.«s811-015-0025»
noncomputable abbrev x37 : Sec := States.OR.Admin.T811.«s811-015-0030»
noncomputable abbrev x38 : Sec := States.OR.Admin.T811.«s811-015-0031»
noncomputable abbrev x39 : Sec := States.OR.Admin.T811.«s811-015-0045»
noncomputable abbrev x40 : Sec := States.OR.Admin.T811.«s811-015-0066»
noncomputable abbrev x41 : Sec := States.OR.Admin.T811.«s811-015-0070»
noncomputable abbrev x42 : Sec := States.OR.Admin.T811.«s811-015-0080»
noncomputable abbrev x43 : Sec := States.OR.Admin.T811.«s811-020-0006»
noncomputable abbrev x44 : Sec := States.OR.Admin.T811.«s811-020-0011»
noncomputable abbrev x45 : Sec := States.OR.Admin.T811.«s811-021-0005»
noncomputable abbrev x46 : Sec := States.OR.Admin.T811.«s811-030-0011»
noncomputable abbrev x47 : Sec := States.OR.Admin.T811.«s811-030-0020»
noncomputable abbrev x48 : Sec := States.OR.Admin.T811.«s811-030-0030»
noncomputable abbrev x49 : Sec := States.OR.Admin.T811.«s811-035-0000»
noncomputable abbrev x50 : Sec := States.OR.Admin.T811.«s811-035-0001»
noncomputable abbrev x51 : Sec := States.OR.Admin.T811.«s811-035-0005»
noncomputable abbrev x52 : Sec := States.OR.Admin.T811.«s811-035-0007»
noncomputable abbrev x53 : Sec := States.OR.Admin.T811.«s811-035-0008»
noncomputable abbrev x54 : Sec := States.OR.Admin.T811.«s811-035-0015»
noncomputable abbrev x55 : Sec := States.OR.Admin.T811.«s811-035-0019»
noncomputable abbrev x56 : Sec := States.OR.Admin.T811.«s811-035-0025»
noncomputable abbrev x57 : Sec := States.OR.Admin.T811.«s811-035-0036»

noncomputable def c_s811_001_0001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s811_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "3", some 4⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x2, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x2, "3/d", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s811_001_0025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_001_0060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s811_001_0070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩,
    ⟨⟨x5, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x5, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x5, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x5, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x5, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x5, "6", some 10⟩, [], false⟩,
    ⟨⟨x5, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x5, "7", some 13⟩, [], false⟩,
    ⟨⟨x5, "8", some 14⟩, [], false⟩,
    ⟨⟨x5, "9", some 15⟩, [], false⟩,
    ⟨⟨x5, "9/a", some 16⟩, [], false⟩,
    ⟨⟨x5, "9/b", some 17⟩, [], false⟩,
    ⟨⟨x5, "9/c", some 18⟩, [], false⟩,
    ⟨⟨x5, "9/d", some 19⟩, [], false⟩,
    ⟨⟨x5, "9/e", some 20⟩, [], false⟩,
    ⟨⟨x5, "9/f", some 21⟩, [], false⟩,
    ⟨⟨x5, "9/g", some 22⟩, [], false⟩,
    ⟨⟨x5, "9/h", some 23⟩, [], false⟩,
    ⟨⟨x5, "9/i", some 24⟩, [], false⟩,
    ⟨⟨x5, "9/j", some 25⟩, [], false⟩,
    ⟨⟨x5, "9/k", some 26⟩, [], false⟩,
    ⟨⟨x5, "9/k/A", some 27⟩, [], false⟩,
    ⟨⟨x5, "9/k/B", some 28⟩, [], false⟩,
    ⟨⟨x5, "9/k/C", some 29⟩, [], false⟩,
    ⟨⟨x5, "9/k/D", some 30⟩, [], false⟩,
    ⟨⟨x5, "9/l", some 31⟩, [], false⟩,
    ⟨⟨x5, "9/m", some 32⟩, [], false⟩,
    ⟨⟨x5, "9/m/A", some 33⟩, [], false⟩,
    ⟨⟨x5, "9/m/B", some 34⟩, [], false⟩,
    ⟨⟨x5, "9/m/C", some 35⟩, [], false⟩,
    ⟨⟨x5, "9/m/D", some 36⟩, [], false⟩,
    ⟨⟨x5, "9/m/E", some 37⟩, [], false⟩,
    ⟨⟨x5, "9/n", some 38⟩, [], false⟩,
    ⟨⟨x5, "9/o", some 39⟩, [], false⟩,
    ⟨⟨x5, "9/p", some 40⟩, [], false⟩,
    ⟨⟨x5, "10", some 41⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s811_010_0005 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x6, "3", some 4⟩, [], false⟩,
    ⟨⟨x6, "4", some 5⟩, [], false⟩,
    ⟨⟨x6, "5", some 6⟩, [], false⟩,
    ⟨⟨x6, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x6, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x6, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x6, "5/d", some 10⟩, [], false⟩,
    ⟨⟨x6, "5/e", some 11⟩, [], false⟩,
    ⟨⟨x6, "5/f", some 12⟩, [], false⟩,
    ⟨⟨x6, "6", some 13⟩, [], false⟩,
    ⟨⟨x6, "7", some 14⟩, [], false⟩,
    ⟨⟨x6, "8", some 15⟩, [], false⟩,
    ⟨⟨x6, "9", some 16⟩, [], false⟩,
    ⟨⟨x6, "10", some 17⟩, [], false⟩,
    ⟨⟨x6, "10/a", some 18⟩, [], false⟩,
    ⟨⟨x6, "10/a/A", some 19⟩, [], false⟩,
    ⟨⟨x6, "10/a/B", some 20⟩, [], false⟩,
    ⟨⟨x6, "10/b", some 21⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s811_010_0008 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩,
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x7, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x7, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x7, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x7, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x7, "2", some 8⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 11⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 12⟩, [], false⟩,
    ⟨⟨x7, "3", some 13⟩, [], false⟩,
    ⟨⟨x7, "4", some 14⟩, [], false⟩,
    ⟨⟨x7, "5", some 15⟩, [], false⟩,
    ⟨⟨x7, "5/a", some 16⟩, [], false⟩,
    ⟨⟨x7, "5/b", some 17⟩, [], false⟩,
    ⟨⟨x7, "5/c", some 18⟩, [], false⟩,
    ⟨⟨x7, "5/c/A", some 19⟩, [], false⟩,
    ⟨⟨x7, "5/c/B", some 20⟩, [], false⟩,
    ⟨⟨x7, "5/d", some 21⟩, [], false⟩,
    ⟨⟨x7, "5/e", some 22⟩, [], false⟩,
    ⟨⟨x7, "5/f", some 23⟩, [], false⟩,
    ⟨⟨x7, "5/g", some 24⟩, [], false⟩,
    ⟨⟨x7, "5/h", some 25⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s811_010_0015 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_010_0021 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_010_0025 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_010_0040 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_010_0045 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x12, "3/b", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_010_0066 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩,
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩,
    ⟨⟨x13, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_010_0068 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x14, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x14, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x14, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x14, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x14, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x14, "2", some 8⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 11⟩, [], false⟩,
    ⟨⟨x14, "3", some 12⟩, [], false⟩,
    ⟨⟨x14, "4", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s811_010_0071 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s811_010_0080 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_010_0084 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "4", some 3⟩, [], false⟩,
    ⟨⟨x17, "5", some 4⟩, [], false⟩,
    ⟨⟨x17, "6", some 5⟩, [], false⟩,
    ⟨⟨x17, "7", some 6⟩, [], false⟩,
    ⟨⟨x17, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x17, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x17, "7/c", some 9⟩, [], false⟩,
    ⟨⟨x17, "7/d", some 10⟩, [], false⟩,
    ⟨⟨x17, "7/d/A", some 11⟩, [], false⟩,
    ⟨⟨x17, "7/d/B", some 12⟩, [], false⟩,
    ⟨⟨x17, "7/d/C", some 13⟩, [], false⟩,
    ⟨⟨x17, "7/d/D", some 14⟩, [], false⟩,
    ⟨⟨x17, "7/d/E", some 15⟩, [], false⟩,
    ⟨⟨x17, "7/d/F", some 16⟩, [], false⟩,
    ⟨⟨x17, "7/d/G", some 17⟩, [], false⟩,
    ⟨⟨x17, "8", some 18⟩, [], false⟩,
    ⟨⟨x17, "9", some 19⟩, [], false⟩,
    ⟨⟨x17, "10", some 20⟩, [], false⟩,
    ⟨⟨x17, "11", some 21⟩, [], false⟩,
    ⟨⟨x17, "12", some 22⟩, [], false⟩,
    ⟨⟨x17, "13", some 23⟩, [], false⟩,
    ⟨⟨x17, "14", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s811_010_0085 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x18, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x18, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x18, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x18, "4", some 7⟩, [], false⟩,
    ⟨⟨x18, "4/a", some 8⟩, [], false⟩,
    ⟨⟨x18, "4/b", some 9⟩, [], false⟩,
    ⟨⟨x18, "4/c", some 10⟩, [], false⟩,
    ⟨⟨x18, "4/d", some 11⟩, [], false⟩,
    ⟨⟨x18, "4/e", some 12⟩, [], false⟩,
    ⟨⟨x18, "4/f", some 13⟩, [], false⟩,
    ⟨⟨x18, "5", some 14⟩, [], false⟩,
    ⟨⟨x18, "5/a", some 15⟩, [], false⟩,
    ⟨⟨x18, "5/b", some 16⟩, [], false⟩,
    ⟨⟨x18, "5/c", some 17⟩, [], false⟩,
    ⟨⟨x18, "6", some 18⟩, [], false⟩,
    ⟨⟨x18, "7", some 19⟩, [], false⟩,
    ⟨⟨x18, "8", some 20⟩, [], false⟩,
    ⟨⟨x18, "9", some 21⟩, [], false⟩,
    ⟨⟨x18, "10", some 22⟩, [], false⟩,
    ⟨⟨x18, "11", some 23⟩, [], false⟩,
    ⟨⟨x18, "11/a", some 24⟩, [], false⟩,
    ⟨⟨x18, "11/b", some 25⟩, [], false⟩,
    ⟨⟨x18, "12", some 26⟩, [], false⟩,
    ⟨⟨x18, "13", some 27⟩, [], false⟩,
    ⟨⟨x18, "14", some 28⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s811_010_0086 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩,
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "3", some 2⟩, [], false⟩,
    ⟨⟨x19, "4", some 3⟩, [], false⟩,
    ⟨⟨x19, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x19, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x19, "5", some 6⟩, [], false⟩,
    ⟨⟨x19, "6", some 7⟩, [], false⟩,
    ⟨⟨x19, "7", some 8⟩, [], false⟩,
    ⟨⟨x19, "8", some 9⟩, [], false⟩,
    ⟨⟨x19, "9", some 10⟩, [], false⟩,
    ⟨⟨x19, "9/a", some 11⟩, [], false⟩,
    ⟨⟨x19, "9/b", some 12⟩, [], false⟩,
    ⟨⟨x19, "9/c", some 13⟩, [], false⟩,
    ⟨⟨x19, "10", some 14⟩, [], false⟩,
    ⟨⟨x19, "10/a", some 15⟩, [], false⟩,
    ⟨⟨x19, "10/b", some 16⟩, [], false⟩,
    ⟨⟨x19, "11", some 17⟩, [], false⟩,
    ⟨⟨x19, "11/a", some 18⟩, [], false⟩,
    ⟨⟨x19, "11/b", some 19⟩, [], false⟩,
    ⟨⟨x19, "11/c", some 20⟩, [], false⟩,
    ⟨⟨x19, "12", some 21⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s811_010_0089 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], false⟩,
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "2", some 3⟩, [], false⟩,
    ⟨⟨x20, "3", some 4⟩, [], false⟩,
    ⟨⟨x20, "4", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s811_010_0090 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s811_010_0093 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_010_0095 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x23, "3", some 4⟩, [], false⟩,
    ⟨⟨x23, "4", some 5⟩, [], false⟩,
    ⟨⟨x23, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x23, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x23, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x23, "5/d", some 10⟩, [], false⟩,
    ⟨⟨x23, "6", some 11⟩, [], false⟩,
    ⟨⟨x23, "7", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s811_010_0110 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x24, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x24, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x24, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x24, "2/a/D", some 6⟩, [], false⟩,
    ⟨⟨x24, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x24, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x24, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x24, "3", some 10⟩, [], false⟩,
    ⟨⟨x24, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x24, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x24, "3/b/A", some 13⟩, [], false⟩,
    ⟨⟨x24, "3/b/B", some 14⟩, [], false⟩,
    ⟨⟨x24, "4", some 15⟩, [], false⟩,
    ⟨⟨x24, "4/a", some 16⟩, [], false⟩,
    ⟨⟨x24, "4/b", some 17⟩, [], false⟩,
    ⟨⟨x24, "5", some 18⟩, [], false⟩,
    ⟨⟨x24, "6", some 19⟩, [], false⟩,
    ⟨⟨x24, "7", some 20⟩, [], false⟩,
    ⟨⟨x24, "8", some 21⟩, [], false⟩,
    ⟨⟨x24, "9", some 22⟩, [], false⟩,
    ⟨⟨x24, "10", some 23⟩, [], false⟩,
    ⟨⟨x24, "11", some 24⟩, [], false⟩,
    ⟨⟨x24, "12", some 25⟩, [], false⟩,
    ⟨⟨x24, "13", some 26⟩, [], false⟩,
    ⟨⟨x24, "13/a", some 27⟩, [], false⟩,
    ⟨⟨x24, "13/b", some 28⟩, [], false⟩,
    ⟨⟨x24, "13/c", some 29⟩, [], false⟩,
    ⟨⟨x24, "13/c/A", some 30⟩, [], false⟩,
    ⟨⟨x24, "13/c/B", some 31⟩, [], false⟩,
    ⟨⟨x24, "14", some 32⟩, [], false⟩,
    ⟨⟨x24, "15", some 33⟩, [], false⟩,
    ⟨⟨x24, "16", some 34⟩, [], false⟩,
    ⟨⟨x24, "17", some 35⟩, [], false⟩,
    ⟨⟨x24, "18", some 36⟩, [], false⟩,
    ⟨⟨x24, "19", some 37⟩, [], false⟩,
    ⟨⟨x24, "20", some 38⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38]⟩

noncomputable def c_s811_010_0112 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "3", some 2⟩, [], false⟩,
    ⟨⟨x25, "4", some 3⟩, [], false⟩,
    ⟨⟨x25, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_010_0115 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x26, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x26, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x26, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x26, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x26, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x26, "2", some 8⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 9⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x26, "2/c", some 11⟩, [], false⟩,
    ⟨⟨x26, "3", some 12⟩, [], false⟩,
    ⟨⟨x26, "4", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s811_010_0120 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x27, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x27, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x27, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x27, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x27, "1/b", some 6⟩, [], false⟩,
    ⟨⟨x27, "1/b/A", some 7⟩, [], false⟩,
    ⟨⟨x27, "1/b/B", some 8⟩, [], false⟩,
    ⟨⟨x27, "1/b/C", some 9⟩, [], false⟩,
    ⟨⟨x27, "1/c", some 10⟩, [], false⟩,
    ⟨⟨x27, "1/c/A", some 11⟩, [], false⟩,
    ⟨⟨x27, "1/c/B", some 12⟩, [], false⟩,
    ⟨⟨x27, "1/c/C", some 13⟩, [], false⟩,
    ⟨⟨x27, "1/c/D", some 14⟩, [], false⟩,
    ⟨⟨x27, "1/d", some 15⟩, [], false⟩,
    ⟨⟨x27, "1/e", some 16⟩, [], false⟩,
    ⟨⟨x27, "1/f", some 17⟩, [], false⟩,
    ⟨⟨x27, "2", some 18⟩, [], false⟩,
    ⟨⟨x27, "2/a", some 19⟩, [], false⟩,
    ⟨⟨x27, "2/a/A", some 20⟩, [], false⟩,
    ⟨⟨x27, "2/a/B", some 21⟩, [], false⟩,
    ⟨⟨x27, "2/a/C", some 22⟩, [], false⟩,
    ⟨⟨x27, "2/b", some 23⟩, [], false⟩,
    ⟨⟨x27, "2/c", some 24⟩, [], false⟩,
    ⟨⟨x27, "2/d", some 25⟩, [], false⟩,
    ⟨⟨x27, "3", some 26⟩, [], false⟩,
    ⟨⟨x27, "4", some 27⟩, [], false⟩,
    ⟨⟨x27, "4/a", some 28⟩, [], false⟩,
    ⟨⟨x27, "4/b", some 29⟩, [], false⟩,
    ⟨⟨x27, "5", some 30⟩, [], false⟩,
    ⟨⟨x27, "5/a", some 31⟩, [], false⟩,
    ⟨⟨x27, "5/b", some 32⟩, [], false⟩,
    ⟨⟨x27, "6", some 33⟩, [], false⟩,
    ⟨⟨x27, "6/a", some 34⟩, [], false⟩,
    ⟨⟨x27, "6/b", some 35⟩, [], false⟩,
    ⟨⟨x27, "7", some 36⟩, [], false⟩,
    ⟨⟨x27, "7/a", some 37⟩, [], false⟩,
    ⟨⟨x27, "7/b", some 38⟩, [], false⟩,
    ⟨⟨x27, "7/c", some 39⟩, [], false⟩,
    ⟨⟨x27, "8", some 40⟩, [], false⟩,
    ⟨⟨x27, "8/a", some 41⟩, [], false⟩,
    ⟨⟨x27, "8/b", some 42⟩, [], false⟩,
    ⟨⟨x27, "8/c", some 43⟩, [], false⟩,
    ⟨⟨x27, "9", some 44⟩, [], false⟩,
    ⟨⟨x27, "10", some 45⟩, [], false⟩,
    ⟨⟨x27, "11", some 46⟩, [], false⟩,
    ⟨⟨x27, "11/a", some 47⟩, [], false⟩,
    ⟨⟨x27, "11/b", some 48⟩, [], false⟩,
    ⟨⟨x27, "11/c", some 49⟩, [], false⟩,
    ⟨⟨x27, "11/c/A", some 50⟩, [], false⟩,
    ⟨⟨x27, "11/c/B", some 51⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51]⟩

noncomputable def c_s811_010_0130 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_010_0140 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x29, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x29, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x29, "2/c/A", some 5⟩, [], false⟩,
    ⟨⟨x29, "2/c/B", some 6⟩, [], false⟩,
    ⟨⟨x29, "2/c/C", some 7⟩, [], false⟩,
    ⟨⟨x29, "2/c/D", some 8⟩, [], false⟩,
    ⟨⟨x29, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x29, "2/e", some 10⟩, [], false⟩,
    ⟨⟨x29, "3", some 11⟩, [], false⟩,
    ⟨⟨x29, "4", some 12⟩, [], false⟩,
    ⟨⟨x29, "5", some 13⟩, [], false⟩,
    ⟨⟨x29, "6", some 14⟩, [], false⟩,
    ⟨⟨x29, "7", some 15⟩, [], false⟩,
    ⟨⟨x29, "8", some 16⟩, [], false⟩,
    ⟨⟨x29, "8/a", some 17⟩, [], false⟩,
    ⟨⟨x29, "8/b", some 18⟩, [], false⟩,
    ⟨⟨x29, "8/c", some 19⟩, [], false⟩,
    ⟨⟨x29, "8/d", some 20⟩, [], false⟩,
    ⟨⟨x29, "9", some 21⟩, [], false⟩,
    ⟨⟨x29, "10", some 22⟩, [], false⟩,
    ⟨⟨x29, "11", some 23⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s811_015_0000 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩,
    ⟨⟨x30, "4", some 3⟩, [], false⟩,
    ⟨⟨x30, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_015_0002 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], false⟩,
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x31, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x31, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x31, "2", some 4⟩, [], false⟩,
    ⟨⟨x31, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x31, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x31, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x31, "2/d", some 8⟩, [], false⟩,
    ⟨⟨x31, "2/e", some 9⟩, [], false⟩,
    ⟨⟨x31, "3", some 10⟩, [], false⟩,
    ⟨⟨x31, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x31, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x31, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x31, "4", some 14⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s811_015_0005 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x32, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x32, "1/c/A", some 4⟩, [], false⟩,
    ⟨⟨x32, "1/c/B", some 5⟩, [], false⟩,
    ⟨⟨x32, "1/c/C", some 6⟩, [], false⟩,
    ⟨⟨x32, "1/c/C/i", some 7⟩, [], false⟩,
    ⟨⟨x32, "1/c/C/ii", some 8⟩, [], false⟩,
    ⟨⟨x32, "1/c/C/iii", some 9⟩, [], false⟩,
    ⟨⟨x32, "1/c/C/iv", some 10⟩, [], false⟩,
    ⟨⟨x32, "1/c/C/v", some 11⟩, [], false⟩,
    ⟨⟨x32, "1/c/C/vi", some 12⟩, [], false⟩,
    ⟨⟨x32, "1/c/C/vii", some 13⟩, [], false⟩,
    ⟨⟨x32, "1/c/C/viii", some 14⟩, [], false⟩,
    ⟨⟨x32, "1/c/D", some 15⟩, [], false⟩,
    ⟨⟨x32, "1/c/E", some 16⟩, [], false⟩,
    ⟨⟨x32, "1/d", some 17⟩, [], false⟩,
    ⟨⟨x32, "1/e", some 18⟩, [], false⟩,
    ⟨⟨x32, "2", some 19⟩, [], false⟩,
    ⟨⟨x32, "3", some 20⟩, [], false⟩,
    ⟨⟨x32, "3/a", some 21⟩, [], false⟩,
    ⟨⟨x32, "3/b", some 22⟩, [], false⟩,
    ⟨⟨x32, "4", some 23⟩, [], false⟩,
    ⟨⟨x32, "5", some 24⟩, [], false⟩,
    ⟨⟨x32, "6/a", some 26⟩, [], false⟩,
    ⟨⟨x32, "6/b", some 27⟩, [], false⟩,
    ⟨⟨x32, "7", some 28⟩, [], false⟩,
    ⟨⟨x32, "7/a", some 29⟩, [], false⟩,
    ⟨⟨x32, "7/b", some 30⟩, [], false⟩,
    ⟨⟨x32, "7/b/A", some 31⟩, [], false⟩,
    ⟨⟨x32, "7/b/B", some 32⟩, [], false⟩,
    ⟨⟨x32, "7/b/C", some 33⟩, [], false⟩,
    ⟨⟨x32, "7/c", some 34⟩, [], false⟩,
    ⟨⟨x32, "7/c/A", some 35⟩, [], false⟩,
    ⟨⟨x32, "7/c/B", some 36⟩, [], false⟩,
    ⟨⟨x32, "7/d", some 37⟩, [], false⟩,
    ⟨⟨x32, "7/e", some 38⟩, [], false⟩,
    ⟨⟨x32, "8", some 39⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39]⟩

noncomputable def c_s811_015_0006 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x33, "2", some 3⟩, [], false⟩,
    ⟨⟨x33, "3", some 4⟩, [], false⟩,
    ⟨⟨x33, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x33, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x33, "3/c", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s811_015_0010 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], false⟩,
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩,
    ⟨⟨x34, "3", some 2⟩, [], false⟩,
    ⟨⟨x34, "4", some 3⟩, [], false⟩,
    ⟨⟨x34, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_015_0011 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x35, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x35, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s811_015_0025 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s811_015_0030 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "2", some 1⟩, [], false⟩,
    ⟨⟨x37, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x37, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x37, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x37, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x37, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x37, "3", some 7⟩, [], false⟩,
    ⟨⟨x37, "4", some 8⟩, [], false⟩,
    ⟨⟨x37, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x37, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x37, "4/b/A", some 11⟩, [], false⟩,
    ⟨⟨x37, "4/b/B", some 12⟩, [], false⟩,
    ⟨⟨x37, "4/b/C", some 13⟩, [], false⟩,
    ⟨⟨x37, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x37, "5", some 15⟩, [], false⟩,
    ⟨⟨x37, "5/a", some 16⟩, [], false⟩,
    ⟨⟨x37, "5/b", some 17⟩, [], false⟩,
    ⟨⟨x37, "6", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s811_015_0031 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "2", some 1⟩, [], false⟩,
    ⟨⟨x38, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x38, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x38, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x38, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x38, "3", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_015_0045 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x39, "2", some 4⟩, [], false⟩,
    ⟨⟨x39, "3", some 5⟩, [], false⟩,
    ⟨⟨x39, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_015_0066 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩,
    ⟨⟨x40, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x40, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x40, "3", some 4⟩, [], false⟩,
    ⟨⟨x40, "4", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s811_015_0070 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "2", some 1⟩, [], false⟩,
    ⟨⟨x41, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x41, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x41, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x41, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/i", some 6⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/ii", some 7⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/iii", some 8⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/iv", some 9⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/v", some 10⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/vi", some 11⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/vii", some 12⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/viii", some 13⟩, [], false⟩,
    ⟨⟨x41, "2/b/B/ix", some 14⟩, [], false⟩,
    ⟨⟨x41, "2/c", some 15⟩, [], false⟩,
    ⟨⟨x41, "2/c/A", some 16⟩, [], false⟩,
    ⟨⟨x41, "2/c/B", some 17⟩, [], false⟩,
    ⟨⟨x41, "2/c/C", some 18⟩, [], false⟩,
    ⟨⟨x41, "2/c/D", some 19⟩, [], false⟩,
    ⟨⟨x41, "2/c/E", some 20⟩, [], false⟩,
    ⟨⟨x41, "3", some 21⟩, [], false⟩,
    ⟨⟨x41, "3/a", some 22⟩, [], false⟩,
    ⟨⟨x41, "3/a/A", some 23⟩, [], false⟩,
    ⟨⟨x41, "3/a/B", some 24⟩, [], false⟩,
    ⟨⟨x41, "3/b", some 25⟩, [], false⟩,
    ⟨⟨x41, "3/b/A", some 26⟩, [], false⟩,
    ⟨⟨x41, "3/b/B", some 27⟩, [], false⟩,
    ⟨⟨x41, "3/c", some 28⟩, [], false⟩,
    ⟨⟨x41, "3/c/A", some 29⟩, [], false⟩,
    ⟨⟨x41, "3/c/B", some 30⟩, [], false⟩,
    ⟨⟨x41, "3/d", some 31⟩, [], false⟩,
    ⟨⟨x41, "3/d/A", some 32⟩, [], false⟩,
    ⟨⟨x41, "3/d/B", some 33⟩, [], false⟩,
    ⟨⟨x41, "3/e", some 34⟩, [], false⟩,
    ⟨⟨x41, "4", some 35⟩, [], false⟩,
    ⟨⟨x41, "5", some 36⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36]⟩

noncomputable def c_s811_015_0080 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], false⟩,
    ⟨⟨x42, "2", some 1⟩, [], false⟩,
    ⟨⟨x42, "3", some 2⟩, [], false⟩,
    ⟨⟨x42, "4", some 3⟩, [], false⟩,
    ⟨⟨x42, "5", some 4⟩, [], false⟩,
    ⟨⟨x42, "6", some 5⟩, [], false⟩,
    ⟨⟨x42, "7", some 6⟩, [], false⟩,
    ⟨⟨x42, "8", some 7⟩, [], false⟩,
    ⟨⟨x42, "9", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s811_020_0006 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_020_0011 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_021_0005 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_030_0011 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_030_0020 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], false⟩,
    ⟨⟨x47, "2", some 1⟩, [], false⟩,
    ⟨⟨x47, "3", some 2⟩, [], false⟩,
    ⟨⟨x47, "4", some 3⟩, [], false⟩,
    ⟨⟨x47, "5", some 4⟩, [], false⟩,
    ⟨⟨x47, "6", some 5⟩, [], false⟩,
    ⟨⟨x47, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_030_0030 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [], false⟩,
    ⟨⟨x48, "2", some 1⟩, [], false⟩,
    ⟨⟨x48, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x48, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x48, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x48, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x48, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x48, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x48, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x48, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x48, "2/i", some 10⟩, [], false⟩,
    ⟨⟨x48, "2/j", some 11⟩, [], false⟩,
    ⟨⟨x48, "2/k", some 12⟩, [], false⟩,
    ⟨⟨x48, "2/l", some 13⟩, [], false⟩,
    ⟨⟨x48, "2/m", some 14⟩, [], false⟩,
    ⟨⟨x48, "2/n", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s811_035_0000 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [], false⟩,
    ⟨⟨x49, "2", some 1⟩, [], false⟩,
    ⟨⟨x49, "3", some 2⟩, [], false⟩,
    ⟨⟨x49, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s811_035_0001 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [], false⟩,
    ⟨⟨x50, "2", some 1⟩, [], false⟩,
    ⟨⟨x50, "3", some 2⟩, [], false⟩,
    ⟨⟨x50, "4", some 3⟩, [], false⟩,
    ⟨⟨x50, "5", some 4⟩, [], false⟩,
    ⟨⟨x50, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x50, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x50, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x50, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x50, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x50, "5/f", some 10⟩, [], false⟩,
    ⟨⟨x50, "6", some 11⟩, [], false⟩,
    ⟨⟨x50, "7", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s811_035_0005 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [], false⟩,
    ⟨⟨x51, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x51, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x51, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x51, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x51, "2/a/D", some 6⟩, [], false⟩,
    ⟨⟨x51, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x51, "3", some 8⟩, [], false⟩,
    ⟨⟨x51, "3/a", some 9⟩, [], false⟩,
    ⟨⟨x51, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x51, "3/c", some 11⟩, [], false⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s811_035_0007 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [], false⟩,
    ⟨⟨x52, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x52, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x52, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x52, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x52, "2", some 5⟩, [], false⟩,
    ⟨⟨x52, "3", some 6⟩, [], false⟩,
    ⟨⟨x52, "4", some 7⟩, [], false⟩,
    ⟨⟨x52, "5", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s811_035_0008 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [], false⟩,
    ⟨⟨x53, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_035_0015 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [], false⟩,
    ⟨⟨x54, "1", some 0⟩, [], false⟩,
    ⟨⟨x54, "2", some 1⟩, [], false⟩,
    ⟨⟨x54, "3", some 2⟩, [], false⟩,
    ⟨⟨x54, "4", some 3⟩, [], false⟩,
    ⟨⟨x54, "5", some 4⟩, [], false⟩,
    ⟨⟨x54, "6", some 5⟩, [], false⟩,
    ⟨⟨x54, "7", some 6⟩, [], false⟩,
    ⟨⟨x54, "8", some 7⟩, [], false⟩,
    ⟨⟨x54, "9", some 8⟩, [], false⟩,
    ⟨⟨x54, "10", some 9⟩, [], false⟩,
    ⟨⟨x54, "11", some 10⟩, [], false⟩,
    ⟨⟨x54, "12", some 11⟩, [], false⟩,
    ⟨⟨x54, "13", some 12⟩, [], false⟩,
    ⟨⟨x54, "14", some 13⟩, [], false⟩,
    ⟨⟨x54, "15", some 14⟩, [], false⟩,
    ⟨⟨x54, "16", some 15⟩, [], false⟩,
    ⟨⟨x54, "17", some 16⟩, [], false⟩,
    ⟨⟨x54, "18", some 17⟩, [], false⟩,
    ⟨⟨x54, "18/a", some 18⟩, [], false⟩,
    ⟨⟨x54, "18/b", some 19⟩, [], false⟩,
    ⟨⟨x54, "19", some 20⟩, [], false⟩,
    ⟨⟨x54, "20", some 21⟩, [], false⟩,
    ⟨⟨x54, "21", some 22⟩, [], false⟩,
    ⟨⟨x54, "22", some 23⟩, [], false⟩,
    ⟨⟨x54, "23", some 24⟩, [], false⟩,
    ⟨⟨x54, "24", some 25⟩, [], false⟩,
    ⟨⟨x54, "25", some 26⟩, [], false⟩,
    ⟨⟨x54, "26", some 27⟩, [], false⟩,
    ⟨⟨x54, "27", some 28⟩, [], false⟩,
    ⟨⟨x54, "27/a", some 29⟩, [], false⟩,
    ⟨⟨x54, "27/a/A", some 30⟩, [], false⟩,
    ⟨⟨x54, "27/a/B", some 31⟩, [], false⟩,
    ⟨⟨x54, "27/a/C", some 32⟩, [], false⟩,
    ⟨⟨x54, "27/a/D", some 33⟩, [], false⟩,
    ⟨⟨x54, "27/b", some 34⟩, [], false⟩,
    ⟨⟨x54, "28", some 35⟩, [], false⟩,
    ⟨⟨x54, "29", some 36⟩, [], false⟩,
    ⟨⟨x54, "30", some 37⟩, [], false⟩,
    ⟨⟨x54, "30/a", some 38⟩, [], false⟩,
    ⟨⟨x54, "30/a/A", some 39⟩, [], false⟩,
    ⟨⟨x54, "30/a/B", some 40⟩, [], false⟩,
    ⟨⟨x54, "30/a/C", some 41⟩, [], false⟩,
    ⟨⟨x54, "30/b", some 42⟩, [], false⟩,
    ⟨⟨x54, "31", some 43⟩, [], false⟩,
    ⟨⟨x54, "32", some 44⟩, [], false⟩,
    ⟨⟨x54, "33", some 45⟩, [], false⟩,
    ⟨⟨x54, "34", some 46⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46]⟩

noncomputable def c_s811_035_0019 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "", none⟩, [], false⟩,
    ⟨⟨x55, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x55, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x55, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x55, "2", some 4⟩, [], false⟩,
    ⟨⟨x55, "3", some 5⟩, [], false⟩,
    ⟨⟨x55, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x55, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x55, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x55, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x55, "3/e", some 10⟩, [], false⟩,
    ⟨⟨x55, "3/f", some 11⟩, [], false⟩,
    ⟨⟨x55, "3/g", some 12⟩, [], false⟩,
    ⟨⟨x55, "3/h", some 13⟩, [], false⟩,
    ⟨⟨x55, "3/i", some 14⟩, [], false⟩,
    ⟨⟨x55, "3/j", some 15⟩, [], false⟩,
    ⟨⟨x55, "3/k", some 16⟩, [], false⟩,
    ⟨⟨x55, "3/l", some 17⟩, [], false⟩,
    ⟨⟨x55, "4", some 18⟩, [], false⟩,
    ⟨⟨x55, "4/a", some 19⟩, [], false⟩,
    ⟨⟨x55, "4/b", some 20⟩, [], false⟩,
    ⟨⟨x55, "4/c", some 21⟩, [], false⟩,
    ⟨⟨x55, "4/d", some 22⟩, [], false⟩,
    ⟨⟨x55, "4/e", some 23⟩, [], false⟩,
    ⟨⟨x55, "4/f", some 24⟩, [], false⟩,
    ⟨⟨x55, "4/g", some 25⟩, [], false⟩,
    ⟨⟨x55, "4/h", some 26⟩, [], false⟩,
    ⟨⟨x55, "4/i", some 27⟩, [], false⟩,
    ⟨⟨x55, "4/j", some 28⟩, [], false⟩,
    ⟨⟨x55, "4/k", some 29⟩, [], false⟩,
    ⟨⟨x55, "5", some 30⟩, [], false⟩,
    ⟨⟨x55, "5/a", some 31⟩, [], false⟩,
    ⟨⟨x55, "5/b", some 32⟩, [], false⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s811_035_0025 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s811_035_0036 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def all : List Coverage := [c_s811_001_0001, c_s811_001_0005, c_s811_001_0010, c_s811_001_0025, c_s811_001_0060, c_s811_001_0070, c_s811_010_0005, c_s811_010_0008, c_s811_010_0015, c_s811_010_0021, c_s811_010_0025, c_s811_010_0040, c_s811_010_0045, c_s811_010_0066, c_s811_010_0068, c_s811_010_0071, c_s811_010_0080, c_s811_010_0084, c_s811_010_0085, c_s811_010_0086, c_s811_010_0089, c_s811_010_0090, c_s811_010_0093, c_s811_010_0095, c_s811_010_0110, c_s811_010_0112, c_s811_010_0115, c_s811_010_0120, c_s811_010_0130, c_s811_010_0140, c_s811_015_0000, c_s811_015_0002, c_s811_015_0005, c_s811_015_0006, c_s811_015_0010, c_s811_015_0011, c_s811_015_0025, c_s811_015_0030, c_s811_015_0031, c_s811_015_0045, c_s811_015_0066, c_s811_015_0070, c_s811_015_0080, c_s811_020_0006, c_s811_020_0011, c_s811_021_0005, c_s811_030_0011, c_s811_030_0020, c_s811_030_0030, c_s811_035_0000, c_s811_035_0001, c_s811_035_0005, c_s811_035_0007, c_s811_035_0008, c_s811_035_0015, c_s811_035_0019, c_s811_035_0025, c_s811_035_0036]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s811_001_0001, c_s811_001_0005, c_s811_001_0010, c_s811_001_0025, c_s811_001_0060, c_s811_001_0070, c_s811_010_0005, c_s811_010_0008, c_s811_010_0015, c_s811_010_0021, c_s811_010_0025, c_s811_010_0040, c_s811_010_0045, c_s811_010_0066, c_s811_010_0068, c_s811_010_0071, c_s811_010_0080, c_s811_010_0084, c_s811_010_0085, c_s811_010_0086, c_s811_010_0089, c_s811_010_0090, c_s811_010_0093, c_s811_010_0095, c_s811_010_0110, c_s811_010_0112, c_s811_010_0115].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s811_010_0120, c_s811_010_0130, c_s811_010_0140, c_s811_015_0000, c_s811_015_0002, c_s811_015_0005, c_s811_015_0006, c_s811_015_0010, c_s811_015_0011, c_s811_015_0025, c_s811_015_0030, c_s811_015_0031, c_s811_015_0045, c_s811_015_0066, c_s811_015_0070, c_s811_015_0080, c_s811_020_0006, c_s811_020_0011, c_s811_021_0005, c_s811_030_0011, c_s811_030_0020, c_s811_030_0030, c_s811_035_0000, c_s811_035_0001, c_s811_035_0005, c_s811_035_0007].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s811_035_0008, c_s811_035_0015, c_s811_035_0019, c_s811_035_0025, c_s811_035_0036].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T811.N0
