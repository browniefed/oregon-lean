import UsLaw.Kernel.Norm
import States.OR.Admin.T850.S0

namespace States.OR.Rules.Admin.T850.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T850.«s850-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T850.«s850-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T850.«s850-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T850.«s850-001-0015»
noncomputable abbrev x4 : Sec := States.OR.Admin.T850.«s850-005-0175»
noncomputable abbrev x5 : Sec := States.OR.Admin.T850.«s850-005-0190»
noncomputable abbrev x6 : Sec := States.OR.Admin.T850.«s850-010-0005»
noncomputable abbrev x7 : Sec := States.OR.Admin.T850.«s850-010-0160»
noncomputable abbrev x8 : Sec := States.OR.Admin.T850.«s850-010-0170»
noncomputable abbrev x9 : Sec := States.OR.Admin.T850.«s850-010-0180»
noncomputable abbrev x10 : Sec := States.OR.Admin.T850.«s850-010-0310»
noncomputable abbrev x11 : Sec := States.OR.Admin.T850.«s850-010-0350»
noncomputable abbrev x12 : Sec := States.OR.Admin.T850.«s850-010-0360»
noncomputable abbrev x13 : Sec := States.OR.Admin.T850.«s850-010-0370»
noncomputable abbrev x14 : Sec := States.OR.Admin.T850.«s850-010-0380»
noncomputable abbrev x15 : Sec := States.OR.Admin.T850.«s850-010-0390»
noncomputable abbrev x16 : Sec := States.OR.Admin.T850.«s850-010-0400»
noncomputable abbrev x17 : Sec := States.OR.Admin.T850.«s850-010-0410»
noncomputable abbrev x18 : Sec := States.OR.Admin.T850.«s850-020-0000»
noncomputable abbrev x19 : Sec := States.OR.Admin.T850.«s850-020-0020»
noncomputable abbrev x20 : Sec := States.OR.Admin.T850.«s850-020-0025»
noncomputable abbrev x21 : Sec := States.OR.Admin.T850.«s850-020-0030»
noncomputable abbrev x22 : Sec := States.OR.Admin.T850.«s850-030-0005»
noncomputable abbrev x23 : Sec := States.OR.Admin.T850.«s850-030-0010»
noncomputable abbrev x24 : Sec := States.OR.Admin.T850.«s850-030-0020»
noncomputable abbrev x25 : Sec := States.OR.Admin.T850.«s850-030-0030»
noncomputable abbrev x26 : Sec := States.OR.Admin.T850.«s850-030-0035»
noncomputable abbrev x27 : Sec := States.OR.Admin.T850.«s850-030-0055»
noncomputable abbrev x28 : Sec := States.OR.Admin.T850.«s850-030-0060»
noncomputable abbrev x29 : Sec := States.OR.Admin.T850.«s850-030-0065»
noncomputable abbrev x30 : Sec := States.OR.Admin.T850.«s850-030-0070»
noncomputable abbrev x31 : Sec := States.OR.Admin.T850.«s850-030-0080»
noncomputable abbrev x32 : Sec := States.OR.Admin.T850.«s850-030-0090»
noncomputable abbrev x33 : Sec := States.OR.Admin.T850.«s850-030-0110»
noncomputable abbrev x34 : Sec := States.OR.Admin.T850.«s850-030-0195»
noncomputable abbrev x35 : Sec := States.OR.Admin.T850.«s850-035-0230»
noncomputable abbrev x36 : Sec := States.OR.Admin.T850.«s850-040-0210»
noncomputable abbrev x37 : Sec := States.OR.Admin.T850.«s850-040-0215»
noncomputable abbrev x38 : Sec := States.OR.Admin.T850.«s850-040-0230»
noncomputable abbrev x39 : Sec := States.OR.Admin.T850.«s850-040-0240»
noncomputable abbrev x40 : Sec := States.OR.Admin.T850.«s850-040-0250»
noncomputable abbrev x41 : Sec := States.OR.Admin.T850.«s850-050-0010»
noncomputable abbrev x42 : Sec := States.OR.Admin.T850.«s850-050-0120»
noncomputable abbrev x43 : Sec := States.OR.Admin.T850.«s850-050-0130»
noncomputable abbrev x44 : Sec := States.OR.Admin.T850.«s850-050-0140»
noncomputable abbrev x45 : Sec := States.OR.Admin.T850.«s850-050-0150»
noncomputable abbrev x46 : Sec := States.OR.Admin.T850.«s850-050-0190»
noncomputable abbrev x47 : Sec := States.OR.Admin.T850.«s850-050-0200»
noncomputable abbrev x48 : Sec := States.OR.Admin.T850.«s850-060-0215»
noncomputable abbrev x49 : Sec := States.OR.Admin.T850.«s850-060-0220»
noncomputable abbrev x50 : Sec := States.OR.Admin.T850.«s850-060-0223»
noncomputable abbrev x51 : Sec := States.OR.Admin.T850.«s850-060-0226»

