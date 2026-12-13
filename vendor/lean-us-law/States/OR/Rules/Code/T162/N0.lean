import UsLaw.Kernel.Norm
import States.OR.Code.T162.S0

namespace States.OR.Rules.Code.T162.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T162.«s162.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T162.«s162.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T162.«s162.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T162.«s162.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T162.«s162.055»
noncomputable abbrev x5 : Sec := States.OR.Code.T162.«s162.065»
noncomputable abbrev x6 : Sec := States.OR.Code.T162.«s162.075»
noncomputable abbrev x7 : Sec := States.OR.Code.T162.«s162.085»
noncomputable abbrev x8 : Sec := States.OR.Code.T162.«s162.095»
noncomputable abbrev x9 : Sec := States.OR.Code.T162.«s162.105»
noncomputable abbrev x10 : Sec := States.OR.Code.T162.«s162.115»
noncomputable abbrev x11 : Sec := States.OR.Code.T162.«s162.117»
noncomputable abbrev x12 : Sec := States.OR.Code.T162.«s162.118»
noncomputable abbrev x13 : Sec := States.OR.Code.T162.«s162.119»
noncomputable abbrev x14 : Sec := States.OR.Code.T162.«s162.121»
noncomputable abbrev x15 : Sec := States.OR.Code.T162.«s162.135»
noncomputable abbrev x16 : Sec := States.OR.Code.T162.«s162.145»
noncomputable abbrev x17 : Sec := States.OR.Code.T162.«s162.155»
noncomputable abbrev x18 : Sec := States.OR.Code.T162.«s162.165»
noncomputable abbrev x19 : Sec := States.OR.Code.T162.«s162.175»
noncomputable abbrev x20 : Sec := States.OR.Code.T162.«s162.185»
noncomputable abbrev x21 : Sec := States.OR.Code.T162.«s162.193»
noncomputable abbrev x22 : Sec := States.OR.Code.T162.«s162.195»
noncomputable abbrev x23 : Sec := States.OR.Code.T162.«s162.205»
noncomputable abbrev x24 : Sec := States.OR.Code.T162.«s162.225»
noncomputable abbrev x25 : Sec := States.OR.Code.T162.«s162.235»
noncomputable abbrev x26 : Sec := States.OR.Code.T162.«s162.245»
noncomputable abbrev x27 : Sec := States.OR.Code.T162.«s162.247»
noncomputable abbrev x28 : Sec := States.OR.Code.T162.«s162.255»
noncomputable abbrev x29 : Sec := States.OR.Code.T162.«s162.257»
noncomputable abbrev x30 : Sec := States.OR.Code.T162.«s162.265»
noncomputable abbrev x31 : Sec := States.OR.Code.T162.«s162.275»
noncomputable abbrev x32 : Sec := States.OR.Code.T162.«s162.285»
noncomputable abbrev x33 : Sec := States.OR.Code.T162.«s162.295»
noncomputable abbrev x34 : Sec := States.OR.Code.T162.«s162.305»
noncomputable abbrev x35 : Sec := States.OR.Code.T162.«s162.315»
noncomputable abbrev x36 : Sec := States.OR.Code.T162.«s162.325»
noncomputable abbrev x37 : Sec := States.OR.Code.T162.«s162.335»
noncomputable abbrev x38 : Sec := States.OR.Code.T162.«s162.345»
noncomputable abbrev x39 : Sec := States.OR.Code.T162.«s162.355»
noncomputable abbrev x40 : Sec := States.OR.Code.T162.«s162.365»
noncomputable abbrev x41 : Sec := States.OR.Code.T162.«s162.367»
noncomputable abbrev x42 : Sec := States.OR.Code.T162.«s162.369»
noncomputable abbrev x43 : Sec := States.OR.Code.T162.«s162.375»
noncomputable abbrev x44 : Sec := States.OR.Code.T162.«s162.385»
noncomputable abbrev x45 : Sec := States.OR.Code.T162.«s162.405»
noncomputable abbrev x46 : Sec := States.OR.Code.T162.«s162.415»
noncomputable abbrev x47 : Sec := States.OR.Code.T162.«s162.425»
noncomputable abbrev x48 : Sec := States.OR.Code.T162.«s162.455»
noncomputable abbrev x49 : Sec := States.OR.Code.T162.«s162.465»

