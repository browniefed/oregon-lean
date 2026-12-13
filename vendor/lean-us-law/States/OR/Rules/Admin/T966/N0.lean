import UsLaw.Kernel.Norm
import States.OR.Admin.T966.S0

namespace States.OR.Rules.Admin.T966.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T966.«s966-100-0100»
noncomputable abbrev x1 : Sec := States.OR.Admin.T966.«s966-100-0200»
noncomputable abbrev x2 : Sec := States.OR.Admin.T966.«s966-100-0300»
noncomputable abbrev x3 : Sec := States.OR.Admin.T966.«s966-100-0400»
noncomputable abbrev x4 : Sec := States.OR.Admin.T966.«s966-100-0500»
noncomputable abbrev x5 : Sec := States.OR.Admin.T966.«s966-100-0600»
noncomputable abbrev x6 : Sec := States.OR.Admin.T966.«s966-100-0700»
noncomputable abbrev x7 : Sec := States.OR.Admin.T966.«s966-100-0800»
noncomputable abbrev x8 : Sec := States.OR.Admin.T966.«s966-100-0900»

noncomputable def c_s966_100_0100 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s966_100_0200 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s966_100_0300 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], false⟩,
    ⟨⟨x2, "2", some 1⟩, [], false⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x2, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x2, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x2, "2/e", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s966_100_0400 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], false⟩,
    ⟨⟨x3, "2", some 1⟩, [], false⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x3, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x3, "2/f", some 7⟩, [], false⟩,
    ⟨⟨x3, "2/g", some 8⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s966_100_0500 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], false⟩,
    ⟨⟨x4, "2", some 1⟩, [], false⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x4, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x4, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x4, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x4, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x4, "2/b/A", some 7⟩, [], false⟩,
    ⟨⟨x4, "2/b/B", some 8⟩, [], false⟩,
    ⟨⟨x4, "2/b/C", some 9⟩, [], false⟩,
    ⟨⟨x4, "2/b/D", some 10⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s966_100_0600 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], false⟩,
    ⟨⟨x5, "2", some 1⟩, [], false⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x5, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x5, "2/a/A/i", some 4⟩, [], false⟩,
    ⟨⟨x5, "2/a/A/ii", some 5⟩, [], false⟩,
    ⟨⟨x5, "2/a/B", some 6⟩, [], false⟩,
    ⟨⟨x5, "2/a/B/i", some 7⟩, [], false⟩,
    ⟨⟨x5, "2/a/B/ii", some 8⟩, [], false⟩,
    ⟨⟨x5, "2/a/C", some 9⟩, [], false⟩,
    ⟨⟨x5, "2/a/C/i", some 10⟩, [], false⟩,
    ⟨⟨x5, "2/a/C/ii", some 11⟩, [], false⟩,
    ⟨⟨x5, "2/a/D", some 12⟩, [], false⟩,
    ⟨⟨x5, "2/a/D/i", some 13⟩, [], false⟩,
    ⟨⟨x5, "2/a/D/ii", some 14⟩, [], false⟩,
    ⟨⟨x5, "2/a/E", some 15⟩, [], false⟩,
    ⟨⟨x5, "2/a/E/i", some 16⟩, [], false⟩,
    ⟨⟨x5, "2/a/E/ii", some 17⟩, [], false⟩,
    ⟨⟨x5, "2/a/F", some 18⟩, [], false⟩,
    ⟨⟨x5, "2/a/F/i", some 19⟩, [], false⟩,
    ⟨⟨x5, "2/a/F/ii", some 20⟩, [], false⟩,
    ⟨⟨x5, "2/a/G", some 21⟩, [], false⟩,
    ⟨⟨x5, "2/a/G/i", some 22⟩, [], false⟩,
    ⟨⟨x5, "2/a/G/ii", some 23⟩, [], false⟩,
    ⟨⟨x5, "2/a/H", some 24⟩, [], false⟩,
    ⟨⟨x5, "2/a/H/i", some 25⟩, [], false⟩,
    ⟨⟨x5, "2/a/H/ii", some 26⟩, [], false⟩,
    ⟨⟨x5, "2/a/I", some 27⟩, [], false⟩,
    ⟨⟨x5, "2/a/I/i", some 28⟩, [], false⟩,
    ⟨⟨x5, "2/a/I/ii", some 29⟩, [], false⟩,
    ⟨⟨x5, "2/a/J", some 30⟩, [], false⟩,
    ⟨⟨x5, "2/a/J/i", some 31⟩, [], false⟩,
    ⟨⟨x5, "2/a/J/ii", some 32⟩, [], false⟩,
    ⟨⟨x5, "2/a/K", some 33⟩, [], false⟩,
    ⟨⟨x5, "2/a/K/i", some 34⟩, [], false⟩,
    ⟨⟨x5, "2/a/K/ii", some 35⟩, [], false⟩,
    ⟨⟨x5, "2/a/L", some 36⟩, [], false⟩,
    ⟨⟨x5, "2/a/L/i", some 37⟩, [], false⟩,
    ⟨⟨x5, "2/a/L/ii", some 38⟩, [], false⟩,
    ⟨⟨x5, "2/a/M", some 39⟩, [], false⟩,
    ⟨⟨x5, "2/a/M/i", some 40⟩, [], false⟩,
    ⟨⟨x5, "2/a/M/ii", some 41⟩, [], false⟩,
    ⟨⟨x5, "2/a/N", some 42⟩, [], false⟩,
    ⟨⟨x5, "2/a/N/i", some 43⟩, [], false⟩,
    ⟨⟨x5, "2/a/N/ii", some 44⟩, [], false⟩,
    ⟨⟨x5, "2/a/O", some 45⟩, [], false⟩,
    ⟨⟨x5, "2/a/O/i", some 46⟩, [], false⟩,
    ⟨⟨x5, "2/a/O/ii", some 47⟩, [], false⟩,
    ⟨⟨x5, "2/a/P", some 48⟩, [], false⟩,
    ⟨⟨x5, "2/a/P/i", some 49⟩, [], false⟩,
    ⟨⟨x5, "2/a/P/ii", some 50⟩, [], false⟩,
    ⟨⟨x5, "2/a/Q", some 51⟩, [], false⟩,
    ⟨⟨x5, "2/a/Q/i", some 52⟩, [], false⟩,
    ⟨⟨x5, "2/a/Q/ii", some 53⟩, [], false⟩,
    ⟨⟨x5, "2/a/R", some 54⟩, [], false⟩,
    ⟨⟨x5, "2/a/R/i", some 55⟩, [], false⟩,
    ⟨⟨x5, "2/a/R/ii", some 56⟩, [], false⟩,
    ⟨⟨x5, "2/a/S", some 57⟩, [], false⟩,
    ⟨⟨x5, "2/a/S/i", some 58⟩, [], false⟩,
    ⟨⟨x5, "2/a/S/ii", some 59⟩, [], false⟩,
    ⟨⟨x5, "2/a/T", some 60⟩, [], false⟩,
    ⟨⟨x5, "2/a/T/i", some 61⟩, [], false⟩,
    ⟨⟨x5, "2/a/T/ii", some 62⟩, [], false⟩,
    ⟨⟨x5, "2/a/U", some 63⟩, [], false⟩,
    ⟨⟨x5, "2/a/U/i", some 64⟩, [], false⟩,
    ⟨⟨x5, "2/a/U/ii", some 65⟩, [], false⟩,
    ⟨⟨x5, "2/a/V", some 66⟩, [], false⟩,
    ⟨⟨x5, "2/a/V/i", some 67⟩, [], false⟩,
    ⟨⟨x5, "2/a/V/ii", some 68⟩, [], false⟩,
    ⟨⟨x5, "2/a/W", some 69⟩, [], false⟩,
    ⟨⟨x5, "2/a/W/i", some 70⟩, [], false⟩,
    ⟨⟨x5, "2/a/W/ii", some 71⟩, [], false⟩,
    ⟨⟨x5, "2/a/X", some 72⟩, [], false⟩,
    ⟨⟨x5, "2/a/X/i", some 73⟩, [], false⟩,
    ⟨⟨x5, "2/a/X/ii", some 74⟩, [], false⟩,
    ⟨⟨x5, "2/a/Y", some 75⟩, [], false⟩,
    ⟨⟨x5, "2/a/Y/i", some 76⟩, [], false⟩,
    ⟨⟨x5, "2/a/Y/ii", some 77⟩, [], false⟩,
    ⟨⟨x5, "2/a/Z", some 78⟩, [], false⟩,
    ⟨⟨x5, "2/a/Z/i", some 79⟩, [], false⟩,
    ⟨⟨x5, "2/a/Z/ii", some 80⟩, [], false⟩,
    ⟨⟨x5, "2/a/AA", some 81⟩, [], false⟩,
    ⟨⟨x5, "2/a/AA/i", some 82⟩, [], false⟩,
    ⟨⟨x5, "2/a/AA/ii", some 83⟩, [], false⟩,
    ⟨⟨x5, "2/a/BB", some 84⟩, [], false⟩,
    ⟨⟨x5, "2/a/BB/i", some 85⟩, [], false⟩,
    ⟨⟨x5, "2/a/BB/ii", some 86⟩, [], false⟩,
    ⟨⟨x5, "2/a/CC", some 87⟩, [], false⟩,
    ⟨⟨x5, "2/a/CC/i", some 88⟩, [], false⟩,
    ⟨⟨x5, "2/a/CC/ii", some 89⟩, [], false⟩,
    ⟨⟨x5, "2/a/DD", some 90⟩, [], false⟩,
    ⟨⟨x5, "2/a/DD/i", some 91⟩, [], false⟩,
    ⟨⟨x5, "2/a/DD/ii", some 92⟩, [], false⟩,
    ⟨⟨x5, "2/a/EE", some 93⟩, [], false⟩,
    ⟨⟨x5, "2/a/EE/i", some 94⟩, [], false⟩,
    ⟨⟨x5, "2/a/EE/ii", some 95⟩, [], false⟩,
    ⟨⟨x5, "2/a/FF", some 96⟩, [], false⟩,
    ⟨⟨x5, "2/a/FF/i", some 97⟩, [], false⟩,
    ⟨⟨x5, "2/a/FF/ii", some 98⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75, some 76, some 77, some 78, some 79, some 80, some 81, some 82, some 83, some 84, some 85, some 86, some 87, some 88, some 89, some 90, some 91, some 92, some 93, some 94, some 95, some 96, some 97, some 98]⟩

