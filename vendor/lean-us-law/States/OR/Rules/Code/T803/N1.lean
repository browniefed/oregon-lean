import UsLaw.Kernel.Norm
import States.OR.Code.T803.S0

namespace States.OR.Rules.Code.T803.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T803.«s803.635»
noncomputable abbrev x1 : Sec := States.OR.Code.T803.«s803.640»
noncomputable abbrev x2 : Sec := States.OR.Code.T803.«s803.645»
noncomputable abbrev x3 : Sec := States.OR.Code.T803.«s803.650»
noncomputable abbrev x4 : Sec := States.OR.Code.T803.«s803.655»
noncomputable abbrev x5 : Sec := States.OR.Code.T803.«s803.660»
noncomputable abbrev x6 : Sec := States.OR.Code.T803.«s803.665»

noncomputable def c_s803_635 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "improper use of temporary permit", "violating Department rule concerning permit use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "improper use of temporary permit", "failing to keep permit on vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.definition, "improper use of temporary permit", "failing to remove permit upon plate receipt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.penalty, "violator of section", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s803_640 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "vehicle permit", "show name or address of applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "Department of Transportation", "require driver license number on permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "Department of Transportation", "require operator possess identification information", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "require identification information visible outside vehicle", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s803_645 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "heavy motor vehicle trip permit fee", "$43", [], [], "", "$43", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "heavy trailer trip permit fee", "$10", [], [], "", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "light vehicle trip permit fee", "$35", [], [], "", "$35", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "recreational vehicle trip permit fee", "$35", [], [], "", "$35", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.effect, "registration weight trip permit fee", "$5", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.effect, "registered vehicle trip permit fee", "$7.50", [], [], "", "$7.50", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 6⟩, [⟨.effect, "10-day trip permit fee", "$15", [], [], "", "$15", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 7⟩, [⟨.effect, "30-day trip permit fee", "$70", [], [], "", "$70", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s803_650 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "permit holder", "place permit on rear window left side", [], ["no window or permit obscured"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.power, "Department of Transportation", "adopt rules for alternate permit placement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s803_655 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "improper display of a permit", "failing to display permit as required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.penalty, "violator of section", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s803_660 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "permit issuer", "ensure permit print color and size readable", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s803_665 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.permission, "commercial fishing boat owner", "tow boat without trip permit", ["combined weight 15,000 pounds or less"], [], "", "15,000 pounds", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s803_635, c_s803_640, c_s803_645, c_s803_650, c_s803_655, c_s803_660, c_s803_665]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s803_635, c_s803_640, c_s803_645, c_s803_650, c_s803_655, c_s803_660, c_s803_665].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T803.N1
