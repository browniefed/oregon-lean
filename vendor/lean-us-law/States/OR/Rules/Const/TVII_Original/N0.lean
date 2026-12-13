import UsLaw.Kernel.Norm
import States.OR.Const.TVII_Original.S0

namespace States.OR.Rules.Const.TVII_Original.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TVII_Original.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TVII_Original.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TVII_Original.«s11»
noncomputable abbrev x3 : Sec := States.OR.Const.TVII_Original.«s12»
noncomputable abbrev x4 : Sec := States.OR.Const.TVII_Original.«s13»
noncomputable abbrev x5 : Sec := States.OR.Const.TVII_Original.«s14»
noncomputable abbrev x6 : Sec := States.OR.Const.TVII_Original.«s15»
noncomputable abbrev x7 : Sec := States.OR.Const.TVII_Original.«s16»
noncomputable abbrev x8 : Sec := States.OR.Const.TVII_Original.«s17»
noncomputable abbrev x9 : Sec := States.OR.Const.TVII_Original.«s19»
noncomputable abbrev x10 : Sec := States.OR.Const.TVII_Original.«s2»
noncomputable abbrev x11 : Sec := States.OR.Const.TVII_Original.«s20»
noncomputable abbrev x12 : Sec := States.OR.Const.TVII_Original.«s21»
noncomputable abbrev x13 : Sec := States.OR.Const.TVII_Original.«s3»
noncomputable abbrev x14 : Sec := States.OR.Const.TVII_Original.«s4»
noncomputable abbrev x15 : Sec := States.OR.Const.TVII_Original.«s5»
noncomputable abbrev x16 : Sec := States.OR.Const.TVII_Original.«s6»
noncomputable abbrev x17 : Sec := States.OR.Const.TVII_Original.«s7»
noncomputable abbrev x18 : Sec := States.OR.Const.TVII_Original.«s8»
noncomputable abbrev x19 : Sec := States.OR.Const.TVII_Original.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.establishment, "State of Oregon", "vest judicial power in specified courts", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "invest justices of peace with judicial powers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "create municipal courts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Legislative Assembly", "provide election of Supreme and Circuit judges", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "county electors", "elect County Judge for four-year term", [], [], "", "4 years", "", [], ""⟩,
        ⟨.duty, "County Judge", "hold County Court at times regulated", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "County Court", "has probate, commissioner, limited jurisdiction", [], [], "", "civil under $500", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide election of two Commissioners or board", [], [], "", "2 commissioners", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s13 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "County Judge", "grant preliminary injunctions and authorized writs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "County Judge", "decide habeas corpus questions within jurisdiction limit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "counties under ten thousand", "reimbursed for court expenses by fees", [], [], "", "", "counties under 10,000", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "electors", "elect County Clerk for two-year term", [], [], "", "2 years", "", [], ""⟩,
        ⟨.duty, "County Clerk", "keep county records and act as clerk", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "authorize separate clerks and recorder", ["voters exceed 1200"], [], "", "exceed 1200", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s16 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "electors", "elect sheriff for two-year term", [], [], "", "2 years", "", [], ""⟩,
        ⟨.duty, "sheriff", "serve as ministerial officer of courts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s17 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "district electors", "elect sufficient prosecuting attorneys", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "prosecuting attorneys", "act as law officers and perform duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s19 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "State", "impeach public officers", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State", "try officer delinquency as criminal offenses", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "public officer", "dismissal and further punishment prescribed by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "Supreme Court", "consists of four justices elected in districts", [], [], "", "4 justices", "", [], ""⟩,
        ⟨.duty, "Supreme Court justices", "be citizens and three-year residents", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "increase justices and districts up to seven", [], [], "", "max 7", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "remove judge or force relocation by redistricting", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "Governor", "remove judge or prosecutor on joint resolution", ["two-thirds of each house concurs"], [], "", "2/3 vote", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "Supreme Court judge", "take, subscribe, transmit prescribed oath", [], [], "before entering duties", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.procedure, "first chosen Judges", "allot initial staggered terms among themselves", [], [], "", "2, 4, 6 years", "", [], ""⟩,
        ⟨.procedure, "electors", "elect judges every two years for six-year term", [], [], "", "6 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "electors", "fill Supreme Court vacancy by election", [], ["vacancy expires next election"], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "fill Supreme Court vacancy by appointment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "judge with shortest term", "serve as Chief Justice", [], ["holding by appointment"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "Supreme Court", "jurisdiction only to revise Circuit Court decisions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court judges", "participate only if not trying cause below", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.procedure, "Legislative Assembly", "appoint Supreme Court terms by law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "hold one annual term at seat", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court judges", "file written decision statements with Secretary", [], [], "at close of term", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Supreme Court Justice", "hold Circuit Court twice yearly per county", [], [], "twice per year", "", "each organized county", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "Circuit Courts", "possess all residual judicial power and jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Circuit Courts", "exercise appellate and supervisory control over inferior tribunals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s15, c_s16, c_s17, c_s19, c_s2, c_s20, c_s21, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s15, c_s16, c_s17, c_s19, c_s2, c_s20, c_s21, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TVII_Original.N0
