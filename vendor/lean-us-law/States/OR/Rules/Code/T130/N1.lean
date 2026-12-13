import UsLaw.Kernel.Norm
import States.OR.Code.T130.S0

namespace States.OR.Rules.Code.T130.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T130.«s130.800»
noncomputable abbrev x1 : Sec := States.OR.Code.T130.«s130.805»
noncomputable abbrev x2 : Sec := States.OR.Code.T130.«s130.810»
noncomputable abbrev x3 : Sec := States.OR.Code.T130.«s130.815»
noncomputable abbrev x4 : Sec := States.OR.Code.T130.«s130.820»
noncomputable abbrev x5 : Sec := States.OR.Code.T130.«s130.825»
noncomputable abbrev x6 : Sec := States.OR.Code.T130.«s130.830»
noncomputable abbrev x7 : Sec := States.OR.Code.T130.«s130.835»
noncomputable abbrev x8 : Sec := States.OR.Code.T130.«s130.840»
noncomputable abbrev x9 : Sec := States.OR.Code.T130.«s130.845»
noncomputable abbrev x10 : Sec := States.OR.Code.T130.«s130.850»
noncomputable abbrev x11 : Sec := States.OR.Code.T130.«s130.855»
noncomputable abbrev x12 : Sec := States.OR.Code.T130.«s130.860»
noncomputable abbrev x13 : Sec := States.OR.Code.T130.«s130.900»
noncomputable abbrev x14 : Sec := States.OR.Code.T130.«s130.905»
noncomputable abbrev x15 : Sec := States.OR.Code.T130.«s130.910»

