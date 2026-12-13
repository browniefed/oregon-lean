import UsLaw.Kernel.Norm
import States.OR.Code.T475A.S0

namespace States.OR.Rules.Code.T475A.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T475A.«s475A.678»
noncomputable abbrev x1 : Sec := States.OR.Code.T475A.«s475A.682»
noncomputable abbrev x2 : Sec := States.OR.Code.T475A.«s475A.686»
noncomputable abbrev x3 : Sec := States.OR.Code.T475A.«s475A.690»
noncomputable abbrev x4 : Sec := States.OR.Code.T475A.«s475A.694»
noncomputable abbrev x5 : Sec := States.OR.Code.T475A.«s475A.698»
noncomputable abbrev x6 : Sec := States.OR.Code.T475A.«s475A.702»
noncomputable abbrev x7 : Sec := States.OR.Code.T475A.«s475A.706»
noncomputable abbrev x8 : Sec := States.OR.Code.T475A.«s475A.710»
noncomputable abbrev x9 : Sec := States.OR.Code.T475A.«s475A.714»
noncomputable abbrev x10 : Sec := States.OR.Code.T475A.«s475A.718»
noncomputable abbrev x11 : Sec := States.OR.Code.T475A.«s475A.722»

noncomputable def c_s475A_678 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "psilocybin service center operator", "keep receipts and records in required form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "psilocybin service center operator", "preserve records for five years or product retention", [], [], "five years or product retention", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "order operator not to destroy records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "preserve reports and returns at least five years", [], [], "at least five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "Department of Revenue", "examine books, papers, records and equipment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475A_682 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "Department of Revenue", "subpoena books, papers, accounts, and testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "Department of Revenue", "apply for court order compelling compliance", ["person fails to comply with subpoena"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order compliance or justification within 10 days", [], [], "within 10 days after service", "", "", [], ""⟩,
        ⟨.penalty, "person violating order", "contempt of court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475A_686 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "Department of Revenue", "disclose tax information to Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "Oregon Health Authority", "disclose information to Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475A_690 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.right, "aggrieved person", "appeal Department determination to Tax Court", [], ["otherwise provided"], "within 90 days after act", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475A_694 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "psilocybin service center operator", "return excess tax to client", ["upon written notification"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.procedure, "written notification", "must contain info validating claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.right, "client", "appeal to Department for refund", ["operator fails to return within 60 days"], [], "within 60 days of notification", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.power, "Department of Revenue", "issue notice of deficiency to operator", ["excess tax returned by Department"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s475A_698 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.right, "psilocybin service center operator", "retain two percent of collected taxes", [], [], "", "2 percent", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475A_702 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Department of Revenue", "administer and enforce ORS 475A psilocybin taxes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "establish rules and procedures for enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "enter into agreement with Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s475A_706 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "ORS chapters 305 and 314", "apply to psilocybin taxes, penalties, interest", [], ["otherwise provided"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475A_710 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.establishment, "state", "Oregon Psilocybin Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.appropriation, "Oregon Psilocybin Account", "consists of moneys transferred under 475A.714", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 3⟩, [⟨.duty, "Department of Revenue", "certify quarterly available Psilocybin Account moneys", [], [], "quarterly", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 4⟩, [⟨.duty, "Department of Revenue", "transfer Psilocybin Account moneys to Fund", [], [], "quarterly", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def c_s475A_714 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Department of Revenue", "deposit received moneys into suspense account", [], [], "", "", "ORS 475A.658 to 475A.714", [], ""⟩,
        ⟨.power, "Department of Revenue", "pay administrative and enforcement expenses", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Revenue", "continuously appropriated for administrative and enforcement expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Department of Revenue", "credit remaining balance to Psilocybin Account", [], [], "after expenses and refunds paid", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475A_718 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "governing body of city/county", "adopt ordinances prohibiting or allowing psilocybin entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.permission, "governing body of city/county", "prohibit or allow licensed manufacturers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.permission, "governing body of city/county", "prohibit or allow licensed service centers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.permission, "governing body of city/county", "prohibit or allow combination of entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 4⟩, [⟨.duty, "governing body of city/county", "submit ordinance measure to electors", ["ordinance adopted under section"], [], "next statewide general election", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [⟨.duty, "governing body of city/county", "provide ordinance text to Authority", ["ordinance adopted under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 6⟩, [⟨.duty, "Oregon Health Authority", "discontinue licensing affected premises", ["notice of prohibition received"], [], "until next statewide general election", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 7⟩, [⟨.duty, "Oregon Health Authority", "begin licensing premises approved by electors", ["allowance approved at election"], [], "first business day of following January", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 8⟩, [⟨.prohibition, "city or county", "impose tax or fee on psilocybin", ["ordinance prohibits psilocybin entities"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s475A_722 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "ORS 475A.210 to 475A.722", "unconstitutional provisions are severable", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s475A_678, c_s475A_682, c_s475A_686, c_s475A_690, c_s475A_694, c_s475A_698, c_s475A_702, c_s475A_706, c_s475A_710, c_s475A_714, c_s475A_718, c_s475A_722]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s475A_678, c_s475A_682, c_s475A_686, c_s475A_690, c_s475A_694, c_s475A_698, c_s475A_702, c_s475A_706, c_s475A_710, c_s475A_714, c_s475A_718, c_s475A_722].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T475A.N1
