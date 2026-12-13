import UsLaw.Kernel.Norm
import States.OR.Admin.T581.S3

namespace States.OR.Rules.Admin.T581.N8
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T581.«s581-055-0002»
noncomputable abbrev x1 : Sec := States.OR.Admin.T581.«s581-055-0003»
noncomputable abbrev x2 : Sec := States.OR.Admin.T581.«s581-055-0004»
noncomputable abbrev x3 : Sec := States.OR.Admin.T581.«s581-055-0006»
noncomputable abbrev x4 : Sec := States.OR.Admin.T581.«s581-055-0007»
noncomputable abbrev x5 : Sec := States.OR.Admin.T581.«s581-055-0009»
noncomputable abbrev x6 : Sec := States.OR.Admin.T581.«s581-055-0011»
noncomputable abbrev x7 : Sec := States.OR.Admin.T581.«s581-055-0012»
noncomputable abbrev x8 : Sec := States.OR.Admin.T581.«s581-055-0014»
noncomputable abbrev x9 : Sec := States.OR.Admin.T581.«s581-075-0001»
noncomputable abbrev x10 : Sec := States.OR.Admin.T581.«s581-075-0005»
noncomputable abbrev x11 : Sec := States.OR.Admin.T581.«s581-075-0010»
noncomputable abbrev x12 : Sec := States.OR.Admin.T581.«s581-075-0015»
noncomputable abbrev x13 : Sec := States.OR.Admin.T581.«s581-075-0020»
noncomputable abbrev x14 : Sec := States.OR.Admin.T581.«s581-075-0024»
noncomputable abbrev x15 : Sec := States.OR.Admin.T581.«s581-075-0030»
noncomputable abbrev x16 : Sec := States.OR.Admin.T581.«s581-075-0040»
noncomputable abbrev x17 : Sec := States.OR.Admin.T581.«s581-075-0045»
noncomputable abbrev x18 : Sec := States.OR.Admin.T581.«s581-075-0050»
noncomputable abbrev x19 : Sec := States.OR.Admin.T581.«s581-075-0200»
noncomputable abbrev x20 : Sec := States.OR.Admin.T581.«s581-075-0205»
noncomputable abbrev x21 : Sec := States.OR.Admin.T581.«s581-075-0210»

