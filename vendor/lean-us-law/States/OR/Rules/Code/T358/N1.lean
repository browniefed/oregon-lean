import UsLaw.Kernel.Norm
import States.OR.Code.T358.S0

namespace States.OR.Rules.Code.T358.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T358.«s358.955»
noncomputable abbrev x1 : Sec := States.OR.Code.T358.«s358.958»
noncomputable abbrev x2 : Sec := States.OR.Code.T358.«s358.961»

noncomputable def c_s358_955 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.right, "any person or Attorney General", "institute civil proceeding against violator", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "grant relief per injunctive principles without irreparable-damage", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "issue temporary restraining order or preliminary injunction", ["proper bond executed", "immediate danger shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "court", "allow prevailing party costs and fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "deposit recovered moneys in ORS 358.664 fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.power, "Attorney General", "intervene in civil action upon certification", [], [], "", "", "", [], ""⟩,
        ⟨.right, "state", "same relief as if initiated action", ["Attorney General intervenes"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s358_958 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "civil remedy application", "does not preclude any other remedy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s358_961 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "party", "commence action within five years", [], [], "within 5 years", "", "", [], ""⟩,
        ⟨.effect, "statute of limitations", "suspended during prosecution and two years after", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s358_955, c_s358_958, c_s358_961]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s358_955, c_s358_958, c_s358_961].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T358.N1
