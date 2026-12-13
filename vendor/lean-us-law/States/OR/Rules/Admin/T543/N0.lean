import UsLaw.Kernel.Norm
import States.OR.Admin.T543.S0

namespace States.OR.Rules.Admin.T543.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T543.«s543-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T543.«s543-001-0005»
noncomputable abbrev x2 : Sec := States.OR.Admin.T543.«s543-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T543.«s543-010-0003»
noncomputable abbrev x4 : Sec := States.OR.Admin.T543.«s543-010-0016»
noncomputable abbrev x5 : Sec := States.OR.Admin.T543.«s543-010-0017»
noncomputable abbrev x6 : Sec := States.OR.Admin.T543.«s543-010-0021»
noncomputable abbrev x7 : Sec := States.OR.Admin.T543.«s543-010-0025»
noncomputable abbrev x8 : Sec := States.OR.Admin.T543.«s543-010-0026»
noncomputable abbrev x9 : Sec := States.OR.Admin.T543.«s543-010-0030»
noncomputable abbrev x10 : Sec := States.OR.Admin.T543.«s543-010-0033»
noncomputable abbrev x11 : Sec := States.OR.Admin.T543.«s543-010-0034»
noncomputable abbrev x12 : Sec := States.OR.Admin.T543.«s543-020-0050»
noncomputable abbrev x13 : Sec := States.OR.Admin.T543.«s543-020-0055»
noncomputable abbrev x14 : Sec := States.OR.Admin.T543.«s543-020-0060»
noncomputable abbrev x15 : Sec := States.OR.Admin.T543.«s543-020-0070»
noncomputable abbrev x16 : Sec := States.OR.Admin.T543.«s543-020-0080»
noncomputable abbrev x17 : Sec := States.OR.Admin.T543.«s543-040-0005»
noncomputable abbrev x18 : Sec := States.OR.Admin.T543.«s543-040-0010»
noncomputable abbrev x19 : Sec := States.OR.Admin.T543.«s543-040-0015»
noncomputable abbrev x20 : Sec := States.OR.Admin.T543.«s543-040-0020»
noncomputable abbrev x21 : Sec := States.OR.Admin.T543.«s543-040-0023»
noncomputable abbrev x22 : Sec := States.OR.Admin.T543.«s543-040-0030»
noncomputable abbrev x23 : Sec := States.OR.Admin.T543.«s543-040-0035»
noncomputable abbrev x24 : Sec := States.OR.Admin.T543.«s543-040-0040»
noncomputable abbrev x25 : Sec := States.OR.Admin.T543.«s543-060-0000»
noncomputable abbrev x26 : Sec := States.OR.Admin.T543.«s543-060-0010»
noncomputable abbrev x27 : Sec := States.OR.Admin.T543.«s543-060-0020»
noncomputable abbrev x28 : Sec := States.OR.Admin.T543.«s543-060-0030»
noncomputable abbrev x29 : Sec := States.OR.Admin.T543.«s543-060-0040»
noncomputable abbrev x30 : Sec := States.OR.Admin.T543.«s543-060-0070»
noncomputable abbrev x31 : Sec := States.OR.Admin.T543.«s543-070-0000»
noncomputable abbrev x32 : Sec := States.OR.Admin.T543.«s543-080-0005»
noncomputable abbrev x33 : Sec := States.OR.Admin.T543.«s543-080-0010»
noncomputable abbrev x34 : Sec := States.OR.Admin.T543.«s543-080-0020»
noncomputable abbrev x35 : Sec := States.OR.Admin.T543.«s543-080-0030»
noncomputable abbrev x36 : Sec := States.OR.Admin.T543.«s543-080-0040»

noncomputable def c_s543_001_0000 : Coverage :=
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

