import UsLaw.Kernel.Norm
import States.OR.Code.T41.S0

namespace States.OR.Rules.Code.T41.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T41.«s41.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T41.«s41.110»
noncomputable abbrev x2 : Sec := States.OR.Code.T41.«s41.270»
noncomputable abbrev x3 : Sec := States.OR.Code.T41.«s41.415»
noncomputable abbrev x4 : Sec := States.OR.Code.T41.«s41.500»
noncomputable abbrev x5 : Sec := States.OR.Code.T41.«s41.510»
noncomputable abbrev x6 : Sec := States.OR.Code.T41.«s41.520»
noncomputable abbrev x7 : Sec := States.OR.Code.T41.«s41.530»
noncomputable abbrev x8 : Sec := States.OR.Code.T41.«s41.560»
noncomputable abbrev x9 : Sec := States.OR.Code.T41.«s41.570»
noncomputable abbrev x10 : Sec := States.OR.Code.T41.«s41.580»
noncomputable abbrev x11 : Sec := States.OR.Code.T41.«s41.660»
noncomputable abbrev x12 : Sec := States.OR.Code.T41.«s41.675»
noncomputable abbrev x13 : Sec := States.OR.Code.T41.«s41.685»
noncomputable abbrev x14 : Sec := States.OR.Code.T41.«s41.740»
noncomputable abbrev x15 : Sec := States.OR.Code.T41.«s41.815»
noncomputable abbrev x16 : Sec := States.OR.Code.T41.«s41.905»
noncomputable abbrev x17 : Sec := States.OR.Code.T41.«s41.910»
noncomputable abbrev x18 : Sec := States.OR.Code.T41.«s41.930»
noncomputable abbrev x19 : Sec := States.OR.Code.T41.«s41.945»

