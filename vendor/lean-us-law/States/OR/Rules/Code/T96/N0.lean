import UsLaw.Kernel.Norm
import States.OR.Code.T96.S0

namespace States.OR.Rules.Code.T96.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T96.«s96.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T96.«s96.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T96.«s96.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T96.«s96.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T96.«s96.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T96.«s96.060»

noncomputable def c_s96_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "adjoining landowner enclosing land", "pay half fence value to builder", [], [], "", "", "", [], ""⟩,
        ⟨.right, "aggrieved fence builder", "recover half fence value or repair", ["parties cannot agree"], [], "", "", "", [], ""⟩,
        ⟨.right, "prevailing party", "recover attorney fees, disbursements and costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s96_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.right, "aggrieved party", "complain to justice of the peace", ["party neglects to repair partition fence"], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice of the peace", "examine fence after notice to parties", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice of the peace", "direct delinquent party to repair fence", ["fence determined insufficient"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s96_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "complainant", "repair fence and recover value", ["fence not repaired per directive"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s96_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "party vacating enclosure", "remove share of partition fence", [], [], "on giving six months' notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.prohibition, "party opening enclosure", "take away partition fence", ["adjoining owner pays agreed/adjudged sum", "exposing crops to destruction"], [], "within two months", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s96_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "any person", "pass through gate free and undamaged", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "person leaving gate open", "double damages to aggrieved party", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s96_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.right, "builder of fence by mistake", "enter land and remove fence", [], [], "within one year of discovery", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "occupant or owner of land", "disturb fence during authorized removal period", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s96_010, c_s96_020, c_s96_030, c_s96_040, c_s96_050, c_s96_060]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s96_010, c_s96_020, c_s96_030, c_s96_040, c_s96_050, c_s96_060].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T96.N0
