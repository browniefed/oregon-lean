import UsLaw.Kernel.Norm
import States.OR.Code.T566.S0

namespace States.OR.Rules.Code.T566.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T566.«s566.210»
noncomputable abbrev x1 : Sec := States.OR.Code.T566.«s566.220»
noncomputable abbrev x2 : Sec := States.OR.Code.T566.«s566.235»
noncomputable abbrev x3 : Sec := States.OR.Code.T566.«s566.310»
noncomputable abbrev x4 : Sec := States.OR.Code.T566.«s566.320»
noncomputable abbrev x5 : Sec := States.OR.Code.T566.«s566.330»
noncomputable abbrev x6 : Sec := States.OR.Code.T566.«s566.340»
noncomputable abbrev x7 : Sec := States.OR.Code.T566.«s566.350»
noncomputable abbrev x8 : Sec := States.OR.Code.T566.«s566.360»

noncomputable def c_s566_210 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "Oregon State University", "hold agricultural instruction institutes for citizens", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board of university", "adopt standards for institutes and employ agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "Oregon State University", "arrange institute instruction on recent agricultural investigations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s566_220 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Oregon State University", "conduct educational extension demonstration and field work", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon State University", "conduct extension via schools institutes and fairs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s566_235 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "OSU Extension Service", "enhance education program through Master Gardening Program", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Master Gardening Program", "teach landowners proper conservation measures", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s566_310 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.definition, "secretary", "Secretary of Agriculture of the United States", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s566_320 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.establishment, "Department of State Lands", "agency to apply for and receive trust assets", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s566_330 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Department of State Lands", "enter agreements with Secretary of Agriculture", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s566_340 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "Department of State Lands", "deposit non-federal trust funds in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earned by account", "credited to the account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Housing and Community Services Department", "moneys continuously appropriated for ORS 566.330", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s566_350 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.power, "Housing and Community Services Department", "collect compromise adjust or cancel claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.power, "Housing and Community Services Department", "bid for or acquire encumbered property at sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x7, "1/c/A", some 4⟩, [⟨.power, "Housing and Community Services Department", "operate or lease acquired property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c/B", some 5⟩, [⟨.power, "Housing and Community Services Department", "sell or dispose of acquired property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 6⟩, [⟨.power, "Housing and Community Services Department", "delegate authority to Secretary of Agriculture", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s566_360 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.exemption, "United States and Secretary", "free from liability from asset transfer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s566_210, c_s566_220, c_s566_235, c_s566_310, c_s566_320, c_s566_330, c_s566_340, c_s566_350, c_s566_360]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s566_210, c_s566_220, c_s566_235, c_s566_310, c_s566_320, c_s566_330, c_s566_340, c_s566_350, c_s566_360].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T566.N0
