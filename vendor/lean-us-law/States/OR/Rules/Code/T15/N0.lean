import UsLaw.Kernel.Norm
import States.OR.Code.T15.S0

namespace States.OR.Rules.Code.T15.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T15.«s15.300»
noncomputable abbrev x1 : Sec := States.OR.Code.T15.«s15.305»
noncomputable abbrev x2 : Sec := States.OR.Code.T15.«s15.320»
noncomputable abbrev x3 : Sec := States.OR.Code.T15.«s15.325»
noncomputable abbrev x4 : Sec := States.OR.Code.T15.«s15.330»
noncomputable abbrev x5 : Sec := States.OR.Code.T15.«s15.335»
noncomputable abbrev x6 : Sec := States.OR.Code.T15.«s15.350»
noncomputable abbrev x7 : Sec := States.OR.Code.T15.«s15.355»
noncomputable abbrev x8 : Sec := States.OR.Code.T15.«s15.360»
noncomputable abbrev x9 : Sec := States.OR.Code.T15.«s15.380»
noncomputable abbrev x10 : Sec := States.OR.Code.T15.«s15.400»
noncomputable abbrev x11 : Sec := States.OR.Code.T15.«s15.405»
noncomputable abbrev x12 : Sec := States.OR.Code.T15.«s15.410»
noncomputable abbrev x13 : Sec := States.OR.Code.T15.«s15.415»
noncomputable abbrev x14 : Sec := States.OR.Code.T15.«s15.420»
noncomputable abbrev x15 : Sec := States.OR.Code.T15.«s15.430»
noncomputable abbrev x16 : Sec := States.OR.Code.T15.«s15.435»
noncomputable abbrev x17 : Sec := States.OR.Code.T15.«s15.440»
noncomputable abbrev x18 : Sec := States.OR.Code.T15.«s15.445»
noncomputable abbrev x19 : Sec := States.OR.Code.T15.«s15.450»
noncomputable abbrev x20 : Sec := States.OR.Code.T15.«s15.455»
noncomputable abbrev x21 : Sec := States.OR.Code.T15.«s15.460»

