import UsLaw.Kernel.Norm
import States.OR.Code.T695.S0

namespace States.OR.Rules.Code.T695.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T695.«s695.210»
noncomputable abbrev x1 : Sec := States.OR.Code.T695.«s695.220»
noncomputable abbrev x2 : Sec := States.OR.Code.T695.«s695.230»
noncomputable abbrev x3 : Sec := States.OR.Code.T695.«s695.240»
noncomputable abbrev x4 : Sec := States.OR.Code.T695.«s695.990»

noncomputable def c_s695_210 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Consumer", "person buying not for resale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Person", "entity engaged in selling watches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "Secondhand watch", "watch or part sold to consumer", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "watch returned within six months", "not deemed secondhand watch", ["returned to seller", "detailed records kept for 3 years"], [], "within 6 months of sale", "records kept 3 years", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "Secondhand watch", "watch with altered identification marks", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s695_220 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "person selling secondhand watch", "affix tag marked secondhand legibly in English", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s695_230 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "seller of secondhand watch", "deliver written invoice with required details to vendee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seller of secondhand watch", "note altered or defaced serial numbers on invoice", ["serial numbers erased or defaced"], [], "", "", "", [], ""⟩,
        ⟨.duty, "seller of secondhand watch", "keep duplicate invoice on file", [], [], "at least one year from sale", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s695_240 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "person advertising secondhand watches", "state clearly in advertising watches are secondhand", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s695_990 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.penalty, "violator of ORS 695.210 to 695.240", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s695_210, c_s695_220, c_s695_230, c_s695_240, c_s695_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s695_210, c_s695_220, c_s695_230, c_s695_240, c_s695_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T695.N0
