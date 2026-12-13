import UsLaw.Kernel.Norm
import States.OR.Admin.T177.S0

namespace States.OR.Rules.Admin.T177.N2
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T177.«s177-100-0130»
noncomputable abbrev x1 : Sec := States.OR.Admin.T177.«s177-100-0160»
noncomputable abbrev x2 : Sec := States.OR.Admin.T177.«s177-100-0180»
noncomputable abbrev x3 : Sec := States.OR.Admin.T177.«s177-100-0185»
noncomputable abbrev x4 : Sec := States.OR.Admin.T177.«s177-200-0005»
noncomputable abbrev x5 : Sec := States.OR.Admin.T177.«s177-200-0010»
noncomputable abbrev x6 : Sec := States.OR.Admin.T177.«s177-200-0011»
noncomputable abbrev x7 : Sec := States.OR.Admin.T177.«s177-200-0012»
noncomputable abbrev x8 : Sec := States.OR.Admin.T177.«s177-200-0015»
noncomputable abbrev x9 : Sec := States.OR.Admin.T177.«s177-200-0020»
noncomputable abbrev x10 : Sec := States.OR.Admin.T177.«s177-200-0050»
noncomputable abbrev x11 : Sec := States.OR.Admin.T177.«s177-200-0055»
noncomputable abbrev x12 : Sec := States.OR.Admin.T177.«s177-200-0060»
noncomputable abbrev x13 : Sec := States.OR.Admin.T177.«s177-200-0065»
noncomputable abbrev x14 : Sec := States.OR.Admin.T177.«s177-200-0070»
noncomputable abbrev x15 : Sec := States.OR.Admin.T177.«s177-200-0075»
noncomputable abbrev x16 : Sec := States.OR.Admin.T177.«s177-200-0077»
noncomputable abbrev x17 : Sec := States.OR.Admin.T177.«s177-200-0080»
noncomputable abbrev x18 : Sec := States.OR.Admin.T177.«s177-200-0090»

