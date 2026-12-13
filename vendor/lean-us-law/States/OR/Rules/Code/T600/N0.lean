import UsLaw.Kernel.Norm
import States.OR.Code.T600.S0

namespace States.OR.Rules.Code.T600.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T600.«s600.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T600.«s600.095»
noncomputable abbrev x2 : Sec := States.OR.Code.T600.«s600.105»
noncomputable abbrev x3 : Sec := States.OR.Code.T600.«s600.120»
noncomputable abbrev x4 : Sec := States.OR.Code.T600.«s600.125»
noncomputable abbrev x5 : Sec := States.OR.Code.T600.«s600.150»
noncomputable abbrev x6 : Sec := States.OR.Code.T600.«s600.990»

noncomputable def c_s600_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Garbage", "waste accumulations of vegetable matter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Offal", "animal tissue of any kind and source", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s600_095 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.permission, "person", "feed garbage to swine", ["household, cannery, bakery, or combination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s600_105 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "State Department of Agriculture", "summarily quarantine swine fed impermissible food", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "exercise powers under ORS 596.388 to 596.416", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s600_120 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "justice courts and municipal courts", "concurrent jurisdiction with circuit courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "circuit court", "restrain violation or threatened violation", ["upon suit by department"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney or Attorney General", "represent department in suit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s600_125 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.penalty, "violator", "civil penalty", [], [], "", "not to exceed $5,000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "civil penalties under section", "in addition to other penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.effect, "each violation or day's continuance", "may be separate and distinct offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "State Department of Agriculture", "adopt penalty schedule by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.procedure, "civil penalties under section", "imposed under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.duty, "department", "deposit recovered penalties into Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "penalties continuously appropriated for administration and enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s600_150 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.definition, "Pig", "porcine animal maintained as livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.definition, "Turning around freely", "ability to turn completely without touching enclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.prohibition, "person", "confining pregnant pig restrictively", ["over 12 hours per 24-hour period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [⟨.effect, "confinement", "preventing lying down and fully extending limbs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [⟨.effect, "confinement", "preventing turning around freely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 7⟩, [⟨.exemption, "pregnant pig", "restrictive confinement ban", ["being transported"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 8⟩, [⟨.exemption, "pregnant pig", "restrictive confinement ban", ["in rodeo, fair, or similar exhibition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 9⟩, [⟨.exemption, "pregnant pig", "restrictive confinement ban", ["during slaughtering process"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/d", some 10⟩, [⟨.exemption, "pregnant pig", "restrictive confinement ban", ["during lawful scientific or agricultural research"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/e", some 11⟩, [⟨.exemption, "pregnant pig", "restrictive confinement ban", ["during veterinary examination, operation, or treatment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/f", some 12⟩, [⟨.exemption, "pregnant pig", "restrictive confinement ban", ["in seven-day period before farrowing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 13⟩, [⟨.penalty, "restrictive confinement violator", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s600_990 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s600_010, c_s600_095, c_s600_105, c_s600_120, c_s600_125, c_s600_150, c_s600_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s600_010, c_s600_095, c_s600_105, c_s600_120, c_s600_125, c_s600_150, c_s600_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T600.N0
