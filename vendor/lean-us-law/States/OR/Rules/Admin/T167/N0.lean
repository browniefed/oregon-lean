import UsLaw.Kernel.Norm
import States.OR.Admin.T167.S0

namespace States.OR.Rules.Admin.T167.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T167.«s167-001-0005»
noncomputable abbrev x1 : Sec := States.OR.Admin.T167.«s167-001-0007»
noncomputable abbrev x2 : Sec := States.OR.Admin.T167.«s167-001-0010»
noncomputable abbrev x3 : Sec := States.OR.Admin.T167.«s167-001-0020»
noncomputable abbrev x4 : Sec := States.OR.Admin.T167.«s167-001-0030»
noncomputable abbrev x5 : Sec := States.OR.Admin.T167.«s167-001-0081»
noncomputable abbrev x6 : Sec := States.OR.Admin.T167.«s167-001-0300»
noncomputable abbrev x7 : Sec := States.OR.Admin.T167.«s167-001-0310»
noncomputable abbrev x8 : Sec := States.OR.Admin.T167.«s167-001-0360»
noncomputable abbrev x9 : Sec := States.OR.Admin.T167.«s167-001-0600»
noncomputable abbrev x10 : Sec := States.OR.Admin.T167.«s167-001-0605»
noncomputable abbrev x11 : Sec := States.OR.Admin.T167.«s167-001-0620»
noncomputable abbrev x12 : Sec := States.OR.Admin.T167.«s167-001-0625»
noncomputable abbrev x13 : Sec := States.OR.Admin.T167.«s167-001-0630»
noncomputable abbrev x14 : Sec := States.OR.Admin.T167.«s167-001-0635»
noncomputable abbrev x15 : Sec := States.OR.Admin.T167.«s167-050-0100»
noncomputable abbrev x16 : Sec := States.OR.Admin.T167.«s167-050-0110»
noncomputable abbrev x17 : Sec := States.OR.Admin.T167.«s167-050-0120»
noncomputable abbrev x18 : Sec := States.OR.Admin.T167.«s167-050-0130»
noncomputable abbrev x19 : Sec := States.OR.Admin.T167.«s167-050-0140»
noncomputable abbrev x20 : Sec := States.OR.Admin.T167.«s167-050-0150»
noncomputable abbrev x21 : Sec := States.OR.Admin.T167.«s167-050-0160»
noncomputable abbrev x22 : Sec := States.OR.Admin.T167.«s167-050-0170»
noncomputable abbrev x23 : Sec := States.OR.Admin.T167.«s167-050-0180»
noncomputable abbrev x24 : Sec := States.OR.Admin.T167.«s167-050-0190»
noncomputable abbrev x25 : Sec := States.OR.Admin.T167.«s167-050-0200»
noncomputable abbrev x26 : Sec := States.OR.Admin.T167.«s167-050-0210»
noncomputable abbrev x27 : Sec := States.OR.Admin.T167.«s167-050-0220»
noncomputable abbrev x28 : Sec := States.OR.Admin.T167.«s167-055-0100»
noncomputable abbrev x29 : Sec := States.OR.Admin.T167.«s167-060-0130»

noncomputable def c_s167_001_0005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0007 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩,
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "3", some 2⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x2, "3/c", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s167_001_0020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0081 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩,
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x5, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x5, "3/b/A", some 5⟩, [], false⟩,
    ⟨⟨x5, "3/b/B", some 6⟩, [], false⟩,
    ⟨⟨x5, "4", some 7⟩, [], false⟩,
    ⟨⟨x5, "5", some 8⟩, [], false⟩,
    ⟨⟨x5, "6", some 9⟩, [], false⟩,
    ⟨⟨x5, "7", some 10⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s167_001_0300 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0310 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0360 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x8, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x8, "2/e", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s167_001_0600 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s167_001_0605 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s167_001_0620 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0625 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0630 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_001_0635 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s167_050_0100 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s167_050_0110 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], false⟩,
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩,
    ⟨⟨x16, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x16, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x16, "5", some 6⟩, [], false⟩,
    ⟨⟨x16, "6", some 7⟩, [], false⟩,
    ⟨⟨x16, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x16, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x16, "7", some 10⟩, [], false⟩,
    ⟨⟨x16, "8", some 11⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s167_050_0120 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], false⟩,
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x17, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x17, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x17, "2/e", some 6⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s167_050_0130 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x18, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x18, "2", some 5⟩, [], false⟩,
    ⟨⟨x18, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x18, "2/b", some 7⟩, [], false⟩,
    ⟨⟨x18, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s167_050_0140 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x19, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x19, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x19, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x19, "2", some 7⟩, [], false⟩,
    ⟨⟨x19, "3", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s167_050_0150 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "3", some 2⟩, [], false⟩,
    ⟨⟨x20, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x20, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x20, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x20, "3/d", some 6⟩, [], false⟩,
    ⟨⟨x20, "3/e", some 7⟩, [], false⟩,
    ⟨⟨x20, "3/f", some 8⟩, [], false⟩,
    ⟨⟨x20, "3/g", some 9⟩, [], false⟩,
    ⟨⟨x20, "4", some 10⟩, [], false⟩,
    ⟨⟨x20, "5", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s167_050_0160 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩,
    ⟨⟨x21, "3", some 2⟩, [], false⟩,
    ⟨⟨x21, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s167_050_0170 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], false⟩,
    ⟨⟨x22, "2", some 1⟩, [], false⟩,
    ⟨⟨x22, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x22, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x22, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x22, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x22, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x22, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x22, "2/f/A", some 8⟩, [], false⟩,
    ⟨⟨x22, "2/f/B", some 9⟩, [], false⟩,
    ⟨⟨x22, "2/f/C", some 10⟩, [], false⟩,
    ⟨⟨x22, "2/f/D", some 11⟩, [], false⟩,
    ⟨⟨x22, "2/f/E", some 12⟩, [], false⟩,
    ⟨⟨x22, "2/f/F", some 13⟩, [], false⟩,
    ⟨⟨x22, "3", some 14⟩, [], false⟩,
    ⟨⟨x22, "3/a", some 15⟩, [], false⟩,
    ⟨⟨x22, "3/a/A", some 18⟩, [], false⟩,
    ⟨⟨x22, "3/a/B", some 19⟩, [], false⟩,
    ⟨⟨x22, "3/a/C", some 20⟩, [], false⟩,
    ⟨⟨x22, "3/a/D", some 21⟩, [], false⟩,
    ⟨⟨x22, "3/a/E", some 22⟩, [], false⟩,
    ⟨⟨x22, "3/b", some 23⟩, [], false⟩,
    ⟨⟨x22, "3/b/A", some 24⟩, [], false⟩,
    ⟨⟨x22, "3/b/A/i", some 25⟩, [], false⟩,
    ⟨⟨x22, "3/b/A/ii", some 26⟩, [], false⟩,
    ⟨⟨x22, "3/c", some 27⟩, [], false⟩,
    ⟨⟨x22, "3/c/A", some 28⟩, [], false⟩,
    ⟨⟨x22, "3/c/B", some 29⟩, [], false⟩,
    ⟨⟨x22, "3/d", some 30⟩, [], false⟩,
    ⟨⟨x22, "3/d/A", some 31⟩, [], false⟩,
    ⟨⟨x22, "3/d/B", some 34⟩, [], false⟩,
    ⟨⟨x22, "3/d/C", some 35⟩, [], false⟩,
    ⟨⟨x22, "4", some 36⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 34, some 35, some 36]⟩

