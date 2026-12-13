import UsLaw.Kernel.Norm
import States.OR.Code.T108.S0

namespace States.OR.Rules.Code.T108.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T108.«s108.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T108.«s108.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T108.«s108.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T108.«s108.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T108.«s108.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T108.«s108.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T108.«s108.050»
noncomputable abbrev x7 : Sec := States.OR.Code.T108.«s108.060»
noncomputable abbrev x8 : Sec := States.OR.Code.T108.«s108.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T108.«s108.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T108.«s108.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T108.«s108.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T108.«s108.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T108.«s108.510»
noncomputable abbrev x14 : Sec := States.OR.Code.T108.«s108.515»
noncomputable abbrev x15 : Sec := States.OR.Code.T108.«s108.520»
noncomputable abbrev x16 : Sec := States.OR.Code.T108.«s108.530»
noncomputable abbrev x17 : Sec := States.OR.Code.T108.«s108.540»
noncomputable abbrev x18 : Sec := States.OR.Code.T108.«s108.550»
noncomputable abbrev x19 : Sec := States.OR.Code.T108.«s108.700»
noncomputable abbrev x20 : Sec := States.OR.Code.T108.«s108.705»
noncomputable abbrev x21 : Sec := States.OR.Code.T108.«s108.710»
noncomputable abbrev x22 : Sec := States.OR.Code.T108.«s108.715»
noncomputable abbrev x23 : Sec := States.OR.Code.T108.«s108.720»
noncomputable abbrev x24 : Sec := States.OR.Code.T108.«s108.725»
noncomputable abbrev x25 : Sec := States.OR.Code.T108.«s108.730»
noncomputable abbrev x26 : Sec := States.OR.Code.T108.«s108.735»
noncomputable abbrev x27 : Sec := States.OR.Code.T108.«s108.740»

