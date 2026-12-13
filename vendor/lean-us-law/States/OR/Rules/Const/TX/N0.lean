import UsLaw.Kernel.Norm
import States.OR.Const.TX.S0

namespace States.OR.Rules.Const.TX.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TX.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TX.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TX.«s3»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Legislative Assembly", "provide for organization of state militia", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.exemption, "conscientious objectors", "exempt from bearing arms", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Governor", "appoint and commission Adjutant General", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "appoint and commission other militia officers", ["upon recommendation of Adjutant General"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TX.N0