noncomputable def c_s850_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s850_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/d/A", some 6⟩, [], false⟩,
    ⟨⟨x2, "2/d/B", some 7⟩, [], false⟩,
    ⟨⟨x2, "2/d/C", some 8⟩, [], false⟩,
    ⟨⟨x2, "2/d/D", some 9⟩, [], false⟩,
    ⟨⟨x2, "2/d/E", some 10⟩, [], false⟩,
    ⟨⟨x2, "3", some 11⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 12⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 13⟩, [], false⟩,
    ⟨⟨x2, "4", some 14⟩, [], false⟩,
    ⟨⟨x2, "4/a", some 15⟩, [], false⟩,
    ⟨⟨x2, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x2, "4/c", some 17⟩, [], false⟩,
    ⟨⟨x2, "4/d", some 18⟩, [], false⟩,
    ⟨⟨x2, "5", some 19⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s850_001_0015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "3", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s850_005_0175 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_005_0190 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x5, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x5, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x5, "3", some 5⟩, [], false⟩,
    ⟨⟨x5, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x5, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x5, "3/c", some 8⟩, [], false⟩,
    ⟨⟨x5, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x5, "3/e", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s850_010_0005 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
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
    ⟨⟨x6, "12", some 11⟩, [], false⟩,
    ⟨⟨x6, "13", some 12⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s850_010_0160 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_010_0170 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_010_0180 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s850_010_0310 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x10, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x10, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x10, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x10, "2/f/A", some 8⟩, [], false⟩,
    ⟨⟨x10, "2/f/B", some 9⟩, [], false⟩,
    ⟨⟨x10, "2/f/C", some 10⟩, [], false⟩,
    ⟨⟨x10, "2/f/D", some 11⟩, [], false⟩,
    ⟨⟨x10, "2/f/E", some 12⟩, [], false⟩,
    ⟨⟨x10, "2/f/F", some 13⟩, [], false⟩,
    ⟨⟨x10, "2/f/G", some 14⟩, [], false⟩,
    ⟨⟨x10, "2/f/H", some 15⟩, [], false⟩,
    ⟨⟨x10, "3", some 16⟩, [], false⟩,
    ⟨⟨x10, "3/a", some 17⟩, [], false⟩,
    ⟨⟨x10, "3/b", some 18⟩, [], false⟩,
    ⟨⟨x10, "3/c", some 19⟩, [], false⟩,
    ⟨⟨x10, "3/d", some 20⟩, [], false⟩,
    ⟨⟨x10, "3/e", some 21⟩, [], false⟩,
    ⟨⟨x10, "3/e/A", some 22⟩, [], false⟩,
    ⟨⟨x10, "3/e/B", some 23⟩, [], false⟩,
    ⟨⟨x10, "3/e/C", some 24⟩, [], false⟩,
    ⟨⟨x10, "3/e/D", some 25⟩, [], false⟩,
    ⟨⟨x10, "3/e/D/i", some 26⟩, [], false⟩,
    ⟨⟨x10, "3/e/D/ii", some 27⟩, [], false⟩,
    ⟨⟨x10, "3/e/E", some 28⟩, [], false⟩,
    ⟨⟨x10, "3/e/F", some 29⟩, [], false⟩,
    ⟨⟨x10, "4", some 30⟩, [], false⟩,
    ⟨⟨x10, "5", some 31⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s850_010_0350 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s850_010_0360 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s850_010_0370 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s850_010_0380 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩,
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "4", some 3⟩, [], false⟩,
    ⟨⟨x14, "5", some 4⟩, [], false⟩,
    ⟨⟨x14, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s850_010_0390 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s850_010_0400 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s850_010_0410 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_020_0000 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s850_020_0020 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x19, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x19, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x19, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x19, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x19, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x19, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x19, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x19, "1/k", some 11⟩, [], false⟩,
    ⟨⟨x19, "1/l", some 12⟩, [], false⟩,
    ⟨⟨x19, "2", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s850_020_0025 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s850_020_0030 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_030_0005 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x22, "2", some 3⟩, [], false⟩,
    ⟨⟨x22, "3", some 4⟩, [], false⟩,
    ⟨⟨x22, "4", some 5⟩, [], false⟩,
    ⟨⟨x22, "5", some 6⟩, [], false⟩,
    ⟨⟨x22, "6", some 7⟩, [], false⟩,
    ⟨⟨x22, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x22, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x22, "6/c", some 10⟩, [], false⟩,
    ⟨⟨x22, "6/d", some 11⟩, [], false⟩,
    ⟨⟨x22, "7", some 12⟩, [], false⟩,
    ⟨⟨x22, "8", some 13⟩, [], false⟩,
    ⟨⟨x22, "9", some 14⟩, [], false⟩,
    ⟨⟨x22, "9/a", some 15⟩, [], false⟩,
    ⟨⟨x22, "9/b", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s850_030_0010 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x23, "3", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s850_030_0020 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "3", some 2⟩, [], false⟩,
    ⟨⟨x24, "4", some 3⟩, [], false⟩,
    ⟨⟨x24, "5", some 4⟩, [], false⟩,
    ⟨⟨x24, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s850_030_0030 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x25, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x25, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x25, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x25, "3", some 6⟩, [], false⟩,
    ⟨⟨x25, "4", some 7⟩, [], false⟩,
    ⟨⟨x25, "5", some 8⟩, [], false⟩,
    ⟨⟨x25, "5/a", some 9⟩, [], false⟩,
    ⟨⟨x25, "5/b", some 10⟩, [], false⟩,
    ⟨⟨x25, "5/c", some 11⟩, [], false⟩,
    ⟨⟨x25, "5/d", some 12⟩, [], false⟩,
    ⟨⟨x25, "5/e", some 13⟩, [], false⟩,
    ⟨⟨x25, "5/f", some 14⟩, [], false⟩,
    ⟨⟨x25, "5/g", some 15⟩, [], false⟩,
    ⟨⟨x25, "5/h", some 16⟩, [], false⟩,
    ⟨⟨x25, "5/i", some 17⟩, [], false⟩,
    ⟨⟨x25, "6", some 18⟩, [], false⟩,
    ⟨⟨x25, "6/a", some 19⟩, [], false⟩,
    ⟨⟨x25, "6/b", some 20⟩, [], false⟩,
    ⟨⟨x25, "6/c", some 21⟩, [], false⟩,
    ⟨⟨x25, "6/d", some 22⟩, [], false⟩,
    ⟨⟨x25, "7", some 23⟩, [], false⟩,
    ⟨⟨x25, "8", some 24⟩, [], false⟩,
    ⟨⟨x25, "9", some 25⟩, [], false⟩,
    ⟨⟨x25, "10", some 26⟩, [], false⟩,
    ⟨⟨x25, "11", some 27⟩, [], false⟩,
    ⟨⟨x25, "12", some 28⟩, [], false⟩,
    ⟨⟨x25, "13", some 29⟩, [], false⟩,
    ⟨⟨x25, "14", some 30⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s850_030_0035 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x26, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x26, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x26, "1/b/C", some 5⟩, [], false⟩,
    ⟨⟨x26, "1/b/D", some 6⟩, [], false⟩,
    ⟨⟨x26, "1/c", some 7⟩, [], false⟩,
    ⟨⟨x26, "1/d", some 8⟩, [], false⟩,
    ⟨⟨x26, "2", some 9⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x26, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x26, "2/d", some 13⟩, [], false⟩,
    ⟨⟨x26, "3", some 14⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 15⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 16⟩, [], false⟩,
    ⟨⟨x26, "4", some 17⟩, [], false⟩,
    ⟨⟨x26, "5", some 18⟩, [], false⟩,
    ⟨⟨x26, "5/a", some 19⟩, [], false⟩,
    ⟨⟨x26, "5/b", some 20⟩, [], false⟩,
    ⟨⟨x26, "6", some 21⟩, [], false⟩,
    ⟨⟨x26, "6/a", some 22⟩, [], false⟩,
    ⟨⟨x26, "6/b", some 23⟩, [], false⟩,
    ⟨⟨x26, "6/c", some 24⟩, [], false⟩,
    ⟨⟨x26, "7", some 25⟩, [], false⟩,
    ⟨⟨x26, "8", some 26⟩, [], false⟩,
    ⟨⟨x26, "8/a", some 27⟩, [], false⟩,
    ⟨⟨x26, "8/b", some 28⟩, [], false⟩,
    ⟨⟨x26, "8/c", some 29⟩, [], false⟩,
    ⟨⟨x26, "8/d", some 30⟩, [], false⟩,
    ⟨⟨x26, "9", some 31⟩, [], false⟩,
    ⟨⟨x26, "10", some 32⟩, [], false⟩,
    ⟨⟨x26, "11", some 33⟩, [], false⟩,
    ⟨⟨x26, "12", some 34⟩, [], false⟩,
    ⟨⟨x26, "13", some 35⟩, [], false⟩,
    ⟨⟨x26, "14", some 36⟩, [], false⟩,
    ⟨⟨x26, "15", some 37⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37]⟩

