import UsLaw.Kernel.Norm
import States.OR.Const.TII.S0

namespace States.OR.Rules.Const.TII.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TII.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TII.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TII.«s11»
noncomputable abbrev x3 : Sec := States.OR.Const.TII.«s12»
noncomputable abbrev x4 : Sec := States.OR.Const.TII.«s13»
noncomputable abbrev x5 : Sec := States.OR.Const.TII.«s14»
noncomputable abbrev x6 : Sec := States.OR.Const.TII.«s14a»
noncomputable abbrev x7 : Sec := States.OR.Const.TII.«s15»
noncomputable abbrev x8 : Sec := States.OR.Const.TII.«s16»
noncomputable abbrev x9 : Sec := States.OR.Const.TII.«s17»
noncomputable abbrev x10 : Sec := States.OR.Const.TII.«s18»
noncomputable abbrev x11 : Sec := States.OR.Const.TII.«s2»
noncomputable abbrev x12 : Sec := States.OR.Const.TII.«s22»
noncomputable abbrev x13 : Sec := States.OR.Const.TII.«s23»
noncomputable abbrev x14 : Sec := States.OR.Const.TII.«s24»
noncomputable abbrev x15 : Sec := States.OR.Const.TII.«s3»
noncomputable abbrev x16 : Sec := States.OR.Const.TII.«s4»
noncomputable abbrev x17 : Sec := States.OR.Const.TII.«s5»
noncomputable abbrev x18 : Sec := States.OR.Const.TII.«s7»
noncomputable abbrev x19 : Sec := States.OR.Const.TII.«s8»
noncomputable abbrev x20 : Sec := States.OR.Const.TII.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "State", "conduct all elections free and equal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "person holding lucrative office", "eligible to seat in Legislative Assembly", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "hold more than one lucrative office", [], ["expressly permitted by Constitution"], "", "", "", [], ""⟩,
        ⟨.exemption, "unpaid militia officers and certain postmasters", "not deemed lucrative office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "collector or holder of public moneys", "eligible to office until moneys accounted for", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "appointment pro tempore", "not reckoned part of term limit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s13 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.right, "electors", "free from arrest attending elections", [], ["treason, felony, and breach of peace"], "", "", "", [], ""⟩,
        ⟨.exemption, "elector", "not obliged to militia duty on election", [], ["time of war or public danger"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.procedure, "State", "hold regular biennial general election in November", [], [], "first Tuesday after first Monday", "", "", [], ""⟩,
        ⟨.effect, "officers elected in 1904, 1906, 1908", "hold office until January 1911", [], [], "first Monday in January 1911", "", "", [], ""⟩,
        ⟨.procedure, "elected officers", "assume duties first Monday in January", [], [], "first Monday in January", "", "", [], ""⟩,
        ⟨.procedure, "election officials", "enforce election laws relative to November election", [], ["as provided by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14a : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "incorporated cities and towns", "hold elections concurrently with state biennial elections", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "city election precincts and officers", "be same as concurrent state elections", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "charter and ordinance provisions", "continue in effect", [], ["provisions relating to election timing"], "", "", "", [], ""⟩,
        ⟨.procedure, "incumbent elective city officers", "hold office until successor qualifies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislature, cities, and towns", "enact supplementary legislation to effectuate amendment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.procedure, "Legislative Assembly", "vote openly or viva voce in elections", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "people", "vote openly or viva voce in elections", [], ["Legislative Assembly directs otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s16 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.procedure, "election authorities", "declare candidate with highest votes elected", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide for proportional representation in multimember offices", [], [], "", "", "", [], ""⟩,
        ⟨.right, "qualified elector", "vote for one person for each office", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide for expression of alternative candidate choices", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "require majority of votes for single-seat office", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "apply representation principles to nominations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s17 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "qualified electors", "vote for county officers in precinct of residence", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "qualified electors", "vote for state officers in any county", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "qualified electors", "vote for Congress in any district county", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s18 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "public officer", "subject to recall by electors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.procedure, "electors", "file recall petition", [], [], "", "15 percent of gubernatorial vote", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "petitioners", "set forth reasons for demand in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.procedure, "public officer", "resignation accepted and vacancy filled by law", ["officer offers to resign"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "state", "order special recall election within 35 days", ["officer does not resign"], [], "within 5 days after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.duty, "election authority", "print reasons and justification on ballot", [], [], "", "not more than 200 words each", "", [], ""⟩,
        ⟨.duty, "public officer", "continue performing duties until result officially declared", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "state", "fill vacancy immediately as provided by law", ["officer is recalled"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.duty, "petitioners", "file recall petition with nomination filing officer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "filing officer", "order special election when required", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "petitioners", "circulate petition until officer holds office 6 months", [], ["legislators after 5 days of session"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 6⟩, [⟨.prohibition, "petitioners", "file further recall petition against same officer", [], ["prior special election expenses repaid"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 7⟩, [⟨.power, "Legislative Assembly", "provide legislation aiding operation of this section", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "constitutional wording", "not construed as exclusive power or limiting initiative/referendum", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.right, "US citizen", "vote in all elections", [], ["otherwise provided by Constitution"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "voter", "be 18 years of age or older", [], [], "", "18 years", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "voter", "reside in state during preceding six months", [], ["statutory provision for presidential electors", "six months"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "voter", "register at least 20 calendar days prior", [], [], "", "20 calendar days", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.power, "Legislative Assembly", "require voters on taxes or bonds be taxpayers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s22 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "candidate", "use or direct contributions from nonresidents", [], ["volunteer time", "information", "government funds"], "", "", "", [], ""⟩,
        ⟨.penalty, "elected official", "forfeit office and disqualified from office", ["over 10 percent illegal funding"], [], "", "", "", [], ""⟩,
        ⟨.penalty, "unelected candidate", "disqualified from holding subsequent public office", ["over 10 percent illegal funding"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "qualified donor", "contribute restricted contributions from unqualified donor", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "unqualified donor", "give restricted contributions to qualified donor", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "guilty of unclassified felony", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s23 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "greater-than-majority measure", "effective only if approved by specified percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.definition, "measure", "initiatives and measures referred by Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "requirements of section", "apply to measures from November 3, 1998", [], [], "November 3, 1998 and thereafter", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.purpose, "section", "prevent greater-than-majority voting requirements by mere majority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s24 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.permission, "Legislative Assembly", "postpone regularly scheduled election for office", ["candidate dies creating nomination vacancy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.permission, "Legislative Assembly", "fill public office at subsequent election", ["candidate dies creating nomination vacancy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.permission, "Legislative Assembly", "exclude votes cast at regularly scheduled election", ["candidate dies creating nomination vacancy"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.right, "person with mental handicap", "full rights of elector", [], ["adjudicated incompetent to vote"], "", "", "", [], ""⟩,
        ⟨.penalty, "person convicted of penitentiary crime", "forfeit privilege of elector", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "residence for voting", "not gained or lost by designated absences", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "military personnel stationed in state", "deemed to have acquired state residence", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "military personnel stationed in state", "have right to vote", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.penalty, "person giving election bribe or threat", "disqualified from holding office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Legislative Assembly", "enact laws supporting free suffrage and regulation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "enact laws limiting campaign contributions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "enact laws requiring campaign disclosures", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "enact laws requiring advertisement sponsor identification", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "enact laws limiting campaign expenditures", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subsection (2)", "applies to enactments on or after 2016-01-01", [], [], "on or after 2016-01-01", "", "", [], ""⟩], true⟩],
    [some 0]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.penalty, "person giving, accepting, or carrying duel challenge", "ineligible to any office of trust/profit", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "person agreeing to duel outside State", "ineligible to any office of trust/profit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s14a, c_s15, c_s16, c_s17, c_s18, c_s2, c_s22, c_s23, c_s24, c_s3, c_s4, c_s5, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s14a, c_s15, c_s16, c_s17, c_s18, c_s2, c_s22, c_s23, c_s24, c_s3, c_s4, c_s5, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TII.N0
