import UsLaw.Kernel.Norm
import States.OR.Code.T25.S0

namespace States.OR.Rules.Code.T25.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T25.«s25.762»
noncomputable abbrev x1 : Sec := States.OR.Code.T25.«s25.765»
noncomputable abbrev x2 : Sec := States.OR.Code.T25.«s25.768»
noncomputable abbrev x3 : Sec := States.OR.Code.T25.«s25.771»
noncomputable abbrev x4 : Sec := States.OR.Code.T25.«s25.774»
noncomputable abbrev x5 : Sec := States.OR.Code.T25.«s25.777»
noncomputable abbrev x6 : Sec := States.OR.Code.T25.«s25.780»
noncomputable abbrev x7 : Sec := States.OR.Code.T25.«s25.783»
noncomputable abbrev x8 : Sec := States.OR.Code.T25.«s25.785»
noncomputable abbrev x9 : Sec := States.OR.Code.T25.«s25.790»
noncomputable abbrev x10 : Sec := States.OR.Code.T25.«s25.792»
noncomputable abbrev x11 : Sec := States.OR.Code.T25.«s25.793»
noncomputable abbrev x12 : Sec := States.OR.Code.T25.«s25.794»
noncomputable abbrev x13 : Sec := States.OR.Code.T25.«s25.990»

noncomputable def c_s25_762 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "administrator and obligor", "enter into agreement upon timely contact", [], [], "within 30 days of notice", "", "", [], ""⟩,
        ⟨.duty, "administrator", "advise entity to suspend license forthwith", ["no contest, no agreement, or default"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.exemption, "issuing entity", "no further administrative review required", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s25_765 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "administrator", "provide opportunity to contest suspension", ["contact within 30 days of notice"], [], "", "", "", [], ""⟩,
        ⟨.duty, "administrator", "determine whether suspension should occur in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.right, "obligor", "object to determination within 30 days", [], [], "within 30 days of determination", "", "", [], ""⟩,
        ⟨.duty, "administrative law judge", "conduct hearing on objection", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "suspension", "stayed pending administrative law judge decision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "administrator", "notify issuing entity to suspend license forthwith", ["order supports suspension"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.exemption, "issuing entity", "no further administrative review required", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s25_768 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "administrative law judge order", "final and subject to judicial review", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "license suspension", "not stayed pending judicial review", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s25_771 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "suspension determination for one license", "sufficient to suspend all other licenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s25_774 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "administrator", "notify issuing entity when suspension conditions cease", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "issuing entity", "reissue suspended license without administrator notice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s25_777 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Department of Justice", "enter agreements reimbursing issuing entities' compliance costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s25_780 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "licensing entity", "suspend licenses without hearing upon certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Department of Transportation", "suspend driver license or permit upon certification", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s25_783 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "entity receiving inquiry", "respond only that license was suspended", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "entity receiving inquiry", "release or use received information", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s25_785 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "licensing agency", "require Social Security number on applications", [], [], "", "", "", [], ""⟩,
        ⟨.power, "licensing agency", "accept ITIN or federal ID", ["individual lacks Social Security number"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "licensing agency", "accept written statement", ["individual lacks SSN, ITIN, federal ID"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.prohibition, "individual", "knowingly submit false written statement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s25_790 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "employer", "report hiring, rehiring, or engaging individuals", [], [], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a/A", some 2⟩, [⟨.duty, "employer", "report if workers only in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a/B", some 3⟩, [⟨.duty, "multistate employer", "report if Oregon is reporting state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 4⟩, [⟨.duty, "employer", "submit report pursuant to department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 6⟩, [⟨.duty, "employer", "make report for employee or contractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a/A", some 7⟩, [⟨.procedure, "employer", "report within 20 days of engagement", [], [], "within 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a/B", some 8⟩, [⟨.procedure, "employer", "transmit electronic reports monthly 12-16 days apart", [], [], "each month", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 9⟩, [⟨.permission, "employer", "submit cumulative report for reporting period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 10⟩, [⟨.permission, "employer", "report on W-4, W-9, or approved form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "employer", "include employer and worker identifying information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 11⟩, [], true⟩,
    ⟨⟨x9, "4/a", some 12⟩, [⟨.definition, "Employee", "individual filing federal W-4 form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 13⟩, [⟨.definition, "Independent contractor", "individual filing W-9 performing over 20 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/c", some 14⟩, [⟨.definition, "Reengage", "engage contractor not engaged within 60 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/d", some 15⟩, [⟨.definition, "Rehire", "reemploy individual separated for over 60 days", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s25_792 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "received employer reporting information", "confidential and exempt from public disclosure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Division of Child Support", "provide information to requesting public agencies", [], ["as required by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s25_793 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Division of Child Support", "contract with agencies to disclose reporting information", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "recipient agency", "use information for non-support purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "provided information", "limited to unentered reported information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.duty, "contracting parties", "include required terms in information sharing agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x11, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x11, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x11, "3/d", some 8⟩, [], true⟩,
    ⟨⟨x11, "4", some 9⟩, [⟨.effect, "information sharing agreement", "subject to Department of Justice approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s25_794 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "all Oregon employers", "verify employment and report compensation upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Oregon court or enforcing agency", "enforce out-of-state information request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "Department of Justice", "adopt rules implementing section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s25_990 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.penalty, "violator of ORS 25.720 (3)", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.penalty, "violator of ORS 25.260", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.penalty, "violator of ORS 25.785 (3)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s25_762, c_s25_765, c_s25_768, c_s25_771, c_s25_774, c_s25_777, c_s25_780, c_s25_783, c_s25_785, c_s25_790, c_s25_792, c_s25_793, c_s25_794, c_s25_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s25_762, c_s25_765, c_s25_768, c_s25_771, c_s25_774, c_s25_777, c_s25_780, c_s25_783, c_s25_785, c_s25_790, c_s25_792, c_s25_793, c_s25_794, c_s25_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T25.N1
