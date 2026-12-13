import UsLaw.Kernel.Norm
import States.OR.Code.T42.S0

namespace States.OR.Rules.Code.T42.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T42.«s42.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T42.«s42.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T42.«s42.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T42.«s42.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T42.«s42.110»
noncomputable abbrev x5 : Sec := States.OR.Code.T42.«s42.115»
noncomputable abbrev x6 : Sec := States.OR.Code.T42.«s42.125»
noncomputable abbrev x7 : Sec := States.OR.Code.T42.«s42.141»
noncomputable abbrev x8 : Sec := States.OR.Code.T42.«s42.210»
noncomputable abbrev x9 : Sec := States.OR.Code.T42.«s42.220»
noncomputable abbrev x10 : Sec := States.OR.Code.T42.«s42.230»
noncomputable abbrev x11 : Sec := States.OR.Code.T42.«s42.240»
noncomputable abbrev x12 : Sec := States.OR.Code.T42.«s42.250»
noncomputable abbrev x13 : Sec := States.OR.Code.T42.«s42.260»
noncomputable abbrev x14 : Sec := States.OR.Code.T42.«s42.270»
noncomputable abbrev x15 : Sec := States.OR.Code.T42.«s42.280»
noncomputable abbrev x16 : Sec := States.OR.Code.T42.«s42.290»
noncomputable abbrev x17 : Sec := States.OR.Code.T42.«s42.300»

noncomputable def c_s42_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "private writings", "all writings other than public writings", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "party", "seal or leave unsealed private writings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "execution of a writing", "subscribing and delivering it", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.definition, "subscribing witness", "one who sees execution and signs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.procedure, "party", "prove attested writing as if unattested", [], ["a will"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_110 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.definition, "seal", "particular sign attesting execution of instrument", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_115 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "presence or absence of seal", "has no effect on written instrument", [], ["statute specifically provides otherwise"], "", "", "", [], ""⟩,
        ⟨.permission, "party", "modify or discharge sealed writing unsealed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_125 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "state officer and state agency", "have official seal", [], [], "", "", "for ORS 40.510 (1)(a) and (d)", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.definition, "Seal", "meaning given in ORS 42.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.definition, "State agency", "every state entity except legislature and courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.definition, "State officer", "authorized appointed and elected state officials", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s42_141 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.definition, "Electronic presence", "communicating in real time across locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.definition, "Law", "statutes, administrative rules, and government regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.effect, "witness", "in presence if physically or electronically present", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 5⟩, [⟨.procedure, "witness", "have satisfactory evidence of person's identity", ["electronic presence execution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 6⟩, [⟨.duty, "person", "execute writing and transmit signature page", [], [], "while in electronic presence of witness", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x7, "3/c/A", some 8⟩, [⟨.duty, "witness", "be located inside United States boundaries", [], [], "while in electronic presence of person", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c/B", some 9⟩, [⟨.duty, "witness", "attest execution by signing transmitted page", [], [], "while in electronic presence of person", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c/C", some 10⟩, [⟨.duty, "witness", "deliver signed signature page to person", [], [], "while in electronic presence of person", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/d", some 11⟩, [⟨.duty, "person signing", "complete declaration of electronic presence under perjury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/e", some 12⟩, [⟨.duty, "witness", "complete declaration of remote attestation under perjury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 13⟩, [⟨.effect, "satisfactory evidence of identity", "personally known or qualifying identification presented", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 14⟩, [⟨.definition, "form of identification", "passport, driver license, or state identification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 15⟩, [⟨.definition, "form of identification", "military, tribal, or government identity card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/a", some 17⟩, [⟨.permission, "person and witness", "complete declarations contemporaneously or thereafter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 18⟩, [⟨.procedure, "person signing", "use substantially prescribed electronic presence declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/c", some 19⟩, [⟨.procedure, "witness", "use substantially prescribed remote attestation declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 20⟩, [⟨.permission, "person and witness", "execute, acknowledge, or witness in counterparts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/a", some 22⟩, [⟨.effect, "subsection (3)", "applies to legally required witnessed writings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b", some 23⟩, [], true⟩,
    ⟨⟨x7, "7/b/A", some 24⟩, [⟨.exemption, "notarial act", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b/B", some 25⟩, [⟨.exemption, "will execution under ORS 112.232/235", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b/C", some 26⟩, [⟨.exemption, "petition signature witnessing under specified chapters", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 27⟩, [⟨.purpose, "section", "does not affect law on executing wills", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s42_210 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.procedure, "court", "interpret writing by execution place meaning", [], ["parties refer to different place"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_220 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "judge", "consider circumstances under which instrument made", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_230 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "judge", "ascertain instrument's terms without adding or omitting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge", "adopt construction giving effect to all provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_240 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.procedure, "judge", "pursue intention of parties if possible", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "particular provision or intent", "controls inconsistent general provision or intent", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_250 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "terms of writing", "presumed used in primary general sense", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "party", "introduce evidence of technical or local meaning", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_260 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.procedure, "court", "prevail sense party supposed other understood", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "adopt construction favorable to favored party", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_270 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "written words", "control inconsistent printed form", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_280 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.permission, "court", "admit expert evidence deciphering characters or language", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_290 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.procedure, "court", "construe written notice by ordinary acceptation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "protest notice on negotiable instrument", "imports due presentment, refusal, and holder recourse", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s42_300 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "parties and successors", "deny truth of recited facts", [], ["recital of a consideration"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s42_010, c_s42_020, c_s42_030, c_s42_040, c_s42_110, c_s42_115, c_s42_125, c_s42_141, c_s42_210, c_s42_220, c_s42_230, c_s42_240, c_s42_250, c_s42_260, c_s42_270, c_s42_280, c_s42_290, c_s42_300]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s42_010, c_s42_020, c_s42_030, c_s42_040, c_s42_110, c_s42_115, c_s42_125, c_s42_141, c_s42_210, c_s42_220, c_s42_230, c_s42_240, c_s42_250, c_s42_260, c_s42_270, c_s42_280, c_s42_290, c_s42_300].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T42.N0
