import UsLaw.Kernel.Norm
import States.OR.Const.TX_A.S0

namespace States.OR.Rules.Const.TX_A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TX_A.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TX_A.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TX_A.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TX_A.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TX_A.«s5»
noncomputable abbrev x5 : Sec := States.OR.Const.TX_A.«s6»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "catastrophic disaster", "natural or human event causing extraordinary harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.definition, "catastrophic disaster", "includes listed events meeting subsection (1) criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x0, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x0, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x0, "2/e", some 8⟩, [], true⟩,
    ⟨⟨x0, "2/f", some 9⟩, [], true⟩,
    ⟨⟨x0, "2/g", some 10⟩, [], true⟩,
    ⟨⟨x0, "3", some 11⟩, [⟨.power, "Governor", "invoke provisions upon finding catastrophic disaster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 12⟩, [⟨.duty, "Governor", "issue proclamation convening Legislative Assembly", [], ["in session", "regular session within 30 days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 13⟩, [], true⟩,
    ⟨⟨x0, "4/b", some 14⟩, [], true⟩,
    ⟨⟨x0, "5", some 15⟩, [⟨.power, "Governor", "manage immediate response to disaster", ["disaster declared"], [], "", "", "", [], ""⟩,
        ⟨.effect, "Legislative Assembly actions", "limited to implementing response and aiding recovery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.power, "Governor", "use executive agency General Fund moneys", ["catastrophic disaster declared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.power, "Governor", "use executive agency lottery funds", ["catastrophic disaster declared"], ["purposes unauthorized by Art. XV s. 4"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.effect, "Governor authority under section", "terminates upon superseding law or operative expiration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Legislative Assembly", "convene in place other than Capitol", ["Governor or Assembly determines Capitol inaccessible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "two-thirds of attending members", "constitute quorum", ["two-thirds attendance impossible due to disaster"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "attending quorum", "suspend rule regarding reading of bills", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "three-fifths of attending members", "necessary to pass bill or joint resolution", ["two-thirds attendance impossible due to disaster"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.power, "Legislative Assembly", "declare emergency in tax or exemption bill", ["necessary to provide adequate disaster response"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.power, "Legislative Assembly", "authorize alternate uses of vehicle tax revenue", ["catastrophic disaster declared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.power, "Legislative Assembly", "appropriate excess revenues otherwise returned to taxpayers", ["catastrophic disaster declared", "approved by attending quorum"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.power, "Legislative Assembly", "lend state credit or create debt", ["catastrophic disaster declared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.exemption, "law approved by three-fifths attending", "exempt from section 15, Article XI", ["approved by three-fifths attending"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.power, "Legislative Assembly", "take Art. XI s. 15(6) action", ["approved by three-fifths attending"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.power, "Legislative Assembly", "allocate State Lottery proceeds for disaster response", ["catastrophic disaster declared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 7⟩, [⟨.effect, "section", "does not affect section 15b, Article V", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "remote legislator", "considered in attendance at disaster session", ["electronic participation enables real-time interaction"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "sections 1 to 5", "cease to be operative", [], ["subsection (2)", "earlier date determined"], "within 30 days after invocation", "", "", [], ""⟩,
        ⟨.prohibition, "Governor", "recommend earlier date", [], ["immediate response to disaster ended"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Legislative Assembly", "extend operation of sections 1 to 5", ["approved by three-fifths attending members"], [], "prior to 30-day limit expiration", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.procedure, "Legislative Assembly", "make determination or extension by bill", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "establish cessation date in extension bill", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "present bill to Governor for action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.permission, "Legislative Assembly", "include orderly transition provisions in bill", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [⟨.prohibition, "Governor", "invoke sections 1 to 5 multiple times", [], [], "", "", "same catastrophic disaster", [], ""⟩,
        ⟨.effect, "determination or extension", "does not prevent invocation for different disaster", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TX_A.N0
