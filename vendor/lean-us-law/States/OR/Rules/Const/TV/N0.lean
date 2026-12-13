import UsLaw.Kernel.Norm
import States.OR.Const.TV.S0

namespace States.OR.Rules.Const.TV.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TV.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TV.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TV.«s11»
noncomputable abbrev x3 : Sec := States.OR.Const.TV.«s12»
noncomputable abbrev x4 : Sec := States.OR.Const.TV.«s13»
noncomputable abbrev x5 : Sec := States.OR.Const.TV.«s14»
noncomputable abbrev x6 : Sec := States.OR.Const.TV.«s15»
noncomputable abbrev x7 : Sec := States.OR.Const.TV.«s15a»
noncomputable abbrev x8 : Sec := States.OR.Const.TV.«s15b»
noncomputable abbrev x9 : Sec := States.OR.Const.TV.«s16»
noncomputable abbrev x10 : Sec := States.OR.Const.TV.«s17»
noncomputable abbrev x11 : Sec := States.OR.Const.TV.«s18»
noncomputable abbrev x12 : Sec := States.OR.Const.TV.«s2»
noncomputable abbrev x13 : Sec := States.OR.Const.TV.«s3»
noncomputable abbrev x14 : Sec := States.OR.Const.TV.«s4»
noncomputable abbrev x15 : Sec := States.OR.Const.TV.«s5»
noncomputable abbrev x16 : Sec := States.OR.Const.TV.«s6»
noncomputable abbrev x17 : Sec := States.OR.Const.TV.«s7»
noncomputable abbrev x18 : Sec := States.OR.Const.TV.«s8a»
noncomputable abbrev x19 : Sec := States.OR.Const.TV.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.establishment, "Governor", "chief executive power vested in Governor", [], [], "", "4 years term", "", [], ""⟩,
        ⟨.prohibition, "person", "serve more than 8 of 12 years", [], [], "", "8 of 12 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Governor", "take care that laws be faithfully executed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Governor", "give Legislative Assembly information and recommendations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Governor", "convene Legislative Assembly by proclamation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s13 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Governor", "transact business with officers of government", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "require written information from departments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Governor", "grant reprieves, commutations, and pardons", [], ["treason"], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "suspend execution of treason sentence", [], [], "until reported to Legislative Assembly", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "grant pardon, commute, direct execution for treason", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "remit fines and forfeitures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "report reprieves, commutations, pardons, and remissions", [], [], "", "", "next meeting of Legislative Assembly", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩],
    [none]⟩

noncomputable def c_s15a : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Governor", "veto single appropriation items and emergency provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15b : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Legislative Assembly", "present passed bill to Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "sign bill or return with objections", [], [], "before becoming law", "", "", [], ""⟩,
        ⟨.duty, "house of origin", "enter objections and reconsider bill", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.procedure, "Legislative Assembly", "repass vetoed bill by two-thirds vote", [], [], "", "2/3 present members", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "unreturned bill", "becomes law after five days", [], ["general adjournment prevents return"], "", "5 days", "", [], ""⟩,
        ⟨.procedure, "Governor", "veto bill within thirty days after adjournment", [], [], "", "30 days", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "lay filed bill before Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "Governor", "publicly announce intention to file veto", [], [], "at least five days before", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s16 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "Governor", "appoint replacement for legislative recess or state vacancies", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "elective office vacancy", "filled at next general election", ["vacancy occurs over 61 days prior"], [], "", "61 days", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s17 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Governor", "issue writs of Election for legislative vacancies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s18 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "Governor and Secretary of State", "issue, sign, seal, and attest commissions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "person not US citizen", "eligible to Office of Governor", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person under thirty years old", "eligible to Office of Governor", [], ["succession under section 8a"], "", "30 years old", "", [], ""⟩,
        ⟨.prohibition, "person not resident for three years", "eligible to Office of Governor", [], [], "", "3 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "federal officer, state officer, foreign officer", "fill Office of Governor", [], ["otherwise provided in Constitution"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "qualified Electors", "elect Governor at legislative election times", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "election officers", "seal and transmit returns to Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Speaker of House", "open and publish returns before both houses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "candidate with highest votes", "elected Governor", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "elect Governor by joint vote on tie", [], [], "", "", "next regular session", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Legislative Assembly", "determine contested elections for Governor by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "Governor official term", "four years commencing as prescribed", [], [], "", "4 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8a : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "Secretary of State, Treasurer, President, Speaker", "succeed to Governor on vacancy or disability", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "elected successor Governor", "hold office for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State or State Treasurer", "appoint temporary person to fill vacated office", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person appointed under this section", "succeed to Governor by automatic succession", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "Governor", "command military and call out forces", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s15, c_s15a, c_s15b, c_s16, c_s17, c_s18, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8a, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s15, c_s15a, c_s15b, c_s16, c_s17, c_s18, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8a, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TV.N0
