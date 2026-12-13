import UsLaw.Kernel.Norm
import States.OR.Code.T511.S0

namespace States.OR.Rules.Code.T511.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T511.«s511.006»
noncomputable abbrev x1 : Sec := States.OR.Code.T511.«s511.011»
noncomputable abbrev x2 : Sec := States.OR.Code.T511.«s511.016»
noncomputable abbrev x3 : Sec := States.OR.Code.T511.«s511.060»
noncomputable abbrev x4 : Sec := States.OR.Code.T511.«s511.070»
noncomputable abbrev x5 : Sec := States.OR.Code.T511.«s511.106»
noncomputable abbrev x6 : Sec := States.OR.Code.T511.«s511.206»
noncomputable abbrev x7 : Sec := States.OR.Code.T511.«s511.306»
noncomputable abbrev x8 : Sec := States.OR.Code.T511.«s511.506»
noncomputable abbrev x9 : Sec := States.OR.Code.T511.«s511.511»
noncomputable abbrev x10 : Sec := States.OR.Code.T511.«s511.516»
noncomputable abbrev x11 : Sec := States.OR.Code.T511.«s511.521»
noncomputable abbrev x12 : Sec := States.OR.Code.T511.«s511.606»
noncomputable abbrev x13 : Sec := States.OR.Code.T511.«s511.611»
noncomputable abbrev x14 : Sec := States.OR.Code.T511.«s511.625»
noncomputable abbrev x15 : Sec := States.OR.Code.T511.«s511.640»
noncomputable abbrev x16 : Sec := States.OR.Code.T511.«s511.806»

noncomputable def c_s511_006 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "chapter definitions", "definitions prescribed by ORS 506.001 to 506.025", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_011 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "mouth of river", "seaward end of jetties or shoreline high watermark", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_016 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "any person", "take striped bass for commercial purposes", [], [], "", "", "waters of this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_060 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "any person", "take salmon commercially in coastal streams", [], ["ORS 511.070"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_070 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "establish commercial chum salmon season by rule", [], [], "up to 30 days between Oct 25-Dec 5", "up to 30 calendar days", "Tillamook Bay", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "commercial salmon fishing area", "includes Tillamook Bay with specified exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "commercial salmon fishing area", "includes specified lower Miami River", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.effect, "commercial salmon fishing area", "includes specified lower Kilchis River", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.effect, "commercial salmon fishing area", "includes specified lower Wilson River", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.effect, "commercial salmon fishing area", "includes specified lower Tillamook River", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s511_106 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "any person", "take salmon commercially in Columbia River east of Deschutes", [], [], "", "", "Columbia River and tributaries", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "any person", "take food fish commercially in designated closed areas", [], [], "", "", "Columbia River near Sandy, Hood, Deschutes mouths", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s511_206 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.prohibition, "any person", "take commercial food fish except shellfish near Rogue", [], ["shellfish"], "", "", "Rogue River and one mile radius", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_306 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "any person", "take food fish commercially from Floras Creek", [], [], "", "", "Curry County", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "any person", "take food fish commercially from Sixes River", [], [], "", "", "Curry County", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.prohibition, "any person", "take food fish commercially from Elk River", [], [], "", "", "Curry County", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.prohibition, "any person", "take food fish commercially from Euchre Creek", [], [], "", "", "Curry County", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.prohibition, "any person", "take food fish commercially from Hunters Creek", [], [], "", "", "Curry County", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.prohibition, "any person", "take food fish commercially from Pistol River", [], [], "", "", "Curry County", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 6⟩, [⟨.prohibition, "any person", "take food fish commercially from Chetco River", [], [], "", "", "Curry County", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 7⟩, [⟨.prohibition, "any person", "take food fish commercially from Winchuk River", [], [], "", "", "Curry County", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s511_506 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "any person", "take shad commercially in specified Coos Bay waters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "any person", "take shad commercially in specified Siuslaw River waters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.prohibition, "any person", "take shad commercially in specified Umpqua and Smith Rivers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s511_511 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "any person", "take sturgeon commercially from Umpqua River waters", [], [], "", "", "Umpqua River and tributaries", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_516 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.prohibition, "any person", "take shad commercially from Coos River waters", [], [], "", "", "Coos River and tributaries", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_521 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "any person", "take shad or sturgeon commercially from Coquille waters", [], [], "", "", "Coquille River, bays and tributaries", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_606 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "any person", "take commercial food fish except shellfish from Nestucca", [], ["shellfish"], "", "", "Nestucca Bay and tributaries", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_611 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "any person", "take shad and sturgeon commercially in Netarts Bay", [], [], "", "", "Netarts Bay", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_625 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "southern Netarts Bay", "designated as natural oyster beds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "northern Netarts Bay", "designated for artificial oyster plantations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_640 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "Tillamook Bay oyster claim tidelands", "withdrawn from sale and designated oyster lands", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Tillamook Bay oyster claim tidelands", "subject to ORS 622.210 to 622.300 and 622.320", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s511_806 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.prohibition, "any person", "take salmon, shad, bass or sturgeon commercially", [], [], "", "", "Willamette River, tributaries or sloughs", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.permission, "any person", "take shad commercially in specified Willamette Slough", [], ["subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s511_006, c_s511_011, c_s511_016, c_s511_060, c_s511_070, c_s511_106, c_s511_206, c_s511_306, c_s511_506, c_s511_511, c_s511_516, c_s511_521, c_s511_606, c_s511_611, c_s511_625, c_s511_640, c_s511_806]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s511_006, c_s511_011, c_s511_016, c_s511_060, c_s511_070, c_s511_106, c_s511_206, c_s511_306, c_s511_506, c_s511_511, c_s511_516, c_s511_521, c_s511_606, c_s511_611, c_s511_625, c_s511_640, c_s511_806].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T511.N0