noncomputable def c_s850_030_0055 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x27, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x27, "3", some 4⟩, [], false⟩,
    ⟨⟨x27, "4", some 5⟩, [], false⟩,
    ⟨⟨x27, "5", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s850_030_0060 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x28, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x28, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x28, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x28, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x28, "2/e/A", some 7⟩, [], false⟩,
    ⟨⟨x28, "2/e/B", some 8⟩, [], false⟩,
    ⟨⟨x28, "2/e/C", some 9⟩, [], false⟩,
    ⟨⟨x28, "2/e/D", some 10⟩, [], false⟩,
    ⟨⟨x28, "2/e/E", some 11⟩, [], false⟩,
    ⟨⟨x28, "2/e/F", some 12⟩, [], false⟩,
    ⟨⟨x28, "3", some 13⟩, [], false⟩,
    ⟨⟨x28, "3/a", some 14⟩, [], false⟩,
    ⟨⟨x28, "3/b", some 15⟩, [], false⟩,
    ⟨⟨x28, "3/c", some 16⟩, [], false⟩,
    ⟨⟨x28, "4", some 17⟩, [], false⟩,
    ⟨⟨x28, "5", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s850_030_0065 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x29, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x29, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x29, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x29, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x29, "3", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s850_030_0070 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x30, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x30, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x30, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x30, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x30, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x30, "1/f/A", some 7⟩, [], false⟩,
    ⟨⟨x30, "1/f/B", some 8⟩, [], false⟩,
    ⟨⟨x30, "1/f/C", some 9⟩, [], false⟩,
    ⟨⟨x30, "1/f/D", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s850_030_0080 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_030_0090 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "2", some 1⟩, [], false⟩,
    ⟨⟨x32, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x32, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x32, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x32, "3", some 5⟩, [], false⟩,
    ⟨⟨x32, "4", some 6⟩, [], false⟩,
    ⟨⟨x32, "4/a", some 7⟩, [], false⟩,
    ⟨⟨x32, "4/b", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s850_030_0110 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "2", some 1⟩, [], false⟩,
    ⟨⟨x33, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s850_030_0195 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], false⟩,
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x34, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x34, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x34, "2", some 4⟩, [], false⟩,
    ⟨⟨x34, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x34, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x34, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x34, "3", some 8⟩, [], false⟩,
    ⟨⟨x34, "3/a", some 9⟩, [], false⟩,
    ⟨⟨x34, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x34, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x34, "4", some 12⟩, [], false⟩,
    ⟨⟨x34, "4/a", some 13⟩, [], false⟩,
    ⟨⟨x34, "4/b", some 14⟩, [], false⟩,
    ⟨⟨x34, "4/c", some 15⟩, [], false⟩,
    ⟨⟨x34, "5", some 16⟩, [], false⟩,
    ⟨⟨x34, "6", some 17⟩, [], false⟩,
    ⟨⟨x34, "6/a", some 18⟩, [], false⟩,
    ⟨⟨x34, "6/b", some 19⟩, [], false⟩,
    ⟨⟨x34, "6/c", some 20⟩, [], false⟩,
    ⟨⟨x34, "7", some 21⟩, [], false⟩,
    ⟨⟨x34, "7/a", some 22⟩, [], false⟩,
    ⟨⟨x34, "7/b", some 23⟩, [], false⟩,
    ⟨⟨x34, "7/c", some 24⟩, [], false⟩,
    ⟨⟨x34, "8", some 25⟩, [], false⟩,
    ⟨⟨x34, "8/a", some 26⟩, [], false⟩,
    ⟨⟨x34, "8/b", some 27⟩, [], false⟩,
    ⟨⟨x34, "8/c", some 28⟩, [], false⟩,
    ⟨⟨x34, "8/d", some 29⟩, [], false⟩,
    ⟨⟨x34, "9", some 30⟩, [], false⟩,
    ⟨⟨x34, "9/a", some 31⟩, [], false⟩,
    ⟨⟨x34, "9/b", some 32⟩, [], false⟩,
    ⟨⟨x34, "9/c", some 33⟩, [], false⟩,
    ⟨⟨x34, "9/d", some 34⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s850_035_0230 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], false⟩,
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x35, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x35, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x35, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x35, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x35, "2", some 6⟩, [], false⟩,
    ⟨⟨x35, "3", some 7⟩, [], false⟩,
    ⟨⟨x35, "4", some 8⟩, [], false⟩,
    ⟨⟨x35, "4/a", some 9⟩, [], false⟩,
    ⟨⟨x35, "4/b", some 10⟩, [], false⟩,
    ⟨⟨x35, "4/c", some 11⟩, [], false⟩,
    ⟨⟨x35, "4/d", some 12⟩, [], false⟩,
    ⟨⟨x35, "4/e", some 13⟩, [], false⟩,
    ⟨⟨x35, "5", some 14⟩, [], false⟩,
    ⟨⟨x35, "5/a", some 15⟩, [], false⟩,
    ⟨⟨x35, "5/b", some 16⟩, [], false⟩,
    ⟨⟨x35, "5/c", some 17⟩, [], false⟩,
    ⟨⟨x35, "6", some 18⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s850_040_0210 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x36, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x36, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x36, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x36, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x36, "2", some 6⟩, [], false⟩,
    ⟨⟨x36, "3", some 7⟩, [], false⟩,
    ⟨⟨x36, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x36, "3/a/A", some 9⟩, [], false⟩,
    ⟨⟨x36, "3/a/B", some 10⟩, [], false⟩,
    ⟨⟨x36, "3/a/C", some 11⟩, [], false⟩,
    ⟨⟨x36, "3/a/D", some 12⟩, [], false⟩,
    ⟨⟨x36, "3/a/E", some 13⟩, [], false⟩,
    ⟨⟨x36, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x36, "3/c", some 15⟩, [], false⟩,
    ⟨⟨x36, "3/d", some 16⟩, [], false⟩,
    ⟨⟨x36, "3/e", some 17⟩, [], false⟩,
    ⟨⟨x36, "3/e/A", some 18⟩, [], false⟩,
    ⟨⟨x36, "3/e/B", some 19⟩, [], false⟩,
    ⟨⟨x36, "3/e/C", some 20⟩, [], false⟩,
    ⟨⟨x36, "3/e/D", some 21⟩, [], false⟩,
    ⟨⟨x36, "3/f", some 22⟩, [], false⟩,
    ⟨⟨x36, "3/f/A", some 23⟩, [], false⟩,
    ⟨⟨x36, "3/f/B", some 24⟩, [], false⟩,
    ⟨⟨x36, "3/f/C", some 25⟩, [], false⟩,
    ⟨⟨x36, "3/g", some 26⟩, [], false⟩,
    ⟨⟨x36, "3/g/A", some 27⟩, [], false⟩,
    ⟨⟨x36, "3/g/B", some 28⟩, [], false⟩,
    ⟨⟨x36, "3/g/C", some 29⟩, [], false⟩,
    ⟨⟨x36, "4", some 30⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s850_040_0215 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x37, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x37, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x37, "1/d/A", some 5⟩, [], false⟩,
    ⟨⟨x37, "1/d/B", some 6⟩, [], false⟩,
    ⟨⟨x37, "1/d/C", some 7⟩, [], false⟩,
    ⟨⟨x37, "1/e", some 8⟩, [], false⟩,
    ⟨⟨x37, "1/f", some 9⟩, [], false⟩,
    ⟨⟨x37, "2", some 10⟩, [], false⟩,
    ⟨⟨x37, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x37, "2/a/A", some 12⟩, [], false⟩,
    ⟨⟨x37, "2/a/B", some 13⟩, [], false⟩,
    ⟨⟨x37, "2/a/C", some 14⟩, [], false⟩,
    ⟨⟨x37, "2/a/D", some 15⟩, [], false⟩,
    ⟨⟨x37, "2/a/E", some 16⟩, [], false⟩,
    ⟨⟨x37, "2/a/F", some 17⟩, [], false⟩,
    ⟨⟨x37, "2/a/G", some 18⟩, [], false⟩,
    ⟨⟨x37, "2/a/H", some 19⟩, [], false⟩,
    ⟨⟨x37, "2/a/I", some 20⟩, [], false⟩,
    ⟨⟨x37, "2/a/J", some 21⟩, [], false⟩,
    ⟨⟨x37, "2/b", some 22⟩, [], false⟩,
    ⟨⟨x37, "3", some 23⟩, [], false⟩,
    ⟨⟨x37, "3/a", some 24⟩, [], false⟩,
    ⟨⟨x37, "3/b", some 25⟩, [], false⟩,
    ⟨⟨x37, "3/b/A", some 26⟩, [], false⟩,
    ⟨⟨x37, "3/b/B", some 27⟩, [], false⟩,
    ⟨⟨x37, "3/b/C", some 28⟩, [], false⟩,
    ⟨⟨x37, "3/b/D", some 29⟩, [], false⟩,
    ⟨⟨x37, "3/b/E", some 30⟩, [], false⟩,
    ⟨⟨x37, "3/c", some 31⟩, [], false⟩,
    ⟨⟨x37, "3/d", some 32⟩, [], false⟩,
    ⟨⟨x37, "3/e", some 33⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s850_040_0230 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], false⟩,
    ⟨⟨x38, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x38, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x38, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x38, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x38, "2", some 5⟩, [], false⟩,
    ⟨⟨x38, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x38, "2/a/A", some 7⟩, [], false⟩,
    ⟨⟨x38, "2/a/A/i", some 8⟩, [], false⟩,
    ⟨⟨x38, "2/a/A/ii", some 9⟩, [], false⟩,
    ⟨⟨x38, "2/a/A/iii", some 10⟩, [], false⟩,
    ⟨⟨x38, "2/a/B", some 11⟩, [], false⟩,
    ⟨⟨x38, "2/a/B/i", some 12⟩, [], false⟩,
    ⟨⟨x38, "2/a/B/ii", some 13⟩, [], false⟩,
    ⟨⟨x38, "2/a/B/iii", some 14⟩, [], false⟩,
    ⟨⟨x38, "2/b", some 15⟩, [], false⟩,
    ⟨⟨x38, "2/b/A", some 16⟩, [], false⟩,
    ⟨⟨x38, "2/b/B", some 17⟩, [], false⟩,
    ⟨⟨x38, "2/b/C", some 18⟩, [], false⟩,
    ⟨⟨x38, "2/c", some 19⟩, [], false⟩,
    ⟨⟨x38, "2/c/A", some 20⟩, [], false⟩,
    ⟨⟨x38, "2/c/B", some 21⟩, [], false⟩,
    ⟨⟨x38, "2/d", some 22⟩, [], false⟩,
    ⟨⟨x38, "2/d/A", some 23⟩, [], false⟩,
    ⟨⟨x38, "2/d/B", some 24⟩, [], false⟩,
    ⟨⟨x38, "2/d/C", some 25⟩, [], false⟩,
    ⟨⟨x38, "2/e", some 26⟩, [], false⟩,
    ⟨⟨x38, "2/e/A", some 27⟩, [], false⟩,
    ⟨⟨x38, "2/e/B", some 28⟩, [], false⟩,
    ⟨⟨x38, "2/e/C", some 29⟩, [], false⟩,
    ⟨⟨x38, "2/e/D", some 30⟩, [], false⟩,
    ⟨⟨x38, "2/f", some 31⟩, [], false⟩,
    ⟨⟨x38, "2/f/A", some 32⟩, [], false⟩,
    ⟨⟨x38, "2/f/B", some 33⟩, [], false⟩,
    ⟨⟨x38, "2/f/C", some 34⟩, [], false⟩,
    ⟨⟨x38, "2/f/D", some 35⟩, [], false⟩,
    ⟨⟨x38, "2/g", some 36⟩, [], false⟩,
    ⟨⟨x38, "2/g/A", some 37⟩, [], false⟩,
    ⟨⟨x38, "2/g/B", some 38⟩, [], false⟩,
    ⟨⟨x38, "3", some 39⟩, [], false⟩,
    ⟨⟨x38, "3/a", some 40⟩, [], false⟩,
    ⟨⟨x38, "3/b", some 41⟩, [], false⟩,
    ⟨⟨x38, "3/c", some 42⟩, [], false⟩,
    ⟨⟨x38, "3/c/A", some 43⟩, [], false⟩,
    ⟨⟨x38, "3/c/A/i", some 44⟩, [], false⟩,
    ⟨⟨x38, "3/c/A/ii", some 45⟩, [], false⟩,
    ⟨⟨x38, "3/c/A/iii", some 46⟩, [], false⟩,
    ⟨⟨x38, "3/c/A/iv", some 47⟩, [], false⟩,
    ⟨⟨x38, "3/c/A/v", some 48⟩, [], false⟩,
    ⟨⟨x38, "3/c/B", some 49⟩, [], false⟩,
    ⟨⟨x38, "3/c/B/i", some 50⟩, [], false⟩,
    ⟨⟨x38, "3/c/B/ii", some 51⟩, [], false⟩,
    ⟨⟨x38, "3/c/B/iii", some 52⟩, [], false⟩,
    ⟨⟨x38, "3/c/B/iv", some 53⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53]⟩

