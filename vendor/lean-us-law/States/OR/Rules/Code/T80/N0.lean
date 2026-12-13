import UsLaw.Kernel.Norm
import States.OR.Code.T80.S0

namespace States.OR.Rules.Code.T80.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T80.«s80.1010»
noncomputable abbrev x1 : Sec := States.OR.Code.T80.«s80.1020»
noncomputable abbrev x2 : Sec := States.OR.Code.T80.«s80.1030»
noncomputable abbrev x3 : Sec := States.OR.Code.T80.«s80.1040»
noncomputable abbrev x4 : Sec := States.OR.Code.T80.«s80.1050»
noncomputable abbrev x5 : Sec := States.OR.Code.T80.«s80.1060»
noncomputable abbrev x6 : Sec := States.OR.Code.T80.«s80.1070»

noncomputable def c_s80_1010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "Uniform Commercial Code–Controllable Electronic Records", "ORS 80.1010 to 80.1070", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s80_1020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a/A", some 2⟩, [⟨.definition, "controllable electronic record", "record in electronic medium subject to control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/B", some 3⟩, [⟨.effect, "controllable electronic record", "excludes accounts, intangibles, money, investment property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 4⟩, [⟨.definition, "qualifying purchaser", "purchaser obtaining control for value, good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 5⟩, [], true⟩,
    ⟨⟨x1, "1/c/A", some 6⟩, [⟨.definition, "transferable record", "meaning in 15 USC 7021(a)(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c/B", some 7⟩, [⟨.definition, "transferable record", "meaning in ORS 84.046", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 8⟩, [⟨.definition, "value", "meaning in ORS 73.0303", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 9⟩, [⟨.effect, "specified UCC Chapter 79A definitions", "apply to ORS 80.1010 to 80.1070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 10⟩, [⟨.effect, "ORS Chapter 71 general provisions", "apply throughout ORS 80.1010 to 80.1070", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s80_1030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "ORS Chapter 79A", "governs over conflicting ORS 80.1010-80.1070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "rule of law for consumers", "governs transaction subject to ORS 80.1010-80.1070", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s80_1040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "ORS 80.1040", "applies to controllable account or payment intangible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "purchaser", "obtains control by controlling evidencing electronic record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "other law", "determines whether person acquires right in record", [], ["as provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.effect, "purchaser of controllable record", "acquires all transferor's rights or limited interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.effect, "qualifying purchaser", "acquires rights free of property right claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [⟨.effect, "qualifying purchaser", "takes property right subject to claims", [], ["subsections (1) and (5)", "other law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 6⟩, [⟨.prohibition, "claimant", "assert action against qualifying purchaser", [], [], "", "", "purchase plus claim in another record", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 7⟩, [⟨.effect, "financing statement filing", "not notice of claim of property right", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s80_1050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "person", "has control of controllable electronic record", ["meets conditions under 1/a and 1/b"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x4, "1/a/B/i", some 4⟩, [], true⟩,
    ⟨⟨x4, "1/a/B/ii", some 5⟩, [], true⟩,
    ⟨⟨x4, "1/b", some 6⟩, [], true⟩,
    ⟨⟨x4, "2", some 7⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 8⟩, [⟨.effect, "power under 1/a/B", "exclusive despite system protocol altering control", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 9⟩, [⟨.effect, "power under 1/a/B", "exclusive even if shared with another", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 10⟩, [⟨.effect, "power of person", "not shared and not exclusive", ["exercisable only jointly", "other has unilateral/transferor power"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 11⟩, [], true⟩,
    ⟨⟨x4, "3/b", some 12⟩, [], true⟩,
    ⟨⟨x4, "3/b/A", some 13⟩, [], true⟩,
    ⟨⟨x4, "3/b/B", some 14⟩, [], true⟩,
    ⟨⟨x4, "4", some 15⟩, [⟨.effect, "powers under 1/a/B", "presumed exclusive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 16⟩, [⟨.effect, "person", "has control through non-transferor acknowledging control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 17⟩, [], true⟩,
    ⟨⟨x4, "5/b", some 18⟩, [], true⟩,
    ⟨⟨x4, "6", some 19⟩, [⟨.exemption, "person having control", "not required to acknowledge control for another", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 20⟩, [⟨.exemption, "acknowledging person", "owes no duty to person", [], ["agrees otherwise", "other law provides"], "", "", "", [], ""⟩,
        ⟨.exemption, "acknowledging person", "not required to confirm acknowledgment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s80_1060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.effect, "account debtor", "discharges obligation by paying person having control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.effect, "account debtor", "discharges obligation by paying former controller", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.prohibition, "account debtor", "discharge by paying former controller", ["effective transfer notification received", "sub (4)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x5, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x5, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x5, "2/e", some 8⟩, [], true⟩,
    ⟨⟨x5, "3", some 9⟩, [⟨.right, "account debtor", "discharge by paying transferee per notification", ["receipt of complying notification"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "account debtor", "discharge by paying former controller", ["receipt of complying notification"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 10⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 11⟩, [⟨.effect, "notification under subsection (2)", "ineffective without prior agreed proof method", [], ["subsection (8)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 12⟩, [⟨.effect, "notification under subsection (2)", "ineffective to extent agreement limits duty", [], ["subsection (8)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/c", some 13⟩, [⟨.power, "account debtor", "treat notification ineffective for split/partial payments", [], ["subsection (8)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/c/A", some 14⟩, [], true⟩,
    ⟨⟨x5, "4/c/B", some 15⟩, [], true⟩,
    ⟨⟨x5, "4/c/C", some 16⟩, [], true⟩,
    ⟨⟨x5, "5", some 17⟩, [⟨.duty, "person giving notification", "seasonably furnish reasonable proof of transfer", ["requested by account debtor", "sub (8)"], [], "", "", "", [], ""⟩,
        ⟨.right, "account debtor", "pay former controller if proof not furnished", [], ["subsection (8)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 18⟩, [⟨.effect, "person", "furnishes reasonable proof by demonstrating powers transferred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/a", some 19⟩, [], true⟩,
    ⟨⟨x5, "6/b", some 20⟩, [], true⟩,
    ⟨⟨x5, "6/c", some 21⟩, [], true⟩,
    ⟨⟨x5, "7", some 24⟩, [⟨.prohibition, "account debtor", "waive or vary specified rights and option", [], ["subsection (8)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 25⟩, [⟨.effect, "consumer protection law", "governs over this section for consumer individuals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 24, some 25]⟩

noncomputable def c_s80_1070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "controllable electronic record jurisdiction", "local law governs covered matters", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "controllable electronic record jurisdiction", "local law governs account/intangible matters", [], ["effective agreement determines otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 3⟩, [⟨.effect, "specified jurisdiction", "is controllable electronic record jurisdiction", ["record expressly provides"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 4⟩, [⟨.effect, "system rules jurisdiction", "is controllable electronic record jurisdiction", ["paragraph a inapplicable", "system rules provide"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 5⟩, [⟨.effect, "governing law jurisdiction", "is controllable electronic record jurisdiction", ["paragraphs a, b inapplicable", "record provides"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/d", some 8⟩, [⟨.effect, "system governing law jurisdiction", "is controllable electronic record jurisdiction", ["paragraphs a-c inapplicable", "system rules provide"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/e", some 9⟩, [⟨.effect, "District of Columbia", "is controllable electronic record jurisdiction", ["paragraphs a to d inapplicable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 10⟩, [⟨.effect, "District of Columbia law", "governs covered matters as Article 12 enacted", ["3(e) applies", "DC lacks unmodified Art 12"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 11⟩, [⟨.effect, "local law of record jurisdiction", "governs regardless of relation to transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 14⟩, [⟨.effect, "applicable law at purchase", "governs rights acquired under ORS 80.1040", [], [], "time of purchase", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 8, some 9, some 10, some 11, some 14]⟩

noncomputable def all : List Coverage := [c_s80_1010, c_s80_1020, c_s80_1030, c_s80_1040, c_s80_1050, c_s80_1060, c_s80_1070]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s80_1010, c_s80_1020, c_s80_1030, c_s80_1040, c_s80_1050, c_s80_1060, c_s80_1070].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T80.N0
