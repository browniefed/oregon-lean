import UsLaw.Kernel.Norm
import States.OR.Code.T2.S0

namespace States.OR.Rules.Code.T2.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T2.«s2.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T2.«s2.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T2.«s2.040»
noncomputable abbrev x3 : Sec := States.OR.Code.T2.«s2.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T2.«s2.100»
noncomputable abbrev x5 : Sec := States.OR.Code.T2.«s2.111»
noncomputable abbrev x6 : Sec := States.OR.Code.T2.«s2.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T2.«s2.130»
noncomputable abbrev x8 : Sec := States.OR.Code.T2.«s2.141»
noncomputable abbrev x9 : Sec := States.OR.Code.T2.«s2.150»
noncomputable abbrev x10 : Sec := States.OR.Code.T2.«s2.165»
noncomputable abbrev x11 : Sec := States.OR.Code.T2.«s2.510»
noncomputable abbrev x12 : Sec := States.OR.Code.T2.«s2.516»
noncomputable abbrev x13 : Sec := States.OR.Code.T2.«s2.520»
noncomputable abbrev x14 : Sec := States.OR.Code.T2.«s2.540»
noncomputable abbrev x15 : Sec := States.OR.Code.T2.«s2.550»
noncomputable abbrev x16 : Sec := States.OR.Code.T2.«s2.560»
noncomputable abbrev x17 : Sec := States.OR.Code.T2.«s2.570»
noncomputable abbrev x18 : Sec := States.OR.Code.T2.«s2.590»
noncomputable abbrev x19 : Sec := States.OR.Code.T2.«s2.700»

