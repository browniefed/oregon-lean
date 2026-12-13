import UsLaw.Kernel.Norm
import States.OR.Code.T221.S0

namespace States.OR.Rules.Code.T221.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T221.«s221.921»
noncomputable abbrev x1 : Sec := States.OR.Code.T221.«s221.924»
noncomputable abbrev x2 : Sec := States.OR.Code.T221.«s221.925»
noncomputable abbrev x3 : Sec := States.OR.Code.T221.«s221.926»
noncomputable abbrev x4 : Sec := States.OR.Code.T221.«s221.927»
noncomputable abbrev x5 : Sec := States.OR.Code.T221.«s221.928»

noncomputable def c_s221_921 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.prohibition, "city officer", "be interested in city-paid contract", [], [], "during term of election", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s221_924 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "council", "improve public grounds, streets and alleys", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "power to improve streets", "includes power to construct sidewalks and pavements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s221_925 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.exemption, "tax deed", "reciting prior proceedings not necessary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warrant for delinquent taxes", "require marshal to levy, sell and return", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrant for delinquent taxes", "force and effect of an execution", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "warrant for delinquent taxes", "executed like execution against property", [], ["as otherwise provided"], "", "", "", [], ""⟩,
        ⟨.right, "property owner", "redeem real property sold for taxes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax deed", "express true consideration paid", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "marshal", "specify lot amount and purchaser name", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s221_926 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "city", "pass ordinances to effectuate laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s221_927 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.procedure, "recorder", "submit enrolled ordinance to mayor", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "mayor", "write approved and sign ordinance", ["mayor approves"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ordinance", "becomes law upon mayor approval", [], ["otherwise provided"], "", "", "", [], ""⟩,
        ⟨.duty, "mayor", "return non-approved ordinance with reasons", [], [], "within 10 days of receipt", "", "", [], ""⟩,
        ⟨.effect, "ordinance", "becomes law if not returned", [], [], "after 10 days", "", "", [], ""⟩,
        ⟨.duty, "recorder", "deliver vetoed ordinance to council", [], [], "at first council meeting", "", "", [], ""⟩,
        ⟨.duty, "council", "put vetoed ordinance upon passage again", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ordinance", "becomes law upon two-thirds council vote", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s221_928 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "recorder", "record ordinances in book", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ordinance record", "prima facie evidence of due passage", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "printed ordinances", "prima facie evidence of due passage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s221_921, c_s221_924, c_s221_925, c_s221_926, c_s221_927, c_s221_928]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s221_921, c_s221_924, c_s221_925, c_s221_926, c_s221_927, c_s221_928].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T221.N1
