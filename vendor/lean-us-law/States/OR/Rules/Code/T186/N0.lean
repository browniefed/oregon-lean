import UsLaw.Kernel.Norm
import States.OR.Code.T186.S0

namespace States.OR.Rules.Code.T186.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T186.«s186.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T186.«s186.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T186.«s186.023»
noncomputable abbrev x3 : Sec := States.OR.Code.T186.«s186.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T186.«s186.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T186.«s186.040»
noncomputable abbrev x6 : Sec := States.OR.Code.T186.«s186.110»
noncomputable abbrev x7 : Sec := States.OR.Code.T186.«s186.120»
noncomputable abbrev x8 : Sec := States.OR.Code.T186.«s186.130»
noncomputable abbrev x9 : Sec := States.OR.Code.T186.«s186.510»
noncomputable abbrev x10 : Sec := States.OR.Code.T186.«s186.520»

noncomputable def c_s186_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.purpose, "State of Oregon", "adopt state flag design", [], [], "", "", "", [], ""⟩,
        ⟨.right, "citizens", "use state flag upon fitting occasions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "navy blue and gold", "official colors of State of Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s186_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "State of Oregon", "description of state seal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s186_023 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person", "use or possess device embossing state seal", [], ["authorized by Secretary of State"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.prohibition, "person", "use seal reproduction falsely implying official indorsement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.prohibition, "person", "use seal reproduction subjecting seal to ridicule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s186_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.power, "Secretary of State", "petition circuit court to enjoin violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.power, "Secretary of State", "issue order imposing civil penalty", [], [], "", "", "pursuant to hearing", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.procedure, "Secretary of State", "impose civil penalty pursuant to ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.power, "Secretary of State", "assess civil penalty not exceeding $500", [], [], "", "maximum $500", "", [], ""⟩,
        ⟨.power, "Secretary of State", "remit or reduce penalty imposed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "consider specified factors in imposing penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x3, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x3, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x3, "4", some 8⟩, [⟨.power, "court", "reduce penalty in judicial review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 9⟩, [⟨.appropriation, "State of Oregon", "penalties paid into General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s186_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Secretary of State", "record written description of seal as public record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s186_040 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "Alis Volat Propriis", "motto of State of Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s186_110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "custodian of public building", "procure and display state and POW/MIA flags", [], ["unsuitable weather"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.exemption, "custodian of public building", "procure and display POW/MIA flag", [], ["existing infrastructure exists", "new construction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "custodian of public building", "include three-flag infrastructure in new construction", ["institutions, specified state buildings, courthouses", "constructed after January 1, 2016"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.duty, "custodian of public building", "include three-flag infrastructure in new construction", ["other local buildings", "constructed on/after January 1, 2018"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 5⟩, [⟨.definition, "public building", "state institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 6⟩, [⟨.definition, "public building", "state buildings determined suitable by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 7⟩, [⟨.definition, "public building", "county courthouses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/d", some 8⟩, [⟨.definition, "public building", "other local buildings customary for flag display", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s186_120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.appropriation, "custodian of public building", "pay flag expenses from maintenance funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s186_130 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.purpose, "State of Oregon", "proclaim Champoeg Pageant official statehood pageant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "State Parks and Recreation Department", "develop pageant and promote attendance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s186_510 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "Legislative Assembly", "ratifies Columbia River Boundary Compact", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s186_520 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s186_010, c_s186_020, c_s186_023, c_s186_025, c_s186_030, c_s186_040, c_s186_110, c_s186_120, c_s186_130, c_s186_510, c_s186_520]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s186_010, c_s186_020, c_s186_023, c_s186_025, c_s186_030, c_s186_040, c_s186_110, c_s186_120, c_s186_130, c_s186_510, c_s186_520].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T186.N0