noncomputable def c_s15_300 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Law", "rule of general legal applicability", [], ["foreign choice of law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "State", "US, states, territories, recognized tribes, foreign countries", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s15_305 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "ORS 15.300 to 15.380", "govern contract choice of law", [], ["statute expressly designates law"], "", "", "", [], ""⟩,
        ⟨.exemption, "contracts with financial institutions", "exempt from ORS 15.320", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15_320 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "law of Oregon", "governs state goods or services contracts", [], ["authorized waiver"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "law of Oregon", "governs Oregon construction work contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "law of Oregon", "governs Oregon resident employment contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 4⟩, [⟨.effect, "law of Oregon", "governs qualifying consumer contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/A", some 5⟩, [], true⟩,
    ⟨⟨x2, "4/a/B", some 6⟩, [], true⟩,
    ⟨⟨x2, "4/b", some 7⟩, [⟨.definition, "consumer contract", "contract for personal, familial, household use", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s15_325 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "contract form", "valid if meeting specified laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15_330 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "party capacity", "governed by domicile or specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.right, "incapable party", "assert incapacity against knowing counterparty", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "law of residence state", "governs consequences of party's incapacity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s15_335 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "party consent", "governed by law under specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.right, "consumer or employee", "invoke residence law to negate consent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s15_350 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "chosen law", "governs contractual rights and duties", [], ["ORS 15.320, 15.325, 15.330, 15.335, 15.355"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "parties", "make choice of law express or clear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.permission, "parties", "choose or modify law after contracting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.effect, "choice of law", "operates retrospectively to contract date", [], ["parties provide otherwise", "prejudices third parties"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s15_355 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.effect, "chosen law", "does not apply requiring prohibited act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.effect, "chosen law", "does not apply prohibiting required act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.effect, "chosen law", "does not apply contravening fundamental policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 4⟩, [⟨.definition, "fundamental policy", "policy reflecting essential societal institutions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s15_360 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "most appropriate law", "governs absent effective choice of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.procedure, "court", "identify states with relevant connection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.procedure, "court", "identify policies underlying conflicting laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 3⟩, [⟨.procedure, "court", "evaluate policy strength in system needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 4⟩, [⟨.procedure, "court", "evaluate policy strength in transaction planning", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s15_380 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "subsection (2) laws", "presumptively govern absent effective choice", [], ["clearly inappropriate under ORS 15.360"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.effect, "situs state law", "governs real property contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.effect, "performance state law", "governs personal services contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.effect, "operation state law", "governs franchise contracts", [], ["licensing clauses"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.effect, "licensor state law", "governs licensing contracts and clauses", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "licensing", "contractual grant to use licensor property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [⟨.effect, "agent performance state law", "governs agency contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s15_400 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "Conduct", "act or omission occurred or future", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.definition, "Domicile", "place identified under ORS 15.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.definition, "Injury", "harm to person or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.definition, "Law", "excludes another state's choice-of-law rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.definition, "Noncontractual claim", "tort or injury claim excluding contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.definition, "Person", "person per ORS 174.100 and public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 6⟩, [⟨.definition, "Public body", "ORS 174.109 body, OHSU, State Bar", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 7⟩, [⟨.definition, "State", "US, states, territories, recognized tribes, foreign countries", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s15_405 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "ORS 15.400 to 15.460", "govern noncontractual choice of law", [], ["express statutory choice-of-law provisions"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15_410 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "Oregon law", "determines scope and meaning of terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "applicable state law", "determines scope and meaning within it", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s15_415 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "Oregon law", "determines injurious conduct and location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "Oregon law", "determines who caused injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "Oregon law", "determines where injury occurred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.effect, "Oregon law", "determines who suffered injury", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s15_420 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.definition, "domicile of natural person", "state of residence with indefinite intent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.effect, "established domicile", "continues until superseded by new domicile", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.effect, "residence state", "domicile if intent unascertainable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 4⟩, [⟨.definition, "domicile of nonnatural person", "principal place of business or other", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 5⟩, [⟨.procedure, "court", "determine domicile as of injury date", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s15_430 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "Oregon law", "governs when parties agree post-dispute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "Oregon law", "governs when no party raises foreign law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.effect, "Oregon law", "governs when party fails foreign-law assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.effect, "Oregon law", "governs actions against Oregon public body", [], ["authorized waiver"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.effect, "Oregon law", "governs Oregon real property injury actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.effect, "Oregon law", "governs Oregon employment injury actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.effect, "Oregon law", "governs Oregon professional malpractice actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/a", some 8⟩, [⟨.effect, "Oregon law", "governs actions against in-state healthcare provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/b", some 9⟩, [⟨.effect, "Oregon law", "governs actions against in-state healthcare patient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/c", some 10⟩, [⟨.effect, "Oregon law", "governs actions against person assisting healthcare", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10]⟩

noncomputable def c_s15_435 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "Oregon law", "applies to product liability actions", ["qualifying Oregon connections"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x16, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x16, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x16, "2", some 5⟩, [⟨.exemption, "defendant", "subsection (1) inapplicable", ["use unforeseeable and products unavailable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 6⟩, [⟨.effect, "other state law", "governs issue if substantially more appropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 7⟩, [⟨.effect, "ORS 15.445 state law", "governs other product liability claims", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s15_440 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "noncontractual claims", "governed by designated state law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.effect, "common domicile state law", "governs noncontractual claims", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "state of injurious conduct law", "determines standard of care", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subsection 3 c provisions", "govern if injury occurred in other state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.effect, "differently domiciled persons", "treated as domiciled in same state", ["state laws produce same outcome"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 5⟩, [⟨.effect, "state of conduct and injury law", "governs", ["either person domiciled in that state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 6⟩, [⟨.effect, "state of conduct and injury law", "governs", [], ["objectives not served"], "", "", "", [], ""⟩,
        ⟨.effect, "law selected under ORS 15.445", "governs disputed issue", ["application will not serve objectives"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 7⟩, [⟨.effect, "state of conduct law", "governs", [], ["state of injury law governs"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c/A", some 8⟩, [⟨.effect, "state of injury law", "governs", ["injury occurrence foreseeable", "injured person formally requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c/B", some 9⟩, [⟨.procedure, "injured person", "formally request state's law by pleading", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "request for state law", "encompasses all claims against defendant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 10⟩, [⟨.effect, "law of other state", "governs disputed issue", ["application is substantially more appropriate"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s15_445 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "law of state with contacts", "governs rights and liabilities", [], ["ORS 15.430, 15.435, 15.440, 15.455"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.procedure, "court", "identify states having relevant contact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.procedure, "court", "identify policies embodied in laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.procedure, "court", "evaluate relative strength and pertinence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s15_450 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "law determined under ORS 15.445", "governs rights between joint tortfeasors", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "law determined under ORS 15.445", "governs third party recoupment right", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15_455 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "agreement on applicable foreign law", "enforceable in Oregon", ["entered after knowledge of events"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15_460 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "Oregon Law Commission", "make commentary copy available on website", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s15_300, c_s15_305, c_s15_320, c_s15_325, c_s15_330, c_s15_335, c_s15_350, c_s15_355, c_s15_360, c_s15_380, c_s15_400, c_s15_405, c_s15_410, c_s15_415, c_s15_420, c_s15_430, c_s15_435, c_s15_440, c_s15_445, c_s15_450, c_s15_455, c_s15_460]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s15_300, c_s15_305, c_s15_320, c_s15_325, c_s15_330, c_s15_335, c_s15_350, c_s15_355, c_s15_360, c_s15_380, c_s15_400, c_s15_405, c_s15_410, c_s15_415, c_s15_420, c_s15_430, c_s15_435, c_s15_440, c_s15_445, c_s15_450, c_s15_455, c_s15_460].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T15.N0
