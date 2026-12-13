import UsLaw.Kernel.Norm
import States.OR.Code.T72.S0

namespace States.OR.Rules.Code.T72.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T72.«s72.8180»
noncomputable abbrev x1 : Sec := States.OR.Code.T72.«s72.8190»
noncomputable abbrev x2 : Sec := States.OR.Code.T72.«s72.8200»

noncomputable def c_s72_8180 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "buyer waiver of ORS 72.8010-72.8200", "void", [], ["waiver expressly allowed by ORS 72.8010-72.8200"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s72_8190 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "remedies under ORS 72.8010 to 72.8200", "cumulative and nonrestrictive", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "invalid provision or application", "severable from remainder of ORS 72.8010-72.8200", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s72_8200 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "ORS 72.8010 to 72.8200", "apply to consumer good sold", ["sold on or after January 1 1974"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 72.8020 72.8030 72.8040 and 72.8090", "apply only to consumer good manufactured", ["manufactured on or after January 1 1974"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s72_8180, c_s72_8190, c_s72_8200]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s72_8180, c_s72_8190, c_s72_8200].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T72.N1
