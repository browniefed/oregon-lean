import UsLaw.Kernel.Norm
import States.OR.Const.TVII_Amended.S0

namespace States.OR.Rules.Const.TVII_Amended.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TVII_Amended.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TVII_Amended.«s1a»
noncomputable abbrev x2 : Sec := States.OR.Const.TVII_Amended.«s2»
noncomputable abbrev x3 : Sec := States.OR.Const.TVII_Amended.«s2a»
noncomputable abbrev x4 : Sec := States.OR.Const.TVII_Amended.«s2b»
noncomputable abbrev x5 : Sec := States.OR.Const.TVII_Amended.«s3»
noncomputable abbrev x6 : Sec := States.OR.Const.TVII_Amended.«s4»
noncomputable abbrev x7 : Sec := States.OR.Const.TVII_Amended.«s5»
noncomputable abbrev x8 : Sec := States.OR.Const.TVII_Amended.«s6»
noncomputable abbrev x9 : Sec := States.OR.Const.TVII_Amended.«s7»
noncomputable abbrev x10 : Sec := States.OR.Const.TVII_Amended.«s8»
noncomputable abbrev x11 : Sec := States.OR.Const.TVII_Amended.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.establishment, "State", "vest judicial power in supreme and created courts", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "legal voters", "elect judges for six-year term", [], [], "", "6 years", "", [], ""⟩,
        ⟨.right, "judges", "receive compensation provided by law", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "diminish judge compensation during term", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s1a : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "judge of any court", "retire at calendar year end reaching 75", [], [], "calendar year end reaching 75", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "Legislative Assembly or people", "fix mandatory retirement age down to 70", [], [], "", "not earlier than age 70", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "Legislative Assembly or people", "provide for recalling retired judges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "Legislative Assembly or people", "authorize or require retirement for incapacity", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "judge elected prior to ratification", "term not affected by this section", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "courts, jurisdiction, judicial system", "remain as constituted until provided by law", [], ["expressly changed by amendment"], "", "", "", [], ""⟩,
        ⟨.power, "Supreme Court", "take original jurisdiction in prerogative writs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2a : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Supreme Court", "appoint retired or inferior judges temporarily", ["empowered by law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Supreme Court", "appoint bar members as temporary inferior judges", ["empowered by law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "Supreme Court", "assign inferior judges temporarily outside district", ["empowered by law"], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointed or assigned judge", "has powers and duties of regular judge", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s2b : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "laws creating or defining inferior courts", "applicable to all judicial districts", [], ["section 23, Article IV"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "laws creating or defining inferior courts", "applicable to designated classes of districts", [], ["section 23, Article IV"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.effect, "laws creating or defining inferior courts", "applicable to particular judicial districts", [], ["section 23, Article IV"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.right, "litigant in actions at law", "trial by jury", ["value in controversy exceeds $750"], [], "", "exceeds $750", "", [], ""⟩,
        ⟨.prohibition, "court of this state", "re-examine fact tried by jury", [], ["no evidence to support verdict"], "", "", "", [], ""⟩,
        ⟨.right, "either party", "attach testimony and instructions to exceptions bill", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "affirm judgment notwithstanding trial error", ["judgment was such as should be"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "direct proper judgment entered below", ["judgment appealed from should be changed"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Supreme Court", "convict criminal defendant of greater offense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "Legislative Assembly", "appoint terms of supreme court by law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "hold one term at seat annually", [], [], "", "1 term annually", "", [], ""⟩,
        ⟨.duty, "Supreme Court judges", "file concise decision statements with Secretary", [], [], "at close of each term", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "Legislative Assembly", "provide for selecting juries and juror qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "Legislative Assembly", "provide for drawing separate grand jurors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "Legislative Assembly", "provide for empaneling multiple grand juries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.duty, "Legislative Assembly", "provide for grand jury vacation sitting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 5⟩, [⟨.effect, "grand jury", "consists of seven jurors chosen by lot", [], [], "", "7 jurors", "", [], ""⟩,
        ⟨.effect, "indictment", "requires concurrence of five grand jurors", [], [], "", "5 jurors", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [⟨.prohibition, "State", "charge felony in circuit court without indictment", [], ["subsections (4) and (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [⟨.power, "district attorney", "charge felony on information upon indictment waiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 8⟩, [⟨.power, "district attorney", "charge felony on information after hearing or waiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 9⟩, [⟨.duty, "district attorney", "format information substantially as indictment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "file amended indictment or information when defective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 10⟩, [⟨.effect, "three-fourths of jury", "may render verdict in civil cases", [], [], "", "3/4 jury", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.prohibition, "State", "impeach public officers", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State", "try officer delinquency as criminal offense", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "public officer", "dismissal from office and further legal punishment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "Supreme Court judge", "take, subscribe, transmit prescribed oath", [], [], "before entering duties", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "Supreme Court", "remove, suspend, or censure judge", [], [], "", "", "for specified misconduct", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.effect, "grounds for judge discipline", "conviction of felony or moral turpitude", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.effect, "grounds for judge discipline", "wilful misconduct relating to judicial duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.effect, "grounds for judge discipline", "wilful or persistent failure to perform", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.effect, "grounds for judge discipline", "generally incompetent performance of duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [⟨.effect, "grounds for judge discipline", "wilful violation of judicial conduct rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [⟨.effect, "grounds for judge discipline", "habitual drunkenness or illegal drug use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 7⟩, [⟨.effect, "statutory and constitutional methods", "exclusive methods of judge discipline", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.procedure, "Legislative Assembly", "provide juries of six to eleven jurors", [], [], "", "6 to 11 jurors", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s1a, c_s2, c_s2a, c_s2b, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s1a, c_s2, c_s2a, c_s2b, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TVII_Amended.N0