noncomputable def c_s167_050_0180 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], false⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x23, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x23, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x23, "2", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s167_050_0190 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "2", some 1⟩, [], false⟩,
    ⟨⟨x24, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x24, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x24, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x24, "3", some 5⟩, [], false⟩,
    ⟨⟨x24, "4", some 6⟩, [], false⟩,
    ⟨⟨x24, "5", some 7⟩, [], false⟩,
    ⟨⟨x24, "6", some 8⟩, [], false⟩,
    ⟨⟨x24, "7", some 9⟩, [], false⟩,
    ⟨⟨x24, "7/a", some 10⟩, [], false⟩,
    ⟨⟨x24, "7/b", some 11⟩, [], false⟩,
    ⟨⟨x24, "7/c", some 12⟩, [], false⟩,
    ⟨⟨x24, "7/c/A", some 13⟩, [], false⟩,
    ⟨⟨x24, "7/c/B", some 14⟩, [], false⟩,
    ⟨⟨x24, "8", some 15⟩, [], false⟩,
    ⟨⟨x24, "9", some 16⟩, [], false⟩,
    ⟨⟨x24, "9/a", some 17⟩, [], false⟩,
    ⟨⟨x24, "10", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s167_050_0200 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], false⟩,
    ⟨⟨x25, "2", some 1⟩, [], false⟩,
    ⟨⟨x25, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x25, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x25, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x25, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x25, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x25, "2/b/A", some 7⟩, [], false⟩,
    ⟨⟨x25, "2/b/B", some 8⟩, [], false⟩,
    ⟨⟨x25, "2/b/C", some 9⟩, [], false⟩,
    ⟨⟨x25, "2/b/D", some 10⟩, [], false⟩,
    ⟨⟨x25, "2/b/E", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s167_050_0210 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x26, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x26, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x26, "3", some 6⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 7⟩, [], false⟩,
    ⟨⟨x26, "3/b", some 8⟩, [], false⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s167_050_0220 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], false⟩,
    ⟨⟨x27, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s167_055_0100 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], false⟩,
    ⟨⟨x28, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s167_060_0130 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], false⟩,
    ⟨⟨x29, "2", some 1⟩, [], false⟩,
    ⟨⟨x29, "3", some 2⟩, [], false⟩,
    ⟨⟨x29, "4", some 3⟩, [], false⟩,
    ⟨⟨x29, "5", some 4⟩, [], false⟩,
    ⟨⟨x29, "6", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s167_001_0005, c_s167_001_0007, c_s167_001_0010, c_s167_001_0020, c_s167_001_0030, c_s167_001_0081, c_s167_001_0300, c_s167_001_0310, c_s167_001_0360, c_s167_001_0600, c_s167_001_0605, c_s167_001_0620, c_s167_001_0625, c_s167_001_0630, c_s167_001_0635, c_s167_050_0100, c_s167_050_0110, c_s167_050_0120, c_s167_050_0130, c_s167_050_0140, c_s167_050_0150, c_s167_050_0160, c_s167_050_0170, c_s167_050_0180, c_s167_050_0190, c_s167_050_0200, c_s167_050_0210, c_s167_050_0220, c_s167_055_0100, c_s167_060_0130]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s167_001_0005, c_s167_001_0007, c_s167_001_0010, c_s167_001_0020, c_s167_001_0030, c_s167_001_0081, c_s167_001_0300, c_s167_001_0310, c_s167_001_0360, c_s167_001_0600, c_s167_001_0605, c_s167_001_0620, c_s167_001_0625, c_s167_001_0630, c_s167_001_0635, c_s167_050_0100, c_s167_050_0110, c_s167_050_0120, c_s167_050_0130, c_s167_050_0140, c_s167_050_0150, c_s167_050_0160, c_s167_050_0170, c_s167_050_0180, c_s167_050_0190, c_s167_050_0200, c_s167_050_0210, c_s167_050_0220, c_s167_055_0100, c_s167_060_0130].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T167.N0