noncomputable def c_s177_100_0130 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩,
    ⟨⟨x0, "1", some 0⟩, [], false⟩,
    ⟨⟨x0, "2", some 1⟩, [], false⟩,
    ⟨⟨x0, "3", some 2⟩, [], false⟩,
    ⟨⟨x0, "4", some 3⟩, [], false⟩,
    ⟨⟨x0, "5", some 4⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s177_100_0160 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "4/a", some 6⟩, [], false⟩,
    ⟨⟨x1, "4/b", some 7⟩, [], false⟩,
    ⟨⟨x1, "4/c", some 8⟩, [], false⟩,
    ⟨⟨x1, "4/d", some 9⟩, [], false⟩,
    ⟨⟨x1, "4/e", some 10⟩, [], false⟩,
    ⟨⟨x1, "5", some 11⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s177_100_0180 : Coverage :=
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
    ⟨⟨x2, "2/b/A", some 11⟩, [], false⟩,
    ⟨⟨x2, "2/b/B", some 12⟩, [], false⟩,
    ⟨⟨x2, "2/b/C", some 13⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 14⟩, [], false⟩,
    ⟨⟨x2, "3", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s177_100_0185 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x3, "3", some 5⟩, [], false⟩,
    ⟨⟨x3, "4", some 6⟩, [], false⟩,
    ⟨⟨x3, "5", some 7⟩, [], false⟩,
    ⟨⟨x3, "6", some 8⟩, [], false⟩,
    ⟨⟨x3, "7", some 9⟩, [], false⟩,
    ⟨⟨x3, "8", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s177_200_0005 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "3", some 2⟩, [], false⟩,
    ⟨⟨x4, "4", some 3⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s177_200_0010 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "3", some 2⟩, [], false⟩,
    ⟨⟨x5, "4", some 3⟩, [], false⟩,
    ⟨⟨x5, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s177_200_0011 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s177_200_0012 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "3", some 2⟩, [], false⟩,
    ⟨⟨x7, "4", some 3⟩, [], false⟩,
    ⟨⟨x7, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s177_200_0015 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s177_200_0020 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "2", some 1⟩, [], false⟩,
    ⟨⟨x9, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x9, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x9, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x9, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x9, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x9, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x9, "2/g", some 8⟩, [], false⟩,
    ⟨⟨x9, "2/h", some 9⟩, [], false⟩,
    ⟨⟨x9, "3", some 10⟩, [], false⟩,
    ⟨⟨x9, "3/a", some 11⟩, [], false⟩,
    ⟨⟨x9, "3/a/A", some 12⟩, [], false⟩,
    ⟨⟨x9, "3/a/B", some 13⟩, [], false⟩,
    ⟨⟨x9, "3/b", some 14⟩, [], false⟩,
    ⟨⟨x9, "4", some 15⟩, [], false⟩,
    ⟨⟨x9, "5", some 16⟩, [], false⟩,
    ⟨⟨x9, "5/a", some 17⟩, [], false⟩,
    ⟨⟨x9, "5/b", some 18⟩, [], false⟩,
    ⟨⟨x9, "6", some 19⟩, [], false⟩,
    ⟨⟨x9, "6/a", some 20⟩, [], false⟩,
    ⟨⟨x9, "6/b", some 21⟩, [], false⟩,
    ⟨⟨x9, "6/c", some 22⟩, [], false⟩,
    ⟨⟨x9, "7", some 23⟩, [], false⟩,
    ⟨⟨x9, "7/a", some 24⟩, [], false⟩,
    ⟨⟨x9, "7/b", some 25⟩, [], false⟩,
    ⟨⟨x9, "7/c", some 26⟩, [], false⟩,
    ⟨⟨x9, "8", some 27⟩, [], false⟩,
    ⟨⟨x9, "8/a", some 28⟩, [], false⟩,
    ⟨⟨x9, "8/b", some 29⟩, [], false⟩,
    ⟨⟨x9, "9", some 30⟩, [], false⟩,
    ⟨⟨x9, "10", some 31⟩, [], false⟩,
    ⟨⟨x9, "11", some 32⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s177_200_0050 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s177_200_0055 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], false⟩,
    ⟨⟨x11, "2", some 1⟩, [], false⟩,
    ⟨⟨x11, "3", some 2⟩, [], false⟩,
    ⟨⟨x11, "4", some 3⟩, [], false⟩,
    ⟨⟨x11, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s177_200_0060 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s177_200_0065 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], false⟩,
    ⟨⟨x13, "2", some 1⟩, [], false⟩,
    ⟨⟨x13, "3", some 2⟩, [], false⟩,
    ⟨⟨x13, "4", some 3⟩, [], false⟩,
    ⟨⟨x13, "5", some 4⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s177_200_0070 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], false⟩,
    ⟨⟨x14, "1", some 0⟩, [], false⟩,
    ⟨⟨x14, "2", some 1⟩, [], false⟩,
    ⟨⟨x14, "3", some 2⟩, [], false⟩,
    ⟨⟨x14, "4", some 3⟩, [], false⟩,
    ⟨⟨x14, "5", some 4⟩, [], false⟩,
    ⟨⟨x14, "6", some 5⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s177_200_0075 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], false⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x15, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x15, "2", some 4⟩, [], false⟩,
    ⟨⟨x15, "3", some 5⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s177_200_0077 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], false⟩,
    ⟨⟨x16, "2", some 1⟩, [], false⟩,
    ⟨⟨x16, "3", some 2⟩, [], false⟩,
    ⟨⟨x16, "4", some 3⟩, [], false⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s177_200_0080 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], false⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s177_200_0090 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], false⟩,
    ⟨⟨x18, "2", some 1⟩, [], false⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s177_100_0130, c_s177_100_0160, c_s177_100_0180, c_s177_100_0185, c_s177_200_0005, c_s177_200_0010, c_s177_200_0011, c_s177_200_0012, c_s177_200_0015, c_s177_200_0020, c_s177_200_0050, c_s177_200_0055, c_s177_200_0060, c_s177_200_0065, c_s177_200_0070, c_s177_200_0075, c_s177_200_0077, c_s177_200_0080, c_s177_200_0090]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s177_100_0130, c_s177_100_0160, c_s177_100_0180, c_s177_100_0185, c_s177_200_0005, c_s177_200_0010, c_s177_200_0011, c_s177_200_0012, c_s177_200_0015, c_s177_200_0020, c_s177_200_0050, c_s177_200_0055, c_s177_200_0060, c_s177_200_0065, c_s177_200_0070, c_s177_200_0075, c_s177_200_0077, c_s177_200_0080, c_s177_200_0090].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T177.N2
