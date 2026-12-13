import UsLaw.Kernel.Norm
import States.OR.Code.T608.S0

namespace States.OR.Rules.Code.T608.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T608.«s608.015»
noncomputable abbrev x1 : Sec := States.OR.Code.T608.«s608.310»
noncomputable abbrev x2 : Sec := States.OR.Code.T608.«s608.320»
noncomputable abbrev x3 : Sec := States.OR.Code.T608.«s608.330»
noncomputable abbrev x4 : Sec := States.OR.Code.T608.«s608.340»
noncomputable abbrev x5 : Sec := States.OR.Code.T608.«s608.350»
noncomputable abbrev x6 : Sec := States.OR.Code.T608.«s608.360»
noncomputable abbrev x7 : Sec := States.OR.Code.T608.«s608.370»
noncomputable abbrev x8 : Sec := States.OR.Code.T608.«s608.380»
noncomputable abbrev x9 : Sec := States.OR.Code.T608.«s608.390»
noncomputable abbrev x10 : Sec := States.OR.Code.T608.«s608.400»
noncomputable abbrev x11 : Sec := States.OR.Code.T608.«s608.510»
noncomputable abbrev x12 : Sec := States.OR.Code.T608.«s608.990»

noncomputable def c_s608_015 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "open range", "area where livestock may run at large", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.penalty, "person permitting trespassing livestock", "liable for damage to enclosed land", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person seeking damages", "plead and prove adequate fence", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "adequacy of fence", "determined by customs of good husbandry", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fence existence and adequacy", "questions of fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.purpose, "subsection (2)", "does not modify ORS 608.310 to 608.400", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s608_310 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "railroad owner, lessee or agent", "erect and maintain lawful fences", [], ["crossings", "platted cities", "station grounds"], "", "", "", [], ""⟩,
        ⟨.duty, "railroad owner, lessee or agent", "erect and maintain farm crossings, gates, guards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "railroad owner, lessee or agent", "fence and install crossings within 3 months", [], [], "within three months of operation", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "prescribe farm crossings by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "Department of Transportation", "prescribe different fence description by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.power, "Department of Transportation", "suspend operation of section by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s608_320 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.penalty, "violator of ORS 608.310", "forfeit and pay $100 per mile", [], [], "", "$100 per mile or crossing", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Attorney General or prosecuting attorney", "compel compliance by mandamus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "ORS 608.310 to 608.330", "cumulative to existing remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s608_330 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "any person", "leave open farm gate or rail bars", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "justices of the peace", "original jurisdiction for section violations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s608_340 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.penalty, "railroad owner, lessee or agent", "liable for livestock killed or injured", ["caused by train on unfenced track"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s608_350 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "railroad track", "deemed fenced only if guarded within 100-feet", [], [], "", "not more than 100 feet", "", [], ""⟩,
        ⟨.effect, "lawful fence", "county lawful fence deemed lawful under section", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "complete natural defenses", "deemed fence when forming continuous guard", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s608_360 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "proof of killing or injury", "conclusive evidence of negligence", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contributory negligence", "may be defense; range presence not contributory", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "plaintiff's willful intent", "defeats recovery of damages", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s608_370 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.procedure, "plaintiff", "serve railroad via authorized agent in county", [], [], "", "", "action under ORS 608.340", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s608_380 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "railroad owner, operator or agent", "immediately notify sheriff of livestock accident", [], [], "immediately", "", "", [], ""⟩,
        ⟨.duty, "railroad owner, operator or agent", "deliver written livestock description to sheriff", [], [], "within reasonable time", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s608_390 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "sheriff", "immediately notify brand inspector and deliver statement", [], [], "immediately", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s608_400 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "brand inspector or sheriff", "examine marks and notify owner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "publish description in county newspaper", ["owner remains unknown"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s608_510 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.exemption, "owner or occupant of premises", "not required to fence against hogs", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "hog owner or possessor", "permit hog to run at large", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s608_990 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.penalty, "violator of ORS 608.330", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.penalty, "violator of ORS 608.380", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.penalty, "violator of ORS 608.510", "Class D violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s608_015, c_s608_310, c_s608_320, c_s608_330, c_s608_340, c_s608_350, c_s608_360, c_s608_370, c_s608_380, c_s608_390, c_s608_400, c_s608_510, c_s608_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s608_015, c_s608_310, c_s608_320, c_s608_330, c_s608_340, c_s608_350, c_s608_360, c_s608_370, c_s608_380, c_s608_390, c_s608_400, c_s608_510, c_s608_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T608.N0
