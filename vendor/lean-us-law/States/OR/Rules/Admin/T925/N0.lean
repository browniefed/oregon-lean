import UsLaw.Kernel.Norm
import States.OR.Admin.T925.S0

namespace States.OR.Rules.Admin.T925.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T925.«s925-100-0001»
noncomputable abbrev x1 : Sec := States.OR.Admin.T925.«s925-100-0002»
noncomputable abbrev x2 : Sec := States.OR.Admin.T925.«s925-100-0003»
noncomputable abbrev x3 : Sec := States.OR.Admin.T925.«s925-200-0010»
noncomputable abbrev x4 : Sec := States.OR.Admin.T925.«s925-200-0020»

noncomputable def c_s925_100_0001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s925_100_0002 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x1, "2", some 4⟩, [], false⟩,
    ⟨⟨x1, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x1, "2/b", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s925_100_0003 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x2, "3", some 6⟩, [], false⟩,
    ⟨⟨x2, "4", some 7⟩, [], false⟩,
    ⟨⟨x2, "5", some 8⟩, [], false⟩,
    ⟨⟨x2, "5/a", some 9⟩, [], false⟩,
    ⟨⟨x2, "5/b", some 10⟩, [], false⟩,
    ⟨⟨x2, "6", some 11⟩, [], false⟩,
    ⟨⟨x2, "6/a", some 12⟩, [], false⟩,
    ⟨⟨x2, "6/b", some 13⟩, [], false⟩,
    ⟨⟨x2, "6/c", some 14⟩, [], false⟩,
    ⟨⟨x2, "6/d", some 15⟩, [], false⟩,
    ⟨⟨x2, "6/e", some 16⟩, [], false⟩,
    ⟨⟨x2, "6/f", some 17⟩, [], false⟩,
    ⟨⟨x2, "7", some 18⟩, [], false⟩,
    ⟨⟨x2, "8", some 19⟩, [], false⟩,
    ⟨⟨x2, "9", some 20⟩, [], false⟩,
    ⟨⟨x2, "10", some 21⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s925_200_0010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩,
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "3", some 2⟩, [], false⟩,
    ⟨⟨x3, "4", some 3⟩, [], false⟩,
    ⟨⟨x3, "5", some 4⟩, [], false⟩,
    ⟨⟨x3, "6", some 5⟩, [], false⟩,
    ⟨⟨x3, "7", some 6⟩, [], false⟩,
    ⟨⟨x3, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x3, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x3, "7/c", some 9⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s925_200_0020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x4, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x4, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x4, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x4, "1/g", some 7⟩, [], false⟩,
    ⟨⟨x4, "1/h", some 8⟩, [], false⟩,
    ⟨⟨x4, "1/i", some 9⟩, [], false⟩,
    ⟨⟨x4, "1/j", some 10⟩, [], false⟩,
    ⟨⟨x4, "1/k", some 11⟩, [], false⟩,
    ⟨⟨x4, "1/l", some 12⟩, [], false⟩,
    ⟨⟨x4, "1/m", some 13⟩, [], false⟩,
    ⟨⟨x4, "2", some 14⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 15⟩, [], false⟩,
    ⟨⟨x4, "2/a/A", some 16⟩, [], false⟩,
    ⟨⟨x4, "2/a/B", some 17⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 18⟩, [], false⟩,
    ⟨⟨x4, "2/c", some 19⟩, [], false⟩,
    ⟨⟨x4, "2/d", some 20⟩, [], false⟩,
    ⟨⟨x4, "2/e", some 21⟩, [], false⟩,
    ⟨⟨x4, "2/f", some 22⟩, [], false⟩,
    ⟨⟨x4, "2/g", some 23⟩, [], false⟩,
    ⟨⟨x4, "2/h", some 24⟩, [], false⟩,
    ⟨⟨x4, "2/i", some 25⟩, [], false⟩,
    ⟨⟨x4, "2/i/A", some 26⟩, [], false⟩,
    ⟨⟨x4, "2/i/B", some 27⟩, [], false⟩,
    ⟨⟨x4, "2/j", some 28⟩, [], false⟩,
    ⟨⟨x4, "2/j/A", some 29⟩, [], false⟩,
    ⟨⟨x4, "2/j/A/i", some 30⟩, [], false⟩,
    ⟨⟨x4, "2/j/A/ii", some 31⟩, [], false⟩,
    ⟨⟨x4, "2/j/B", some 32⟩, [], false⟩,
    ⟨⟨x4, "2/j/C", some 33⟩, [], false⟩,
    ⟨⟨x4, "2/j/D", some 34⟩, [], false⟩,
    ⟨⟨x4, "2/k", some 35⟩, [], false⟩,
    ⟨⟨x4, "2/k/A", some 36⟩, [], false⟩,
    ⟨⟨x4, "2/k/A/i", some 37⟩, [], false⟩,
    ⟨⟨x4, "2/k/A/i/I", some 38⟩, [], false⟩,
    ⟨⟨x4, "2/k/A/i/II", some 39⟩, [], false⟩,
    ⟨⟨x4, "2/k/A/i/III", some 40⟩, [], false⟩,
    ⟨⟨x4, "2/k/A/i/IV", some 41⟩, [], false⟩,
    ⟨⟨x4, "2/k/A/i/V", some 42⟩, [], false⟩,
    ⟨⟨x4, "2/k/A/ii", some 43⟩, [], false⟩,
    ⟨⟨x4, "2/k/B", some 44⟩, [], false⟩,
    ⟨⟨x4, "2/k/B/i", some 45⟩, [], false⟩,
    ⟨⟨x4, "2/k/B/ii", some 46⟩, [], false⟩,
    ⟨⟨x4, "2/k/B/iii", some 47⟩, [], false⟩,
    ⟨⟨x4, "2/k/C", some 48⟩, [], false⟩,
    ⟨⟨x4, "2/k/C/i", some 49⟩, [], false⟩,
    ⟨⟨x4, "2/k/C/ii", some 50⟩, [], false⟩,
    ⟨⟨x4, "2/k/C/iii", some 51⟩, [], false⟩,
    ⟨⟨x4, "2/k/C/iv", some 52⟩, [], false⟩,
    ⟨⟨x4, "2/k/D", some 53⟩, [], false⟩,
    ⟨⟨x4, "2/k/D/i", some 54⟩, [], false⟩,
    ⟨⟨x4, "2/k/D/ii", some 55⟩, [], false⟩,
    ⟨⟨x4, "2/k/D/iii", some 56⟩, [], false⟩,
    ⟨⟨x4, "2/k/D/iv", some 57⟩, [], false⟩,
    ⟨⟨x4, "2/k/D/v", some 58⟩, [], false⟩,
    ⟨⟨x4, "2/k/D/vi", some 59⟩, [], false⟩,
    ⟨⟨x4, "2/l", some 60⟩, [], false⟩,
    ⟨⟨x4, "2/l/A", some 61⟩, [], false⟩,
    ⟨⟨x4, "2/l/B", some 62⟩, [], false⟩,
    ⟨⟨x4, "2/m", some 63⟩, [], false⟩,
    ⟨⟨x4, "2/n", some 64⟩, [], false⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64]⟩

noncomputable def all : List Coverage := [c_s925_100_0001, c_s925_100_0002, c_s925_100_0003, c_s925_200_0010, c_s925_200_0020]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s925_100_0001, c_s925_100_0002, c_s925_100_0003, c_s925_200_0010, c_s925_200_0020].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T925.N0
