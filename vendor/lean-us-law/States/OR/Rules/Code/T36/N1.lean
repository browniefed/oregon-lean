import UsLaw.Kernel.Norm
import States.OR.Code.T36.S0

namespace States.OR.Rules.Code.T36.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T36.«s36.710»
noncomputable abbrev x1 : Sec := States.OR.Code.T36.«s36.715»
noncomputable abbrev x2 : Sec := States.OR.Code.T36.«s36.720»
noncomputable abbrev x3 : Sec := States.OR.Code.T36.«s36.725»
noncomputable abbrev x4 : Sec := States.OR.Code.T36.«s36.730»
noncomputable abbrev x5 : Sec := States.OR.Code.T36.«s36.735»
noncomputable abbrev x6 : Sec := States.OR.Code.T36.«s36.740»

noncomputable def c_s36_710 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "court", "modify or correct award", ["evident mathematical miscalculation or mistake"], [], "petition filed within 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "court", "=", ["award on claim not submitted"], [], "petition filed within 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.duty, "court", "=", ["imperfection in matter of form"], [], "petition filed within 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.duty, "court", "modify, correct, and confirm award", ["petition granted"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "confirm award", ["petition not granted", "no vacate pending"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 5⟩, [⟨.right, "party", "join modify petition with vacate petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 6⟩, [⟨.duty, "filing party", "serve copy of petition on all parties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s36_715 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "court", "enter judgment in conformity with order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "entered judgment", "enforceable as civil action judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "court", "allow reasonable costs of proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "court", "add reasonable attorney fees to judgment", ["application of prevailing party"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s36_720 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "court", "enforce agreement to arbitrate", ["jurisdiction over controversy and parties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "arbitration agreement in state", "confers exclusive jurisdiction to enter judgment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s36_725 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.procedure, "petitioner", "file petition in specified arbitration court", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "file petition where adverse party resides", ["hearing county not specified"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "file subsequent petitions in initial court", [], ["court otherwise directs"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s36_730 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.right, "aggrieved person", "appeal order denying arbitration compulsion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.right, "aggrieved person", "appeal order granting stay of arbitration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x4, "1/c/A", some 4⟩, [⟨.right, "aggrieved person", "appeal judgment confirming or denying award", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c/B", some 5⟩, [⟨.right, "aggrieved person", "appeal judgment modifying or correcting award", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c/C", some 6⟩, [⟨.right, "aggrieved person", "appeal judgment vacating award without rehearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 7⟩, [⟨.procedure, "appellant", "take appeal under ORS chapter 19", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s36_735 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "court", "consider need to promote uniformity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s36_740 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "ORS 36.600 to 36.740", "conform to federal E-Sign requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s36_710, c_s36_715, c_s36_720, c_s36_725, c_s36_730, c_s36_735, c_s36_740]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s36_710, c_s36_715, c_s36_720, c_s36_725, c_s36_730, c_s36_735, c_s36_740].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T36.N1
