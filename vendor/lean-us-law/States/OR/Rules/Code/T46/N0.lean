import UsLaw.Kernel.Norm
import States.OR.Code.T46.S0

namespace States.OR.Rules.Code.T46.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T46.«s46.405»
noncomputable abbrev x1 : Sec := States.OR.Code.T46.«s46.415»
noncomputable abbrev x2 : Sec := States.OR.Code.T46.«s46.425»
noncomputable abbrev x3 : Sec := States.OR.Code.T46.«s46.441»
noncomputable abbrev x4 : Sec := States.OR.Code.T46.«s46.445»
noncomputable abbrev x5 : Sec := States.OR.Code.T46.«s46.455»
noncomputable abbrev x6 : Sec := States.OR.Code.T46.«s46.461»
noncomputable abbrev x7 : Sec := States.OR.Code.T46.«s46.465»
noncomputable abbrev x8 : Sec := States.OR.Code.T46.«s46.475»
noncomputable abbrev x9 : Sec := States.OR.Code.T46.«s46.485»
noncomputable abbrev x10 : Sec := States.OR.Code.T46.«s46.488»
noncomputable abbrev x11 : Sec := States.OR.Code.T46.«s46.560»
noncomputable abbrev x12 : Sec := States.OR.Code.T46.«s46.570»

