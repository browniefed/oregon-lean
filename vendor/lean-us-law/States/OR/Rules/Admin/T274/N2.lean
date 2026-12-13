import UsLaw.Kernel.Norm
import States.OR.Admin.T274.S0

namespace States.OR.Rules.Admin.T274.N2
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Admin.T274.«s274-045-0431»
noncomputable abbrev x1 : Sec := States.OR.Admin.T274.«s274-045-0441»
noncomputable abbrev x2 : Sec := States.OR.Admin.T274.«s274-045-0451»
noncomputable abbrev x3 : Sec := States.OR.Admin.T274.«s274-045-0461»
noncomputable abbrev x4 : Sec := States.OR.Admin.T274.«s274-045-0471»
noncomputable abbrev x5 : Sec := States.OR.Admin.T274.«s274-045-0481»

noncomputable def c_s274_045_0431 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s274_045_0441 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], false⟩,
    ⟨⟨x1, "2", some 1⟩, [], false⟩,
    ⟨⟨x1, "3", some 2⟩, [], false⟩,
    ⟨⟨x1, "4", some 3⟩, [], false⟩,
    ⟨⟨x1, "5", some 4⟩, [], false⟩,
    ⟨⟨x1, "6", some 5⟩, [], false⟩,
    ⟨⟨x1, "7", some 6⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s274_045_0451 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s274_045_0461 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s274_045_0471 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s274_045_0481 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s274_045_0431, c_s274_045_0441, c_s274_045_0451, c_s274_045_0461, c_s274_045_0471, c_s274_045_0481]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s274_045_0431, c_s274_045_0441, c_s274_045_0451, c_s274_045_0461, c_s274_045_0471, c_s274_045_0481].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Admin.T274.N2
