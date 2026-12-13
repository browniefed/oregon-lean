import UsLaw.Kernel.Norm
import States.OR.Code.T468.S1

namespace States.OR.Rules.Code.T468.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T468.«s468.941»
noncomputable abbrev x1 : Sec := States.OR.Code.T468.«s468.943»
noncomputable abbrev x2 : Sec := States.OR.Code.T468.«s468.946»
noncomputable abbrev x3 : Sec := States.OR.Code.T468.«s468.948»
noncomputable abbrev x4 : Sec := States.OR.Code.T468.«s468.949»
noncomputable abbrev x5 : Sec := States.OR.Code.T468.«s468.951»
noncomputable abbrev x6 : Sec := States.OR.Code.T468.«s468.953»
noncomputable abbrev x7 : Sec := States.OR.Code.T468.«s468.956»
noncomputable abbrev x8 : Sec := States.OR.Code.T468.«s468.959»
noncomputable abbrev x9 : Sec := States.OR.Code.T468.«s468.961»
noncomputable abbrev x10 : Sec := States.OR.Code.T468.«s468.962»
noncomputable abbrev x11 : Sec := States.OR.Code.T468.«s468.963»
noncomputable abbrev x12 : Sec := States.OR.Code.T468.«s468.996»
noncomputable abbrev x13 : Sec := States.OR.Code.T468.«s468.997»