noncomputable def c_s162_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "pecuniary benefit", "gain or advantage in money or interests", [], ["reported contribution without quid pro quo"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.definition, "public servant", "public official defined in ORS 244.020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.definition, "public servant", "advisor, consultant, or assistant to government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.definition, "public servant", "person nominated, elected, or appointed to position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 5⟩, [⟨.definition, "public servant", "jurors", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s162_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.penalty, "person", "bribe giving", ["confers pecuniary benefit intending official influence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "bribe giving", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.penalty, "public servant", "bribe receiving", ["solicits pecuniary benefit intending official influence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.penalty, "public servant", "bribe receiving", ["accepts pecuniary benefit upon agreement of influence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.effect, "bribe receiving", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "defendant", "defense that benefit resulted from extortion/coercion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "lack of qualification or jurisdiction", "no defense to bribery prosecution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_055 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "benefit", "gain or advantage to beneficiary or third-party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "material", "matter that could have affected proceeding outcome", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "materiality of false statement", "question of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.definition, "statement", "representation of fact, opinion, belief, mental state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.definition, "sworn statement", "statement knowingly given under oath or affirmation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.definition, "unsworn declaration", "has meaning given in ORS 194.805", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s162_065 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.penalty, "person", "perjury", ["knowingly makes false material sworn statement/declaration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "perjury", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_075 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.penalty, "person", "false swearing", ["knowingly makes false sworn statement or declaration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "false swearing", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_085 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.penalty, "person", "unsworn falsification", ["knowingly makes false written statement for benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "unsworn falsification", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_095 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "inadmissibility under evidence rules", "no defense to perjury or false swearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "irregular oath or affirmation administration", "no defense to perjury or false swearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "mistaken belief of immateriality", "no defense to perjury or false swearing", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s162_105 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.right, "defendant", "retraction defense", ["voluntary complete retraction", "same proceeding", "before submission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.definition, "official proceeding", "proceeding receiving sworn statements before official body", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "statements in separate trial stages", "made in course of same proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s162_115 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩],
    [none]⟩

noncomputable def c_s162_117 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.penalty, "person", "public investment fraud", ["knowingly makes false statement to influence Treasury"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "public investment fraud", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "public investment fraud", "classified as crime category 6", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.definition, "action of the State Treasury", "includes applications, agreements, loans, releases of security", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_118 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩],
    [none]⟩

noncomputable def c_s162_119 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "violation of ORS 162.117", "incident of racketeering activity in criminal actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "cause of action in 30.862", "incident of racketeering activity in civil actions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_121 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩],
    [none]⟩

noncomputable def c_s162_135 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x15, "1/a/A", some 2⟩, [⟨.definition, "contraband", "controlled substances under ORS 475.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a/B", some 3⟩, [⟨.definition, "contraband", "drug paraphernalia under ORS 475.525", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a/C", some 4⟩, [⟨.definition, "contraband", "currency possessed by confined person", [], ["paragraph 1 b"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a/D", some 5⟩, [⟨.definition, "contraband", "prohibited article whose use endangers security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 6⟩, [⟨.definition, "contraband", "does not include authorized work release currency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 7⟩, [⟨.definition, "correctional facility", "place used for confinement under court order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 8⟩, [⟨.definition, "currency", "paper money and coins within correctional institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 9⟩, [⟨.definition, "custody", "actual or constructive restraint by officer", [], ["detention in facility or state hospital"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 10⟩, [⟨.definition, "escape", "unlawful departure from custody or correctional facility", [], ["failure to comply with ORS 135.245"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 11⟩, [], true⟩,
    ⟨⟨x15, "6/a", some 12⟩, [⟨.definition, "youth correction facility", "youth correction facility under ORS 420.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/b", some 13⟩, [⟨.definition, "youth correction facility", "detention facility under ORS 419A.004", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 14⟩, [⟨.definition, "state hospital", "Oregon State Hospital or similar hospital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 15⟩, [⟨.definition, "unauthorized departure", "departure from facility not deemed correctional; failure-to-return", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s162_145 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.penalty, "person", "escape in the third degree", ["escapes from custody"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.right, "person escaping", "defense that custody was illegal arrest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.effect, "escape in the third degree", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s162_155 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.penalty, "person", "escape in the second degree", ["uses or threatens force escaping custody"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.penalty, "person", "escape in the second degree", ["escapes custody imposed for felony conviction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.penalty, "person", "escape in the second degree", ["escapes from correctional facility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.penalty, "person", "escape in the second degree", ["unauthorized departure from state under PSRB"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 5⟩, [⟨.effect, "escape in the second degree", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s162_165 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.penalty, "person", "escape in the first degree", ["aided by person present uses/threatens force"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.penalty, "person", "escape in the first degree", ["uses or threatens dangerous or deadly weapon"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.effect, "escape in the first degree", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_175 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.penalty, "person", "unauthorized departure", ["makes unauthorized departure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.penalty, "person", "unauthorized departure", ["not confined adult", "aids unauthorized departure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.effect, "unauthorized departure", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_185 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.penalty, "person", "supplying contraband", ["knowingly introduces contraband into institution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.penalty, "person", "supplying contraband", ["confined", "knowingly makes obtains possesses contraband"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.effect, "supplying contraband", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_193 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s162_195 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.penalty, "person", "failure to appear second degree", ["fails to appear after misdemeanor conditional release"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.penalty, "person", "failure to appear second degree", ["fails to appear after misdemeanor forced release"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 3⟩, [⟨.effect, "failure to appear second degree", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_205 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.penalty, "person", "failure to appear first degree", ["fails to appear after felony conditional release"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.penalty, "person", "failure to appear first degree", ["fails to appear after felony forced release"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.effect, "failure to appear first degree", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_225 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.definition, "Firefighter", "fire/forestry employee or volunteer combating fires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.definition, "Official proceeding", "proceeding receiving sworn statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.definition, "Physical evidence", "article, object, record or physical evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.definition, "Public record", "materials recorded in government office by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [⟨.definition, "Testimony", "statements offered by witness in proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s162_235 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.prohibition, "person", "obstruct administration of law or government function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.prohibition, "person", "act as notary public without commission", ["with intent to defraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.prohibition, "person", "act as immigration consultant in violation", ["with intent to defraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 5⟩, [⟨.exemption, "person", "obstruction of unlawful action or arrest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 6⟩, [⟨.exemption, "person", "informing another of civil or constitutional rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 7⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7]⟩

noncomputable def c_s162_245 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "person", "assist peace officer upon command", [], ["unreasonably refuses"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.exemption, "person", "informing another of civil or constitutional rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.penalty, "person violating section", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s162_247 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.prohibition, "person", "prevent officer performing lawful duties knowingly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [], true⟩,
    ⟨⟨x27, "3/a", some 3⟩, [⟨.exemption, "person", "engaging in passive resistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 4⟩, [⟨.exemption, "person", "informing another of civil or constitutional rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 5⟩, [⟨.prohibition, "state", "arrest or charge person under section", ["arrested/charged for same conduct"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s162_255 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.duty, "person", "assist firefighter in extinguishing fire upon command", [], ["unreasonably refuses"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.prohibition, "person", "intentionally disobey lawful order near fire", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [⟨.exemption, "news organization reporter", "refusing to assist firefighting operations", ["does not unreasonably interfere"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 4⟩, [⟨.penalty, "person violating section", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s162_257 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.prohibition, "person", "prevent firefighter/EMS provider performing lawful duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.definition, "emergency medical services provider", "meaning given that term in ORS 682.025", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s162_265 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.prohibition, "person", "bribe witness to influence testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.prohibition, "person", "bribe witness to avoid legal process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.prohibition, "person", "bribe witness to be absent from proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 4⟩, [⟨.penalty, "person violating section", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s162_275 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.prohibition, "witness", "solicit or accept bribe to influence testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.prohibition, "witness", "solicit or accept bribe to avoid process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/c", some 3⟩, [⟨.prohibition, "witness", "solicit or accept bribe to be absent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 4⟩, [⟨.penalty, "witness violating section", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s162_285 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.prohibition, "person", "tamper with witness regarding testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.prohibition, "person", "tamper with witness regarding absence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 3⟩, [⟨.penalty, "person violating section", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_295 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.prohibition, "person", "destroy, alter or conceal physical evidence", ["intent to affect official proceeding"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.prohibition, "person", "make, produce or offer false evidence", ["intent to affect official proceeding"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.prohibition, "person", "prevent production of physical evidence", ["intent to affect official proceeding"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 4⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s162_305 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.prohibition, "person", "tamper with public record without authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.penalty, "person tampering with public records", "Class A misdemeanor", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.penalty, "person tampering with Lottery records", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def c_s162_315 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "person", "resist peace or probation officer making arrest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.definition, "Arrest", "meaning given in ORS 133.005 including booking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.definition, "Parole and probation officer", "meaning given in ORS 181A.355", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 4⟩, [⟨.definition, "Resists", "force creating substantial risk of injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 5⟩, [⟨.effect, "lack of legal authority for arrest", "no defense if under official color", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 6⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s162_325 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.prohibition, "person", "harbor or conceal felony offender", ["intent to hinder prosecution or benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.prohibition, "person", "warn felony offender of impending discovery", ["intent to hinder prosecution or benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.prohibition, "person", "provide means of avoiding discovery", ["intent to hinder prosecution or benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/d", some 4⟩, [⟨.prohibition, "person", "obstruct aid in discovery or apprehension", ["intent to hinder prosecution or benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/e", some 5⟩, [⟨.prohibition, "person", "suppress physical evidence aiding discovery", ["intent to hinder prosecution or benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/f", some 6⟩, [⟨.prohibition, "person", "aid in securing proceeds of crime", ["intent to hinder prosecution or benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 7⟩, [⟨.penalty, "person violating section", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s162_335 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.prohibition, "person", "accept benefit for not reporting felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_345 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.effect, "principal offender not apprehended or convicted", "no defense for hindering or compounding", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s162_355 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.prohibition, "person", "issue or deliver simulated legal process", ["intent to harass, injure or defraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.definition, "Civil or criminal process", "document or order issued for legal purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x39, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x39, "2/a/C", some 5⟩, [], true⟩,
    ⟨⟨x39, "2/a/D", some 6⟩, [], true⟩,
    ⟨⟨x39, "2/b", some 7⟩, [⟨.definition, "Person", "meaning in ORS 161.015 or specified entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 8⟩, [⟨.penalty, "person violating section", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s162_365 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.prohibition, "person", "act in assumed character of public servant", ["intent to benefit, defraud or unlawful"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [], true⟩,
    ⟨⟨x40, "2/a", some 2⟩, [⟨.effect, "nonexistent pretended office or title", "no defense to criminal impersonation prosecution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/b", some 3⟩, [⟨.effect, "nonexistent pretended government unit", "no defense to criminal impersonation prosecution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/a", some 5⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 6⟩, [⟨.penalty, "person impersonating peace officer or judge", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 7⟩, [⟨.definition, "public servant", "includes active member or military veteran", [], [], "", "", "this section", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7]⟩

noncomputable def c_s162_367 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.prohibition, "person", "use false ID or uniform to impersonate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.penalty, "person violating section", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [], true⟩,
    ⟨⟨x41, "3/a", some 3⟩, [⟨.definition, "False law enforcement identification", "badge or ID not lawfully issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/a/A", some 4⟩, [], true⟩,
    ⟨⟨x41, "3/a/B", some 5⟩, [], true⟩,
    ⟨⟨x41, "3/b", some 6⟩, [⟨.definition, "Law enforcement uniform", "uniform likely causing belief of peace officer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s162_369 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.prohibition, "person", "possess false law enforcement ID card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.definition, "false law enforcement identification card", "card identifying possessor not lawfully issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x42, "3/b", some 4⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s162_375 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.prohibition, "person", "knowingly initiate false report to emergency organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/a", some 3⟩, [⟨.duty, "court", "order repayment of response costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x43, "3/b/A", some 5⟩, [⟨.duty, "court", "impose unspendable sentence of at least 10 days", ["SWAT deployed"], [], "", "at least 10 days", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/b/B", some 6⟩, [⟨.duty, "court", "impose unspendable sentence of at least 30 days", ["SWAT deployed causing death/injury"], [], "", "at least 30 days", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s162_385 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [], true⟩,
    ⟨⟨x44, "1/a", some 1⟩, [⟨.prohibition, "person", "give false ID info to officer", ["officer issuing citation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/b", some 2⟩, [⟨.prohibition, "person", "give false ID info to officer", ["outstanding warrant for person's arrest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 3⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s162_405 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.prohibition, "public servant", "knowingly violate statute relating to office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.penalty, "public servant violating section", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_415 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x46, "1/a/A", some 2⟩, [⟨.prohibition, "public servant", "fail to perform official duty knowingly", ["intent to obtain benefit or harm"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/a/B", some 3⟩, [⟨.prohibition, "public servant", "perform unauthorized exercise in official duties", ["intent to obtain benefit or harm"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 4⟩, [⟨.prohibition, "supervisory employee", "disregard risk of injury or sex crime", ["violating ORS 162.405"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b/A", some 5⟩, [], true⟩,
    ⟨⟨x46, "1/b/B", some 6⟩, [], true⟩,
    ⟨⟨x46, "1/b/C", some 7⟩, [], true⟩,
    ⟨⟨x46, "2", some 8⟩, [⟨.penalty, "person violating section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 9⟩, [], true⟩,
    ⟨⟨x46, "3/a", some 10⟩, [⟨.definition, "Supervisory employee", "person with authority over other employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/b", some 11⟩, [⟨.definition, "Vulnerable person", "meaning given that term in ORS 136.427", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s162_425 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.prohibition, "public servant", "acquire pecuniary interest using nonpublic official information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.penalty, "public servant violating section", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s162_455 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.penalty, "non-member disrupting legislative proceedings", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s162_465 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.prohibition, "person", "influence legislator without disclosing true interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [⟨.penalty, "person violating section", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s162_005, c_s162_015, c_s162_025, c_s162_035, c_s162_055, c_s162_065, c_s162_075, c_s162_085, c_s162_095, c_s162_105, c_s162_115, c_s162_117, c_s162_118, c_s162_119, c_s162_121, c_s162_135, c_s162_145, c_s162_155, c_s162_165, c_s162_175, c_s162_185, c_s162_193, c_s162_195, c_s162_205, c_s162_225, c_s162_235, c_s162_245, c_s162_247, c_s162_255, c_s162_257, c_s162_265, c_s162_275, c_s162_285, c_s162_295, c_s162_305, c_s162_315, c_s162_325, c_s162_335, c_s162_345, c_s162_355, c_s162_365, c_s162_367, c_s162_369, c_s162_375, c_s162_385, c_s162_405, c_s162_415, c_s162_425, c_s162_455, c_s162_465]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s162_005, c_s162_015, c_s162_025, c_s162_035, c_s162_055, c_s162_065, c_s162_075, c_s162_085, c_s162_095, c_s162_105, c_s162_115, c_s162_117, c_s162_118, c_s162_119, c_s162_121, c_s162_135, c_s162_145, c_s162_155, c_s162_165, c_s162_175, c_s162_185, c_s162_193, c_s162_195, c_s162_205, c_s162_225, c_s162_235, c_s162_245, c_s162_247, c_s162_255, c_s162_257, c_s162_265, c_s162_275, c_s162_285, c_s162_295, c_s162_305, c_s162_315, c_s162_325, c_s162_335, c_s162_345, c_s162_355, c_s162_365, c_s162_367, c_s162_369, c_s162_375, c_s162_385, c_s162_405, c_s162_415, c_s162_425, c_s162_455, c_s162_465].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T162.N0