noncomputable def c_s966_100_0700 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], false⟩,
    ⟨⟨x6, "2", some 1⟩, [], false⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x6, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x6, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x6, "2/b", some 5⟩, [], false⟩,
    ⟨⟨x6, "2/b/A", some 6⟩, [], false⟩,
    ⟨⟨x6, "2/b/B", some 7⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s966_100_0800 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], false⟩,
    ⟨⟨x7, "2", some 1⟩, [], false⟩,
    ⟨⟨x7, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x7, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x7, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x7, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x7, "2/b/A", some 7⟩, [], false⟩,
    ⟨⟨x7, "2/b/B", some 8⟩, [], false⟩,
    ⟨⟨x7, "2/b/C", some 9⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 10⟩, [], false⟩,
    ⟨⟨x7, "2/c/A", some 11⟩, [], false⟩,
    ⟨⟨x7, "2/c/B", some 12⟩, [], false⟩,
    ⟨⟨x7, "2/c/C", some 13⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 14⟩, [], false⟩,
    ⟨⟨x7, "2/d/A", some 15⟩, [], false⟩,
    ⟨⟨x7, "2/d/B", some 16⟩, [], false⟩,
    ⟨⟨x7, "2/d/C", some 17⟩, [], false⟩,
    ⟨⟨x7, "2/e", some 18⟩, [], false⟩,
    ⟨⟨x7, "2/e/A", some 19⟩, [], false⟩,
    ⟨⟨x7, "2/e/B", some 20⟩, [], false⟩,
    ⟨⟨x7, "2/e/C", some 21⟩, [], false⟩,
    ⟨⟨x7, "2/f", some 22⟩, [], false⟩,
    ⟨⟨x7, "2/f/A", some 23⟩, [], false⟩,
    ⟨⟨x7, "2/f/B", some 24⟩, [], false⟩,
    ⟨⟨x7, "2/f/C", some 25⟩, [], false⟩,
    ⟨⟨x7, "2/g", some 26⟩, [], false⟩,
    ⟨⟨x7, "2/g/A", some 27⟩, [], false⟩,
    ⟨⟨x7, "2/g/B", some 28⟩, [], false⟩,
    ⟨⟨x7, "2/g/C", some 29⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s966_100_0900 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "2", some 1⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x8, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x8, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x8, "2/c", some 6⟩, [], false⟩,
    ⟨⟨x8, "2/c/A", some 7⟩, [], false⟩,
    ⟨⟨x8, "2/c/B", some 8⟩, [], false⟩,
    ⟨⟨x8, "2/c/C", some 9⟩, [], false⟩,
    ⟨⟨x8, "2/c/D", some 10⟩, [], false⟩,
    ⟨⟨x8, "2/d", some 11⟩, [], false⟩,
    ⟨⟨x8, "2/d/A", some 12⟩, [], false⟩,
    ⟨⟨x8, "2/d/B", some 13⟩, [], false⟩,
    ⟨⟨x8, "2/d/C", some 14⟩, [], false⟩,
    ⟨⟨x8, "2/d/D", some 15⟩, [], false⟩,
    ⟨⟨x8, "2/d/E", some 16⟩, [], false⟩,
    ⟨⟨x8, "2/d/F", some 17⟩, [], false⟩,
    ⟨⟨x8, "2/d/G", some 18⟩, [], false⟩,
    ⟨⟨x8, "2/d/H", some 19⟩, [], false⟩,
    ⟨⟨x8, "2/d/I", some 20⟩, [], false⟩,
    ⟨⟨x8, "2/d/J", some 21⟩, [], false⟩,
    ⟨⟨x8, "2/e", some 22⟩, [], false⟩,
    ⟨⟨x8, "2/e/A", some 23⟩, [], false⟩,
    ⟨⟨x8, "2/e/B", some 24⟩, [], false⟩,
    ⟨⟨x8, "2/f", some 25⟩, [], false⟩,
    ⟨⟨x8, "2/f/A", some 26⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def all : List Coverage := [c_s966_100_0100, c_s966_100_0200, c_s966_100_0300, c_s966_100_0400, c_s966_100_0500, c_s966_100_0600, c_s966_100_0700, c_s966_100_0800, c_s966_100_0900]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s966_100_0100, c_s966_100_0200, c_s966_100_0300, c_s966_100_0400, c_s966_100_0500, c_s966_100_0600, c_s966_100_0700, c_s966_100_0800, c_s966_100_0900].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T966.N0