noncomputable def c_s543_001_0005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩,
    ⟨⟨x2, "4", some 3⟩, [], false⟩,
    ⟨⟨x2, "5", some 4⟩, [], false⟩,
    ⟨⟨x2, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x2, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x2, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x2, "5/d", some 8⟩, [], false⟩,
    ⟨⟨x2, "5/e", some 9⟩, [], false⟩,
    ⟨⟨x2, "6", some 10⟩, [], false⟩,
    ⟨⟨x2, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x2, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x2, "7", some 13⟩, [], false⟩,
    ⟨⟨x2, "8", some 14⟩, [], false⟩,
    ⟨⟨x2, "9", some 15⟩, [], false⟩,
    ⟨⟨x2, "9/a", some 16⟩, [], false⟩,
    ⟨⟨x2, "9/b", some 17⟩, [], false⟩,
    ⟨⟨x2, "9/c", some 18⟩, [], false⟩,
    ⟨⟨x2, "9/d", some 19⟩, [], false⟩,
    ⟨⟨x2, "9/e", some 20⟩, [], false⟩,
    ⟨⟨x2, "9/f", some 21⟩, [], false⟩,
    ⟨⟨x2, "9/g", some 22⟩, [], false⟩,
    ⟨⟨x2, "9/h", some 23⟩, [], false⟩,
    ⟨⟨x2, "9/i", some 24⟩, [], false⟩,
    ⟨⟨x2, "9/j", some 25⟩, [], false⟩,
    ⟨⟨x2, "9/k", some 26⟩, [], false⟩,
    ⟨⟨x2, "9/k/A", some 27⟩, [], false⟩,
    ⟨⟨x2, "9/k/B", some 28⟩, [], false⟩,
    ⟨⟨x2, "9/k/C", some 29⟩, [], false⟩,
    ⟨⟨x2, "9/k/D", some 30⟩, [], false⟩,
    ⟨⟨x2, "9/l", some 31⟩, [], false⟩,
    ⟨⟨x2, "9/m", some 32⟩, [], false⟩,
    ⟨⟨x2, "9/m/A", some 33⟩, [], false⟩,
    ⟨⟨x2, "9/m/B", some 34⟩, [], false⟩,
    ⟨⟨x2, "9/m/C", some 35⟩, [], false⟩,
    ⟨⟨x2, "9/m/D", some 36⟩, [], false⟩,
    ⟨⟨x2, "9/m/E", some 37⟩, [], false⟩,
    ⟨⟨x2, "9/n", some 38⟩, [], false⟩,
    ⟨⟨x2, "9/o", some 39⟩, [], false⟩,
    ⟨⟨x2, "9/p", some 40⟩, [], false⟩,
    ⟨⟨x2, "10", some 41⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s543_010_0003 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩,
    ⟨⟨x3, "5", some 4⟩, [], false⟩,
    ⟨⟨x3, "6", some 5⟩, [], false⟩,
    ⟨⟨x3, "7", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s543_010_0016 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s543_010_0017 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_010_0021 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩,
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "3", some 2⟩, [], false⟩,
    ⟨⟨x6, "4", some 3⟩, [], false⟩,
    ⟨⟨x6, "5", some 4⟩, [], false⟩,
    ⟨⟨x6, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s543_010_0025 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_010_0026 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩,
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "3", some 2⟩, [], false⟩,
    ⟨⟨x8, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s543_010_0030 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x9, "2", some 4⟩, [], false⟩,
    ⟨⟨x9, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s543_010_0033 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_010_0034 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_020_0050 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_020_0055 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩,
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩,
    ⟨⟨x13, "5", some 4⟩, [], false⟩,
    ⟨⟨x13, "6", some 5⟩, [], false⟩,
    ⟨⟨x13, "7", some 6⟩, [], false⟩,
    ⟨⟨x13, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x13, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x13, "7/c", some 9⟩, [], false⟩,
    ⟨⟨x13, "7/d", some 10⟩, [], false⟩,
    ⟨⟨x13, "7/e", some 11⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s543_020_0060 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩,
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s543_020_0070 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x15, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x15, "3", some 4⟩, [], false⟩,
    ⟨⟨x15, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x15, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x15, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x15, "3/d", some 8⟩, [], false⟩,
    ⟨⟨x15, "3/e", some 9⟩, [], false⟩,
    ⟨⟨x15, "3/e/A", some 10⟩, [], false⟩,
    ⟨⟨x15, "3/e/B", some 11⟩, [], false⟩,
    ⟨⟨x15, "3/e/C", some 12⟩, [], false⟩,
    ⟨⟨x15, "3/e/D", some 13⟩, [], false⟩,
    ⟨⟨x15, "3/e/E", some 14⟩, [], false⟩,
    ⟨⟨x15, "3/f", some 15⟩, [], false⟩,
    ⟨⟨x15, "3/g", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s543_020_0080 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x16, "3", some 4⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x16, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x16, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x16, "3/d", some 8⟩, [], false⟩,
    ⟨⟨x16, "3/e", some 9⟩, [], false⟩,
    ⟨⟨x16, "3/e/A", some 10⟩, [], false⟩,
    ⟨⟨x16, "3/e/B", some 11⟩, [], false⟩,
    ⟨⟨x16, "3/e/C", some 12⟩, [], false⟩,
    ⟨⟨x16, "3/e/D", some 13⟩, [], false⟩,
    ⟨⟨x16, "3/e/E", some 14⟩, [], false⟩,
    ⟨⟨x16, "3/e/F", some 15⟩, [], false⟩,
    ⟨⟨x16, "3/f", some 16⟩, [], false⟩,
    ⟨⟨x16, "3/g", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s543_040_0005 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_040_0010 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], false⟩,
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s543_040_0015 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_040_0020 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s543_040_0023 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s543_040_0030 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "3", some 2⟩, [], false⟩,
    ⟨⟨x22, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s543_040_0035 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s543_040_0040 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_060_0000 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_060_0010 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], false⟩,
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "3", some 2⟩, [], false⟩,
    ⟨⟨x26, "4", some 3⟩, [], false⟩,
    ⟨⟨x26, "5", some 4⟩, [], false⟩,
    ⟨⟨x26, "6", some 5⟩, [], false⟩,
    ⟨⟨x26, "7", some 6⟩, [], false⟩,
    ⟨⟨x26, "8", some 7⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s543_060_0020 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s543_060_0030 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x28, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x28, "2", some 4⟩, [], false⟩,
    ⟨⟨x28, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x28, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x28, "2/c", some 7⟩, [], false⟩,
    ⟨⟨x28, "2/d", some 8⟩, [], false⟩,
    ⟨⟨x28, "3", some 9⟩, [], false⟩,
    ⟨⟨x28, "4", some 10⟩, [], false⟩,
    ⟨⟨x28, "5", some 11⟩, [], false⟩,
    ⟨⟨x28, "6", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s543_060_0040 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], false⟩,
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "3", some 2⟩, [], false⟩,
    ⟨⟨x29, "4", some 3⟩, [], false⟩,
    ⟨⟨x29, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s543_060_0070 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x30, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x30, "3", some 4⟩, [], false⟩,
    ⟨⟨x30, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x30, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x30, "3/c", some 7⟩, [], false⟩,
    ⟨⟨x30, "4", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s543_070_0000 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], false⟩,
    ⟨⟨x31, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x31, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x31, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x31, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x31, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x31, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x31, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x31, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x31, "2", some 9⟩, [], false⟩,
    ⟨⟨x31, "2/a", some 10⟩, [], false⟩,
    ⟨⟨x31, "2/b", some 11⟩, [], false⟩,
    ⟨⟨x31, "2/c", some 12⟩, [], false⟩,
    ⟨⟨x31, "2/d", some 13⟩, [], false⟩,
    ⟨⟨x31, "2/e", some 14⟩, [], false⟩,
    ⟨⟨x31, "3", some 15⟩, [], false⟩,
    ⟨⟨x31, "4", some 16⟩, [], false⟩,
    ⟨⟨x31, "4/a", some 17⟩, [], false⟩,
    ⟨⟨x31, "4/b", some 18⟩, [], false⟩,
    ⟨⟨x31, "4/c", some 19⟩, [], false⟩,
    ⟨⟨x31, "4/d", some 20⟩, [], false⟩,
    ⟨⟨x31, "4/e", some 21⟩, [], false⟩,
    ⟨⟨x31, "5", some 22⟩, [], false⟩,
    ⟨⟨x31, "5/a", some 23⟩, [], false⟩,
    ⟨⟨x31, "5/b", some 24⟩, [], false⟩,
    ⟨⟨x31, "5/c", some 25⟩, [], false⟩,
    ⟨⟨x31, "5/d", some 26⟩, [], false⟩,
    ⟨⟨x31, "5/e", some 27⟩, [], false⟩,
    ⟨⟨x31, "5/f", some 28⟩, [], false⟩,
    ⟨⟨x31, "5/g", some 29⟩, [], false⟩,
    ⟨⟨x31, "5/h", some 30⟩, [], false⟩,
    ⟨⟨x31, "6", some 31⟩, [], false⟩,
    ⟨⟨x31, "7", some 32⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s543_080_0005 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_080_0010 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s543_080_0020 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s543_080_0030 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], false⟩,
    ⟨⟨x35, "2", some 1⟩, [], false⟩,
    ⟨⟨x35, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x35, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x35, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x35, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x35, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x35, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x35, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x35, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x35, "2/i", some 10⟩, [], false⟩,
    ⟨⟨x35, "2/j", some 11⟩, [], false⟩,
    ⟨⟨x35, "3", some 12⟩, [], false⟩,
    ⟨⟨x35, "3/a", some 13⟩, [], false⟩,
    ⟨⟨x35, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x35, "3/c", some 15⟩, [], false⟩,
    ⟨⟨x35, "3/d", some 16⟩, [], false⟩,
    ⟨⟨x35, "3/e", some 17⟩, [], false⟩,
    ⟨⟨x35, "3/f", some 18⟩, [], false⟩,
    ⟨⟨x35, "3/g", some 19⟩, [], false⟩,
    ⟨⟨x35, "3/h", some 20⟩, [], false⟩,
    ⟨⟨x35, "3/i", some 21⟩, [], false⟩,
    ⟨⟨x35, "3/j", some 22⟩, [], false⟩,
    ⟨⟨x35, "4", some 23⟩, [], false⟩,
    ⟨⟨x35, "5", some 24⟩, [], false⟩,
    ⟨⟨x35, "6", some 25⟩, [], false⟩,
    ⟨⟨x35, "6/a", some 26⟩, [], false⟩,
    ⟨⟨x35, "6/b", some 27⟩, [], false⟩,
    ⟨⟨x35, "6/b/A", some 28⟩, [], false⟩,
    ⟨⟨x35, "6/b/B", some 29⟩, [], false⟩,
    ⟨⟨x35, "6/c", some 30⟩, [], false⟩,
    ⟨⟨x35, "7", some 31⟩, [], false⟩,
    ⟨⟨x35, "7/a", some 32⟩, [], false⟩,
    ⟨⟨x35, "7/b", some 33⟩, [], false⟩,
    ⟨⟨x35, "8", some 34⟩, [], false⟩,
    ⟨⟨x35, "9", some 35⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s543_080_0040 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], false⟩,
    ⟨⟨x36, "2", some 1⟩, [], false⟩,
    ⟨⟨x36, "3", some 2⟩, [], false⟩,
    ⟨⟨x36, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s543_001_0000, c_s543_001_0005, c_s543_001_0010, c_s543_010_0003, c_s543_010_0016, c_s543_010_0017, c_s543_010_0021, c_s543_010_0025, c_s543_010_0026, c_s543_010_0030, c_s543_010_0033, c_s543_010_0034, c_s543_020_0050, c_s543_020_0055, c_s543_020_0060, c_s543_020_0070, c_s543_020_0080, c_s543_040_0005, c_s543_040_0010, c_s543_040_0015, c_s543_040_0020, c_s543_040_0023, c_s543_040_0030, c_s543_040_0035, c_s543_040_0040, c_s543_060_0000, c_s543_060_0010, c_s543_060_0020, c_s543_060_0030, c_s543_060_0040, c_s543_060_0070, c_s543_070_0000, c_s543_080_0005, c_s543_080_0010, c_s543_080_0020, c_s543_080_0030, c_s543_080_0040]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s543_001_0000, c_s543_001_0005, c_s543_001_0010, c_s543_010_0003, c_s543_010_0016, c_s543_010_0017, c_s543_010_0021, c_s543_010_0025, c_s543_010_0026, c_s543_010_0030, c_s543_010_0033, c_s543_010_0034, c_s543_020_0050, c_s543_020_0055, c_s543_020_0060, c_s543_020_0070, c_s543_020_0080, c_s543_040_0005, c_s543_040_0010, c_s543_040_0015, c_s543_040_0020, c_s543_040_0023, c_s543_040_0030, c_s543_040_0035, c_s543_040_0040, c_s543_060_0000, c_s543_060_0010, c_s543_060_0020, c_s543_060_0030, c_s543_060_0040, c_s543_060_0070, c_s543_070_0000, c_s543_080_0005, c_s543_080_0010, c_s543_080_0020, c_s543_080_0030, c_s543_080_0040].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T543.N0
