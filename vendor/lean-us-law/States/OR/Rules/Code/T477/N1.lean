import UsLaw.Kernel.Norm
import States.OR.Code.T477.S0

namespace States.OR.Rules.Code.T477.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T477.«s477.985»
noncomputable abbrev x1 : Sec := States.OR.Code.T477.«s477.993»

noncomputable def c_s477_985 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "credible witness", "person reliably observing conduct alleged as violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 5⟩, [⟨.definition, "enforcement officer", "State Forester or person authorized by Forester", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 6⟩, [⟨.power, "enforcement officer", "issue citation under ORS chapter 153", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 7⟩, [⟨.power, "enforcement officer", "issue citation without observing conduct on probable cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s477_993 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.penalty, "violator of enumerated provisions", "Class D violation", [], [], "", "", "first offense", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.penalty, "violator of enumerated provisions", "Class C violation", [], [], "", "", "second offense", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.penalty, "violator of enumerated provisions", "Class A violation", [], [], "", "", "third offense", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.effect, "multiple violations in operation area", "considered single violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "continuing violation", "each day considered a separate violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.penalty, "violator causing death, injury or $10,000 damage", "Class A misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "person entering secured fire scene unlawfully", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 6⟩, [⟨.other, "provisions of section and ORS 477.740", "in addition to ORS 164.305-164.335", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s477_985, c_s477_993]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s477_985, c_s477_993].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T477.N1