noncomputable def c_s2_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "Supreme Court", "consists of seven judges", [], [], "", "7 judges", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "judges of Supreme Court", "be US citizens and Oregon residents", [], [], "at least 3 years preceding selection", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "persons elected Supreme Court judges", "have been admitted to Supreme Court practice", [], [], "at time of election", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s2_040 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "Secretary of State", "designate Supreme Court positions numbered 1 to 7", [], [], "", "positions 1 to 7", "", [], ""⟩,
        ⟨.effect, "incumbent judge", "designated by same number as predecessor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "majority of Supreme Court judges", "select Chief Justice from court judges", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judges of Supreme Court", "endeavor to select qualified administrative head", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "majority of Supreme Court judges", "remove Chief Justice for inadequate performance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "term of Chief Justice", "six years from selection date", [], [], "", "6 years", "", [], ""⟩,
        ⟨.effect, "term of Chief Justice", "not interrupted by reelection as judge", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Supreme Court judges", "select judge as Chief Justice for successive terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "majority of Supreme Court judges", "select successor Chief Justice upon vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.power, "Chief Justice", "designate judge to perform temporary functions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s2_100 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "presence of majority of judges", "necessary to transact Supreme Court business", [], ["ORS 2.111", "adjourn from day to day"], "", "", "", [], ""⟩,
        ⟨.permission, "less than majority of judges", "meet and adjourn from day to day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_111 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.permission, "Supreme Court", "sit all together or in departments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "department", "consists of three to five judges", [], [], "", "3 to 5 judges", "", [], ""⟩,
        ⟨.power, "Chief Justice", "number departments, designate count, assign judges", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Chief Justice", "sit and preside in departments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Chief Justice", "designate presiding judge in each department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "majority of any department", "consist of regular Supreme Court judges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "Chief Justice", "apportion business to departments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "hear and determine causes and questions", [], ["subsection (5)"], "", "", "", [], ""⟩,
        ⟨.effect, "presence of three judges", "necessary to transact department business", [], ["in chambers by any judge"], "", "3 judges", "", [], ""⟩,
        ⟨.effect, "concurrence of three judges", "necessary to pronounce judgment", [], [], "", "3 judges", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.power, "Chief Justice or regular judges", "refer cause to be considered en banc", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Supreme Court en banc", "may include up to two pro tempore judges", [], [], "", "up to 2 judges", "", [], ""⟩,
        ⟨.effect, "concurrence of majority participating", "necessary to pronounce en banc judgment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "decision being reviewed", "affirmed if participating judges equally divided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.power, "Chief Justice", "rule on procedural motions and issue orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.permission, "judge or pro tempore judge", "participate in decision without oral argument presence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 7⟩, [], true⟩,
    ⟨⟨x5, "8/a", some 8⟩, [⟨.permission, "judge or pro tempore judge", "participate without resubmission", ["appointed or elected after cause submission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/b", some 9⟩, [⟨.permission, "judge or pro tempore judge", "participate without resubmission", ["participating in lieu of unavailable judge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/c", some 10⟩, [⟨.permission, "judge or pro tempore judge", "participate without resubmission en banc", ["not part of original department"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s2_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Supreme Court", "make and enforce rules for court business", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_130 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Supreme Court", "make rules governing original jurisdiction causes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_141 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "Supreme Court and Appeals judges", "cause decisions to be prepared and delivered", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "file decision copy and distribute other copies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_150 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Supreme Court", "arrange publication of reports and legal materials", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "direct additional material in physical copies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.power, "Supreme Court", "print physical copies via Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.power, "Supreme Court", "print physical copies via private printer contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 5⟩, [⟨.power, "Supreme Court", "distribute physical copies via State Court Administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 6⟩, [⟨.power, "Supreme Court", "distribute physical copies via private distributor contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 7⟩, [⟨.duty, "Supreme Court", "distribute physical copies free or by sale", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "determine sale prices; deposit sales moneys", [], ["contrary contract under subsection (3)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/a", some 9⟩, [⟨.duty, "Supreme Court", "maintain copy at State Law Library", [], [], "", "at least 1 copy", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/b", some 10⟩, [⟨.duty, "Supreme Court", "provide free copy to accredited law schools", [], [], "", "at least 1 copy", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 11⟩, [⟨.power, "Supreme Court", "make court decisions available in electronic format", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Supreme Court", "provide electronic publications free or for charge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "pay electronic sales moneys to Court Publications Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11]⟩

noncomputable def c_s2_165 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.appropriation, "General Fund", "establishes Court Publications Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Supreme Court", "moneys continuously appropriated for publications expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Chief Justice or State Court Administrator", "approve disbursements from account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_510 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.establishment, "judicial branch of state government", "creates Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_516 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "Court of Appeals", "exclusive jurisdiction of all appeals", [], ["Supreme Court original jurisdiction", "ORS 19.405", "ORS 138.255"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_520 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.right, "aggrieved party", "petition Supreme Court for review of decision", [], [], "within 35 days after decision", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_540 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "Court of Appeals", "consists of 13 judges", [], [], "", "13 judges", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Court of Appeals judge", "be county elector and admitted to practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "judge of Court of Appeals", "holds office for six-year term", [], [], "", "6 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s2_550 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "Chief Judge of Court of Appeals", "judge of court appointed under ORS 1.003", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "Chief Judge", "designate temporary acting Chief Judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Chief Judge", "make rules, issue orders and supervise court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s2_560 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Court of Appeals", "sit primarily in Salem", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Court of Appeals", "sit in other designated locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "Court of Appeals", "make and enforce rules for court business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "Court of Appeals", "establish appellate settlement program and adopt rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.duty, "Court of Appeals", "establish fees for settlement program services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s2_570 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.permission, "judges of Court of Appeals", "sit together or in departments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.effect, "department", "consists of three judges", [], ["paragraph (b)"], "", "3 judges", "", [], ""⟩,
        ⟨.power, "Chief Judge", "number departments, designate count, assign judges", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Chief Judge", "sit and preside in departments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Chief Judge", "designate presiding judge in each department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.power, "Chief Judge", "order department of two judges", [], ["third judge needed to break tie"], "", "2 judges", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.duty, "majority of any department", "consist of regular Court of Appeals judges", [], ["insufficient available judges"], "", "", "", [], ""⟩,
        ⟨.power, "Supreme Court", "appoint pro tempore Court of Appeals judges", ["reduced available judges"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 5⟩, [⟨.duty, "Chief Judge", "apportion court business between departments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "hear and determine causes and questions", [], ["subsection (5)"], "", "", "", [], ""⟩,
        ⟨.effect, "presence of two judges", "necessary to transact department business", [], ["in chambers by any judge"], "", "2 judges", "", [], ""⟩,
        ⟨.effect, "concurrence of two judges", "necessary to pronounce judgment", [], [], "", "2 judges", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 6⟩, [⟨.power, "Chief Judge or regular judges", "refer cause to be considered en banc", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Court of Appeals en banc", "may include up to two pro tempore judges", [], [], "", "up to 2 judges", "", [], ""⟩,
        ⟨.effect, "concurrence of majority participating", "necessary to pronounce judgment en banc", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment appealed from", "affirmed if participating judges equally divided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 7⟩, [⟨.power, "Chief Judge", "rule on procedural motions and issue orders", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Chief Judge", "delegate procedural motion authority to appellate commissioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 8⟩, [⟨.permission, "judge or pro tempore judge", "participate in decision without oral argument presence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 9⟩, [], true⟩,
    ⟨⟨x17, "8/a", some 10⟩, [⟨.permission, "judge or pro tempore judge", "participate without resubmission", ["appointed or elected after cause submission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8/b", some 11⟩, [⟨.permission, "judge or pro tempore judge", "participate without resubmission", ["participating in lieu of unavailable judge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8/c", some 12⟩, [⟨.permission, "judge or pro tempore judge", "participate without resubmission en banc", ["not part of original department"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s2_590 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "state", "pay necessary hotel and travel expenses", [], [], "", "", "court or official function away from capital", [], ""⟩,
        ⟨.procedure, "judge of Court of Appeals", "certify truth of itemized expense statement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2_700 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.exemption, "appellate settlement program facilitators", "civil liability for facilitation acts or omissions", [], ["bad faith, malicious intent, willful wanton disregard"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s2_010, c_s2_020, c_s2_040, c_s2_045, c_s2_100, c_s2_111, c_s2_120, c_s2_130, c_s2_141, c_s2_150, c_s2_165, c_s2_510, c_s2_516, c_s2_520, c_s2_540, c_s2_550, c_s2_560, c_s2_570, c_s2_590, c_s2_700]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s2_010, c_s2_020, c_s2_040, c_s2_045, c_s2_100, c_s2_111, c_s2_120, c_s2_130, c_s2_141, c_s2_150, c_s2_165, c_s2_510, c_s2_516, c_s2_520, c_s2_540, c_s2_550, c_s2_560, c_s2_570, c_s2_590, c_s2_700].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T2.N0