noncomputable def c_s46_405 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.establishment, "circuit court", "small claims department", [], ["subsection (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "claimant", "commence and prosecute action in department", [], ["except as provided", "claimed over $750"], "", "up to $750", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.permission, "claimant", "commence and prosecute action in department", [], ["except as provided", "claimed over $10,000"], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 4⟩, [⟨.prohibition, "plaintiff", "commence class action in department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 5⟩, [⟨.prohibition, "adult in custody", "commence action against another adult in custody", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 6⟩, [⟨.permission, "claimant", "commence statutory attorney fees action in department", [], ["contract fees under ORS 20.082"], "", "not exceeding $750", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 7⟩, [⟨.exemption, "circuit court in justice court city", "need not have small claims department", ["intergovernmental agreement entered"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit and justice courts", "establish small claims transfer procedures", ["intergovernmental agreement entered"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s46_415 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "judges of circuit court", "sit as small claims judges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.exemption, "parties", "no formal pleadings required except claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.procedure, "small claims department", "conduct informal hearing and disposition", [], [], "", "", "", [], ""⟩,
        ⟨.right, "parties", "offer evidence and witness testimony", [], [], "", "", "", [], ""⟩,
        ⟨.power, "judge", "informally consult witnesses, investigate, and enter orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.prohibition, "attorney or non-party", "appear in small claims department", [], ["consent of judge"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.power, "non-natural person or government entity", "appear without attorney in department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.power, "assignee", "prosecute assigned claims to state extent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.power, "one spouse", "appear for both spouses in department", ["written consent or perjury declaration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/a", some 7⟩, [], true⟩,
    ⟨⟨x1, "7/b", some 8⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s46_425 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.procedure, "plaintiff", "commence small claims action by filing claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.duty, "plaintiff", "include name, address, plain statement, amount, date", [], [], "", "", "claim", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.duty, "plaintiff", "state good faith effort to collect", [], [], "", "", "claim", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.duty, "plaintiff", "include affidavit or declaration of accuracy", [], [], "", "", "claim", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 7⟩, [⟨.duty, "plaintiff", "include all amounts from single transaction", [], ["actions under ORS chapter 90"], "", "", "", [], ""⟩,
        ⟨.exemption, "plaintiff", "need only claim installment payments due", ["transaction requiring installment payments"], [], "", "", "", [], ""⟩,
        ⟨.permission, "plaintiff", "include claims from multiple transactions", [], [], "", "total not exceeding $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 8⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 9⟩, [⟨.exemption, "assignee plaintiff", "need bring action only on existing assignments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 10⟩, [⟨.permission, "assignee plaintiff", "bring separate actions for each assignor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s46_441 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "small claims department", "provide written service explanation to filing plaintiff", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s46_445 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "clerk", "issue notice upon claim filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "clerk", "direct notice to defendant and include claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.procedure, "plaintiff", "serve notice and claim by circuit rules", [], [], "", "", "or certified mail addressee only", [], ""⟩,
        ⟨.effect, "return receipt delivery date", "prima facie evidence of service date", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "serve under circuit rules if mail fails", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "clerk", "include specified statement in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "_1", some 4⟩, [], true⟩,
    ⟨⟨x4, "_2", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s46_455 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.permission, "defendant", "settle admitted claim by paying and mailing", [], [], "within 30 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.permission, "defendant", "settle property claim by delivery and payment", [], [], "within 30 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [⟨.right, "defendant", "demand hearing in writing with fee", [], [], "within 30 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [⟨.right, "defendant", "assert counterclaim when demanding hearing", [], [], "within 30 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.right, "defendant", "claim constitutional right to jury trial", ["claim exceeds $750"], [], "within 30 days of service", "exceeds $750", "", [], ""⟩,
        ⟨.procedure, "defendant", "designate mailing address for summons and complaint", ["jury trial claimed"], [], "", "", "", [], ""⟩,
        ⟨.effect, "plaintiff's claim", "not limited to original claim amount", ["jury trial claimed"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s46_461 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.right, "defendant", "assert counterclaim arising from same transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "court", "strike counterclaim exceeding $10,000", [], ["defendant moves to transfer to circuit"], "", "over $10,000", "", [], ""⟩,
        ⟨.effect, "plaintiff's claim", "not limited to original small claim amount", ["transferred to circuit court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 3⟩, [⟨.effect, "case", "transferred to circuit court", ["counterclaim over $10,000", "motion filed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk", "notify parties by mail of transfer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "file and serve reply and amended claim", [], [], "within 20 days of notice mailing", "", "", [], ""⟩,
        ⟨.procedure, "plaintiff", "prove service of reply by certificate", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "defendant", "not required to answer amended claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 4⟩, [⟨.duty, "defendant", "pay difference between small claims and circuit fees", [], [], "upon filing transfer motion", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "pay difference between small claims and circuit fees", [], [], "upon filing reply", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def c_s46_465 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "clerk", "fix hearing time and mail notice", ["defendant demands hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "clerk", "include copy of counterclaim in hearing notice", ["counterclaim asserted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 3⟩, [⟨.duty, "clerk", "notify plaintiff of formal complaint requirements", ["jury trial claimed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "file formal complaint and serve defendant", [], [], "within 20 days after notice mailing", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "file proof of service with court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 4⟩, [⟨.effect, "plaintiff's formal complaint", "not limited to original small claim amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 5⟩, [⟨.duty, "defendant", "file appearance in matter", [], [], "within 10 days after mail delivery", "", "", [], ""⟩,
        ⟨.procedure, "court", "proceed as other circuit court causes", [], [], "", "", "costs and disbursements taxed", [], ""⟩,
        ⟨.duty, "plaintiff", "pay difference between small claims and circuit fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 7⟩, [⟨.duty, "court", "award reasonable attorney fees to plaintiff", ["defendant claims jury trial and loses"], [], "", "up to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 8⟩, [⟨.duty, "court", "award reasonable attorney fees to plaintiff", ["transfer for counterclaim", "defendant loses"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 7, some 8]⟩

noncomputable def c_s46_475 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "court", "extend time for formal appearances on written request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "clerk", "enter default judgment against defendant on request", ["defendant fails to pay or respond"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "clerk", "dismiss case without prejudice", ["plaintiff fails to file timely complaint"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "clerk", "dismiss claim with prejudice", ["defendant appears and plaintiff fails to appear"], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk", "dismiss claim without prejudice", ["neither party appears"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.power, "court", "set aside default or dismissal for good cause", [], [], "within 60 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s46_485 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.right, "prevailing party", "judgment for filing fees, expenses, statutory fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "judge", "prescribe terms and conditions for award payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "court", "allow defendant setoff up to claim amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.prohibition, "court", "issue attachment on small claims cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.effect, "small claims judgment", "conclusive upon parties and unappealable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.duty, "clerk", "keep record of small claims actions and judgments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.effect, "small claims judgment", "constitutes judgment of circuit court", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk", "enter judgment in circuit court register", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "small claims judgment", "may create lien and subject to ORS 18.042", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s46_488 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.prohibition, "judgment creditor", "create judgment lien if money award under $10", [], [], "", "under $10", "", [], ""⟩,
        ⟨.power, "judgment creditor", "create judgment lien only under subsection (3)", ["money award $10 to under $3,000"], [], "", "$10 to under $3,000", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "clerk", "note judgment creates lien in register", ["judgment is $3,000 or more", "satisfies ch. 18"], [], "", "$3,000 or more", "", [], ""⟩,
        ⟨.power, "judgment creditor", "create lien in other counties under ORS 18.152", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.power, "judgment creditor", "create judgment lien by paying fee and requesting notation", ["award $10 to under $3,000"], [], "before expiration of remedies", "$10 to under $3,000", "", [], ""⟩,
        ⟨.duty, "clerk", "note in register that judgment creates lien", ["fees and request received"], [], "", "", "", [], ""⟩,
        ⟨.effect, "notation in register", "creates lien described in ORS 18.150", [], [], "", "", "", [], ""⟩,
        ⟨.power, "judgment creditor", "create lien in other counties under ORS 18.152", ["notation entered in register"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s46_560 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "plaintiff", "commence action where defendants reside or found", [], ["subsections (2) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.permission, "plaintiff", "commence tort action where claim arose", [], [], "", "", "or where defendants reside", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.permission, "plaintiff", "commence contract action where obligation performed", [], [], "", "", "or where defendants reside", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s46_570 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "small claims department", "collect $57 filing fee", ["amount claimed is $2,500 or less"], [], "", "$57", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "small claims department", "collect $102 filing fee", ["amount claimed exceeds $2,500"], [], "", "$102", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s46_405, c_s46_415, c_s46_425, c_s46_441, c_s46_445, c_s46_455, c_s46_461, c_s46_465, c_s46_475, c_s46_485, c_s46_488, c_s46_560, c_s46_570]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s46_405, c_s46_415, c_s46_425, c_s46_441, c_s46_445, c_s46_455, c_s46_461, c_s46_465, c_s46_475, c_s46_485, c_s46_488, c_s46_560, c_s46_570].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T46.N0
