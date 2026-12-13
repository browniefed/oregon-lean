import UsLaw.Kernel.Norm
import States.OR.Admin.T806.S0

namespace States.OR.Rules.Admin.T806.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T806.«s806-001-0000»
noncomputable abbrev x1 : Sec := States.OR.Admin.T806.«s806-001-0003»
noncomputable abbrev x2 : Sec := States.OR.Admin.T806.«s806-001-0004»
noncomputable abbrev x3 : Sec := States.OR.Admin.T806.«s806-010-0001»
noncomputable abbrev x4 : Sec := States.OR.Admin.T806.«s806-010-0002»
noncomputable abbrev x5 : Sec := States.OR.Admin.T806.«s806-010-0010»
noncomputable abbrev x6 : Sec := States.OR.Admin.T806.«s806-010-0014»
noncomputable abbrev x7 : Sec := States.OR.Admin.T806.«s806-010-0020»
noncomputable abbrev x8 : Sec := States.OR.Admin.T806.«s806-010-0033»
noncomputable abbrev x9 : Sec := States.OR.Admin.T806.«s806-010-0035»
noncomputable abbrev x10 : Sec := States.OR.Admin.T806.«s806-010-0037»
noncomputable abbrev x11 : Sec := States.OR.Admin.T806.«s806-010-0040»
noncomputable abbrev x12 : Sec := States.OR.Admin.T806.«s806-010-0045»
noncomputable abbrev x13 : Sec := States.OR.Admin.T806.«s806-010-0050»
noncomputable abbrev x14 : Sec := States.OR.Admin.T806.«s806-010-0060»
noncomputable abbrev x15 : Sec := States.OR.Admin.T806.«s806-010-0075»
noncomputable abbrev x16 : Sec := States.OR.Admin.T806.«s806-010-0078»
noncomputable abbrev x17 : Sec := States.OR.Admin.T806.«s806-010-0080»
noncomputable abbrev x18 : Sec := States.OR.Admin.T806.«s806-010-0090»
noncomputable abbrev x19 : Sec := States.OR.Admin.T806.«s806-010-0095»
noncomputable abbrev x20 : Sec := States.OR.Admin.T806.«s806-010-0105»
noncomputable abbrev x21 : Sec := States.OR.Admin.T806.«s806-010-0106»
noncomputable abbrev x22 : Sec := States.OR.Admin.T806.«s806-010-0115»
noncomputable abbrev x23 : Sec := States.OR.Admin.T806.«s806-010-0130»
noncomputable abbrev x24 : Sec := States.OR.Admin.T806.«s806-010-0145»
noncomputable abbrev x25 : Sec := States.OR.Admin.T806.«s806-020-0010»
noncomputable abbrev x26 : Sec := States.OR.Admin.T806.«s806-020-0020»
noncomputable abbrev x27 : Sec := States.OR.Admin.T806.«s806-020-0030»
noncomputable abbrev x28 : Sec := States.OR.Admin.T806.«s806-020-0040»
noncomputable abbrev x29 : Sec := States.OR.Admin.T806.«s806-020-0080»
noncomputable abbrev x30 : Sec := States.OR.Admin.T806.«s806-020-0085»