noncomputable def c_s581_055_0002 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s581_055_0003 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x1, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x1, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x1, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x1, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x1, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x1, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x1, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x1, "2", some 11⟩, [], false⟩,
    ⟨⟨x1, "2/a", some 12⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 13⟩, [], false⟩,
    ⟨⟨x1, "2/b/A", some 14⟩, [], false⟩,
    ⟨⟨x1, "2/b/B", some 15⟩, [], false⟩,
    ⟨⟨x1, "2/b/B/i", some 16⟩, [], false⟩,
    ⟨⟨x1, "2/b/B/ii", some 17⟩, [], false⟩,
    ⟨⟨x1, "2/c", some 18⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s581_055_0004 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x2, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x2, "2", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/a/A", some 6⟩, [], false⟩,
    ⟨⟨x2, "2/a/B", some 7⟩, [], false⟩,
    ⟨⟨x2, "2/a/C", some 8⟩, [], false⟩,
    ⟨⟨x2, "2/a/D", some 9⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 10⟩, [], false⟩,
    ⟨⟨x2, "3", some 11⟩, [], false⟩,
    ⟨⟨x2, "3/a", some 12⟩, [], false⟩,
    ⟨⟨x2, "3/a/A", some 13⟩, [], false⟩,
    ⟨⟨x2, "3/a/B", some 14⟩, [], false⟩,
    ⟨⟨x2, "3/a/C", some 15⟩, [], false⟩,
    ⟨⟨x2, "3/a/C/i", some 16⟩, [], false⟩,
    ⟨⟨x2, "3/a/C/ii", some 17⟩, [], false⟩,
    ⟨⟨x2, "3/b", some 18⟩, [], false⟩,
    ⟨⟨x2, "3/c", some 19⟩, [], false⟩,
    ⟨⟨x2, "3/d", some 20⟩, [], false⟩,
    ⟨⟨x2, "3/e", some 21⟩, [], false⟩,
    ⟨⟨x2, "3/f", some 22⟩, [], false⟩,
    ⟨⟨x2, "4", some 23⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s581_055_0006 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/b/A", some 3⟩, [], false⟩,
    ⟨⟨x3, "1/b/B", some 4⟩, [], false⟩,
    ⟨⟨x3, "2", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 6⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s581_055_0007 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x4, "3", some 5⟩, [], false⟩,
    ⟨⟨x4, "3/a", some 6⟩, [], false⟩,
    ⟨⟨x4, "3/b", some 7⟩, [], false⟩,
    ⟨⟨x4, "3/b/A", some 8⟩, [], false⟩,
    ⟨⟨x4, "3/b/B", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s581_055_0009 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x5, "2", some 3⟩, [], false⟩,
    ⟨⟨x5, "2/a", some 4⟩, [], false⟩,
    ⟨⟨x5, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x5, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x5, "3", some 7⟩, [], false⟩,
    ⟨⟨x5, "3/a", some 8⟩, [], false⟩,
    ⟨⟨x5, "3/b", some 9⟩, [], false⟩,
    ⟨⟨x5, "4", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s581_055_0011 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s581_055_0012 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 7⟩, [], false⟩,
    ⟨⟨x7, "2/d/A", some 8⟩, [], false⟩,
    ⟨⟨x7, "2/d/B", some 9⟩, [], false⟩],
    [some 0, some 1, some 2, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s581_055_0014 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x8, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s581_075_0001 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], false⟩,
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "3", some 2⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x9, "4", some 5⟩, [], false⟩,
    ⟨⟨x9, "5", some 6⟩, [], false⟩,
    ⟨⟨x9, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x9, "5/b", some 8⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s581_075_0005 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩,
    ⟨⟨x10, "1", some 0⟩, [], false⟩,
    ⟨⟨x10, "2", some 1⟩, [], false⟩,
    ⟨⟨x10, "3", some 2⟩, [], false⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩,
    ⟨⟨x10, "5", some 4⟩, [], false⟩,
    ⟨⟨x10, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s581_075_0010 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x11, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x11, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x11, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x11, "2/b/A", some 7⟩, [], false⟩,
    ⟨⟨x11, "2/b/B", some 8⟩, [], false⟩,
    ⟨⟨x11, "3", some 9⟩, [], false⟩,
    ⟨⟨x11, "4/a", some 11⟩, [], false⟩,
    ⟨⟨x11, "4/a/A", some 12⟩, [], false⟩,
    ⟨⟨x11, "4/a/B", some 13⟩, [], false⟩,
    ⟨⟨x11, "4/b", some 14⟩, [], false⟩,
    ⟨⟨x11, "5", some 15⟩, [], false⟩,
    ⟨⟨x11, "6", some 16⟩, [], false⟩,
    ⟨⟨x11, "6/a", some 17⟩, [], false⟩,
    ⟨⟨x11, "6/b", some 18⟩, [], false⟩,
    ⟨⟨x11, "6/c", some 19⟩, [], false⟩,
    ⟨⟨x11, "6/c/A", some 20⟩, [], false⟩,
    ⟨⟨x11, "6/c/B", some 21⟩, [], false⟩,
    ⟨⟨x11, "6/c/C", some 22⟩, [], false⟩,
    ⟨⟨x11, "6/c/D", some 23⟩, [], false⟩,
    ⟨⟨x11, "6/c/E", some 24⟩, [], false⟩,
    ⟨⟨x11, "7", some 25⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s581_075_0015 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], false⟩,
    ⟨⟨x12, "2", some 1⟩, [], false⟩,
    ⟨⟨x12, "3", some 2⟩, [], false⟩,
    ⟨⟨x12, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s581_075_0020 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x13, "2", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s581_075_0024 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x14, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x14, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x14, "2/b/C", some 6⟩, [], false⟩,
    ⟨⟨x14, "2/b/D", some 7⟩, [], false⟩,
    ⟨⟨x14, "2/c", some 8⟩, [], false⟩,
    ⟨⟨x14, "2/c/A", some 9⟩, [], false⟩,
    ⟨⟨x14, "2/c/B", some 10⟩, [], false⟩,
    ⟨⟨x14, "3", some 11⟩, [], false⟩,
    ⟨⟨x14, "4", some 12⟩, [], false⟩,
    ⟨⟨x14, "4/a", some 13⟩, [], false⟩,
    ⟨⟨x14, "4/b", some 14⟩, [], false⟩,
    ⟨⟨x14, "4/c", some 15⟩, [], false⟩,
    ⟨⟨x14, "4/d", some 16⟩, [], false⟩,
    ⟨⟨x14, "4/e", some 17⟩, [], false⟩,
    ⟨⟨x14, "5", some 18⟩, [], false⟩,
    ⟨⟨x14, "6/a", some 20⟩, [], false⟩,
    ⟨⟨x14, "6/b", some 21⟩, [], false⟩,
    ⟨⟨x14, "6/c", some 22⟩, [], false⟩,
    ⟨⟨x14, "6/d", some 23⟩, [], false⟩,
    ⟨⟨x14, "6/d/A", some 24⟩, [], false⟩,
    ⟨⟨x14, "6/d/B", some 25⟩, [], false⟩,
    ⟨⟨x14, "6/d/C", some 26⟩, [], false⟩,
    ⟨⟨x14, "6/d/E", some 27⟩, [], false⟩,
    ⟨⟨x14, "6/d/F", some 28⟩, [], false⟩,
    ⟨⟨x14, "6/e", some 29⟩, [], false⟩,
    ⟨⟨x14, "7", some 30⟩, [], false⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s581_075_0030 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s581_075_0040 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s581_075_0045 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩,
    ⟨⟨x17, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s581_075_0050 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def c_s581_075_0200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], false⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x19, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x19, "1/d/A", some 5⟩, [], false⟩,
    ⟨⟨x19, "1/d/B", some 6⟩, [], false⟩,
    ⟨⟨x19, "2", some 7⟩, [], false⟩,
    ⟨⟨x19, "3", some 8⟩, [], false⟩,
    ⟨⟨x19, "4", some 9⟩, [], false⟩,
    ⟨⟨x19, "5", some 10⟩, [], false⟩,
    ⟨⟨x19, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x19, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x19, "6/c", some 14⟩, [], false⟩,
    ⟨⟨x19, "7", some 15⟩, [], false⟩,
    ⟨⟨x19, "8", some 16⟩, [], false⟩,
    ⟨⟨x19, "9", some 17⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s581_075_0205 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], false⟩,
    ⟨⟨x20, "2", some 1⟩, [], false⟩,
    ⟨⟨x20, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x20, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x20, "3", some 4⟩, [], false⟩,
    ⟨⟨x20, "4", some 5⟩, [], false⟩,
    ⟨⟨x20, "5", some 6⟩, [], false⟩,
    ⟨⟨x20, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x20, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x20, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x20, "5/c/A", some 10⟩, [], false⟩,
    ⟨⟨x20, "5/c/B", some 11⟩, [], false⟩,
    ⟨⟨x20, "5/c/C", some 12⟩, [], false⟩,
    ⟨⟨x20, "5/c/D", some 13⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s581_075_0210 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], false⟩,
    ⟨⟨x21, "2", some 1⟩, [], false⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s581_055_0002, c_s581_055_0003, c_s581_055_0004, c_s581_055_0006, c_s581_055_0007, c_s581_055_0009, c_s581_055_0011, c_s581_055_0012, c_s581_055_0014, c_s581_075_0001, c_s581_075_0005, c_s581_075_0010, c_s581_075_0015, c_s581_075_0020, c_s581_075_0024, c_s581_075_0030, c_s581_075_0040, c_s581_075_0045, c_s581_075_0050, c_s581_075_0200, c_s581_075_0205, c_s581_075_0210]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s581_055_0002, c_s581_055_0003, c_s581_055_0004, c_s581_055_0006, c_s581_055_0007, c_s581_055_0009, c_s581_055_0011, c_s581_055_0012, c_s581_055_0014, c_s581_075_0001, c_s581_075_0005, c_s581_075_0010, c_s581_075_0015, c_s581_075_0020, c_s581_075_0024, c_s581_075_0030, c_s581_075_0040, c_s581_075_0045, c_s581_075_0050, c_s581_075_0200, c_s581_075_0205, c_s581_075_0210].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T581.N8
