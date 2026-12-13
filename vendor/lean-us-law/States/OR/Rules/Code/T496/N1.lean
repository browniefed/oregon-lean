import UsLaw.Kernel.Norm
import States.OR.Code.T496.S0

namespace States.OR.Rules.Code.T496.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T496.«s496.860»
noncomputable abbrev x1 : Sec := States.OR.Code.T496.«s496.992»
noncomputable abbrev x2 : Sec := States.OR.Code.T496.«s496.994»
noncomputable abbrev x3 : Sec := States.OR.Code.T496.«s496.996»

noncomputable def c_s496_860 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "State Department of Fish and Wildlife", "authorize person to remove nonindigenous aquatic species", ["species adversely affecting native fish species"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s496_992 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.penalty, "violator of wildlife laws", "Class A misdemeanor", ["committed with culpable mental state"], ["otherwise provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.penalty, "violator of wildlife laws", "Class D violation", ["no culpable mental state", "no taking involved"], ["otherwise provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.penalty, "violator of wildlife laws", "Class A violation", ["no culpable mental state", "taking wildlife"], ["nongame mammals and game birds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.penalty, "violator of wildlife laws", "Class C violation", ["no culpable mental state", "taking nongame/game birds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.penalty, "violator of wildlife laws", "Class A violation", ["no culpable mental state", "salmon/steelhead/sturgeon limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.penalty, "violator of wildlife laws", "Class C violation", ["no culpable mental state", "other fish/shellfish limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.penalty, "nonresident licensing violator", "Class A violation", ["committed without culpable mental state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.penalty, "violator of ORS 496.994", "Class A violation", ["committed without culpable mental state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.penalty, "violator of specified statutes", "Class A violation", ["committed without culpable mental state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 9⟩, [⟨.penalty, "repeat taking offender", "Class C felony", ["second conviction in 10 years", "out-of-season taking", "culpable mental state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 10⟩, [], true⟩,
    ⟨⟨x1, "11/a", some 11⟩, [⟨.penalty, "violator of wildlife laws", "Class C felony", ["taking to sell, trade, or exchange", "intentional, knowing or reckless"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11/b", some 12⟩, [⟨.penalty, "violator of wildlife laws", "Class C felony", ["repeat taking of game mammal", "within 12-month period", "intentional, knowing or reckless"], ["silver gray squirrel"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11/c", some 13⟩, [⟨.penalty, "violator of wildlife laws", "Class C felony", ["unlawful taking of specified species", "intentional, knowing or reckless"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11/d", some 14⟩, [⟨.penalty, "violator of wildlife laws", "Class C felony", ["third taking over bag limit", "within 12-month period", "intentional, knowing or reckless"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11/e", some 15⟩, [⟨.penalty, "violator of wildlife laws", "Class C felony", ["second taking of nonadipose steelhead", "within 12-month period", "intentional, knowing or reckless"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11/f", some 16⟩, [⟨.penalty, "violator of wildlife laws", "Class C felony", ["taking green or oversized white sturgeon", "intentional, knowing or reckless"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11/g", some 17⟩, [⟨.penalty, "violator of wildlife laws", "Class C felony", ["taking threatened or endangered species", "intentional, knowing or reckless"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 18⟩, [], true⟩,
    ⟨⟨x1, "12/a", some 19⟩, [⟨.duty, "court", "impose fine equal to maximum", ["Class A misdemeanor", "two previous convictions or 3x limit"], [], "", "ORS 161.635 (1)(a)", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12/b", some 20⟩, [], true⟩,
    ⟨⟨x1, "12/b/A", some 21⟩, [⟨.duty, "court", "impose fine at least one-half maximum", ["Class A misdemeanor", "sturgeon over six feet"], [], "", "ORS 161.635 (1)(a)", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12/b/B", some 22⟩, [⟨.duty, "court", "impose fine at least one-half maximum", ["Class A misdemeanor", "taking/trafficking wildlife"], [], "", "ORS 161.635 (1)(a)", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12/b/C", some 23⟩, [⟨.duty, "court", "impose fine at least one-half maximum", ["Class A misdemeanor", "repeat raptor taking"], [], "", "ORS 161.635 (1)(a)", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12/c", some 24⟩, [⟨.duty, "court", "impose fine at least one-fourth maximum", ["Class A misdemeanor", "first raptor taking"], [], "", "ORS 161.635 (1)(a)", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 25⟩, [⟨.duty, "court", "impose highest applicable minimum fine", ["multiple minimum fines apply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14/a", some 27⟩, [⟨.duty, "court", "order defendant pay fine to clerk", ["unlawful taking under ORS 496.705(2)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court clerk", "pay over fine amount to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14/a/A", some 28⟩, [⟨.effect, "payable amount", "lesser of imposed fine or commission damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14/a/B", some 29⟩, [⟨.effect, "payable amount", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14/b", some 30⟩, [⟨.effect, "maximum fine for offense", "amount commission could recover under ORS 496.705(2)", ["damages exceed statutory maximum fine"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14/c", some 31⟩, [⟨.right, "commission", "bring action under ORS 496.705(2)", ["fine paid less than damages"], [], "", "", "", [], ""⟩,
        ⟨.effect, "commission recoverable damages", "reduced by amount paid from fine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15/a", some 33⟩, [⟨.duty, "court", "order defendant pay fine to clerk", ["prohibited species violation under ORS 498.072"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court clerk", "pay over fine amount to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15/a/A", some 34⟩, [⟨.effect, "payable amount", "lesser of imposed fine or commission damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15/a/B", some 35⟩, [⟨.effect, "payable amount", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15/b", some 36⟩, [⟨.effect, "commission recoverable damages", "reduced by amount paid under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16/a", some 38⟩, [⟨.duty, "court", "order commission to revoke all licenses", ["convicted of specified misdemeanor or felony"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16/a/A", some 39⟩, [], true⟩,
    ⟨⟨x1, "16/a/A/i", some 40⟩, [], true⟩,
    ⟨⟨x1, "16/a/A/ii", some 41⟩, [], true⟩,
    ⟨⟨x1, "16/a/B", some 42⟩, [], true⟩,
    ⟨⟨x1, "16/b", some 43⟩, [⟨.prohibition, "person", "applying for or obtaining revoked license", ["second revocation in 10-year period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "17", some 44⟩, [⟨.duty, "court", "order forfeiture of implements used in offense", ["third conviction within 10-year period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18", some 45⟩, [], true⟩,
    ⟨⟨x1, "18/a", some 46⟩, [⟨.definition, "culpable mental state", "meaning given in ORS 161.085", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18/b", some 47⟩, [⟨.definition, "previous conviction", "conviction in same proceeding for separate episode", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18/c", some 48⟩, [⟨.definition, "raptor", "member of order Falconiformes or Strigiformes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 27, some 28, some 29, some 30, some 31, some 33, some 34, some 35, some 36, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48]⟩

noncomputable def c_s496_994 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "person", "commits offense of obstructing wildlife taking", ["interferes intentionally without right"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.penalty, "person obstructing wildlife taking", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s496_996 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.effect, "person", "commits crime of unlawful wildlife taking", ["acts toward decoy unlawfully", "decoy controlled by police"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.effect, "person", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.definition, "wildlife decoy", "simulation or replication used by law enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s496_860, c_s496_992, c_s496_994, c_s496_996]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s496_860, c_s496_992, c_s496_994, c_s496_996].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T496.N1
