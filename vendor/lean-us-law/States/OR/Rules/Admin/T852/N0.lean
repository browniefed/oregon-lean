import UsLaw.Kernel.Norm
import States.OR.Admin.T852.S0

namespace States.OR.Rules.Admin.T852.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T852.«s852-001-0001»
noncomputable abbrev x1 : Sec := States.OR.Admin.T852.«s852-001-0002»
noncomputable abbrev x2 : Sec := States.OR.Admin.T852.«s852-005-0005»
noncomputable abbrev x3 : Sec := States.OR.Admin.T852.«s852-005-0010»
noncomputable abbrev x4 : Sec := States.OR.Admin.T852.«s852-005-0015»
noncomputable abbrev x5 : Sec := States.OR.Admin.T852.«s852-005-0030»
noncomputable abbrev x6 : Sec := States.OR.Admin.T852.«s852-005-0035»
noncomputable abbrev x7 : Sec := States.OR.Admin.T852.«s852-010-0005»
noncomputable abbrev x8 : Sec := States.OR.Admin.T852.«s852-010-0009»
noncomputable abbrev x9 : Sec := States.OR.Admin.T852.«s852-010-0015»
noncomputable abbrev x10 : Sec := States.OR.Admin.T852.«s852-010-0020»
noncomputable abbrev x11 : Sec := States.OR.Admin.T852.«s852-010-0022»
noncomputable abbrev x12 : Sec := States.OR.Admin.T852.«s852-010-0023»
noncomputable abbrev x13 : Sec := States.OR.Admin.T852.«s852-010-0024»
noncomputable abbrev x14 : Sec := States.OR.Admin.T852.«s852-010-0026»
noncomputable abbrev x15 : Sec := States.OR.Admin.T852.«s852-010-0030»
noncomputable abbrev x16 : Sec := States.OR.Admin.T852.«s852-010-0035»
noncomputable abbrev x17 : Sec := States.OR.Admin.T852.«s852-010-0051»
noncomputable abbrev x18 : Sec := States.OR.Admin.T852.«s852-010-0080»
noncomputable abbrev x19 : Sec := States.OR.Admin.T852.«s852-020-0029»
noncomputable abbrev x20 : Sec := States.OR.Admin.T852.«s852-020-0031»
noncomputable abbrev x21 : Sec := States.OR.Admin.T852.«s852-020-0035»
noncomputable abbrev x22 : Sec := States.OR.Admin.T852.«s852-020-0045»
noncomputable abbrev x23 : Sec := States.OR.Admin.T852.«s852-020-0050»
noncomputable abbrev x24 : Sec := States.OR.Admin.T852.«s852-020-0060»
noncomputable abbrev x25 : Sec := States.OR.Admin.T852.«s852-020-0070»
noncomputable abbrev x26 : Sec := States.OR.Admin.T852.«s852-050-0001»
noncomputable abbrev x27 : Sec := States.OR.Admin.T852.«s852-050-0002»
noncomputable abbrev x28 : Sec := States.OR.Admin.T852.«s852-050-0005»
noncomputable abbrev x29 : Sec := States.OR.Admin.T852.«s852-050-0006»
noncomputable abbrev x30 : Sec := States.OR.Admin.T852.«s852-050-0012»
noncomputable abbrev x31 : Sec := States.OR.Admin.T852.«s852-050-0013»
noncomputable abbrev x32 : Sec := States.OR.Admin.T852.«s852-050-0014»
noncomputable abbrev x33 : Sec := States.OR.Admin.T852.«s852-050-0016»
noncomputable abbrev x34 : Sec := States.OR.Admin.T852.«s852-050-0018»
noncomputable abbrev x35 : Sec := States.OR.Admin.T852.«s852-050-0021»
noncomputable abbrev x36 : Sec := States.OR.Admin.T852.«s852-050-0022»
noncomputable abbrev x37 : Sec := States.OR.Admin.T852.«s852-050-0025»
noncomputable abbrev x38 : Sec := States.OR.Admin.T852.«s852-060-0004»
noncomputable abbrev x39 : Sec := States.OR.Admin.T852.«s852-060-0025»
noncomputable abbrev x40 : Sec := States.OR.Admin.T852.«s852-060-0027»
noncomputable abbrev x41 : Sec := States.OR.Admin.T852.«s852-060-0028»
noncomputable abbrev x42 : Sec := States.OR.Admin.T852.«s852-060-0060»
noncomputable abbrev x43 : Sec := States.OR.Admin.T852.«s852-060-0070»
noncomputable abbrev x44 : Sec := States.OR.Admin.T852.«s852-060-0075»
noncomputable abbrev x45 : Sec := States.OR.Admin.T852.«s852-070-0005»
noncomputable abbrev x46 : Sec := States.OR.Admin.T852.«s852-070-0010»
noncomputable abbrev x47 : Sec := States.OR.Admin.T852.«s852-070-0016»
noncomputable abbrev x48 : Sec := States.OR.Admin.T852.«s852-070-0020»
noncomputable abbrev x49 : Sec := States.OR.Admin.T852.«s852-070-0025»
noncomputable abbrev x50 : Sec := States.OR.Admin.T852.«s852-070-0030»
noncomputable abbrev x51 : Sec := States.OR.Admin.T852.«s852-070-0035»
noncomputable abbrev x52 : Sec := States.OR.Admin.T852.«s852-070-0037»
noncomputable abbrev x53 : Sec := States.OR.Admin.T852.«s852-070-0045»
noncomputable abbrev x54 : Sec := States.OR.Admin.T852.«s852-070-0047»
noncomputable abbrev x55 : Sec := States.OR.Admin.T852.«s852-070-0054»
noncomputable abbrev x56 : Sec := States.OR.Admin.T852.«s852-070-0055»
noncomputable abbrev x57 : Sec := States.OR.Admin.T852.«s852-080-0020»
noncomputable abbrev x58 : Sec := States.OR.Admin.T852.«s852-080-0025»
noncomputable abbrev x59 : Sec := States.OR.Admin.T852.«s852-080-0030»
noncomputable abbrev x60 : Sec := States.OR.Admin.T852.«s852-080-0040»

