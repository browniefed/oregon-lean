import UsLaw.Kernel.Norm
import States.OR.Code.T142.S0

namespace States.OR.Rules.Code.T142.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T142.«s142.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T142.«s142.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T142.«s142.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T142.«s142.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T142.«s142.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T142.«s142.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T142.«s142.070»

noncomputable def c_s142_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "peace officer", "hold alleged stolen property subject to order", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s142_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "magistrate", "order delivery of stolen property to owner", ["proof of title and expenses paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "court", "order delivery of stolen property to owner", ["trial court", "property not yet delivered"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s142_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.right, "owner or agent", "demand and receive stolen property under order", [], [], "", "", "", [], ""⟩,
        ⟨.power, "officer", "deliver property pursuant to order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "delivery order", "does not affect third party rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s142_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "custodial officer", "pay unclaimed money into county treasury", [], [], "after 60 days from conviction", "", "", [], ""⟩,
        ⟨.power, "custodial officer", "dispose of property or sell upon execution", [], [], "after 60 days from conviction", "", "", [], ""⟩,
        ⟨.duty, "custodial officer", "pay net proceeds into county treasury", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s142_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "ORS 142.040 sale", "conveys good title to purchaser", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s142_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.appropriation, "county treasury", "credit sale proceeds as fine", [], [], "", "", "", [], ""⟩,
        ⟨.right, "owner", "recover proceeds within six years of conviction", [], [], "within 6 years of conviction", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s142_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "special officers", "full peace officer powers for animal theft", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "all peace officers", "enforce laws protecting property and livestock", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s142_010, c_s142_020, c_s142_030, c_s142_040, c_s142_050, c_s142_060, c_s142_070]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s142_010, c_s142_020, c_s142_030, c_s142_040, c_s142_050, c_s142_060, c_s142_070].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T142.N0