noncomputable def c_s850_040_0240 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "2", some 3⟩, [], false⟩,
    ⟨⟨x39, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x39, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x39, "3", some 6⟩, [], false⟩,
    ⟨⟨x39, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x39, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x39, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x39, "4", some 10⟩, [], false⟩,
    ⟨⟨x39, "4/a", some 11⟩, [], false⟩,
    ⟨⟨x39, "4/b", some 12⟩, [], false⟩,
    ⟨⟨x39, "5", some 13⟩, [], false⟩,
    ⟨⟨x39, "5/a", some 14⟩, [], false⟩,
    ⟨⟨x39, "5/b", some 15⟩, [], false⟩,
    ⟨⟨x39, "6", some 16⟩, [], false⟩,
    ⟨⟨x39, "7", some 17⟩, [], false⟩,
    ⟨⟨x39, "7/a", some 18⟩, [], false⟩,
    ⟨⟨x39, "7/b", some 19⟩, [], false⟩,
    ⟨⟨x39, "8", some 20⟩, [], false⟩,
    ⟨⟨x39, "8/a", some 21⟩, [], false⟩,
    ⟨⟨x39, "8/b", some 22⟩, [], false⟩,
    ⟨⟨x39, "9", some 23⟩, [], false⟩,
    ⟨⟨x39, "9/a", some 24⟩, [], false⟩,
    ⟨⟨x39, "9/b", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s850_040_0250 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩,
    ⟨⟨x40, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s850_050_0010 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], false⟩,
    ⟨⟨x41, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x41, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x41, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x41, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x41, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x41, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x41, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x41, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x41, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x41, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x41, "2", some 11⟩, [], false⟩,
    ⟨⟨x41, "2/a", some 12⟩, [], false⟩,
    ⟨⟨x41, "2/b", some 13⟩, [], false⟩,
    ⟨⟨x41, "2/b/A", some 14⟩, [], false⟩,
    ⟨⟨x41, "2/b/B", some 15⟩, [], false⟩,
    ⟨⟨x41, "2/b/C", some 16⟩, [], false⟩,
    ⟨⟨x41, "2/b/D", some 17⟩, [], false⟩,
    ⟨⟨x41, "2/c", some 18⟩, [], false⟩,
    ⟨⟨x41, "2/c/A", some 19⟩, [], false⟩,
    ⟨⟨x41, "2/c/B", some 20⟩, [], false⟩,
    ⟨⟨x41, "2/c/C", some 21⟩, [], false⟩,
    ⟨⟨x41, "2/d", some 22⟩, [], false⟩,
    ⟨⟨x41, "2/d/A", some 23⟩, [], false⟩,
    ⟨⟨x41, "2/d/B", some 24⟩, [], false⟩,
    ⟨⟨x41, "2/d/C", some 25⟩, [], false⟩,
    ⟨⟨x41, "2/d/D", some 26⟩, [], false⟩,
    ⟨⟨x41, "2/d/E", some 27⟩, [], false⟩,
    ⟨⟨x41, "2/e", some 28⟩, [], false⟩,
    ⟨⟨x41, "2/f", some 29⟩, [], false⟩,
    ⟨⟨x41, "2/g", some 30⟩, [], false⟩,
    ⟨⟨x41, "2/h", some 31⟩, [], false⟩,
    ⟨⟨x41, "3", some 32⟩, [], false⟩,
    ⟨⟨x41, "3/a", some 33⟩, [], false⟩,
    ⟨⟨x41, "3/b", some 34⟩, [], false⟩,
    ⟨⟨x41, "3/c", some 35⟩, [], false⟩,
    ⟨⟨x41, "4", some 36⟩, [], false⟩,
    ⟨⟨x41, "4/a", some 37⟩, [], false⟩,
    ⟨⟨x41, "4/b", some 38⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38]⟩

