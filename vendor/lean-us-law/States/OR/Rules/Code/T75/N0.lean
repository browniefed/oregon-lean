import UsLaw.Kernel.Norm
import States.OR.Code.T75.S0

namespace States.OR.Rules.Code.T75.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T75.«s75.1010»
noncomputable abbrev x1 : Sec := States.OR.Code.T75.«s75.1020»
noncomputable abbrev x2 : Sec := States.OR.Code.T75.«s75.1030»
noncomputable abbrev x3 : Sec := States.OR.Code.T75.«s75.1040»
noncomputable abbrev x4 : Sec := States.OR.Code.T75.«s75.1050»
noncomputable abbrev x5 : Sec := States.OR.Code.T75.«s75.1060»
noncomputable abbrev x6 : Sec := States.OR.Code.T75.«s75.1070»
noncomputable abbrev x7 : Sec := States.OR.Code.T75.«s75.1080»
noncomputable abbrev x8 : Sec := States.OR.Code.T75.«s75.1090»
noncomputable abbrev x9 : Sec := States.OR.Code.T75.«s75.1100»
noncomputable abbrev x10 : Sec := States.OR.Code.T75.«s75.1110»
noncomputable abbrev x11 : Sec := States.OR.Code.T75.«s75.1120»
noncomputable abbrev x12 : Sec := States.OR.Code.T75.«s75.1130»
noncomputable abbrev x13 : Sec := States.OR.Code.T75.«s75.1140»
noncomputable abbrev x14 : Sec := States.OR.Code.T75.«s75.1150»
noncomputable abbrev x15 : Sec := States.OR.Code.T75.«s75.1160»
noncomputable abbrev x16 : Sec := States.OR.Code.T75.«s75.1170»
noncomputable abbrev x17 : Sec := States.OR.Code.T75.«s75.1180»

