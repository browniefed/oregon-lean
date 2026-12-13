import UsLaw.Kernel.Norm
import States.OR.Code.T111.S0

namespace States.OR.Rules.Code.T111.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T111.«s111.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T111.«s111.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T111.«s111.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T111.«s111.055»
noncomputable abbrev x4 : Sec := States.OR.Code.T111.«s111.075»
noncomputable abbrev x5 : Sec := States.OR.Code.T111.«s111.085»
noncomputable abbrev x6 : Sec := States.OR.Code.T111.«s111.095»
noncomputable abbrev x7 : Sec := States.OR.Code.T111.«s111.105»
noncomputable abbrev x8 : Sec := States.OR.Code.T111.«s111.115»
noncomputable abbrev x9 : Sec := States.OR.Code.T111.«s111.175»
noncomputable abbrev x10 : Sec := States.OR.Code.T111.«s111.185»
noncomputable abbrev x11 : Sec := States.OR.Code.T111.«s111.200»
noncomputable abbrev x12 : Sec := States.OR.Code.T111.«s111.205»
noncomputable abbrev x13 : Sec := States.OR.Code.T111.«s111.215»
noncomputable abbrev x14 : Sec := States.OR.Code.T111.«s111.218»
noncomputable abbrev x15 : Sec := States.OR.Code.T111.«s111.225»
noncomputable abbrev x16 : Sec := States.OR.Code.T111.«s111.235»
noncomputable abbrev x17 : Sec := States.OR.Code.T111.«s111.241»
noncomputable abbrev x18 : Sec := States.OR.Code.T111.«s111.245»
noncomputable abbrev x19 : Sec := States.OR.Code.T111.«s111.255»
noncomputable abbrev x20 : Sec := States.OR.Code.T111.«s111.275»