noncomputable def c_s806_001_0000 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s806_001_0003 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s806_001_0004 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s806_010_0001 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩,
    ⟨⟨x3, "5", some 4⟩, [], false⟩,
    ⟨⟨x3, "5/a", some 5⟩, [], false⟩,
    ⟨⟨x3, "5/b", some 6⟩, [], false⟩,
    ⟨⟨x3, "5/c", some 7⟩, [], false⟩,
    ⟨⟨x3, "6", some 8⟩, [], false⟩,
    ⟨⟨x3, "7", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s806_010_0002 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s806_010_0010 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x5, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x5, "4", some 5⟩, [], false⟩,
    ⟨⟨x5, "5", some 6⟩, [], false⟩,
    ⟨⟨x5, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x5, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x5, "6", some 9⟩, [], false⟩,
    ⟨⟨x5, "7", some 10⟩, [], false⟩,
    ⟨⟨x5, "7/a", some 11⟩, [], false⟩,
    ⟨⟨x5, "7/b", some 12⟩, [], false⟩,
    ⟨⟨x5, "7/b/A", some 13⟩, [], false⟩,
    ⟨⟨x5, "7/b/B", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s806_010_0014 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x6, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x6, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x6, "2/b/C", some 6⟩, [], false⟩,
    ⟨⟨x6, "2/b/D", some 7⟩, [], false⟩,
    ⟨⟨x6, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x6, "2/d", some 9⟩, [], false⟩,
    ⟨⟨x6, "3", some 10⟩, [], false⟩,
    ⟨⟨x6, "4", some 11⟩, [], false⟩,
    ⟨⟨x6, "5", some 12⟩, [], false⟩,
    ⟨⟨x6, "6", some 13⟩, [], false⟩,
    ⟨⟨x6, "7", some 14⟩, [], false⟩,
    ⟨⟨x6, "8", some 15⟩, [], false⟩,
    ⟨⟨x6, "8/a", some 16⟩, [], false⟩,
    ⟨⟨x6, "8/b", some 17⟩, [], false⟩,
    ⟨⟨x6, "8/c", some 18⟩, [], false⟩,
    ⟨⟨x6, "8/d", some 19⟩, [], false⟩,
    ⟨⟨x6, "9", some 20⟩, [], false⟩,
    ⟨⟨x6, "10", some 21⟩, [], false⟩,
    ⟨⟨x6, "11", some 22⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s806_010_0020 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x7, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x7, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x7, "3/c/A", some 6⟩, [], false⟩,
    ⟨⟨x7, "3/c/B", some 7⟩, [], false⟩,
    ⟨⟨x7, "3/c/C", some 8⟩, [], false⟩,
    ⟨⟨x7, "3/d", some 9⟩, [], false⟩,
    ⟨⟨x7, "3/e", some 10⟩, [], false⟩,
    ⟨⟨x7, "4", some 11⟩, [], false⟩,
    ⟨⟨x7, "5", some 12⟩, [], false⟩,
    ⟨⟨x7, "6", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s806_010_0033 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x8, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x8, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x8, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x8, "2", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s806_010_0035 : Coverage :=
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
    ⟨⟨x9, "3/f/A", some 9⟩, [], false⟩,
    ⟨⟨x9, "3/f/B", some 10⟩, [], false⟩,
    ⟨⟨x9, "3/f/B/i", some 11⟩, [], false⟩,
    ⟨⟨x9, "3/f/B/ii", some 12⟩, [], false⟩,
    ⟨⟨x9, "3/f/B/iii", some 13⟩, [], false⟩,
    ⟨⟨x9, "4", some 14⟩, [], false⟩,
    ⟨⟨x9, "5", some 15⟩, [], false⟩,
    ⟨⟨x9, "6", some 16⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s806_010_0037 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x10, "2", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s806_010_0040 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s806_010_0045 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩,
    ⟨⟨x12, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x12, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x12, "4/c", some 6⟩, [], false⟩,
    ⟨⟨x12, "5", some 7⟩, [], false⟩,
    ⟨⟨x12, "6", some 8⟩, [], false⟩,
    ⟨⟨x12, "6/a", some 9⟩, [], false⟩,
    ⟨⟨x12, "6/a/A", some 10⟩, [], false⟩,
    ⟨⟨x12, "6/a/B", some 11⟩, [], false⟩,
    ⟨⟨x12, "6/a/C", some 12⟩, [], false⟩,
    ⟨⟨x12, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x12, "6/b/A", some 14⟩, [], false⟩,
    ⟨⟨x12, "6/b/B", some 15⟩, [], false⟩,
    ⟨⟨x12, "6/b/C", some 16⟩, [], false⟩,
    ⟨⟨x12, "6/b/D", some 17⟩, [], false⟩,
    ⟨⟨x12, "6/b/E", some 18⟩, [], false⟩,
    ⟨⟨x12, "6/b/F", some 19⟩, [], false⟩,
    ⟨⟨x12, "7", some 20⟩, [], false⟩,
    ⟨⟨x12, "8", some 21⟩, [], false⟩,
    ⟨⟨x12, "9", some 22⟩, [], false⟩,
    ⟨⟨x12, "10", some 23⟩, [], false⟩,
    ⟨⟨x12, "11", some 24⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s806_010_0050 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "2", some 3⟩, [], false⟩,
    ⟨⟨x13, "3", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s806_010_0060 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x14, "2", some 3⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x14, "3", some 7⟩, [], false⟩,
    ⟨⟨x14, "4", some 8⟩, [], false⟩,
    ⟨⟨x14, "5", some 9⟩, [], false⟩,
    ⟨⟨x14, "5/a", some 10⟩, [], false⟩,
    ⟨⟨x14, "5/b", some 11⟩, [], false⟩,
    ⟨⟨x14, "5/c", some 12⟩, [], false⟩,
    ⟨⟨x14, "6", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s806_010_0075 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s806_010_0078 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "2", some 3⟩, [], false⟩,
    ⟨⟨x16, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x16, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x16, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x16, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x16, "3", some 8⟩, [], false⟩,
    ⟨⟨x16, "4", some 9⟩, [], false⟩,
    ⟨⟨x16, "5", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s806_010_0080 : Coverage :=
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
    ⟨⟨x17, "8", some 10⟩, [], false⟩,
    ⟨⟨x17, "8/a", some 11⟩, [], false⟩,
    ⟨⟨x17, "8/b", some 12⟩, [], false⟩,
    ⟨⟨x17, "8/c", some 13⟩, [], false⟩,
    ⟨⟨x17, "9", some 14⟩, [], false⟩,
    ⟨⟨x17, "10", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s806_010_0090 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x18, "2", some 3⟩, [], false⟩,
    ⟨⟨x18, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x18, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x18, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x18, "3", some 7⟩, [], false⟩,
    ⟨⟨x18, "4", some 8⟩, [], false⟩,
    ⟨⟨x18, "5", some 9⟩, [], false⟩,
    ⟨⟨x18, "5/a", some 10⟩, [], false⟩,
    ⟨⟨x18, "5/b", some 11⟩, [], false⟩,
    ⟨⟨x18, "6", some 12⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s806_010_0095 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x19, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x19, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x19, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x19, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x19, "2", some 8⟩, [], false⟩,
    ⟨⟨x19, "3", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s806_010_0105 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x20, "2", some 3⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x20, "3", some 6⟩, [], false⟩,
    ⟨⟨x20, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x20, "3/b", some 8⟩, [], false⟩,
    ⟨⟨x20, "3/c", some 9⟩, [], false⟩,
    ⟨⟨x20, "4", some 10⟩, [], false⟩,
    ⟨⟨x20, "4/a", some 11⟩, [], false⟩,
    ⟨⟨x20, "4/b", some 12⟩, [], false⟩,
    ⟨⟨x20, "5", some 13⟩, [], false⟩,
    ⟨⟨x20, "5/a", some 14⟩, [], false⟩,
    ⟨⟨x20, "5/b", some 15⟩, [], false⟩,
    ⟨⟨x20, "6", some 16⟩, [], false⟩,
    ⟨⟨x20, "6/a", some 17⟩, [], false⟩,
    ⟨⟨x20, "6/b", some 18⟩, [], false⟩,
    ⟨⟨x20, "7", some 19⟩, [], false⟩,
    ⟨⟨x20, "7/a", some 20⟩, [], false⟩,
    ⟨⟨x20, "7/b", some 21⟩, [], false⟩,
    ⟨⟨x20, "8", some 22⟩, [], false⟩,
    ⟨⟨x20, "8/a", some 23⟩, [], false⟩,
    ⟨⟨x20, "8/b", some 24⟩, [], false⟩,
    ⟨⟨x20, "8/c", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s806_010_0106 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x21, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x21, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x21, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x21, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x21, "2", some 6⟩, [], false⟩,
    ⟨⟨x21, "3", some 7⟩, [], false⟩,
    ⟨⟨x21, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x21, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x21, "3/c", some 10⟩, [], false⟩,
    ⟨⟨x21, "4", some 11⟩, [], false⟩,
    ⟨⟨x21, "4/a", some 12⟩, [], false⟩,
    ⟨⟨x21, "4/b", some 13⟩, [], false⟩,
    ⟨⟨x21, "4/c", some 14⟩, [], false⟩,
    ⟨⟨x21, "5", some 15⟩, [], false⟩,
    ⟨⟨x21, "6", some 16⟩, [], false⟩,
    ⟨⟨x21, "7", some 17⟩, [], false⟩,
    ⟨⟨x21, "7/a", some 18⟩, [], false⟩,
    ⟨⟨x21, "7/b", some 19⟩, [], false⟩,
    ⟨⟨x21, "7/c", some 20⟩, [], false⟩,
    ⟨⟨x21, "8", some 21⟩, [], false⟩,
    ⟨⟨x21, "8/a", some 22⟩, [], false⟩,
    ⟨⟨x21, "8/b", some 23⟩, [], false⟩,
    ⟨⟨x21, "8/c", some 24⟩, [], false⟩,
    ⟨⟨x21, "8/d", some 25⟩, [], false⟩,
    ⟨⟨x21, "8/e", some 26⟩, [], false⟩,
    ⟨⟨x21, "8/f", some 27⟩, [], false⟩,
    ⟨⟨x21, "8/g", some 28⟩, [], false⟩,
    ⟨⟨x21, "8/h", some 29⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s806_010_0115 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s806_010_0130 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "2", some 1⟩, [], false⟩,
    ⟨⟨x23, "3", some 2⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x23, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x23, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x23, "4", some 6⟩, [], false⟩,
    ⟨⟨x23, "5", some 7⟩, [], false⟩,
    ⟨⟨x23, "6", some 8⟩, [], false⟩,
    ⟨⟨x23, "7", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s806_010_0145 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x24, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x24, "2", some 4⟩, [], false⟩,
    ⟨⟨x24, "3", some 5⟩, [], false⟩,
    ⟨⟨x24, "4", some 6⟩, [], false⟩,
    ⟨⟨x24, "5", some 7⟩, [], false⟩,
    ⟨⟨x24, "5/a", some 8⟩, [], false⟩,
    ⟨⟨x24, "5/b", some 9⟩, [], false⟩,
    ⟨⟨x24, "5/c", some 10⟩, [], false⟩,
    ⟨⟨x24, "5/d", some 11⟩, [], false⟩,
    ⟨⟨x24, "5/e", some 12⟩, [], false⟩,
    ⟨⟨x24, "5/f", some 13⟩, [], false⟩,
    ⟨⟨x24, "5/g", some 14⟩, [], false⟩,
    ⟨⟨x24, "5/h", some 15⟩, [], false⟩,
    ⟨⟨x24, "5/i", some 16⟩, [], false⟩,
    ⟨⟨x24, "5/j", some 17⟩, [], false⟩,
    ⟨⟨x24, "6", some 18⟩, [], false⟩,
    ⟨⟨x24, "6/a", some 19⟩, [], false⟩,
    ⟨⟨x24, "6/b", some 20⟩, [], false⟩,
    ⟨⟨x24, "6/c", some 21⟩, [], false⟩,
    ⟨⟨x24, "7", some 22⟩, [], false⟩,
    ⟨⟨x24, "7/a", some 23⟩, [], false⟩,
    ⟨⟨x24, "7/b", some 24⟩, [], false⟩,
    ⟨⟨x24, "7/c", some 25⟩, [], false⟩,
    ⟨⟨x24, "7/d", some 26⟩, [], false⟩,
    ⟨⟨x24, "7/e", some 27⟩, [], false⟩,
    ⟨⟨x24, "8", some 28⟩, [], false⟩,
    ⟨⟨x24, "8/a", some 29⟩, [], false⟩,
    ⟨⟨x24, "8/b", some 30⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s806_020_0010 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s806_020_0020 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], false⟩,
    ⟨⟨x26, "2", some 1⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x26, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x26, "3", some 5⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x26, "3/c", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s806_020_0030 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩,
    ⟨⟨x27, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s806_020_0040 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩,
    ⟨⟨x28, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s806_020_0080 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], false⟩,
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "3", some 2⟩, [], false⟩,
    ⟨⟨x29, "4", some 3⟩, [], false⟩,
    ⟨⟨x29, "5", some 4⟩, [], false⟩,
    ⟨⟨x29, "6", some 5⟩, [], false⟩,
    ⟨⟨x29, "7", some 6⟩, [], false⟩,
    ⟨⟨x29, "8", some 7⟩, [], false⟩,
    ⟨⟨x29, "9", some 8⟩, [], false⟩,
    ⟨⟨x29, "10", some 9⟩, [], false⟩,
    ⟨⟨x29, "10/a", some 10⟩, [], false⟩,
    ⟨⟨x29, "10/b", some 11⟩, [], false⟩,
    ⟨⟨x29, "10/c", some 12⟩, [], false⟩,
    ⟨⟨x29, "10/d", some 13⟩, [], false⟩,
    ⟨⟨x29, "11", some 14⟩, [], false⟩,
    ⟨⟨x29, "12", some 15⟩, [], false⟩,
    ⟨⟨x29, "13", some 16⟩, [], false⟩,
    ⟨⟨x29, "14", some 17⟩, [], false⟩,
    ⟨⟨x29, "15", some 18⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s806_020_0085 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], false⟩,
    ⟨⟨x30, "1", some 0⟩, [], false⟩,
    ⟨⟨x30, "2", some 1⟩, [], false⟩,
    ⟨⟨x30, "3", some 2⟩, [], false⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s806_001_0000, c_s806_001_0003, c_s806_001_0004, c_s806_010_0001, c_s806_010_0002, c_s806_010_0010, c_s806_010_0014, c_s806_010_0020, c_s806_010_0033, c_s806_010_0035, c_s806_010_0037, c_s806_010_0040, c_s806_010_0045, c_s806_010_0050, c_s806_010_0060, c_s806_010_0075, c_s806_010_0078, c_s806_010_0080, c_s806_010_0090, c_s806_010_0095, c_s806_010_0105, c_s806_010_0106, c_s806_010_0115, c_s806_010_0130, c_s806_010_0145, c_s806_020_0010, c_s806_020_0020, c_s806_020_0030, c_s806_020_0040, c_s806_020_0080, c_s806_020_0085]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s806_001_0000, c_s806_001_0003, c_s806_001_0004, c_s806_010_0001, c_s806_010_0002, c_s806_010_0010, c_s806_010_0014, c_s806_010_0020, c_s806_010_0033, c_s806_010_0035, c_s806_010_0037, c_s806_010_0040, c_s806_010_0045, c_s806_010_0050, c_s806_010_0060, c_s806_010_0075, c_s806_010_0078, c_s806_010_0080, c_s806_010_0090, c_s806_010_0095, c_s806_010_0105, c_s806_010_0106, c_s806_010_0115, c_s806_010_0130, c_s806_010_0145].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s806_020_0010, c_s806_020_0020, c_s806_020_0030, c_s806_020_0040, c_s806_020_0080, c_s806_020_0085].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T806.N0
