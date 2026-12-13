import UsLaw.Kernel.Norm
import States.OR.Code.T99.S0

namespace States.OR.Rules.Code.T99.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T99.«s99.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T99.«s99.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T99.«s99.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T99.«s99.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T99.«s99.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T99.«s99.060»

noncomputable def c_s99_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.permission, "property owner", "enter premises within four months", [], ["ORS 99.050"], "within four months after removal", "", "", [], ""⟩,
        ⟨.duty, "parties", "each select arbitrator upon delivery refusal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "arbitrators", "determine case or select umpire", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority decision", "final between the parties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s99_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "arbitrators", "be sworn before proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s99_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "claimants", "give notice of arbitration", ["five or more persons claim property"], [], "", "", "", [], ""⟩,
        ⟨.duty, "arbitrators", "award reasonable portion to each claimant", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s99_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "entry to reclaim property", "not considered a trespass", ["route minimizes injury if practicable"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s99_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "person", "enter private property to recover tree", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person", "post bond or letter of credit", [], [], "before entering land", "", "", [], ""⟩,
        ⟨.duty, "tree remover", "compensate landowner for removal damages", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s99_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "unremoved tree or timber", "deemed abandoned and title vests", [], [], "after one year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s99_010, c_s99_020, c_s99_030, c_s99_040, c_s99_050, c_s99_060]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s99_010, c_s99_020, c_s99_030, c_s99_040, c_s99_050, c_s99_060].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T99.N0