noncomputable def c_s111_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "abate", "reduce devise due to estate's insufficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "action", "suits and legal proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "administration", "proceeding relating to decedent's estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "advancement", "gift to satisfy heir's or devisee's share", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "assets", "real, personal and intangible property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "claim", "liabilities of decedent in contract, tort, otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "court or probate court", "court vested with probate jurisdiction under 111.075", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "decedent", "person who has died", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/a", some 9⟩, [⟨.definition, "descendant", "person descended from specific ancestor including adoptees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/b", some 10⟩, [⟨.definition, "descendant", "excludes descendant of living descendant", [], [], "", "", "referring to intestate succession", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 11⟩, [⟨.definition, "devise", "property disposed of by a will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 12⟩, [⟨.definition, "devise", "dispose of property by a will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 13⟩, [⟨.definition, "devisee", "person designated in will to receive devise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 14⟩, [⟨.definition, "distributee", "person entitled under will or intestate succession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 15⟩, [⟨.definition, "domicile", "place of abode intended as permanent home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a", some 17⟩, [⟨.definition, "estate", "real and personal property of decedent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b", some 18⟩, [⟨.definition, "estate", "includes personal property of Oregon domiciliary wherever situated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 19⟩, [⟨.definition, "funeral", "disposition of decedent's remains and related observances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 20⟩, [⟨.definition, "general devise", "devise chargeable generally on estate not specific", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 21⟩, [⟨.definition, "heir", "person entitled under intestate succession upon death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/a", some 23⟩, [⟨.definition, "interested person", "person with property right or claim against estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/b", some 24⟩, [⟨.definition, "interested person", "includes heir, devisee, child, spouse or creditor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/c", some 25⟩, [], true⟩,
    ⟨⟨x0, "19/c/A", some 26⟩, [⟨.definition, "interested person", "includes fiduciary representing interested person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/c/B", some 29⟩, [⟨.definition, "interested person", "includes written designee controlling gametes or embryos", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "20", some 30⟩, [⟨.definition, "intestate", "dying without valid will disposing of estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "21", some 31⟩, [⟨.definition, "intestate succession", "succession to property of intestate decedent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "22", some 32⟩, [⟨.definition, "issue", "descendant or descendants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23", some 33⟩, [⟨.definition, "net estate", "property except family support, expenses, claims, taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "24", some 34⟩, [⟨.definition, "net intestate estate", "net estate not effectively disposed of by will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "25", some 35⟩, [⟨.definition, "personal property", "all property other than real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "26", some 36⟩, [⟨.definition, "personal representative", "executor or administrator excluding special administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "27", some 37⟩, [⟨.definition, "property", "real and personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "28", some 38⟩, [⟨.definition, "real property", "legal and equitable interests in land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "29", some 39⟩, [⟨.definition, "settlement", "full process of administration, distribution, and closing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "30", some 40⟩, [⟨.definition, "specific devise", "devise of specific identified thing or part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "31", some 41⟩, [⟨.definition, "will", "codicil and instrument appointing representative, revoking, reviving", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s111_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "chapter 591, Oregon Laws 1969", "applies to wills of decedents dying after", [], ["specifically provided otherwise in chapter 591"], "on July 1, 1970", "", "", [], ""⟩,
        ⟨.effect, "will executed before July 1, 1970", "lawfully executed if ORS 112.255 applies", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "will executed before July 1, 1970", "construction governed by law at execution", [], ["contrary intent established by will"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s111_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "Oregon Tax Court", "not probate court; limited to tax appeals", [], [], "", "", "ORS chapters 111 to 116", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s111_055 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "county court probate jurisdiction", "transferred to circuit courts", [], ["Gilliam, Grant, Harney, Malheur, Sherman, Wheeler"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "circuit court probate jurisdiction", "transferred to county courts", [], [], "", "", "Gilliam, Grant, Harney, Malheur, Sherman, Wheeler", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s111_075 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "probate jurisdiction", "vested in specified county courts and circuit courts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s111_085 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.effect, "probate court jurisdiction", "includes appointment and qualification of representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.effect, "probate court jurisdiction", "includes probate and contest of wills", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.effect, "probate court jurisdiction", "includes determination of heirship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.effect, "probate court jurisdiction", "includes determining title and rights in property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [⟨.effect, "probate court jurisdiction", "includes administration, settlement and distribution of estates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/f", some 6⟩, [⟨.effect, "probate court jurisdiction", "includes construction of wills", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/g", some 7⟩, [⟨.effect, "probate court jurisdiction", "includes guardianships and conservatorships", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/h", some 8⟩, [⟨.effect, "probate court jurisdiction", "includes supervising representatives, guardians and conservators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/i", some 9⟩, [⟨.effect, "probate court jurisdiction", "includes appointing testamentary trustee when vacant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 10⟩, [⟨.effect, "distributees of Oregon estate", "subject to Oregon court jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "distributee accepting distribution", "submits personally to Oregon court jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 11⟩, [⟨.effect, "this section", "does not preclude other jurisdictional methods", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s111_095 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "probate court", "exercise powers of circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "determinations, orders and judgments", "same validity as circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "probate court", "make declaratory judgments in estate administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 4⟩, [⟨.power, "court", "compel attendance, inquiry responses, document production", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 5⟩, [⟨.power, "court", "exercise jurisdiction over fiduciary transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 6⟩, [⟨.power, "court", "surcharge fiduciary and surety for breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d", some 7⟩, [⟨.power, "court", "determine ownership of title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/e", some 8⟩, [⟨.power, "court", "require delivery of decedent's property possession", [], ["subject to ORS chapter 90"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/f", some 9⟩, [⟨.power, "court", "require fiduciary produce property condition records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/g", some 10⟩, [⟨.power, "court", "remove fiduciary in interested persons' best interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/h", some 11⟩, [⟨.power, "court", "appoint successor fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/i", some 12⟩, [⟨.power, "court", "impose conditions and limitations upon fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/j", some 13⟩, [⟨.power, "court", "rule on estate administration matters", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s111_105 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "any court", "retry or reexamine probate issue", [], ["appropriate to court of record"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.procedure, "appellant", "appeal from circuit court to Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.procedure, "appellant", "appeal from county court under ORS 5.120", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s111_115 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.permission, "county court", "transfer estate proceeding to circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "county court", "transfer proceeding if county judge interested", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 3⟩, [⟨.duty, "county clerk", "certify and file records in circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 4⟩, [⟨.effect, "circuit court", "vested with jurisdiction over proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s111_175 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "presiding judge or county judge", "appoint probate commissioner and deputies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge or county judge", "prescribe duties of appointed commissioners", [], ["subject to ORS 111.185"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s111_185 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "probate commissioner or deputy", "act upon uncontested appointment and probate petitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "probate commissioner or deputy", "enter orders, admit wills, set bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.power, "probate commissioner or deputy", "appoint court visitors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 4⟩, [⟨.permission, "probate commissioner or deputy", "refer presented matter to judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [⟨.effect, "commissioner order or judgment", "subject to modification by judge", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 6⟩, [⟨.right, "interested person", "object to commissioner order or judgment", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.power, "judge", "set aside or modify order or judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 7⟩, [⟨.effect, "commissioner orders and judgments", "same effect as made by judge", [], ["unless set aside or modified"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s111_200 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.definition, "Probate proceeding", "proceeding under specified chapters for estate administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x11, "1/b/A", some 3⟩, [⟨.exemption, "summary determination of claim", "excluded from probate proceeding definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/B", some 4⟩, [⟨.exemption, "declaratory judgment action", "excluded from probate proceeding definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 5⟩, [⟨.exemption, "probate proceedings", "ORCP and Oregon Evidence Code inapplicable", [], ["otherwise provided in specified sections"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 6⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 7⟩, [⟨.effect, "ORCP 12", "applies to any probate proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 8⟩, [⟨.effect, "specified ORCP rules", "apply to contested issue in probate proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 9⟩, [⟨.effect, "Oregon Evidence Code", "applies to contested issue in probate proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [], true⟩,
    ⟨⟨x11, "4/a", some 11⟩, [⟨.definition, "Plaintiff", "party asserting claim for relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 12⟩, [], true⟩,
    ⟨⟨x11, "4/b/A", some 13⟩, [⟨.definition, "Defendant", "party against whom claim is asserted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b/B", some 14⟩, [⟨.definition, "Defendant", "party objecting to petition or motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b/C", some 15⟩, [⟨.definition, "Defendant", "party subject to show cause order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a", some 17⟩, [], true⟩,
    ⟨⟨x11, "5/a/A", some 18⟩, [⟨.definition, "contested issue", "petition or motion for declaratory judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/B", some 19⟩, [⟨.definition, "contested issue", "petition to remove court-appointed fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/C", some 20⟩, [⟨.definition, "contested issue", "petition or motion for affirmative relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/D", some 21⟩, [⟨.definition, "contested issue", "petition or motion to apportion wrongful death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/E", some 22⟩, [], true⟩,
    ⟨⟨x11, "5/a/E/i", some 23⟩, [⟨.definition, "contested issue", "nonrepresentative motion regarding personal representative bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/E/ii", some 24⟩, [⟨.definition, "contested issue", "nonrepresentative petition to restrict representative powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/E/iii", some 25⟩, [⟨.definition, "contested issue", "nonrepresentative petition to determine heirship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/E/iv", some 26⟩, [⟨.definition, "contested issue", "nonrepresentative petition for instructions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/E/v", some 27⟩, [⟨.definition, "contested issue", "nonrepresentative petition to appoint alternate fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/F", some 28⟩, [⟨.definition, "contested issue", "petition or motion with filed objection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/G", some 29⟩, [⟨.definition, "contested issue", "petition, motion, order determined by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/b", some 30⟩, [], true⟩,
    ⟨⟨x11, "5/b/A", some 31⟩, [⟨.exemption, "petition for summary review", "not contested issue in probate proceeding", [], ["unless otherwise determined by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/b/B", some 32⟩, [⟨.exemption, "petition for summary claim determination", "not contested issue in probate proceeding", [], ["unless otherwise determined by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/b/C", some 33⟩, [⟨.exemption, "application for order directing claim payment", "not contested issue in probate proceeding", [], ["unless otherwise determined by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 34⟩, [⟨.purpose, "legislature", "section does not affect proof burdens", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s111_205 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.procedure, "petitioner", "commence probate proceeding by filing petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.exemption, "pleadings in probate courts", "no particular forms required", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "file written pleadings with perjury declaration", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "declarant physically outside US", "make unsworn declaration under specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.prohibition, "parties", "jury trial in probate proceeding", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s111_215 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/a/A", some 2⟩, [⟨.duty, "person giving notice", "include contact information and interest nature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/B", some 3⟩, [⟨.duty, "person giving notice", "include statement of objection filing place, deadline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/C", some 4⟩, [⟨.duty, "person giving notice", "include statement requiring plain concise objection basis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 5⟩, [⟨.duty, "person giving notice", "accompany notice with copies of relevant documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 7⟩, [⟨.duty, "petitioner or filer", "give notice to representative and interested persons", [], ["otherwise specifically provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 8⟩, [⟨.duty, "person giving notice", "give notice to represented person's fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 9⟩, [⟨.duty, "person giving notice", "give notice to minor's parents and minor", ["minor 14 or older"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 10⟩, [⟨.definition, "parent", "parent under ORS 419A.004 with rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 11⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 14⟩, [⟨.procedure, "person giving notice", "give notice by first class mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 15⟩, [⟨.procedure, "person giving notice", "give notice by personal delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 16⟩, [⟨.procedure, "person giving notice", "give notice by electronic mail", ["written consent or agency rules allow"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/d", some 17⟩, [⟨.procedure, "person giving notice", "give notice to appeared person's attorney", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "person giving notice", "need not send notice to represented person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/e", some 18⟩, [⟨.procedure, "person giving notice", "publish notice once weekly for three weeks", ["residence or business unknown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/f", some 19⟩, [⟨.power, "court", "authorize alternative suitable method of notice", ["upon good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/a", some 21⟩, [⟨.duty, "person giving notice", "give notice at least 15 days prior", [], ["otherwise ordered or provided"], "15 days before objection or hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 22⟩, [⟨.duty, "person giving notice", "last publish notice at least 15 days", [], [], "15 days before objection or hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 23⟩, [⟨.duty, "person giving notice", "file proof of notice in proceeding", [], [], "at or before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 24⟩, [⟨.effect, "time computation", "determined under ORS 174.120 and 174.125", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 14, some 15, some 16, some 17, some 18, some 19, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s111_218 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "filing party", "make proof of service for required notices", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "filing party", "no proof of service if notice not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.procedure, "filing party", "file proof of service on document or separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "filing party", "make proof of publication under ORCP 7 F", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s111_225 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.right, "guardian, conservator, or competent person", "waive notice by writing or court appearance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s111_235 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.permission, "interested person or personal representative", "file written objection to petition or motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.duty, "objector", "include plain concise statement of objection basis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.duty, "objector", "serve objection on specified persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.duty, "objector", "file objection on or before final date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [⟨.power, "court", "sign proposed order or judgment without notice", ["no objections filed or all withdrawn"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s111_241 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "court", "require hearing on petition or motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "court", "hold hearing if unwithdrawn objection filed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s111_245 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.procedure, "party", "prove will by certified copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.procedure, "party", "prove foreign will by certified foreign order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.procedure, "party", "prove letters by certified copy of letters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [⟨.procedure, "party", "prove foreign document by certified copy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s111_255 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.permission, "party", "attach certified translation of non-English document", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "person relying in good faith", "not prejudiced by inaccuracy of unobjected translation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s111_275 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.power, "court", "enter limited judgment on representative appointment/removal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.power, "court", "enter limited judgment in will contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.power, "court", "enter limited judgment for delivery of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.power, "court", "enter limited judgment determining property title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/e", some 5⟩, [⟨.power, "court", "enter limited judgment for support or elective share", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/f", some 6⟩, [⟨.power, "court", "enter limited judgment on final accounting objection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/g", some 7⟩, [⟨.power, "court", "enter limited judgment for declaratory judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/h", some 8⟩, [⟨.power, "court", "enter limited judgment awarding expenses under ORS 116.183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/i", some 9⟩, [⟨.power, "court", "enter limited judgment on surcharge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/j", some 10⟩, [⟨.power, "court", "enter limited judgment specified by Chief Justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/k", some 11⟩, [⟨.power, "court", "enter limited judgment finally determining rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 12⟩, [⟨.power, "court", "enter limited judgment", ["determines no just reason for delay"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "court", "limited judgment need not reflect delay determination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def all : List Coverage := [c_s111_005, c_s111_015, c_s111_025, c_s111_055, c_s111_075, c_s111_085, c_s111_095, c_s111_105, c_s111_115, c_s111_175, c_s111_185, c_s111_200, c_s111_205, c_s111_215, c_s111_218, c_s111_225, c_s111_235, c_s111_241, c_s111_245, c_s111_255, c_s111_275]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s111_005, c_s111_015, c_s111_025, c_s111_055, c_s111_075, c_s111_085, c_s111_095, c_s111_105, c_s111_115, c_s111_175, c_s111_185, c_s111_200, c_s111_205, c_s111_215, c_s111_218, c_s111_225, c_s111_235, c_s111_241, c_s111_245, c_s111_255, c_s111_275].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T111.N0