noncomputable def c_s852_001_0001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x0, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x0, "5", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s852_001_0002 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_005_0005 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_005_0010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s852_005_0015 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s852_005_0030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_005_0035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "6", some 5⟩, [], false⟩,
    ⟨⟨x6, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s852_010_0005 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s852_010_0009 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩],
    [some 0]⟩

noncomputable def c_s852_010_0015 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x9, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x9, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x9, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x9, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x9, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x9, "3/h", some 10⟩, [], false⟩,
    ⟨⟨x9, "3/i", some 11⟩, [], false⟩,
    ⟨⟨x9, "3/j", some 12⟩, [], false⟩,
    ⟨⟨x9, "3/k", some 13⟩, [], false⟩,
    ⟨⟨x9, "3/l", some 14⟩, [], false⟩,
    ⟨⟨x9, "4", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s852_010_0020 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x10, "3", some 5⟩, [], false⟩,
    ⟨⟨x10, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s852_010_0022 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x11, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x11, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x11, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x11, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x11, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x11, "3/h", some 10⟩, [], false⟩,
    ⟨⟨x11, "4", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s852_010_0023 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩,
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "5", some 4⟩, [], false⟩,
    ⟨⟨x12, "6", some 5⟩, [], false⟩,
    ⟨⟨x12, "7", some 6⟩, [], false⟩,
    ⟨⟨x12, "8", some 7⟩, [], false⟩,
    ⟨⟨x12, "9", some 8⟩, [], false⟩,
    ⟨⟨x12, "10", some 9⟩, [], false⟩,
    ⟨⟨x12, "11", some 10⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s852_010_0024 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x13, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x13, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x13, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x13, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x13, "2", some 10⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x13, "2/b", some 12⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 13⟩, [], false⟩,
    ⟨⟨x13, "3", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s852_010_0026 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x14, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x14, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x14, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x14, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x14, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x14, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x14, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x14, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x14, "2", some 11⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 12⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 13⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 14⟩, [], false⟩,
    ⟨⟨x14, "2/d", some 15⟩, [], false⟩,
    ⟨⟨x14, "3", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s852_010_0030 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "3", some 2⟩, [], false⟩,
    ⟨⟨x15, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x15, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x15, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x15, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x15, "4", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s852_010_0035 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x16, "2", some 4⟩, [], false⟩,
    ⟨⟨x16, "3", some 5⟩, [], false⟩,
    ⟨⟨x16, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s852_010_0051 : Coverage :=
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
    ⟨⟨x17, "10", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s852_010_0080 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩,
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x18, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x18, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x18, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x18, "2", some 7⟩, [], false⟩,
    ⟨⟨x18, "2/a", some 8⟩, [], false⟩,
    ⟨⟨x18, "2/b", some 9⟩, [], false⟩,
    ⟨⟨x18, "3", some 10⟩, [], false⟩,
    ⟨⟨x18, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x18, "3/b", some 12⟩, [], false⟩,
    ⟨⟨x18, "3/c", some 13⟩, [], false⟩,
    ⟨⟨x18, "4", some 14⟩, [], false⟩,
    ⟨⟨x18, "4/a", some 15⟩, [], false⟩,
    ⟨⟨x18, "4/b", some 16⟩, [], false⟩,
    ⟨⟨x18, "4/c", some 17⟩, [], false⟩,
    ⟨⟨x18, "5", some 18⟩, [], false⟩,
    ⟨⟨x18, "5/a", some 19⟩, [], false⟩,
    ⟨⟨x18, "5/b", some 20⟩, [], false⟩,
    ⟨⟨x18, "5/c", some 21⟩, [], false⟩,
    ⟨⟨x18, "5/d", some 22⟩, [], false⟩,
    ⟨⟨x18, "5/e", some 23⟩, [], false⟩,
    ⟨⟨x18, "5/f", some 24⟩, [], false⟩,
    ⟨⟨x18, "5/g", some 25⟩, [], false⟩,
    ⟨⟨x18, "5/h", some 26⟩, [], false⟩,
    ⟨⟨x18, "6", some 27⟩, [], false⟩,
    ⟨⟨x18, "7", some 28⟩, [], false⟩,
    ⟨⟨x18, "8", some 29⟩, [], false⟩,
    ⟨⟨x18, "9", some 30⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s852_020_0029 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "2", some 1⟩, [], false⟩,
    ⟨⟨x19, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x19, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x19, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x19, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x19, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x19, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x19, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x19, "3", some 9⟩, [], false⟩,
    ⟨⟨x19, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x19, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x19, "3/c", some 12⟩, [], false⟩,
    ⟨⟨x19, "3/d", some 13⟩, [], false⟩,
    ⟨⟨x19, "3/e", some 14⟩, [], false⟩,
    ⟨⟨x19, "3/f", some 15⟩, [], false⟩,
    ⟨⟨x19, "3/g", some 16⟩, [], false⟩,
    ⟨⟨x19, "3/h", some 17⟩, [], false⟩,
    ⟨⟨x19, "3/i", some 18⟩, [], false⟩,
    ⟨⟨x19, "3/j", some 19⟩, [], false⟩,
    ⟨⟨x19, "3/k", some 20⟩, [], false⟩,
    ⟨⟨x19, "3/l", some 21⟩, [], false⟩,
    ⟨⟨x19, "4", some 22⟩, [], false⟩,
    ⟨⟨x19, "5", some 23⟩, [], false⟩,
    ⟨⟨x19, "6", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s852_020_0031 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x20, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x20, "2", some 5⟩, [], false⟩,
    ⟨⟨x20, "3", some 6⟩, [], false⟩,
    ⟨⟨x20, "4", some 7⟩, [], false⟩,
    ⟨⟨x20, "5", some 8⟩, [], false⟩,
    ⟨⟨x20, "6", some 9⟩, [], false⟩,
    ⟨⟨x20, "7", some 10⟩, [], false⟩,
    ⟨⟨x20, "8", some 11⟩, [], false⟩,
    ⟨⟨x20, "9", some 12⟩, [], false⟩,
    ⟨⟨x20, "9/a", some 13⟩, [], false⟩,
    ⟨⟨x20, "9/b", some 14⟩, [], false⟩,
    ⟨⟨x20, "9/c", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s852_020_0035 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩,
    ⟨⟨x21, "5", some 4⟩, [], false⟩,
    ⟨⟨x21, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x21, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x21, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x21, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x21, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x21, "5/f", some 10⟩, [], false⟩,
    ⟨⟨x21, "5/g", some 11⟩, [], false⟩,
    ⟨⟨x21, "5/h", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s852_020_0045 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩,
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x22, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x22, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x22, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x22, "1/a/D", some 5⟩, [], false⟩,
    ⟨⟨x22, "1/b", some 6⟩, [], false⟩,
    ⟨⟨x22, "1/b/A", some 7⟩, [], false⟩,
    ⟨⟨x22, "1/b/B", some 8⟩, [], false⟩,
    ⟨⟨x22, "1/b/C", some 9⟩, [], false⟩,
    ⟨⟨x22, "1/c", some 10⟩, [], false⟩,
    ⟨⟨x22, "1/c/A", some 11⟩, [], false⟩,
    ⟨⟨x22, "1/c/B", some 12⟩, [], false⟩,
    ⟨⟨x22, "1/c/C", some 13⟩, [], false⟩,
    ⟨⟨x22, "1/c/D", some 14⟩, [], false⟩,
    ⟨⟨x22, "1/d", some 15⟩, [], false⟩,
    ⟨⟨x22, "1/e", some 16⟩, [], false⟩,
    ⟨⟨x22, "2", some 17⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 18⟩, [], false⟩,
    ⟨⟨x22, "2/a/A", some 19⟩, [], false⟩,
    ⟨⟨x22, "2/a/B", some 20⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 21⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 22⟩, [], false⟩,
    ⟨⟨x22, "2/d", some 23⟩, [], false⟩,
    ⟨⟨x22, "3", some 24⟩, [], false⟩,
    ⟨⟨x22, "4", some 25⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s852_020_0050 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x23, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x23, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x23, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x23, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x23, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x23, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 10⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 11⟩, [], false⟩,
    ⟨⟨x23, "4", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12]⟩

