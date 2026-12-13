import UsLaw.Kernel.Norm
import States.OR.Code.T517.S0

namespace States.OR.Rules.Code.T517.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T517.«s517.990»
noncomputable abbrev x1 : Sec := States.OR.Code.T517.«s517.992»

noncomputable def c_s517_990 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.penalty, "unpermitted surface mining operator", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.penalty, "violator of ORS 517.750 to 517.901", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.penalty, "violator of ORS 517.910 to 517.989", "fine of up to $10,000", [], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.penalty, "unpermitted nonaggregate mining operator", "fine of up to $10,000", [], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 5⟩, [⟨.penalty, "unpermitted surface mining operator", "fine of up to $10,000", ["knowingly or recklessly causes harm"], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 6⟩, [⟨.penalty, "operating permit or chapter violator", "fine of up to $10,000", ["knowingly or recklessly causes harm"], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 7⟩, [], true⟩,
    ⟨⟨x0, "6/a", some 8⟩, [⟨.definition, "substantial harm to human health", "physical injury or risk thereof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 9⟩, [⟨.definition, "substantial harm to the environment", "substantial damage to wildlife or habitat", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s517_992 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "governing board of department", "impose civil penalty", [], [], "", "$200 to $50,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.power, "governing board of department", "impose civil penalty", [], ["limitations of paragraph (b)"], "", "up to $10,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.power, "governing board of department", "impose penalty under subsection (2)", ["conditions under 2/b met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/A", some 4⟩, [⟨.power, "governing board of department", "impose penalty under subsection (2)", ["conducted without permit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/B", some 5⟩, [⟨.power, "governing board of department", "impose penalty under subsection (2)", ["conducted outside permit boundary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/C", some 6⟩, [⟨.power, "governing board of department", "impose penalty under subsection (2)", ["conducted outside boundary or setback condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 7⟩, [⟨.procedure, "department", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 8⟩, [⟨.effect, "unpaid final civil penalty", "grounds for permit revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 9⟩, [⟨.appropriation, "State Treasurer", "deposit civil penalties into General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "General Fund moneys", "continuously appropriated to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 10⟩, [⟨.establishment, "State Treasurer", "reclamation fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Department of Geology", "use reclamation fund for abandoned sites", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 11⟩, [⟨.duty, "department", "coordinate with other agencies before penalty", ["incident violates multiple agency rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 12⟩, [⟨.duty, "department", "adopt rules for commensurate penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 13⟩, [⟨.power, "department", "impose civil penalty against corporate directors", ["directors authorize or tolerate conduct"], [], "", "", "", [], ""⟩,
        ⟨.definition, "agent and high managerial agent", "meanings given in ORS 161.170", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def all : List Coverage := [c_s517_990, c_s517_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s517_990, c_s517_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T517.N1