noncomputable def c_s468_941 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "each day of violation", "separately punishable offense", [], [], "", "", "ORS 468.936 or 468.939", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468_943 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.penalty, "person", "unlawful water pollution in second degree", ["criminally negligent violation of ORS 468B"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.penalty, "violator", "Class A misdemeanor; fine up to $25,000", [], [], "", "up to $25,000", "ORS 153.022", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s468_946 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.penalty, "person", "unlawful water pollution 1st degree", ["knowingly places waste", "recklessly causes harm"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.penalty, "person", "unlawful water pollution 1st degree", ["knowingly places waste", "knowingly disregards law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.penalty, "violator", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.power, "court", "impose additional amount up to $200,000", ["second conviction within five-year period"], [], "", "up to $200,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s468_948 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.penalty, "person", "unlawful motorized in-stream placer mining", ["knowingly mines without permit or in violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.penalty, "violator", "Class A violation", [], [], "", "", "ORS 153.022", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "enforcement officer", "issue citation without violation in presence", ["reasonable grounds from DEQ employee"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s468_949 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "each day of violation", "separately punishable offense", [], [], "", "", "ORS 468.943 or 468.946", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468_951 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.penalty, "person", "environmental endangerment", ["knowingly commits specified 1st degree crime", "places in danger or injures"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "2", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [⟨.penalty, "individual defendant", "imprisonment up to 15 years, $1,000,000 fine", [], [], "", "up to 15 years, $1,000,000", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [⟨.penalty, "non-individual defendant", "fine not more than $2,000,000", [], [], "", "up to $2,000,000", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 6⟩, [⟨.penalty, "violator", "imprisonment up to 30 years, $5,000,000 fine", ["second or subsequent conviction"], [], "", "up to 30 years, $5,000,000", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 7⟩, [⟨.definition, "serious physical injury", "meaning given in ORS 161.015", [], [], "", "", "ORS 468.951", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s468_953 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.penalty, "person", "supplying false information to any agency", ["knowingly makes false material statement in document"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.penalty, "person", "supplying false information to any agency", ["knowingly omits material required information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.penalty, "person", "supplying false information to any agency", ["knowingly alters, conceals, fails to file"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 4⟩, [⟨.penalty, "violator", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s468_956 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.penalty, "person refusing subpoenaed material", "Class A misdemeanor", [], ["good cause"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468_959 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.right, "defendant", "affirmative defense of upset or bypass", [], [], "", "", "ORS 468.922 to 468.946", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.definition, "Bypass", "temporary discharge reasonably believed necessary to prevent harm", [], [], "", "", "ORS 468.959", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.definition, "Upset", "exceptional unexpected occurrence causing unintentional violation", [], [], "", "", "ORS 468.959", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/A", some 4⟩, [⟨.exemption, "upset", "does not include violation from operational error", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/B", some 5⟩, [⟨.exemption, "upset", "does not include improperly designed facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/C", some 6⟩, [⟨.exemption, "upset", "does not include lack of preventive maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/D", some 7⟩, [⟨.exemption, "upset", "does not include careless or improper operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 8⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 9⟩, [⟨.duty, "defendant raising upset/bypass defense", "report upset or bypass within required time", [], [], "within 24 hours; written in 4 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 10⟩, [⟨.duty, "defendant raising upset/bypass defense", "submit complete documentation to agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/c", some 11⟩, [⟨.duty, "defendant raising upset/bypass defense", "take appropriate corrective action promptly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 12⟩, [⟨.right, "defendant", "affirmative defense", ["did not cause", "reported promptly", "took steps"], [], "", "", "ORS 468.922 to 468.946", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a", some 13⟩, [], true⟩,
    ⟨⟨x8, "4/b", some 14⟩, [], true⟩,
    ⟨⟨x8, "4/c", some 15⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s468_961 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "state", "charge felony without personal prosecutor approval", [], ["exigent circumstances"], "", "", "ORS 468.922 to 468.956", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "district attorney of each county", "adopt written felony filing guidelines", [], [], "", "", "ORS 468.922 to 468.956", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x9, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x9, "2/g", some 8⟩, [], true⟩,
    ⟨⟨x9, "2/h", some 9⟩, [], true⟩,
    ⟨⟨x9, "2/i", some 10⟩, [], true⟩,
    ⟨⟨x9, "2/j", some 11⟩, [], true⟩,
    ⟨⟨x9, "3", some 12⟩, [⟨.power, "Attorney General", "adopt model environmental prosecution guidelines", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "fulfill responsibility by adopting AG model guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 13⟩, [⟨.procedure, "district attorney or AG", "file certification of compliance with guidelines", [], [], "prior to or with felony charge", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s468_962 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "prosecuting officer", "give notice of felony conviction to Revenue", ["person convicted of felony under ORS 468.922-468.956"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s468_963 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.purpose, "State of Oregon", "encourage voluntary internal environmental audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "Environmental Audit Report", "privileged and inadmissible in civil/administrative proceedings", [], ["subsections (3) and (4)"], "", "", "", [], ""⟩,
        ⟨.exemption, "Environmental Audit Report", "privilege inapplicable to criminal investigation/proceeding", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Environmental Audit Report", "privilege not waived by criminal investigation disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 3⟩, [⟨.exemption, "environmental audit privilege", "inapplicable if waived expressly or implicitly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a/A", some 4⟩, [⟨.effect, "report release for property transaction", "does not waive privilege", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a/B", some 5⟩, [⟨.effect, "report release for property transaction", "creates no public body disclosure right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x11, "3/b/A", some 7⟩, [⟨.duty, "court of record", "require disclosure after in camera review", ["asserted for fraudulent purpose"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/B", some 8⟩, [⟨.duty, "court of record", "require disclosure after in camera review", ["material not subject to privilege"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/C", some 9⟩, [⟨.duty, "court of record", "require disclosure after in camera review", ["unremediated noncompliance shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 10⟩, [⟨.duty, "party asserting privilege", "prove privilege and prompt compliance efforts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party seeking fraudulent-purpose disclosure", "prove assertion was for fraudulent purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 12⟩, [⟨.power, "prosecutor or agency", "obtain report via warrant, subpoena, discovery", ["independent probable cause under ORS 468.922-468.956"], [], "", "", "", [], ""⟩,
        ⟨.duty, "prosecutor or agency", "immediately seal report and not review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 13⟩, [⟨.permission, "owner or operator", "petition court for in camera hearing", [], [], "within 30 days of acquisition", "", "", [], ""⟩,
        ⟨.effect, "owner or operator", "failure to file petition waives privilege", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/c", some 14⟩, [⟨.duty, "court", "schedule in camera hearing", [], [], "within 45 days of filing", "", "", [], ""⟩,
        ⟨.duty, "court", "allow unsealing but limit report distribution", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "prosecutor or agency", "consult enforcement agencies to prepare hearing", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "prosecutor or agency", "use preparation information in investigation/proceedings", [], ["until court permits disclosure"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/d", some 15⟩, [⟨.permission, "parties", "stipulate whether information is privileged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/e", some 16⟩, [⟨.power, "court", "compel disclosure only of relevant portions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 17⟩, [], true⟩,
    ⟨⟨x11, "5/a", some 18⟩, [⟨.exemption, "environmental audit privilege", "inapplicable to information required by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/b", some 19⟩, [⟨.exemption, "environmental audit privilege", "inapplicable to regulatory agency monitoring information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/c", some 20⟩, [⟨.exemption, "environmental audit privilege", "inapplicable to independent-source information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 21⟩, [], true⟩,
    ⟨⟨x11, "6/a", some 22⟩, [⟨.definition, "Environmental audit", "voluntary internal evaluation to improve compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/b", some 23⟩, [⟨.definition, "Environmental Audit Report", "labeled documents prepared from environmental audit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/b/A", some 24⟩, [⟨.other, "Environmental Audit Report", "may include auditor's report with exhibits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/b/B", some 25⟩, [⟨.other, "Environmental Audit Report", "may include analytical memoranda", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/b/C", some 26⟩, [⟨.other, "Environmental Audit Report", "may include compliance implementation plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 27⟩, [⟨.other, "any privilege", "not limited or abrogated by section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s468_996 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.penalty, "intentional or reckless violator", "civil penalty up to $250,000", ["extreme hazard or extensive environmental damage"], [], "", "maximum $250,000", "", [], ""⟩,
        ⟨.power, "Environmental Quality Commission", "adopt schedule and criteria by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.definition, "Intentionally", "conduct with conscious objective to cause result", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.definition, "Recklessly", "aware of and consciously disregarding substantial risk", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s468_997 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.procedure, "prosecuting authority", "join same-jurisdiction daily violation counts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s468_941, c_s468_943, c_s468_946, c_s468_948, c_s468_949, c_s468_951, c_s468_953, c_s468_956, c_s468_959, c_s468_961, c_s468_962, c_s468_963, c_s468_996, c_s468_997]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s468_941, c_s468_943, c_s468_946, c_s468_948, c_s468_949, c_s468_951, c_s468_953, c_s468_956, c_s468_959, c_s468_961, c_s468_962, c_s468_963, c_s468_996, c_s468_997].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T468.N1