noncomputable def c_s852_020_0060 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "3", some 2⟩, [], false⟩,
    ⟨⟨x24, "4", some 3⟩, [], false⟩,
    ⟨⟨x24, "5", some 4⟩, [], false⟩,
    ⟨⟨x24, "6", some 5⟩, [], false⟩,
    ⟨⟨x24, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s852_020_0070 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_050_0001 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x26, "2", some 2⟩, [], false⟩,
    ⟨⟨x26, "3", some 3⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 4⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s852_050_0002 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_050_0005 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x28, "2", some 3⟩, [], false⟩,
    ⟨⟨x28, "3", some 4⟩, [], false⟩,
    ⟨⟨x28, "4", some 5⟩, [], false⟩,
    ⟨⟨x28, "5", some 6⟩, [], false⟩,
    ⟨⟨x28, "6", some 7⟩, [], false⟩,
    ⟨⟨x28, "7", some 8⟩, [], false⟩,
    ⟨⟨x28, "8", some 9⟩, [], false⟩,
    ⟨⟨x28, "9", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s852_050_0006 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x29, "2", some 3⟩, [], false⟩,
    ⟨⟨x29, "3", some 4⟩, [], false⟩,
    ⟨⟨x29, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x29, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x29, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x29, "3/d", some 8⟩, [], false⟩,
    ⟨⟨x29, "4", some 9⟩, [], false⟩,
    ⟨⟨x29, "5", some 10⟩, [], false⟩,
    ⟨⟨x29, "6", some 11⟩, [], false⟩,
    ⟨⟨x29, "7", some 12⟩, [], false⟩,
    ⟨⟨x29, "8", some 13⟩, [], false⟩,
    ⟨⟨x29, "9", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s852_050_0012 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩,
    ⟨⟨x30, "4", some 3⟩, [], false⟩,
    ⟨⟨x30, "5", some 4⟩, [], false⟩,
    ⟨⟨x30, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x30, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x30, "6", some 7⟩, [], false⟩,
    ⟨⟨x30, "7", some 8⟩, [], false⟩,
    ⟨⟨x30, "8", some 9⟩, [], false⟩,
    ⟨⟨x30, "9", some 10⟩, [], false⟩,
    ⟨⟨x30, "10", some 11⟩, [], false⟩,
    ⟨⟨x30, "10/a", some 12⟩, [], false⟩,
    ⟨⟨x30, "10/b", some 13⟩, [], false⟩,
    ⟨⟨x30, "10/c", some 14⟩, [], false⟩,
    ⟨⟨x30, "10/d", some 15⟩, [], false⟩,
    ⟨⟨x30, "10/e", some 16⟩, [], false⟩,
    ⟨⟨x30, "10/f", some 17⟩, [], false⟩,
    ⟨⟨x30, "10/g", some 18⟩, [], false⟩,
    ⟨⟨x30, "10/h", some 19⟩, [], false⟩,
    ⟨⟨x30, "10/i", some 20⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s852_050_0013 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x31, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x31, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x31, "2", some 4⟩, [], false⟩,
    ⟨⟨x31, "3", some 5⟩, [], false⟩,
    ⟨⟨x31, "4", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s852_050_0014 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], false⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x32, "2", some 3⟩, [], false⟩,
    ⟨⟨x32, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x32, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x32, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x32, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x32, "2/e", some 8⟩, [], false⟩,
    ⟨⟨x32, "2/f", some 9⟩, [], false⟩,
    ⟨⟨x32, "2/g", some 10⟩, [], false⟩,
    ⟨⟨x32, "2/h", some 11⟩, [], false⟩,
    ⟨⟨x32, "3", some 12⟩, [], false⟩,
    ⟨⟨x32, "3/a", some 13⟩, [], false⟩,
    ⟨⟨x32, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x32, "3/c", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s852_050_0016 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], false⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x33, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x33, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x33, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x33, "2", some 6⟩, [], false⟩,
    ⟨⟨x33, "3", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s852_050_0018 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩,
    ⟨⟨x34, "3", some 2⟩, [], false⟩,
    ⟨⟨x34, "4", some 3⟩, [], false⟩,
    ⟨⟨x34, "5", some 4⟩, [], false⟩,
    ⟨⟨x34, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s852_050_0021 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], false⟩,
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩,
    ⟨⟨x35, "3", some 2⟩, [], false⟩,
    ⟨⟨x35, "4", some 3⟩, [], false⟩,
    ⟨⟨x35, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x35, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x35, "5", some 6⟩, [], false⟩,
    ⟨⟨x35, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x35, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x35, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x35, "5/d", some 10⟩, [], false⟩,
    ⟨⟨x35, "5/e", some 11⟩, [], false⟩,
    ⟨⟨x35, "5/f", some 12⟩, [], false⟩,
    ⟨⟨x35, "5/g", some 13⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s852_050_0022 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "3", some 2⟩, [], false⟩,
    ⟨⟨x36, "4", some 3⟩, [], false⟩,
    ⟨⟨x36, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s852_050_0025 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], false⟩,
    ⟨⟨x37, "2", some 1⟩, [], false⟩,
    ⟨⟨x37, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x37, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x37, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x37, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x37, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x37, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x37, "3", some 8⟩, [], false⟩,
    ⟨⟨x37, "3/a", some 9⟩, [], false⟩,
    ⟨⟨x37, "3/b", some 10⟩, [], false⟩,
    ⟨⟨x37, "3/c", some 11⟩, [], false⟩,
    ⟨⟨x37, "3/d", some 12⟩, [], false⟩,
    ⟨⟨x37, "4", some 13⟩, [], false⟩,
    ⟨⟨x37, "4/a", some 14⟩, [], false⟩,
    ⟨⟨x37, "4/b", some 15⟩, [], false⟩,
    ⟨⟨x37, "4/c", some 16⟩, [], false⟩,
    ⟨⟨x37, "4/d", some 17⟩, [], false⟩,
    ⟨⟨x37, "4/d/A", some 18⟩, [], false⟩,
    ⟨⟨x37, "4/d/B", some 19⟩, [], false⟩,
    ⟨⟨x37, "4/d/C", some 20⟩, [], false⟩,
    ⟨⟨x37, "4/d/D", some 21⟩, [], false⟩,
    ⟨⟨x37, "4/d/E", some 22⟩, [], false⟩,
    ⟨⟨x37, "4/d/F", some 23⟩, [], false⟩,
    ⟨⟨x37, "4/e", some 24⟩, [], false⟩,
    ⟨⟨x37, "4/f", some 25⟩, [], false⟩,
    ⟨⟨x37, "5", some 26⟩, [], false⟩,
    ⟨⟨x37, "5/a", some 27⟩, [], false⟩,
    ⟨⟨x37, "5/b", some 28⟩, [], false⟩,
    ⟨⟨x37, "5/c", some 29⟩, [], false⟩,
    ⟨⟨x37, "5/d", some 30⟩, [], false⟩,
    ⟨⟨x37, "6", some 31⟩, [], false⟩,
    ⟨⟨x37, "7", some 32⟩, [], false⟩,
    ⟨⟨x37, "8", some 33⟩, [], false⟩,
    ⟨⟨x37, "9", some 34⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s852_060_0004 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_060_0025 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], false⟩,
    ⟨⟨x39, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x39, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x39, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x39, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x39, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x39, "2", some 6⟩, [], false⟩,
    ⟨⟨x39, "2/a", some 7⟩, [], false⟩,
    ⟨⟨x39, "2/b", some 8⟩, [], false⟩,
    ⟨⟨x39, "2/c", some 9⟩, [], false⟩,
    ⟨⟨x39, "2/d", some 10⟩, [], false⟩,
    ⟨⟨x39, "2/e", some 11⟩, [], false⟩,
    ⟨⟨x39, "2/f", some 12⟩, [], false⟩,
    ⟨⟨x39, "2/g", some 13⟩, [], false⟩,
    ⟨⟨x39, "2/h", some 14⟩, [], false⟩,
    ⟨⟨x39, "2/i", some 15⟩, [], false⟩,
    ⟨⟨x39, "2/j", some 16⟩, [], false⟩,
    ⟨⟨x39, "2/k", some 17⟩, [], false⟩,
    ⟨⟨x39, "2/l", some 18⟩, [], false⟩,
    ⟨⟨x39, "2/m", some 19⟩, [], false⟩,
    ⟨⟨x39, "2/n", some 20⟩, [], false⟩,
    ⟨⟨x39, "2/o", some 21⟩, [], false⟩,
    ⟨⟨x39, "2/p", some 22⟩, [], false⟩,
    ⟨⟨x39, "2/q", some 23⟩, [], false⟩,
    ⟨⟨x39, "2/r", some 24⟩, [], false⟩,
    ⟨⟨x39, "2/s", some 25⟩, [], false⟩,
    ⟨⟨x39, "2/t", some 26⟩, [], false⟩,
    ⟨⟨x39, "2/u", some 27⟩, [], false⟩,
    ⟨⟨x39, "3", some 28⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s852_060_0027 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], false⟩,
    ⟨⟨x40, "1", some 0⟩, [], false⟩,
    ⟨⟨x40, "2", some 1⟩, [], false⟩,
    ⟨⟨x40, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x40, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x40, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x40, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x40, "3", some 6⟩, [], false⟩,
    ⟨⟨x40, "4", some 7⟩, [], false⟩,
    ⟨⟨x40, "5", some 8⟩, [], false⟩,
    ⟨⟨x40, "6", some 9⟩, [], false⟩,
    ⟨⟨x40, "7", some 10⟩, [], false⟩,
    ⟨⟨x40, "8", some 11⟩, [], false⟩,
    ⟨⟨x40, "9", some 12⟩, [], false⟩,
    ⟨⟨x40, "10", some 13⟩, [], false⟩,
    ⟨⟨x40, "11", some 14⟩, [], false⟩,
    ⟨⟨x40, "12", some 15⟩, [], false⟩,
    ⟨⟨x40, "13", some 16⟩, [], false⟩,
    ⟨⟨x40, "14", some 17⟩, [], false⟩,
    ⟨⟨x40, "15", some 18⟩, [], false⟩,
    ⟨⟨x40, "15/a", some 19⟩, [], false⟩,
    ⟨⟨x40, "15/b", some 20⟩, [], false⟩,
    ⟨⟨x40, "15/c", some 21⟩, [], false⟩,
    ⟨⟨x40, "15/d", some 22⟩, [], false⟩,
    ⟨⟨x40, "16", some 23⟩, [], false⟩,
    ⟨⟨x40, "17", some 24⟩, [], false⟩,
    ⟨⟨x40, "18", some 25⟩, [], false⟩,
    ⟨⟨x40, "19", some 26⟩, [], false⟩,
    ⟨⟨x40, "20", some 27⟩, [], false⟩,
    ⟨⟨x40, "21", some 28⟩, [], false⟩,
    ⟨⟨x40, "22", some 29⟩, [], false⟩,
    ⟨⟨x40, "23", some 30⟩, [], false⟩,
    ⟨⟨x40, "24", some 31⟩, [], false⟩,
    ⟨⟨x40, "25", some 32⟩, [], false⟩,
    ⟨⟨x40, "26", some 33⟩, [], false⟩,
    ⟨⟨x40, "27", some 34⟩, [], false⟩,
    ⟨⟨x40, "28", some 35⟩, [], false⟩,
    ⟨⟨x40, "28/a", some 36⟩, [], false⟩,
    ⟨⟨x40, "28/b", some 37⟩, [], false⟩,
    ⟨⟨x40, "28/c", some 38⟩, [], false⟩,
    ⟨⟨x40, "29", some 39⟩, [], false⟩,
    ⟨⟨x40, "30", some 40⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s852_060_0028 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_060_0060 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_060_0070 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], false⟩,
    ⟨⟨x43, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s852_060_0075 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_070_0005 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_070_0010 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], false⟩,
    ⟨⟨x46, "1", some 0⟩, [], false⟩,
    ⟨⟨x46, "2", some 1⟩, [], false⟩,
    ⟨⟨x46, "3", some 2⟩, [], false⟩,
    ⟨⟨x46, "4", some 3⟩, [], false⟩,
    ⟨⟨x46, "5", some 4⟩, [], false⟩,
    ⟨⟨x46, "6", some 5⟩, [], false⟩,
    ⟨⟨x46, "7", some 6⟩, [], false⟩,
    ⟨⟨x46, "8", some 7⟩, [], false⟩,
    ⟨⟨x46, "9", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s852_070_0016 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], false⟩,
    ⟨⟨x47, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s852_070_0020 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [], false⟩,
    ⟨⟨x48, "1", some 0⟩, [], false⟩,
    ⟨⟨x48, "2", some 1⟩, [], false⟩,
    ⟨⟨x48, "3", some 2⟩, [], false⟩,
    ⟨⟨x48, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s852_070_0025 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_070_0030 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [], false⟩,
    ⟨⟨x50, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x50, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x50, "2", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s852_070_0035 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [], false⟩,
    ⟨⟨x51, "2", some 1⟩, [], false⟩,
    ⟨⟨x51, "3", some 2⟩, [], false⟩,
    ⟨⟨x51, "4", some 3⟩, [], false⟩,
    ⟨⟨x51, "5", some 4⟩, [], false⟩,
    ⟨⟨x51, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s852_070_0037 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [], false⟩,
    ⟨⟨x52, "2", some 1⟩, [], false⟩,
    ⟨⟨x52, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x52, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x52, "3", some 4⟩, [], false⟩,
    ⟨⟨x52, "4", some 5⟩, [], false⟩,
    ⟨⟨x52, "5", some 6⟩, [], false⟩,
    ⟨⟨x52, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x52, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x52, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x52, "6", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s852_070_0045 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s852_070_0047 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [], false⟩,
    ⟨⟨x54, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x54, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x54, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x54, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x54, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x54, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x54, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x54, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x54, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x54, "2", some 10⟩, [], false⟩,
    ⟨⟨x54, "2/a", some 11⟩, [], false⟩,
    ⟨⟨x54, "2/b", some 12⟩, [], false⟩,
    ⟨⟨x54, "2/c", some 13⟩, [], false⟩,
    ⟨⟨x54, "3", some 14⟩, [], false⟩,
    ⟨⟨x54, "4", some 15⟩, [], false⟩,
    ⟨⟨x54, "5", some 16⟩, [], false⟩,
    ⟨⟨x54, "5/a", some 17⟩, [], false⟩,
    ⟨⟨x54, "5/b", some 18⟩, [], false⟩,
    ⟨⟨x54, "5/c", some 19⟩, [], false⟩,
    ⟨⟨x54, "5/d", some 20⟩, [], false⟩,
    ⟨⟨x54, "5/e", some 21⟩, [], false⟩,
    ⟨⟨x54, "6", some 22⟩, [], false⟩,
    ⟨⟨x54, "7", some 23⟩, [], false⟩,
    ⟨⟨x54, "7/a", some 24⟩, [], false⟩,
    ⟨⟨x54, "7/b", some 25⟩, [], false⟩,
    ⟨⟨x54, "7/c", some 26⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s852_070_0054 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [], false⟩,
    ⟨⟨x55, "2", some 1⟩, [], false⟩,
    ⟨⟨x55, "3", some 2⟩, [], false⟩,
    ⟨⟨x55, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x55, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x55, "4", some 5⟩, [], false⟩,
    ⟨⟨x55, "5", some 6⟩, [], false⟩,
    ⟨⟨x55, "6", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s852_070_0055 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "1", some 0⟩, [], false⟩,
    ⟨⟨x56, "2", some 1⟩, [], false⟩,
    ⟨⟨x56, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x56, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x56, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x56, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x56, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x56, "3", some 7⟩, [], false⟩,
    ⟨⟨x56, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s852_080_0020 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "", none⟩, [], false⟩,
    ⟨⟨x57, "1", some 0⟩, [], false⟩,
    ⟨⟨x57, "2", some 1⟩, [], false⟩,
    ⟨⟨x57, "3", some 2⟩, [], false⟩,
    ⟨⟨x57, "4", some 3⟩, [], false⟩,
    ⟨⟨x57, "5", some 4⟩, [], false⟩,
    ⟨⟨x57, "6", some 5⟩, [], false⟩,
    ⟨⟨x57, "7", some 6⟩, [], false⟩,
    ⟨⟨x57, "8", some 7⟩, [], false⟩,
    ⟨⟨x57, "9", some 8⟩, [], false⟩,
    ⟨⟨x57, "10", some 9⟩, [], false⟩,
    ⟨⟨x57, "11", some 10⟩, [], false⟩,
    ⟨⟨x57, "12", some 11⟩, [], false⟩,
    ⟨⟨x57, "13", some 12⟩, [], false⟩,
    ⟨⟨x57, "14", some 13⟩, [], false⟩,
    ⟨⟨x57, "15", some 14⟩, [], false⟩,
    ⟨⟨x57, "16", some 15⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s852_080_0025 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "", none⟩, [], false⟩,
    ⟨⟨x58, "1", some 0⟩, [], false⟩,
    ⟨⟨x58, "2", some 1⟩, [], false⟩,
    ⟨⟨x58, "3", some 2⟩, [], false⟩,
    ⟨⟨x58, "4", some 3⟩, [], false⟩,
    ⟨⟨x58, "5", some 4⟩, [], false⟩,
    ⟨⟨x58, "6", some 5⟩, [], false⟩,
    ⟨⟨x58, "7", some 6⟩, [], false⟩,
    ⟨⟨x58, "8", some 7⟩, [], false⟩,
    ⟨⟨x58, "9", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s852_080_0030 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "", none⟩, [], false⟩,
    ⟨⟨x59, "1", some 0⟩, [], false⟩,
    ⟨⟨x59, "2", some 1⟩, [], false⟩,
    ⟨⟨x59, "3", some 2⟩, [], false⟩,
    ⟨⟨x59, "4", some 3⟩, [], false⟩,
    ⟨⟨x59, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x59, "4/a/A", some 5⟩, [], false⟩,
    ⟨⟨x59, "4/a/B", some 6⟩, [], false⟩,
    ⟨⟨x59, "4/a/C", some 7⟩, [], false⟩,
    ⟨⟨x59, "4/b", some 8⟩, [], false⟩,
    ⟨⟨x59, "4/c", some 9⟩, [], false⟩,
    ⟨⟨x59, "4/d", some 10⟩, [], false⟩,
    ⟨⟨x59, "5", some 11⟩, [], false⟩,
    ⟨⟨x59, "6", some 12⟩, [], false⟩,
    ⟨⟨x59, "7", some 13⟩, [], false⟩,
    ⟨⟨x59, "8", some 14⟩, [], false⟩,
    ⟨⟨x59, "9", some 15⟩, [], false⟩,
    ⟨⟨x59, "10", some 16⟩, [], false⟩,
    ⟨⟨x59, "11", some 17⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s852_080_0040 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "1", some 0⟩, [], false⟩,
    ⟨⟨x60, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x60, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x60, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x60, "2", some 4⟩, [], false⟩,
    ⟨⟨x60, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x60, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x60, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x60, "2/d", some 8⟩, [], false⟩,
    ⟨⟨x60, "2/e", some 9⟩, [], false⟩,
    ⟨⟨x60, "2/e/A", some 10⟩, [], false⟩,
    ⟨⟨x60, "2/e/B", some 11⟩, [], false⟩,
    ⟨⟨x60, "2/e/C", some 12⟩, [], false⟩,
    ⟨⟨x60, "3", some 13⟩, [], false⟩,
    ⟨⟨x60, "3/a", some 14⟩, [], false⟩,
    ⟨⟨x60, "3/b", some 15⟩, [], false⟩,
    ⟨⟨x60, "3/c", some 16⟩, [], false⟩,
    ⟨⟨x60, "3/d", some 17⟩, [], false⟩,
    ⟨⟨x60, "3/e", some 18⟩, [], false⟩,
    ⟨⟨x60, "4", some 19⟩, [], false⟩,
    ⟨⟨x60, "4/a", some 20⟩, [], false⟩,
    ⟨⟨x60, "4/b", some 21⟩, [], false⟩,
    ⟨⟨x60, "4/c", some 22⟩, [], false⟩,
    ⟨⟨x60, "4/d", some 23⟩, [], false⟩,
    ⟨⟨x60, "4/e", some 24⟩, [], false⟩,
    ⟨⟨x60, "4/e/A", some 25⟩, [], false⟩,
    ⟨⟨x60, "4/e/B", some 26⟩, [], false⟩,
    ⟨⟨x60, "4/e/C", some 27⟩, [], false⟩,
    ⟨⟨x60, "5", some 28⟩, [], false⟩,
    ⟨⟨x60, "5/a", some 29⟩, [], false⟩,
    ⟨⟨x60, "5/b", some 30⟩, [], false⟩,
    ⟨⟨x60, "5/c", some 31⟩, [], false⟩,
    ⟨⟨x60, "5/d", some 32⟩, [], false⟩,
    ⟨⟨x60, "5/e", some 33⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def all : List Coverage := [c_s852_001_0001, c_s852_001_0002, c_s852_005_0005, c_s852_005_0010, c_s852_005_0015, c_s852_005_0030, c_s852_005_0035, c_s852_010_0005, c_s852_010_0009, c_s852_010_0015, c_s852_010_0020, c_s852_010_0022, c_s852_010_0023, c_s852_010_0024, c_s852_010_0026, c_s852_010_0030, c_s852_010_0035, c_s852_010_0051, c_s852_010_0080, c_s852_020_0029, c_s852_020_0031, c_s852_020_0035, c_s852_020_0045, c_s852_020_0050, c_s852_020_0060, c_s852_020_0070, c_s852_050_0001, c_s852_050_0002, c_s852_050_0005, c_s852_050_0006, c_s852_050_0012, c_s852_050_0013, c_s852_050_0014, c_s852_050_0016, c_s852_050_0018, c_s852_050_0021, c_s852_050_0022, c_s852_050_0025, c_s852_060_0004, c_s852_060_0025, c_s852_060_0027, c_s852_060_0028, c_s852_060_0060, c_s852_060_0070, c_s852_060_0075, c_s852_070_0005, c_s852_070_0010, c_s852_070_0016, c_s852_070_0020, c_s852_070_0025, c_s852_070_0030, c_s852_070_0035, c_s852_070_0037, c_s852_070_0045, c_s852_070_0047, c_s852_070_0054, c_s852_070_0055, c_s852_080_0020, c_s852_080_0025, c_s852_080_0030, c_s852_080_0040]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s852_001_0001, c_s852_001_0002, c_s852_005_0005, c_s852_005_0010, c_s852_005_0015, c_s852_005_0030, c_s852_005_0035, c_s852_010_0005, c_s852_010_0009, c_s852_010_0015, c_s852_010_0020, c_s852_010_0022, c_s852_010_0023, c_s852_010_0024, c_s852_010_0026, c_s852_010_0030, c_s852_010_0035, c_s852_010_0051, c_s852_010_0080, c_s852_020_0029, c_s852_020_0031, c_s852_020_0035, c_s852_020_0045, c_s852_020_0050, c_s852_020_0060, c_s852_020_0070, c_s852_050_0001, c_s852_050_0002, c_s852_050_0005, c_s852_050_0006, c_s852_050_0012].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s852_050_0013, c_s852_050_0014, c_s852_050_0016, c_s852_050_0018, c_s852_050_0021, c_s852_050_0022, c_s852_050_0025, c_s852_060_0004, c_s852_060_0025, c_s852_060_0027, c_s852_060_0028, c_s852_060_0060, c_s852_060_0070, c_s852_060_0075, c_s852_070_0005, c_s852_070_0010, c_s852_070_0016, c_s852_070_0020, c_s852_070_0025, c_s852_070_0030, c_s852_070_0035, c_s852_070_0037, c_s852_070_0045, c_s852_070_0047, c_s852_070_0054, c_s852_070_0055, c_s852_080_0020, c_s852_080_0025, c_s852_080_0030].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s852_080_0040].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T852.N0
