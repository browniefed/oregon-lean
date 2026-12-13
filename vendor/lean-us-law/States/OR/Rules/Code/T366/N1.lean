import UsLaw.Kernel.Norm
import States.OR.Code.T366.S1

namespace States.OR.Rules.Code.T366.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T366.«s366.931»
noncomputable abbrev x1 : Sec := States.OR.Code.T366.«s366.932»
noncomputable abbrev x2 : Sec := States.OR.Code.T366.«s366.934»
noncomputable abbrev x3 : Sec := States.OR.Code.T366.«s366.936»
noncomputable abbrev x4 : Sec := States.OR.Code.T366.«s366.937»
noncomputable abbrev x5 : Sec := States.OR.Code.T366.«s366.940»
noncomputable abbrev x6 : Sec := States.OR.Code.T366.«s366.991»

noncomputable def c_s366_931 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/a/A", some 2⟩, [⟨.definition, "Armed Forces of the United States", "Army, Navy, Air Force, Marines, Coast/Space Guard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/B", some 3⟩, [⟨.definition, "Armed Forces of the United States", "reserves of US Armed Forces", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/C", some 4⟩, [⟨.definition, "Armed Forces of the United States", "Oregon National Guard and other National Guards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 5⟩, [⟨.definition, "Gold Star Family member", "parent, sibling, spouse, dependent of person KIA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 6⟩, [⟨.definition, "Sibling", "includes whole, half, adopted, married, domestic partner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 7⟩, [⟨.duty, "Department of Transportation", "erect and maintain memorial sign", ["legislative resolution or recovered POW/MIA", "department receives fee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/A", some 9⟩, [], true⟩,
    ⟨⟨x0, "2/a/B", some 10⟩, [], true⟩,
    ⟨⟨x0, "2/b", some 11⟩, [], true⟩,
    ⟨⟨x0, "3", some 12⟩, [⟨.power, "Department of Transportation", "determine fee amount by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "memorial sign fee", "not exceed direct and indirect expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 13⟩, [⟨.duty, "Department of Transportation", "deposit fees into Roadside Memorial Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 14⟩, [⟨.prohibition, "public body", "expend moneys to pay required fee", [], ["subsection 6"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 15⟩, [⟨.duty, "Department of Transportation", "waive fee and expend moneys for fee", ["Gold Star request", "funds appropriated or available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 16⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 17⟩, [], true⟩,
    ⟨⟨x0, "7", some 18⟩, [⟨.power, "Department of Transportation", "establish size, design, location by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "include name of recognized individual on sign", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s366_932 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.establishment, "State Treasury", "Roadside Memorial Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Transportation", "moneys continuously appropriated for roadside memorials", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s366_934 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Department of Transportation", "erect and maintain Tyrone Woods sign", [], ["subsection 2"], "", "", "Oregon Route 213 near milepost 2", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "Department of Transportation", "erect memorial sign before fee payment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "determine fee amount by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "memorial sign fee", "not exceed direct and indirect expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "Department of Transportation", "deposit fees into Roadside Memorial Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.prohibition, "public body", "expend moneys to pay required fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.power, "Department of Transportation", "establish size, design, location by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "include name of Tyrone Woods on sign", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s366_936 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "US Highway 20 Newport to Idaho", "also known Oregon Medal of Honor Highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Department of Transportation", "place and maintain suitable markers along highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.power, "Department of Transportation", "accept moneys and enter agreements with veterans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.prohibition, "Department of Transportation", "use public funds for markers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def c_s366_937 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.permission, "Department of Transportation", "install and maintain memorial markers in rest areas", [], [], "", "", "U.S. Highway 20", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.power, "Department of Transportation", "accept moneys and enter agreements with veterans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.prohibition, "Department of Transportation", "use public funds for signs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def c_s366_940 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "firefighter", "fire or forestry employee or volunteer combatting fire", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Department of Transportation", "erect and maintain roadside memorial sign", ["Legislature adopts concurrent resolution", "department receives fee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.power, "Department of Transportation", "determine fee amount by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "memorial sign fee", "not exceed direct and indirect expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.duty, "Department of Transportation", "deposit fees into Roadside Memorial Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [⟨.prohibition, "public body", "expend moneys to pay required fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 7⟩, [⟨.power, "Department of Transportation", "establish size, design, location by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "include name of firefighter on sign", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s366_991 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.penalty, "rule violator", "Class B violation", [], [], "", "", "roadside rest areas or scenic overlooks", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s366_931, c_s366_932, c_s366_934, c_s366_936, c_s366_937, c_s366_940, c_s366_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s366_931, c_s366_932, c_s366_934, c_s366_936, c_s366_937, c_s366_940, c_s366_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T366.N1
