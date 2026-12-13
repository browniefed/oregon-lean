import UsLaw.Kernel.Norm
import States.OR.Code.T17.S0

namespace States.OR.Rules.Code.T17.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T17.«s17.065»
noncomputable abbrev x1 : Sec := States.OR.Code.T17.«s17.075»
noncomputable abbrev x2 : Sec := States.OR.Code.T17.«s17.085»
noncomputable abbrev x3 : Sec := States.OR.Code.T17.«s17.095»
noncomputable abbrev x4 : Sec := States.OR.Code.T17.«s17.200»
noncomputable abbrev x5 : Sec := States.OR.Code.T17.«s17.204»
noncomputable abbrev x6 : Sec := States.OR.Code.T17.«s17.990»

noncomputable def c_s17_065 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Compromise", "agreement to allow judgment for sum specified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Employer", "includes any agent or representative of employer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Release", "agreement to abandon claim or right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Settlement", "agreement to accept compensation for claim", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s17_075 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.prohibition, "employer", "negotiate settlement with injured employee", [], [], "within 15 days of injury", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.prohibition, "employer", "obtain liability release from injured employee", [], [], "within 15 days of injury", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.prohibition, "employer", "obtain statement from injured employee", [], [], "within 15 days of injury", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.exemption, "employer", "subsection 1 c ban inapplicable", ["reports required by law necessitate statement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.right, "injured employee", "disavow agreement, release, or statement", ["not obtained per ORS 17.085"], [], "within 12 months of injury", "", "", [], ""⟩,
        ⟨.prohibition, "court or agency", "admit disavowed statement, release, or settlement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s17_085 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.exemption, "employer", "ORS 17.075 does not apply", ["employee signified willingness 5 days prior"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s17_095 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "public body defendant", "enter confidential settlement or compromise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.permission, "public body defendant", "enter confidential settlement or compromise", ["federal law requires confidentiality"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.power, "court", "order person's identity confidential in settlement", ["sexual abuse victim or under 18", "privacy interests outweigh public interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x3, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x3, "2/c", some 6⟩, [⟨.effect, "court record of minor's settlement", "confidential when required by ORS 17.204", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 7⟩, [⟨.duty, "public body defendant", "file full disclosure of settlement terms", [], [], "prior to dismissal of action", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 8⟩, [], true⟩,
    ⟨⟨x3, "4/a", some 9⟩, [⟨.definition, "Action", "proceeding commenced as provided in ORCP 3", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 10⟩, [⟨.definition, "Public body", "meaning given in ORS 30.260", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s17_200 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "incapacitated", "meaning given in ORS 125.005", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "minor", "meaning given in ORS 125.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "affidavit supporting personal injury settlement", "confidential", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "filer", "state caption is confidential", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "affidavit supporting personal injury settlement", "not subject to inspection", [], ["court order showing good cause"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s17_204 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "minor settlement court record", "confidential and not disclosed", [], ["court order for good cause"], "", "", "", [], ""⟩,
        ⟨.definition, "good cause", "includes showing claimant no longer minor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s17_990 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.penalty, "violator of ORS 17.075 1", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s17_065, c_s17_075, c_s17_085, c_s17_095, c_s17_200, c_s17_204, c_s17_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s17_065, c_s17_075, c_s17_085, c_s17_095, c_s17_200, c_s17_204, c_s17_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T17.N0