noncomputable def c_s850_050_0120 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], false⟩,
    ⟨⟨x42, "2", some 1⟩, [], false⟩,
    ⟨⟨x42, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x42, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x42, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x42, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x42, "2/a/D", some 6⟩, [], false⟩,
    ⟨⟨x42, "2/a/E", some 7⟩, [], false⟩,
    ⟨⟨x42, "2/a/F", some 8⟩, [], false⟩,
    ⟨⟨x42, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x42, "3", some 10⟩, [], false⟩,
    ⟨⟨x42, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x42, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x42, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x42, "3/d", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s850_050_0130 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_050_0140 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_050_0150 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_050_0190 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], false⟩,
    ⟨⟨x46, "1", some 0⟩, [], false⟩,
    ⟨⟨x46, "2", some 1⟩, [], false⟩,
    ⟨⟨x46, "3", some 2⟩, [], false⟩,
    ⟨⟨x46, "4", some 3⟩, [], false⟩,
    ⟨⟨x46, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x46, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x46, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x46, "4/d", some 7⟩, [], false⟩,
    ⟨⟨x46, "4/e", some 8⟩, [], false⟩,
    ⟨⟨x46, "5", some 9⟩, [], false⟩,
    ⟨⟨x46, "6", some 10⟩, [], false⟩,
    ⟨⟨x46, "7", some 11⟩, [], false⟩,
    ⟨⟨x46, "8", some 12⟩, [], false⟩,
    ⟨⟨x46, "9", some 13⟩, [], false⟩,
    ⟨⟨x46, "10", some 14⟩, [], false⟩,
    ⟨⟨x46, "11", some 15⟩, [], false⟩,
    ⟨⟨x46, "12", some 16⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s850_050_0200 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s850_060_0215 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [], false⟩,
    ⟨⟨x48, "2", some 1⟩, [], false⟩,
    ⟨⟨x48, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s850_060_0220 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [], false⟩,
    ⟨⟨x49, "1", some 0⟩, [], false⟩,
    ⟨⟨x49, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x49, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x49, "2", some 3⟩, [], false⟩,
    ⟨⟨x49, "3", some 4⟩, [], false⟩,
    ⟨⟨x49, "4", some 5⟩, [], false⟩,
    ⟨⟨x49, "5", some 6⟩, [], false⟩,
    ⟨⟨x49, "6", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s850_060_0223 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [], false⟩,
    ⟨⟨x50, "1", some 0⟩, [], false⟩,
    ⟨⟨x50, "2", some 1⟩, [], false⟩,
    ⟨⟨x50, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x50, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x50, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x50, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x50, "2/d/A", some 6⟩, [], false⟩,
    ⟨⟨x50, "2/d/B", some 7⟩, [], false⟩,
    ⟨⟨x50, "2/d/C", some 8⟩, [], false⟩,
    ⟨⟨x50, "2/e", some 9⟩, [], false⟩,
    ⟨⟨x50, "2/e/A", some 10⟩, [], false⟩,
    ⟨⟨x50, "2/e/B", some 11⟩, [], false⟩,
    ⟨⟨x50, "2/e/C", some 12⟩, [], false⟩,
    ⟨⟨x50, "2/e/D", some 13⟩, [], false⟩,
    ⟨⟨x50, "2/e/E", some 14⟩, [], false⟩,
    ⟨⟨x50, "2/e/F", some 15⟩, [], false⟩,
    ⟨⟨x50, "2/e/G", some 16⟩, [], false⟩,
    ⟨⟨x50, "2/e/H", some 17⟩, [], false⟩,
    ⟨⟨x50, "2/e/I", some 18⟩, [], false⟩,
    ⟨⟨x50, "2/f", some 19⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s850_060_0226 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s850_001_0000, c_s850_001_0005, c_s850_001_0010, c_s850_001_0015, c_s850_005_0175, c_s850_005_0190, c_s850_010_0005, c_s850_010_0160, c_s850_010_0170, c_s850_010_0180, c_s850_010_0310, c_s850_010_0350, c_s850_010_0360, c_s850_010_0370, c_s850_010_0380, c_s850_010_0390, c_s850_010_0400, c_s850_010_0410, c_s850_020_0000, c_s850_020_0020, c_s850_020_0025, c_s850_020_0030, c_s850_030_0005, c_s850_030_0010, c_s850_030_0020, c_s850_030_0030, c_s850_030_0035, c_s850_030_0055, c_s850_030_0060, c_s850_030_0065, c_s850_030_0070, c_s850_030_0080, c_s850_030_0090, c_s850_030_0110, c_s850_030_0195, c_s850_035_0230, c_s850_040_0210, c_s850_040_0215, c_s850_040_0230, c_s850_040_0240, c_s850_040_0250, c_s850_050_0010, c_s850_050_0120, c_s850_050_0130, c_s850_050_0140, c_s850_050_0150, c_s850_050_0190, c_s850_050_0200, c_s850_060_0215, c_s850_060_0220, c_s850_060_0223, c_s850_060_0226]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s850_001_0000, c_s850_001_0005, c_s850_001_0010, c_s850_001_0015, c_s850_005_0175, c_s850_005_0190, c_s850_010_0005, c_s850_010_0160, c_s850_010_0170, c_s850_010_0180, c_s850_010_0310, c_s850_010_0350, c_s850_010_0360, c_s850_010_0370, c_s850_010_0380, c_s850_010_0390, c_s850_010_0400, c_s850_010_0410, c_s850_020_0000, c_s850_020_0020, c_s850_020_0025, c_s850_020_0030, c_s850_030_0005, c_s850_030_0010, c_s850_030_0020, c_s850_030_0030, c_s850_030_0035, c_s850_030_0055, c_s850_030_0060, c_s850_030_0065, c_s850_030_0070, c_s850_030_0080, c_s850_030_0090, c_s850_030_0110, c_s850_030_0195].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s850_035_0230, c_s850_040_0210, c_s850_040_0215, c_s850_040_0230, c_s850_040_0240, c_s850_040_0250, c_s850_050_0010, c_s850_050_0120, c_s850_050_0130, c_s850_050_0140, c_s850_050_0150, c_s850_050_0190, c_s850_050_0200, c_s850_060_0215, c_s850_060_0220, c_s850_060_0223, c_s850_060_0226].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T850.N0