noncomputable def c_s108_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "laws imposing spousal civil disabilities", "repealed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.right, "spouse", "equal civil rights and consortium claim", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s108_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.right, "each married person", "establish and maintain separate domicile", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "minor domicile", "follows parents' domicile", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "minor domicile", "follows residence parent", ["parents establish separate domiciles"], [], "", "", "", [], ""⟩,
        ⟨.effect, "minor domicile", "follows legal custody parent", ["legal separation, annulment or dissolution"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s108_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.exemption, "spouse", "not liable for premarital debts of other", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "spouse", "not liable for other's separate debts", [], ["ORS 108.040"], "", "", "", [], ""⟩,
        ⟨.exemption, "rent or property income", "not liable for separate spouse debts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "civil injuries by married spouse", "damages recoverable from that spouse only", [], ["jointly responsible if marriage absent"], "", "", "", [], ""⟩,
        ⟨.exemption, "other spouse", "not responsible for spouse's civil injuries", [], ["jointly responsible if marriage absent"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [⟨.effect, "family expenses and child education", "chargeable upon property of both spouses", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "creditor", "sue parent spouses jointly or separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/b/A", some 3⟩, [⟨.definition, "expenses of the family", "expenses incurred for benefit of family member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b/B", some 4⟩, [⟨.definition, "family", "spouses in marriage and minor children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 5⟩, [⟨.exemption, "spouse", "not responsible for other spouse's debts", ["debts contracted after separation"], ["maintenance support education of minor children"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.effect, "spouses", "considered separated", ["living separately without intention to reconcile"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 7⟩, [⟨.power, "court", "consider subsequent reconciliation regarding separation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 8⟩, [⟨.power, "court", "consider number of separations and reconciliations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 9⟩, [⟨.power, "court", "consider length of time living apart", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d", some 10⟩, [⟨.power, "court", "consider whether spouses intend to reconcile", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/e", some 11⟩, [⟨.power, "court", "consider petition for separation or dissolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 12⟩, [⟨.procedure, "claimant", "commence action within statutory limitation period", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s108_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "family expenses and child education", "chargeable upon property of both spouses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "stepchild support obligation", "ceases upon judgment of dissolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.definition, "stepchild", "under 18 or school child under ORS 107.108", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "parental legal child support duty", "not affected by subsection 1", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s108_050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.exemption, "spouse's property and pecuniary rights", "not subject to other spouse's debts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_060 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "nonowner spouse", "no contractual or liability-incurring interest", [], ["ORS 108.040"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.right, "property owner spouse", "maintain action for possession and control", [], [], "", "", "against other spouse holding possession", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "spousal conveyance transfer or lien", "valid as between other persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "spousal conveyance of undivided half", "spouses hold real property by entirety", ["words indicate intent to create entirety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.effect, "conveyance of entirety interest", "valid and dissolves estate by entirety", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "prior executed entirety dissolution deeds", "valid", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s108_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "spouse", "designate other spouse attorney in fact", [], [], "", "", "", [], ""⟩,
        ⟨.power, "spouse", "revoke attorney in fact designation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "married person", "apply for support order against spouse", [], [], "", "", "circuit court", [], ""⟩,
        ⟨.duty, "circuit court", "direct spouse show cause against order", ["satisfied just cause exists"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 107.108", "applies to child attending school order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.definition, "child attending school", "meaning given in ORS 107.108", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 3⟩, [⟨.duty, "petitioner", "state pending support proceedings in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 4⟩, [⟨.duty, "petitioner", "state existing support orders in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.duty, "petitioner", "include support proceeding and order certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 6⟩, [⟨.effect, "ORS 108.110", "applies equally regardless of applying spouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 7⟩, [⟨.effect, "obligee under ORS 110.503", "party to support proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s108_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "court", "make order granting or denying support", [], [], "after hearing support petition", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "court", "compel witnesses and testimony", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "make equitable judgment or orders", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "punish violations as contempts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.effect, "support judgment or order", "final as to accrued installments", [], [], "before motion to modify served", "", "", [], ""⟩,
        ⟨.prohibition, "court", "modify money accrued before motion served", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "allow credit against child support arrearages", ["obligor has physical custody"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s108_510 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "electing spouses", "revoke Community Property Law election", [], [], "", "", "Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "spouses", "present revocation instrument and $15 fee", [], [], "", "$15 fee", "Secretary of State", [], ""⟩,
        ⟨.duty, "Secretary of State", "file, index and transmit certificate", [], [], "upon presentation", "", "", [], ""⟩,
        ⟨.duty, "county recording officer", "file and index transmitted certificate", [], [], "upon receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "public notice of revocation", "exists upon compliance with subsection 2", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.effect, "filing of revocation", "restores title to community property status", [], [], "", "", "", [], ""⟩,
        ⟨.right, "revoking spouses", "execute and record conveyances restoring titles", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s108_515 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.appropriation, "Secretary of State", "pay ORS 108.510 moneys into General Fund", [], [], "", "", "State Treasury", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.appropriation, "General Fund", "receives Community Property Revocations Account balance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s108_520 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "prior acquired rights", "unimpaired by ORS 108.530 to 108.550", [], ["ORS 108.530 and 108.540"], "acquired prior to April 11, 1949", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_530 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "spouses", "convert community property by written agreement", ["acquired between 1947 and 1949"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "spouses", "describe, execute, acknowledge and record agreement", ["agreement affects real property"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_540 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "separate property under prior law", "subject to will and descent", ["death after April 11, 1951"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_550 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.right, "third person", "rely upon spouse's right to property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_700 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.other, "ORS 108.700 to 108.740", "definitions apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.definition, "premarital agreement", "prospective spouses' agreement effective upon marriage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.definition, "property", "interest in real or personal property", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s108_705 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "parties", "premarital agreement in writing and signed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "premarital agreement", "enforceable without consideration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_710 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.power, "parties", "contract regarding property rights and obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.power, "parties", "contract regarding managing and controlling property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.power, "parties", "contract regarding property disposition upon events", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.power, "parties", "contract regarding modifying or eliminating spousal support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 5⟩, [⟨.power, "parties", "contract regarding making will or trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/f", some 6⟩, [⟨.power, "parties", "contract regarding life insurance death benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g", some 7⟩, [⟨.power, "parties", "contract regarding choice of governing law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/h", some 8⟩, [⟨.power, "parties", "contract regarding any other lawful matter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 9⟩, [⟨.prohibition, "parties", "adversely affect child support by agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s108_715 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "premarital agreement", "effective upon marriage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_720 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.procedure, "parties", "amend or revoke agreement by signed writing", [], [], "after marriage", "", "", [], ""⟩,
        ⟨.effect, "amended agreement or revocation", "enforceable without consideration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_725 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.effect, "premarital agreement", "unenforceable", ["execution involuntary or unconscionable when executed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x24, "1/b/A", some 3⟩, [⟨.effect, "premarital agreement", "unconscionable", ["fair reasonable disclosure not provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b/B", some 4⟩, [⟨.effect, "premarital agreement", "unconscionable", ["disclosure rights not voluntarily waived"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b/C", some 5⟩, [⟨.effect, "premarital agreement", "unconscionable", ["party lacked adequate knowledge of finances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 6⟩, [⟨.power, "court", "require spousal support despite agreement", ["party eligible for public assistance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 7⟩, [⟨.power, "court", "decide premarital agreement unconscionability as law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s108_730 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "premarital agreement", "enforceable only to avoid inequitable result", ["marriage determined void"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_735 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "statute of limitations", "tolled during marriage of parties", [], [], "", "", "", [], ""⟩,
        ⟨.right, "either party", "raise equitable defenses including laches", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s108_740 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "ORS 108.700 to 108.740", "Uniform Premarital Agreement Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.purpose, "ORS 108.700 to 108.740", "make uniform law among enacting states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.effect, "invalid provision of Act", "severable from other provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s108_010, c_s108_015, c_s108_020, c_s108_030, c_s108_040, c_s108_045, c_s108_050, c_s108_060, c_s108_080, c_s108_090, c_s108_100, c_s108_110, c_s108_120, c_s108_510, c_s108_515, c_s108_520, c_s108_530, c_s108_540, c_s108_550, c_s108_700, c_s108_705, c_s108_710, c_s108_715, c_s108_720, c_s108_725, c_s108_730, c_s108_735, c_s108_740]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s108_010, c_s108_015, c_s108_020, c_s108_030, c_s108_040, c_s108_045, c_s108_050, c_s108_060, c_s108_080, c_s108_090, c_s108_100, c_s108_110, c_s108_120, c_s108_510, c_s108_515, c_s108_520, c_s108_530, c_s108_540, c_s108_550, c_s108_700, c_s108_705, c_s108_710, c_s108_715, c_s108_720, c_s108_725, c_s108_730, c_s108_735, c_s108_740].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T108.N0
