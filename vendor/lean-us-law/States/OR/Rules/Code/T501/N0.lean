import UsLaw.Kernel.Norm
import States.OR.Code.T501.S0

namespace States.OR.Rules.Code.T501.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T501.«s501.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T501.«s501.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T501.«s501.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T501.«s501.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T501.«s501.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T501.«s501.400»
noncomputable abbrev x6 : Sec := States.OR.Code.T501.«s501.405»
noncomputable abbrev x7 : Sec := States.OR.Code.T501.«s501.410»
noncomputable abbrev x8 : Sec := States.OR.Code.T501.«s501.425»
noncomputable abbrev x9 : Sec := States.OR.Code.T501.«s501.440»
noncomputable abbrev x10 : Sec := States.OR.Code.T501.«s501.490»
noncomputable abbrev x11 : Sec := States.OR.Code.T501.«s501.505»
noncomputable abbrev x12 : Sec := States.OR.Code.T501.«s501.540»

noncomputable def c_s501_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "Governor", "suspend hunting season by proclamation", ["extreme fire danger"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "hunting season suspension", "effective for specified or indeterminate period", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "terminate indeterminate suspension by proclamation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.prohibition, "person", "hunt during suspended season or area", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s501_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "person", "hunt or trap wildlife on refuge", [], ["commission rule provides otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "authorize hunting or trapping on refuge", ["necessary to manage wildlife"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Commission", "post signs around wildlife refuge boundary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.prohibition, "person", "remove, deface, alter or destroy sign", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s501_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "contract with landowners establishing wildlife refuge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "include hunting, trapping, and use terms", [], [], "", "", "private land refuge contract", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_400 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.establishment, "State of Oregon", "creates Columbia River Wildlife Refuge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_405 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.establishment, "State of Oregon", "creates Deschutes River Wildlife Refuge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_410 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.establishment, "State of Oregon", "creates Brown's and Minto Island Refuge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_425 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.establishment, "State of Oregon", "creates John Day River Wildlife Refuge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_440 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.establishment, "State of Oregon", "creates Carlton Lake Wildlife Refuge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_490 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.establishment, "State of Oregon", "creates Lake Lytle Wildlife Refuge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s501_505 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.establishment, "State of Oregon", "designates Big Sturgeon Lake in refuge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.establishment, "State of Oregon", "designates West Sturgeon Lake in refuge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.establishment, "State of Oregon", "designates Little Sturgeon Lake in refuge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.establishment, "State of Oregon", "designates Marquam Lake in refuge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "establish exact boundaries of refuge by rule", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Fish and Wildlife Commission", "include land over 100 yards high-water", [], [], "", "maximum 100 yards", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s501_540 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.establishment, "State of Oregon", "designates Multnomah-Clackamas Wildlife Refuge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s501_005, c_s501_015, c_s501_025, c_s501_035, c_s501_045, c_s501_400, c_s501_405, c_s501_410, c_s501_425, c_s501_440, c_s501_490, c_s501_505, c_s501_540]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s501_005, c_s501_015, c_s501_025, c_s501_035, c_s501_045, c_s501_400, c_s501_405, c_s501_410, c_s501_425, c_s501_440, c_s501_490, c_s501_505, c_s501_540].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T501.N0
