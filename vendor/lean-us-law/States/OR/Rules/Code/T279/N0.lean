import UsLaw.Kernel.Norm
import States.OR.Code.T279.S0

namespace States.OR.Rules.Code.T279.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T279.«s279.835»
noncomputable abbrev x1 : Sec := States.OR.Code.T279.«s279.840»
noncomputable abbrev x2 : Sec := States.OR.Code.T279.«s279.845»
noncomputable abbrev x3 : Sec := States.OR.Code.T279.«s279.850»
noncomputable abbrev x4 : Sec := States.OR.Code.T279.«s279.853»
noncomputable abbrev x5 : Sec := States.OR.Code.T279.«s279.855»

noncomputable def c_s279_835 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Direct labor", "hours directly related to service or manufacture", [], ["supervision, administration, inspection and shipping"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Disability", "impairment substantially limiting major life activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Individual with a disability", "individual relying upon specialized employment services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Public agency or public contracting agency", "state agency, political subdivision, or intergovernmental body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [], true⟩,
    ⟨⟨x0, "6/a", some 6⟩, [⟨.definition, "Qualified nonprofit agency for individuals with disabilities", "nonprofit organized to employ individuals with disabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 7⟩, [⟨.definition, "Qualified nonprofit agency for individuals with disabilities", "nonprofit complying with occupational safety standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/c", some 8⟩, [], true⟩,
    ⟨⟨x0, "6/c/A", some 9⟩, [⟨.definition, "Qualified nonprofit agency for individuals with disabilities", "nonprofit employing direct labor disabled individuals", [], [], "fiscal year on or before June 30, 2019", "not less than 75 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/c/B", some 10⟩, [⟨.definition, "Qualified nonprofit agency for individuals with disabilities", "nonprofit employing direct labor disabled individuals", [], [], "July 1, 2019 to June 30, 2021", "not less than 65 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/c/C", some 11⟩, [⟨.definition, "Qualified nonprofit agency for individuals with disabilities", "nonprofit employing direct labor disabled individuals", [], [], "fiscal year on/after July 1, 2021", "not less than 60 percent", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s279_840 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "Legislative Assembly", "assist individuals with disabilities toward personal independence", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s279_845 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "Oregon Department of Administrative Services", "determine price of products and services offered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "Oregon Department of Administrative Services", "revise prices based on changing costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.power, "Oregon Department of Administrative Services", "make rules regarding specifications and delivery procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.duty, "Oregon Department of Administrative Services", "promote requirements under ORS 279.835 to 279.855", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.duty, "Oregon Department of Administrative Services", "publish and distribute procurement list to purchasing officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [⟨.prohibition, "Oregon Department of Administrative Services", "delegate section duties outside department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s279_850 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "public agency", "procure listed product or service from qualified nonprofit", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.permission, "public agency", "procure listed product or service from another", ["all nonprofits noncompliant", "90-day rehire offered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x3, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x3, "1/c", some 5⟩, [⟨.power, "public agency", "give preference to qualifying compliant nonprofit", ["multiple qualified nonprofits available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c/A", some 6⟩, [], true⟩,
    ⟨⟨x3, "1/c/B", some 7⟩, [], true⟩,
    ⟨⟨x3, "1/c/B/i", some 8⟩, [], true⟩,
    ⟨⟨x3, "1/c/B/ii", some 9⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 11⟩, [⟨.power, "public agency", "require compliance with local labor standards in agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 12⟩, [⟨.power, "public agency", "disqualify qualified nonprofit for three years", ["repeated labor standard violations found"], [], "", "3 years", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b/A", some 13⟩, [], true⟩,
    ⟨⟨x3, "2/b/B", some 14⟩, [], true⟩,
    ⟨⟨x3, "3", some 15⟩, [⟨.power, "Oregon Department of Administrative Services", "enter into procurement coordination agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s279_853 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "public agency", "require successor offer employment to disabled employees", ["contract terminated or nonrenewed", "28+ hours"], [], "offer period ends 90 days post-contract", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "public agency", "require non-nonprofit successor offer employment to employees", ["successor not qualified nonprofit", "28+ hours"], ["managers and supervisors"], "offer period ends 90 days post-contract", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.power, "successor service provider", "require rehired individual undergo procedures and probation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3]⟩

noncomputable def c_s279_855 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.permission, "qualified nonprofit agency for disabled", "purchase goods and services through department", [], [], "", "", "ORS 279.835 to 279.855 program", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.permission, "contracted residential programs", "purchase goods and services through department", [], [], "", "", "serving youth in state custody", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.permission, "certain public benefit corporations", "purchase goods and services through department", [], [], "", "", "providing public services under contract", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s279_835, c_s279_840, c_s279_845, c_s279_850, c_s279_853, c_s279_855]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s279_835, c_s279_840, c_s279_845, c_s279_850, c_s279_853, c_s279_855].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T279.N0