noncomputable def c_s41_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "judicial evidence", "sanctioned means of ascertaining truth in proceeding", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "proof", "effect of evidence establishing fact", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_110 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "satisfactory evidence", "evidence producing moral certainty in unprejudiced mind", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "satisfactory evidence", "alone will justify a verdict", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "evidence less than satisfactory evidence", "insufficient evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_270 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "party", "prove usage by at least two witnesses", [], [], "", "at least 2 witnesses", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "party", "give evidence of usage to explain character", [], ["usage plain", "only as interpretation means"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s41_415 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.right, "district attorney", "admit victim alive photograph in criminal homicide", [], [], "", "", "to show appearance and condition", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_500 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.definition, "secondary evidence", "copy or oral evidence of writing or object", [], [], "", "", "ORS 41.500 to 41.580", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_510 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "certain evidence", "necessary to validity of acts or proof", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_520 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "evidence of a will", "written instrument or secondary evidence prescribed by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_530 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "any party", "charge person on third party representation", [], ["representation or memorandum in writing and subscribed"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_560 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "grant or assignment of existing trust", "void", [], ["in writing and subscribed by party/agent"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_570 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "contracts made by telegraph", "held to be in writing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "telegraph communications signed by sender", "held to be in writing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_580 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.effect, "agreement not performed within year", "void without subscribed writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.effect, "agreement to answer for debt of another", "void without subscribed writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.effect, "executor agreement to pay debt from estate", "void without subscribed writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.effect, "agreement upon consideration of marriage", "void without subscribed writing", [], ["mutual promise to marry"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [⟨.effect, "lease over one year or land sale", "void without subscribed writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [⟨.effect, "real property agreement by agent", "void without written authority of agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/g", some 7⟩, [⟨.effect, "broker real estate employment agreement", "void without subscribed writing; terms defined", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/h", some 8⟩, [⟨.effect, "credit agreement promise or modification", "void without subscribed writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/h/A", some 9⟩, [⟨.exemption, "credit agreement", "subparagraph (1)(h) does not apply", ["no party is regulated financial entity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/h/B", some 10⟩, [⟨.exemption, "credit agreement", "subparagraph (1)(h) does not apply", ["personal loan or primary residence secured"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 12⟩, [⟨.effect, "statutory or judicial defenses and exceptions", "do not apply to subsection (1)(h)", [], ["except as provided in subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 13⟩, [⟨.effect, "unwritten credit agreement", "enforceable up to admitted amount", ["party admits agreement in court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 14⟩, [⟨.right, "party", "seek to prove repayment time modification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a", some 16⟩, [⟨.duty, "lender", "include specific statutory statement in writing", [], [], "not later than initial loan", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 17⟩, [⟨.duty, "lender", "obtain borrower's signature; give copy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 16, some 17]⟩

noncomputable def c_s41_660 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.permission, "court", "exhibit object to jury or prove", [], [], "", "", "object cognizable by the senses", [], ""⟩,
        ⟨.power, "court", "regulate exhibition of object to jury", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_675 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.definition, "peer review body", "defined committees and organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.definition, "data", "all communications, reports, notes and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.effect, "data", "privileged and inadmissible in proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "patient care and treatment records", "admissibility unaffected", [], ["data obtained through peer review service"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.prohibition, "tribunal", "examine peer review participant on communications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.exemption, "peer review participant", "not subject to civil damages action", ["good faith affirmative actions or statements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.exemption, "practitioner contest of privileges or membership", "subsection (3) does not apply", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "tribunal", "admit disclosed data in other proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s41_685 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "data", "privileged, not public records, inadmissible", [], ["as provided under ORS 676.175"], "", "", "", [], ""⟩,
        ⟨.effect, "party medical records", "admissibility unaffected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "emergency medical service provider", "submit data to state or county committee", ["on request", "rule provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.prohibition, "tribunal", "examine governing body participant on communications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.exemption, "governing body participant", "not subject to civil damages action", ["good faith affirmative actions or statements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [], true⟩,
    ⟨⟨x13, "5/a", some 5⟩, [⟨.definition, "Committee or governing body", "evaluating committee of emergency medical services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5/b", some 6⟩, [⟨.definition, "Data", "communications, reports and records for evaluation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5/c", some 7⟩, [⟨.definition, "Emergency medical service provider", "entity providing emergency prehospital functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5/d", some 8⟩, [⟨.definition, "Emergency medical services system", "prehospital functions and services required for emergencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s41_740 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "written agreement", "contains all terms; parol evidence inadmissible", [], ["mistake in pleadings", "validity in dispute"], "", "", "", [], ""⟩,
        ⟨.permission, "party", "introduce evidence of circumstances, ambiguity, fraud", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "agreement", "includes deeds, wills, and contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_815 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "attempts to comply with ORCP 32 I", "construed offer to compromise; inadmissible", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "attempts to comply with ORCP 32 I", "not admission of unlawful act", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "defendant", "introduce compliance attempts to show good faith", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_905 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.prohibition, "civil court", "admit traffic crime plea or judgment", [], [], "", "", "civil action from same accident", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_910 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "court", "admit unlawfully intercepted communication", [], ["unlawful interception evidence", "body camera exception"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.prohibition, "court", "admit intercepted communication", [], ["intercepted at correctional facility by official"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.prohibition, "court", "admit intercepted communication", [], ["participant had actual notice of recording"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s41_930 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "copy of described hospital records", "admissible same extent as original", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "affidavit", "admissible as evidence of stated matters", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "matters stated in affidavit", "presumed true", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "presumption established by section", "presumption affecting burden of producing evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41_945 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "ORS 41.930 and ORCP 55 H", "apply in proceedings where testimony compelled", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s41_010, c_s41_110, c_s41_270, c_s41_415, c_s41_500, c_s41_510, c_s41_520, c_s41_530, c_s41_560, c_s41_570, c_s41_580, c_s41_660, c_s41_675, c_s41_685, c_s41_740, c_s41_815, c_s41_905, c_s41_910, c_s41_930, c_s41_945]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s41_010, c_s41_110, c_s41_270, c_s41_415, c_s41_500, c_s41_510, c_s41_520, c_s41_530, c_s41_560, c_s41_570, c_s41_580, c_s41_660, c_s41_675, c_s41_685, c_s41_740, c_s41_815, c_s41_905, c_s41_910, c_s41_930, c_s41_945].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T41.N0