noncomputable def c_s130_800 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "breach of trust", "violation by trustee of duty to beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.power, "court", "compel trustee to perform duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.power, "court", "enjoin trustee from committing breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.power, "court", "compel payment of money or property restoration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 5⟩, [⟨.power, "court", "order trustee to account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/e", some 6⟩, [⟨.power, "court", "appoint special fiduciary to administer trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/f", some 7⟩, [⟨.power, "court", "suspend trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/g", some 8⟩, [⟨.power, "court", "remove trustee under ORS 130.625", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/h", some 9⟩, [⟨.power, "court", "reduce or deny trustee compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/i", some 10⟩, [⟨.power, "court", "void acts, impose liens, or trace property", [], ["subject to ORS 130.855"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/j", some 11⟩, [⟨.power, "court", "order any other appropriate relief", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s130_805 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.penalty, "trustee committing breach", "liable to beneficiaries for greatest statutory measure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.effect, "damages measure", "amount of damages caused by breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.effect, "damages measure", "amount required to restore value and distributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.effect, "damages measure", "profit trustee made from breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.right, "trustee liable for breach", "contribution from other liable trustees", [], ["otherwise provided in subsection"], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "consider fault, bad faith, or reckless indifference", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "trustee receiving benefit", "no contribution to extent of benefit received", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s130_810 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "trustee", "account to affected beneficiary for profits made", [], ["ORS 130.725(4)/(15), 709.175, or other law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "trustee", "not liable for loss or missed profit", [], ["breach of trust"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s130_815 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "court", "award costs, expenses, and reasonable attorney fees", [], [], "", "", "trust validity or administration proceedings", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s130_820 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "plaintiff", "commence action against trustee", [], ["subject to subsection (2)"], "within earlier of six-year periods", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.prohibition, "beneficiary", "commence proceeding against trustee", ["adequately disclosing report sent"], [], "more than one year after report", "", "", [], ""⟩,
        ⟨.procedure, "trustee", "attach copy of section to report", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "provide sufficient info about potential claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.procedure, "plaintiff", "commence proceeding within 10 years or 2", ["subsections (1) and (2) do not apply"], [], "within later period", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s130_825 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.exemption, "trustee", "not liable for breach of trust", ["acted in reasonable reliance on terms"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s130_830 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.exemption, "trustee", "not liable for failure to determine event", ["exercised reasonable care attempting determination"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s130_835 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.effect, "trust term", "unenforceable", ["relieves liability for bad faith/recklessness"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.effect, "trust term", "unenforceable", ["inserted through abuse of relationship"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 4⟩, [⟨.effect, "exculpatory term drafted by trustee", "valid", ["settlor represented by independent reviewing counsel"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 5⟩, [⟨.effect, "exculpatory term drafted by trustee", "valid", ["trustee proves fair and adequately communicated"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s130_840 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.exemption, "trustee", "not liable for breach of trust", ["beneficiary consents, releases or ratifies"], ["subsections (1) or (2) apply"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "trustee", "liable for breach of trust", ["consent/release/ratification induced by improper conduct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "trustee", "liable for breach of trust", ["beneficiary lacked knowledge of rights/facts"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s130_845 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.exemption, "trustee", "not personally liable on contract", ["properly entered", "capacity disclosed"], ["otherwise provided in contract"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "trustee", "personally liable for torts or obligations", ["trustee is personally at fault"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.right, "claimant", "assert contract claim against trustee capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.right, "claimant", "assert property obligation claim against trustee capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 5⟩, [⟨.right, "claimant", "assert tort claim against trustee capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 6⟩, [⟨.exemption, "trustee", "not personally liable solely from title", [], [], "", "", "instrument lacking representative capacity", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s130_850 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.exemption, "trustee holding general partner interest", "not personally liable on partnership contract", ["fiduciary capacity disclosed"], ["subsection (3)", "personal liability in contract"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.exemption, "trustee holding general partner interest", "not personally liable for partnership torts", [], ["subsection (3)", "personally at fault"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.exemption, "trustee holding partnership interest", "immunity does not apply", ["interest held in non-trustee capacity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.effect, "settlor of revocable trust", "personally liable for partnership obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s130_855 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.exemption, "person dealing with trustee", "not liable for unauthorized trustee acts", ["in good faith", "for value"], ["knows trustee exceeded or abused powers"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.exemption, "person dealing with trustee", "not required to inquire about powers", ["deals in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.exemption, "person delivering assets", "need not ensure proper application", ["delivers in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.exemption, "person dealing with former trustee", "not liable solely because trusteeship terminated", ["in good faith", "without knowledge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.effect, "comparable protective provisions", "prevail over protection provided by section", [], [], "", "", "commercial transactions or securities transfer", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s130_860 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.right, "non-beneficiary dealing with trustee", "require executed certification of trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.procedure, "certification of trust", "contain existence and date executed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.procedure, "certification of trust", "contain identity of settlor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.procedure, "certification of trust", "contain identity and address of trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 5⟩, [⟨.procedure, "certification of trust", "contain powers of trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/e", some 6⟩, [⟨.procedure, "certification of trust", "contain revocability and revocation power holders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/f", some 7⟩, [⟨.procedure, "certification of trust", "contain amendability and modification power holders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/g", some 8⟩, [⟨.procedure, "certification of trust", "contain cotrustee signature authority rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/h", some 9⟩, [⟨.procedure, "certification of trust", "contain SSN last digits or EIN", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/i", some 10⟩, [⟨.procedure, "certification of trust", "contain manner of taking title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/j", some 11⟩, [⟨.procedure, "certification of trust", "contain establishing jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 12⟩, [⟨.duty, "all trustees", "sign or authenticate certification of trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 13⟩, [⟨.duty, "all trustees", "state trust not revoked or modified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 14⟩, [⟨.exemption, "certification of trust", "need not contain dispositive terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 15⟩, [⟨.prohibition, "recipient of certification", "require entire trust instrument", [], [], "", "", "", [], ""⟩,
        ⟨.right, "recipient of certification", "require excerpts designating trustee and powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 16⟩, [], true⟩,
    ⟨⟨x12, "7/a", some 17⟩, [⟨.permission, "person", "require certification include related facts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b", some 18⟩, [⟨.permission, "person", "require execution by settlors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/c", some 19⟩, [⟨.permission, "person", "require execution by beneficiaries", ["reasonably related to transaction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/d", some 20⟩, [⟨.permission, "person", "require adaptation to own standard form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 21⟩, [⟨.permission, "certification of trust", "contain successor trustee identity and circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9/a", some 23⟩, [⟨.exemption, "person relying on certification", "not liable for acting in reliance", ["without actual knowledge of incorrectness"], [], "", "", "", [], ""⟩,
        ⟨.right, "person relying on certification", "assume existence of facts without inquiry", ["without actual knowledge of incorrectness"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9/b", some 24⟩, [⟨.effect, "transaction and lien", "enforceable against trust", ["reliance on certification without actual knowledge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9/c", some 25⟩, [⟨.effect, "transaction", "not enforceable against trust", ["actual knowledge trustee exceeded scope acquired before"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "10", some 26⟩, [⟨.exemption, "person", "not liable for acting in reliance", [], [], "", "", "certification fails to contain all info", [], ""⟩], true⟩,
    ⟨⟨x12, "11", some 27⟩, [⟨.effect, "beneficiary rights against trustee", "not limited by section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "12", some 28⟩, [⟨.effect, "protection under ORS 130.855", "not affected by failure to demand", [], [], "", "", "no inference of lack of good faith", [], ""⟩], true⟩,
    ⟨⟨x12, "13", some 29⟩, [⟨.effect, "ORS 130.860", "applies to all trusts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s130_900 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "court", "consider need to promote uniform law", [], [], "", "", "construing ORS chapter 130", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s130_905 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "ORS 84.001 to 84.061", "governs electronic records and signatures", [], [], "", "", "ORS chapter 130", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s130_910 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.effect, "ORS chapter 130", "applies to all trusts", [], ["otherwise provided in chapter 130"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.exemption, "proceedings commenced before Jan 1 2006", "ORS chapter 130 does not apply", [], ["otherwise provided in chapter 130"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.effect, "construction rules and presumptions", "apply to instruments executed before 2006", [], ["otherwise provided", "contrary intent in terms"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.exemption, "act done before Jan 1 2006", "not affected by ORS chapter 130", [], ["otherwise provided in chapter 130"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 5⟩, [⟨.effect, "prior statute", "continues to apply to expired period", ["period commenced before Jan 1 2006"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s130_800, c_s130_805, c_s130_810, c_s130_815, c_s130_820, c_s130_825, c_s130_830, c_s130_835, c_s130_840, c_s130_845, c_s130_850, c_s130_855, c_s130_860, c_s130_900, c_s130_905, c_s130_910]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s130_800, c_s130_805, c_s130_810, c_s130_815, c_s130_820, c_s130_825, c_s130_830, c_s130_835, c_s130_840, c_s130_845, c_s130_850, c_s130_855, c_s130_860, c_s130_900, c_s130_905, c_s130_910].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T130.N1
