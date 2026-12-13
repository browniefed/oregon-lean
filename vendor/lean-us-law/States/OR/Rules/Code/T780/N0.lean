import UsLaw.Kernel.Norm
import States.OR.Code.T780.S0

namespace States.OR.Rules.Code.T780.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T780.«s780.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T780.«s780.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T780.«s780.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T780.«s780.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T780.«s780.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T780.«s780.060»

noncomputable def c_s780_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.permission, "any person, association, or corporation", "enter channel and improve navigability of watercourses", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person, association, or corporation", "conduct work so as to obstruct navigable channel", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "closing one or more channels to deepen main", "not construed as obstruction to navigation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s780_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.permission, "improver of watercourse navigation", "enter adjacent lands to take materials and transport", ["subject to payment of damages"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s780_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "improved channels of watercourses", "public highways free to all navigating crafts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s780_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.permission, "owner of riparian land", "construct wharf extending beyond low-water mark", [], [], "", "", "navigable stream or like water", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "wharf", "does not include artificial fill lands", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s780_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "town authorities or port commission", "regulate construction of wharf or structure", [], [], "", "", "", [], ""⟩,
        ⟨.power, "town authorities or port commission", "prescribe mode and extent beyond low-water mark", ["upon application of entitled person"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s780_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "any person", "construct structure substantially impairing oyster cultivation", [], [], "", "", "ORS 622.210 to 622.300, 622.320", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s780_010, c_s780_020, c_s780_030, c_s780_040, c_s780_050, c_s780_060]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s780_010, c_s780_020, c_s780_030, c_s780_040, c_s780_050, c_s780_060].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T780.N0