noncomputable def c_s75_1010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "Uniform Commercial Code–Letters of Credit", "ORS chapter 75", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s75_1020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.definition, "Adviser", "person notifying beneficiary letter of credit issued or amended", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.definition, "Applicant", "person at whose request letter of credit issues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.definition, "Beneficiary", "person entitled to honor of complying presentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.definition, "Confirmer", "nominated person undertaking to honor presentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.definition, "Dishonor", "failure timely to honor or take required interim action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x1, "1/f/A", some 7⟩, [⟨.definition, "Document", "record presented in permitted medium examined for compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f/B", some 8⟩, [⟨.prohibition, "document", "be oral", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/g", some 9⟩, [⟨.definition, "Good faith", "honesty in fact in conduct of transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/h", some 10⟩, [], true⟩,
    ⟨⟨x1, "1/h/A", some 11⟩, [⟨.definition, "Honor", "performance of issuer's undertaking occurring upon payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/h/B", some 12⟩, [⟨.definition, "Honor", "honor occurring upon acceptance and payment at maturity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/h/C", some 13⟩, [⟨.definition, "Honor", "honor occurring upon incurring and performing deferred obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/i", some 14⟩, [⟨.definition, "Issuer", "bank or person issuing letter of credit", [], ["individual engaging for personal purposes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/j", some 15⟩, [⟨.definition, "Letter of credit", "definite undertaking under ORS 75.1040 to honor presentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/k", some 16⟩, [], true⟩,
    ⟨⟨x1, "1/k/A", some 17⟩, [⟨.definition, "Nominated person", "person designated by issuer to give value under credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/k/B", some 18⟩, [⟨.definition, "Nominated person", "person issuer undertakes to reimburse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/L", some 19⟩, [⟨.definition, "Presentation", "delivery of document to issuer or nominated person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/m", some 20⟩, [⟨.definition, "Presenter", "person making presentation for beneficiary or nominated person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/n", some 21⟩, [⟨.definition, "Record", "information on tangible medium or retrievable electronic medium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/o", some 22⟩, [⟨.definition, "Successor of a beneficiary", "person succeeding to beneficiary's rights by operation of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 23⟩, [⟨.other, "other definitions", "defined in ORS 73.0409, 73.0303 and 74.2110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 24⟩, [⟨.other, "general definitions and principles", "governed by ORS chapter 71", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s75_1030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "this chapter", "applies to letters of credit and arising rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "rule in this chapter", "does not alone imply application to unspecified situations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "parties", "vary effect of chapter by agreement or undertaking", [], ["subsections (1), (3), (4)", "specified sections"], "", "", "", [], ""⟩,
        ⟨.prohibition, "term excusing liability or remedies", "vary obligations prescribed by this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "issuer's rights and obligations", "independent of underlying contract or arrangement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s75_1040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.permission, "letter of credit or related action", "be issued in signed record form", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s75_1050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.exemption, "issuance, amendment, transfer or cancellation", "no consideration required", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s75_1060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "letter of credit", "issued and enforceable when sent or transmitted", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "letter of credit", "revocable only if it so provides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "rights and obligations", "unaffected by amendment or cancellation without consent", [], ["credit provides revocable or amendable without consent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "letter of credit without duration", "expires one year after stated or actual issuance", [], [], "", "1 year", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.effect, "perpetual letter of credit", "expires five years after stated or actual issuance", [], [], "", "5 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s75_1070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "confirmer", "directly obligated with rights and obligations of issuer", [], [], "", "", "", [], ""⟩,
        ⟨.right, "confirmer", "rights and obligations against issuer as applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.exemption, "nominated person not a confirmer", "not obligated to honor or give value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "person requested to advise", "decline to act as an adviser", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "adviser not a confirmer", "not obligated to honor or give value", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "adviser", "advise terms accurately and check apparent authenticity", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "letter of credit or confirmation", "enforceable as issued even if advice inaccurate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.effect, "person notifying transferee beneficiary", "has rights and obligations of an adviser", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person notifying transferee beneficiary", "notify transferee using permitted different terms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s75_1080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "issuer", "honor strictly complying presentation", [], ["ORS 75.1090"], "", "", "", [], ""⟩,
        ⟨.duty, "issuer", "dishonor noncomplying presentation", [], ["ORS 75.1130", "agreement with applicant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.procedure, "issuer", "honor presentation", [], [], "reasonable time up to 7 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.procedure, "issuer", "accept draft or incur deferred obligation", [], [], "reasonable time up to 7 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.procedure, "issuer", "give notice of discrepancies to presenter", [], [], "reasonable time up to 7 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 6⟩, [⟨.effect, "issuer", "precluded from asserting discrepancy absent timely notice", [], ["subsection (4) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 7⟩, [⟨.effect, "issuer", "precluded from asserting discrepancy omitted from notice", [], ["subsection (4) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 8⟩, [⟨.effect, "failure to give notice", "does not preclude asserting fraud, forgery, or expiration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 9⟩, [⟨.duty, "issuer", "observe standard practice of financial institutions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "determine observance of standard practice; offer evidence opportunity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 10⟩, [], true⟩,
    ⟨⟨x7, "6/a", some 11⟩, [⟨.exemption, "issuer", "not responsible for underlying contract performance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/b", some 12⟩, [⟨.exemption, "issuer", "not responsible for acts or omissions of another", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/c", some 13⟩, [⟨.exemption, "issuer", "not responsible for trade usage outside standard practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 14⟩, [⟨.duty, "issuer", "disregard nondocumentary conditions in letter of credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 15⟩, [⟨.duty, "issuer dishonoring presentation", "return documents or hold at presenter's disposal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 16⟩, [], true⟩,
    ⟨⟨x7, "9/a", some 17⟩, [⟨.right, "issuer honoring presentation", "reimbursement by applicant in immediately available funds", [], [], "not later than payment date", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/b", some 18⟩, [⟨.effect, "issuer honoring presentation", "takes documents free of beneficiary or presenter claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/c", some 19⟩, [⟨.prohibition, "issuer honoring presentation", "assert right of recourse on draft under statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/d", some 20⟩, [⟨.prohibition, "issuer honoring presentation", "restitution of value paid by mistake for discrepancies", [], ["ORS 75.1100 and 75.1170"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/e", some 21⟩, [⟨.effect, "issuer honoring presentation", "discharged to extent of performance", [], ["honored presentation with forged beneficiary signature"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s75_1090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/a/A", some 2⟩, [⟨.duty, "issuer", "honor presentation demanding honor by good-faith nominated person", ["forgery or fraud", "face strictly complies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a/B", some 3⟩, [⟨.duty, "issuer", "honor presentation demanding honor by good-faith confirmer", ["forgery or fraud", "face strictly complies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a/C", some 4⟩, [⟨.duty, "issuer", "honor presentation demanding honor by holder in due course", ["forgery or fraud", "face strictly complies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a/D", some 5⟩, [⟨.duty, "issuer", "honor presentation demanding honor by good-faith assignee", ["forgery or fraud", "face strictly complies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 6⟩, [⟨.permission, "issuer", "honor or dishonor presentation in good faith", ["forgery or fraud", "subsection (1)(a) inapplicable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 7⟩, [⟨.power, "court of competent jurisdiction", "enjoin issuer from honoring presentation", ["all conditions in (2)(a) through (2)(d) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x8, "2/b", some 9⟩, [], true⟩,
    ⟨⟨x8, "2/c", some 10⟩, [], true⟩,
    ⟨⟨x8, "2/d", some 11⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s75_1100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "beneficiary", "warrant absence of fraud or forgery", ["presentation honored"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "beneficiary", "warrant drawing violates no underlying agreement", ["presentation honored"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.effect, "warranties in subsection (1)", "in addition to warranties under other chapters", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s75_1110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.right, "beneficiary, successor, or nominated person", "recover dishonored amount or obtain specific performance", ["wrongful dishonor or repudiation"], [], "", "", "", [], ""⟩,
        ⟨.right, "claimant", "recover incidental but not consequential damages", ["wrongful dishonor or repudiation"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "claimant", "not obligated to avoid damages", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "claimant's recovery", "reduced by damages avoided", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "issuer", "prove amount of damages avoided", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "claimant", "need not present document in repudiation case", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.right, "applicant", "recover damages including incidental damages less savings", ["wrongful dishonor or improper honor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.right, "person owed obligation", "recover damages including incidental damages less savings", ["breach by adviser, nominated person, or issuer"], [], "", "", "", [], ""⟩,
        ⟨.effect, "confirmer", "liable to extent of confirmation as issuer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 5⟩, [⟨.duty, "liable issuer, person, or adviser", "pay interest from date of wrongful dishonor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 6⟩, [⟨.right, "prevailing party", "award of reasonable attorney fees and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 7⟩, [⟨.permission, "parties", "liquidate damages by agreement in reasonable amount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6, some 7]⟩

noncomputable def c_s75_1120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.prohibition, "beneficiary", "transfer draw rights under letter of credit", [], ["letter of credit provides transferable", "ORS 75.1130"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.permission, "issuer", "refuse transfer violating applicable law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.permission, "issuer", "refuse transfer failing to comply with requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s75_1130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "successor of a beneficiary", "act in beneficiary's name without disclosing status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "successor of a beneficiary", "act in own name as disclosed successor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "issuer", "recognize disclosed successor as beneficiary", [], ["subsection (5) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.exemption, "issuer", "not obliged to determine successor status or authenticity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.effect, "honor of purported successor's presentation", "has consequences specified in ORS 75.1080 (9)", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unauthorized signature of successor or beneficiary", "deemed forged document under ORS 75.1090", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 6⟩, [⟨.permission, "unprotected issuer, confirmer, or person", "decline to recognize presentation by disclosed successor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 7⟩, [⟨.right, "beneficiary with changed name", "same rights and obligations as successor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7]⟩

noncomputable def c_s75_1140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "proceeds of a letter of credit", "value paid or delivered upon honor of credit", [], ["drawing rights or presented documents"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "beneficiary", "assign right to proceeds before or after presentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.exemption, "issuer or nominated person", "need not recognize assignment until consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.duty, "issuer or nominated person", "not unreasonably withhold consent to proceeds assignment", ["assignee exhibits credit", "presentation conditioned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.effect, "rights of transferee or nominated person", "independent of and superior to assignee's rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.effect, "rights between assignee and third persons", "not affected by section or proceeds payment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "security interests in beneficiary's proceeds", "governed by ORS chapter 79A or other law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s75_1150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "party enforcing chapter right or obligation", "commence action within limitations period", [], [], "later of 1 yr expiration or accrual", "", "", [], ""⟩,
        ⟨.effect, "cause of action", "accrues when breach occurs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s75_1160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "liability of issuer, nominated person, adviser", "governed by chosen jurisdiction's law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "chosen jurisdiction", "need not relate to transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.effect, "liability of issuer, nominated person, adviser", "governed by law of person's location", [], ["subsection (1) applies"], "", "", "", [], ""⟩,
        ⟨.effect, "person's location", "address indicated in person's undertaking", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "person's location", "address from which undertaking was issued", ["more than one address indicated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.effect, "branches of bank", "considered separate juridical entities", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bank", "located where relevant branch located", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.effect, "branch of bank", "located at address in undertaking", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "branch of bank", "located at address where issued", ["more than one address indicated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 6⟩, [⟨.effect, "liability of issuer, nominated person, adviser", "governed by incorporated custom or practice", [], ["ORS 75.1160 (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 7⟩, [⟨.effect, "rules of custom or practice", "govern over conflicting chapter provisions", [], ["conflict with ORS 75.1030 (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b/A", some 8⟩, [], true⟩,
    ⟨⟨x15, "3/b/B", some 11⟩, [], true⟩,
    ⟨⟨x15, "3/b/C", some 12⟩, [], true⟩,
    ⟨⟨x15, "4", some 13⟩, [⟨.effect, "ORS chapter 75", "governs over conflicting chapters 73, 74, 74A, 79A", ["conflict arises"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 14⟩, [⟨.permission, "parties", "choose forum as under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 6, some 7, some 8, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s75_1170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "issuer honoring presentation", "subrogated to beneficiary and applicant rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "applicant reimbursing issuer", "subrogated to issuer rights against others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.effect, "nominated person paying or giving value", "subrogated to issuer rights against applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.effect, "nominated person paying or giving value", "subrogated to beneficiary rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 5⟩, [⟨.effect, "nominated person paying or giving value", "subrogated to applicant rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 6⟩, [⟨.effect, "subrogation rights under subsections (1)-(3)", "do not arise until payment or value", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "issuer, nominated person, applicant", "derive rights forming claim before arising", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s75_1180 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.right, "issuer or nominated person", "security interest in presented document", ["honors or gives value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "security interest", "continues and subject to ORS chapter 79A", [], ["reimbursed or recovered value"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.exemption, "security interest", "security agreement not necessary for enforceability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.effect, "security interest", "perfected", ["medium other than tangible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.effect, "security interest", "perfected with priority over conflicting interests", ["tangible non-certificated", "debtor lacks possession"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s75_1010, c_s75_1020, c_s75_1030, c_s75_1040, c_s75_1050, c_s75_1060, c_s75_1070, c_s75_1080, c_s75_1090, c_s75_1100, c_s75_1110, c_s75_1120, c_s75_1130, c_s75_1140, c_s75_1150, c_s75_1160, c_s75_1170, c_s75_1180]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s75_1010, c_s75_1020, c_s75_1030, c_s75_1040, c_s75_1050, c_s75_1060, c_s75_1070, c_s75_1080, c_s75_1090, c_s75_1100, c_s75_1110, c_s75_1120, c_s75_1130, c_s75_1140, c_s75_1150, c_s75_1160, c_s75_1170, c_s75_1180].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T75.N0
