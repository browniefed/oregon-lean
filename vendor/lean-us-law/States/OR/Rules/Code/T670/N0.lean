import UsLaw.Kernel.Norm
import States.OR.Code.T670.S0

namespace States.OR.Rules.Code.T670.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T670.«s670.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T670.«s670.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T670.«s670.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T670.«s670.275»
noncomputable abbrev x4 : Sec := States.OR.Code.T670.«s670.280»
noncomputable abbrev x5 : Sec := States.OR.Code.T670.«s670.283»
noncomputable abbrev x6 : Sec := States.OR.Code.T670.«s670.290»
noncomputable abbrev x7 : Sec := States.OR.Code.T670.«s670.300»
noncomputable abbrev x8 : Sec := States.OR.Code.T670.«s670.304»
noncomputable abbrev x9 : Sec := States.OR.Code.T670.«s670.306»
noncomputable abbrev x10 : Sec := States.OR.Code.T670.«s670.310»
noncomputable abbrev x11 : Sec := States.OR.Code.T670.«s670.315»
noncomputable abbrev x12 : Sec := States.OR.Code.T670.«s670.325»
noncomputable abbrev x13 : Sec := States.OR.Code.T670.«s670.335»
noncomputable abbrev x14 : Sec := States.OR.Code.T670.«s670.345»
noncomputable abbrev x15 : Sec := States.OR.Code.T670.«s670.350»
noncomputable abbrev x16 : Sec := States.OR.Code.T670.«s670.380»
noncomputable abbrev x17 : Sec := States.OR.Code.T670.«s670.400»
noncomputable abbrev x18 : Sec := States.OR.Code.T670.«s670.403»
noncomputable abbrev x19 : Sec := States.OR.Code.T670.«s670.406»
noncomputable abbrev x20 : Sec := States.OR.Code.T670.«s670.409»
noncomputable abbrev x21 : Sec := States.OR.Code.T670.«s670.415»
noncomputable abbrev x22 : Sec := States.OR.Code.T670.«s670.600»
noncomputable abbrev x23 : Sec := States.OR.Code.T670.«s670.605»
noncomputable abbrev x24 : Sec := States.OR.Code.T670.«s670.610»
noncomputable abbrev x25 : Sec := States.OR.Code.T670.«s670.700»
noncomputable abbrev x26 : Sec := States.OR.Code.T670.«s670.705»

noncomputable def c_s670_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "state board or commission", "waive examination educational requirement", ["satisfactory evidence enrolled and completion within deadline"], [], "within four months following exam month", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s670_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "candidate", "file completion evidence of waived educational requirement", [], [], "within four months", "", "", [], ""⟩,
        ⟨.duty, "state boards and commissions", "withhold certification until completion evidence furnished", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "affidavit of registrar or head", "deemed satisfactory evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "examination completion", "null, void, and of no effect", ["candidate fails to complete requirement"], [], "", "", "", [], ""⟩,
        ⟨.right, "state board or commission", "retain examination fee paid by candidate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s670_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.definition, "occupational or professional service", "authorized service under licensing board oversight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x2, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x2, "1/b", some 4⟩, [⟨.definition, "professional licensing board", "state entity authorizing occupational or professional service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.power, "professional licensing board", "consider relevant experience in lieu of education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [⟨.power, "professional licensing board", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s670_275 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.purpose, "Legislative Assembly", "coordinate functions and retain licensing boards' responsibilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s670_280 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.definition, "license", "includes registration, certification or permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.definition, "licensee", "includes registrant or certification/permit holder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.prohibition, "licensing board, commission, agency", "deny, suspend, revoke license solely for crime", [], ["ORS 342.143(3) or 342.175(3)"], "", "", "", [], ""⟩,
        ⟨.power, "licensing board, commission, agency", "consider conviction facts and intervening circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.power, "licensing board, commission, agency", "deny license or discipline for related conduct", [], ["ORS 342.143(3) and 342.175(3)"], "", "", "", [], ""⟩,
        ⟨.duty, "licensing board, commission, agency", "consider facts and circumstances regarding conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a", some 6⟩, [⟨.power, "person convicted of crime", "petition board for pre-education license determination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "licensing board, commission, agency", "charge reasonable fee for determination costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 7⟩, [⟨.power, "licensing board, commission, agency", "rescind favorable criminal determination", ["pending charges, omitted conviction, new conviction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b/A", some 8⟩, [], true⟩,
    ⟨⟨x4, "4/b/B", some 9⟩, [], true⟩,
    ⟨⟨x4, "4/b/C", some 10⟩, [], true⟩,
    ⟨⟨x4, "4/b/D", some 11⟩, [], true⟩,
    ⟨⟨x4, "4/c", some 12⟩, [⟨.duty, "licensing board, commission, agency", "reconsider adverse determination upon completed application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/d", some 13⟩, [], true⟩,
    ⟨⟨x4, "4/d/A", some 14⟩, [⟨.duty, "application reviewing entity", "make determination under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/d/B", some 15⟩, [⟨.effect, "determination under subsection", "subject to application confidentiality requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/d/C", some 16⟩, [⟨.effect, "determination under subsection", "not considered final board determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/e", some 17⟩, [⟨.effect, "subsection (4)", "does not prohibit non-conviction license denial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/f", some 18⟩, [⟨.power, "licensing board, commission, agency", "adopt rules to implement subsection (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/g", some 19⟩, [⟨.exemption, "Department and psilocybin regulation", "subsection (4) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s670_283 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "licensing power to suspend", "includes power to reinstate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "licensing power to suspend", "reinstate at a time certain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "licensing power to suspend", "reinstate when person fulfills conditions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s670_290 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "state agency or licensing board", "require questions about expunged juvenile record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "state agency or licensing board", "bar, discharge, refuse employment over expunged record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.prohibition, "state agency or licensing board", "deny, revoke, suspend license over expunged record", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s670_300 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "board", "annually select chairperson and vice chairperson", [], ["otherwise provided by law"], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "majority of board members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "board", "meet at least once annually", [], [], "not later than July 1", "", "", [], ""⟩,
        ⟨.duty, "board", "meet at call of chair or majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.right, "members of board", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s670_304 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "ORS 670.300 to 670.380", "apply to specified boards", [], ["otherwise specifically provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "3", some 2⟩, [], true⟩,
    ⟨⟨x8, "4", some 3⟩, [], true⟩,
    ⟨⟨x8, "5", some 4⟩, [], true⟩,
    ⟨⟨x8, "6", some 5⟩, [], true⟩,
    ⟨⟨x8, "7", some 6⟩, [], true⟩,
    ⟨⟨x8, "8", some 7⟩, [], true⟩,
    ⟨⟨x8, "9", some 8⟩, [], true⟩,
    ⟨⟨x8, "10", some 9⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s670_306 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "subsections (2) and (3)", "apply only to specified boards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x9, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x9, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x9, "2", some 7⟩, [⟨.duty, "board", "fix qualifications and appoint administrative officer", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "consult with Governor before appointing officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 8⟩, [⟨.prohibition, "administrative officer of board", "be member of that board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 9⟩, [⟨.duty, "board", "fix unclassified administrator's compensation", [], [], "", "", "under State Personnel Relations Law", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 10⟩, [⟨.power, "administrative officer", "appoint employees, prescribe duties, fix compensation", [], [], "", "", "under State Personnel Relations Law", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s670_310 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "licensing and advisory board", "make necessary or proper administrative rules", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "licensing and advisory board", "adopt a seal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s670_315 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "licensing or advisory board", "administer oaths, depositions, subpoenas for information", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.procedure, "board", "follow ORS 183.440 to compel obedience", ["person fails to obey subpoena"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s670_325 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.procedure, "professional licensing or advisory board", "conduct denial, suspension, revocation contested cases", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "professional licensing or advisory board", "institute circuit court proceeding to restrain violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "court injunction", "issued without actual damages; preserves liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "administrative law judge", "schedule and conduct referred hearings for board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "administrative law judge", "furnish complete written transcript to board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "administrative law judge", "administer oaths, issue summonses and subpoenas", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "administrative law judge", "place on probation, issue, suspend, revoke", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s670_335 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "licensing or advisory board", "pay fees into State Treasury monthly", [], ["otherwise provided by law"], "monthly", "", "", [], ""⟩,
        ⟨.appropriation, "General Fund", "continuous appropriation to board paying fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensing or advisory board", "pay necessary expenses after chair/administrator approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s670_345 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "professional organizations", "nominate at least three persons per vacancy", [], ["appointment of public members"], "at least 60 days before", "", "", [], ""⟩,
        ⟨.duty, "professional organizations", "certify nominees to appointing authority", [], ["appointment of public members"], "", "", "", [], ""⟩,
        ⟨.duty, "appointing officer or body", "consider nominees in selecting successor members", [], ["appointment of public members"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s670_350 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "licensing and advisory board", "administer qualification examination at least annually", [], [], "at least once each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s670_380 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "administrator", "enter reciprocal licensing agreement with another state", ["substantially similar standards", "board approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "administrator", "terminate reciprocal agreement upon standards disparity", ["approval of board"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s670_400 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "occupational or professional service", "authorized service under licensing board oversight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x17, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x17, "1/b", some 4⟩, [⟨.definition, "professional licensing board", "state entity authorizing occupational or professional service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 5⟩, [⟨.duty, "professional licensing board", "issue temporary authorization to military spouse", ["conditions in paragraphs (a) through (d)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x17, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x17, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x17, "2/d", some 9⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 11⟩, [⟨.effect, "temporary authorization", "valid until earliest of specified events", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/A", some 12⟩, [], true⟩,
    ⟨⟨x17, "3/a/B", some 13⟩, [], true⟩,
    ⟨⟨x17, "3/a/C", some 14⟩, [], true⟩,
    ⟨⟨x17, "3/b", some 15⟩, [⟨.effect, "temporary authorization", "not renewable", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "unauthorized person", "continue providing service without full authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 16⟩, [⟨.power, "professional licensing board", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s670_403 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.definition, "professional licensing board", "as defined in ORS 670.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.definition, "temporary authorization", "authorization issued under ORS 670.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.duty, "professional licensing board", "report temporary authorization data to legislative committee", [], [], "annually by December 31", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x18, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x18, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x18, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x18, "2/e", some 8⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s670_406 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.definition, "occupational or professional service", "authorized service under licensing board oversight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x19, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x19, "1/b", some 4⟩, [⟨.definition, "professional licensing board", "state entity authorizing occupational or professional service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 6⟩, [⟨.duty, "professional licensing board", "accept ITIN or federal ID number", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 7⟩, [⟨.duty, "professional licensing board", "accept only Social Security number", ["required by federal and state law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 8⟩, [⟨.power, "professional licensing board", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8]⟩

noncomputable def c_s670_409 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.definition, "occupational or professional service", "authorized service under licensing board oversight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x20, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x20, "1/b", some 4⟩, [⟨.definition, "professional licensing board", "state entity authorizing occupational or professional service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 5⟩, [⟨.duty, "professional licensing board", "study licensing of immigrants and refugees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "professional licensing board", "develop and implement methods reducing licensure barriers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 6⟩, [⟨.power, "professional licensing board", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s670_415 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "occupational or professional service", "authorized service under licensing board oversight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x21, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x21, "1/b", some 4⟩, [⟨.definition, "professional licensing board", "state entity authorizing occupational or professional service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 5⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 6⟩, [⟨.duty, "professional licensing board", "ensure staff receive culturally responsive training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 7⟩, [⟨.duty, "professional licensing board", "publish guidance regarding pathways for internationally educated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 8⟩, [⟨.power, "professional licensing board", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s670_600 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.definition, "Individual", "natural person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.definition, "Person", "meaning given in ORS 174.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.definition, "Services", "labor or services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 4⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 5⟩, [⟨.definition, "independent contractor", "person providing services free from control", [], [], "", "", "specified ORS chapters", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 6⟩, [⟨.definition, "independent contractor", "person customarily in independently established business", [], ["subsection (4)", "s:specified ORS chapters"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 7⟩, [⟨.definition, "independent contractor", "person licensed under ORS 671 or 701", ["license required under those chapters", "s:specified ORS chapters"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 8⟩, [⟨.definition, "independent contractor", "person responsible for other required licenses", [], [], "", "", "specified ORS chapters", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 9⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 10⟩, [], true⟩,
    ⟨⟨x22, "3/a/A", some 11⟩, [⟨.definition, "customarily engaged in independent business", "maintaining business location separate from service recipient", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a/B", some 12⟩, [⟨.definition, "customarily engaged in independent business", "maintaining business location in primary residential portion", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 13⟩, [], true⟩,
    ⟨⟨x22, "3/b/A", some 14⟩, [⟨.definition, "customarily engaged in independent business", "bearing risk of loss through fixed-price contracts", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b/B", some 15⟩, [⟨.definition, "customarily engaged in independent business", "bearing risk by correcting defective work", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b/C", some 16⟩, [⟨.definition, "customarily engaged in independent business", "bearing risk by warranting services provided", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b/D", some 17⟩, [⟨.definition, "customarily engaged in independent business", "bearing risk via indemnification or insurance", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 18⟩, [⟨.definition, "customarily engaged in independent business", "serving multiple persons or routinely marketing services", [], [], "", "any 3 of 3/a-3/e; t:within 12-month period", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/d", some 19⟩, [], true⟩,
    ⟨⟨x22, "3/d/A", some 20⟩, [⟨.definition, "customarily engaged in independent business", "significant investment by purchasing tools or equipment", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/d/B", some 21⟩, [⟨.definition, "customarily engaged in independent business", "significant investment by paying for premises", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/d/C", some 22⟩, [⟨.definition, "customarily engaged in independent business", "significant investment by paying for licenses or training", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/e", some 23⟩, [⟨.definition, "customarily engaged in independent business", "having authority to hire and fire assistants", [], [], "", "any 3 of 3/a-3/e", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 24⟩, [⟨.exemption, "person filing Schedule F", "subsection (2)(b) does not apply", ["provides farm labor on Schedule C"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 25⟩, [], true⟩,
    ⟨⟨x22, "5/a", some 26⟩, [⟨.effect, "creation or use of business entity", "does not alone establish independent contractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/b", some 27⟩, [⟨.effect, "individual or business entity", "may satisfy subsections (2), (3) or (4)", ["providing services through business entity"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s670_605 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "specified administrative agencies", "jointly adopt rules carrying out ORS 670.600", [], [], "", "", "in accordance with ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "specified administrative agencies", "cooperate to ensure consistent interpretation and application", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s670_610 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.definition, "independent contractor", "soccer referee or assistant referee", [], [], "", "", "for purposes of ORS chapter 653", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s670_700 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.establishment, "Department of Justice", "member of Interagency Compliance Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.establishment, "Department of Revenue", "member of Interagency Compliance Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.establishment, "Employment Department", "member of Interagency Compliance Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d", some 4⟩, [⟨.establishment, "Department of Consumer and Business Services", "member of Interagency Compliance Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/e", some 5⟩, [⟨.establishment, "Bureau of Labor and Industries", "member of Interagency Compliance Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/f", some 6⟩, [⟨.establishment, "Construction Contractors Board", "member of Interagency Compliance Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/g", some 7⟩, [⟨.establishment, "State Landscape Contractors Board", "member of Interagency Compliance Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/h", some 8⟩, [⟨.establishment, "other state agencies entering agreement", "member of Interagency Compliance Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 9⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 10⟩, [⟨.duty, "Interagency Compliance Network", "work to establish worker classification consistency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 11⟩, [⟨.duty, "Interagency Compliance Network", "gather and share cash-payment noncompliance info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 12⟩, [⟨.duty, "Interagency Compliance Network", "gather and share worker misclassification info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 13⟩, [⟨.duty, "Interagency Compliance Network", "develop audit methods for cash-payment noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/e", some 14⟩, [⟨.duty, "Interagency Compliance Network", "conduct joint audits of noncompliant persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/f", some 15⟩, [⟨.duty, "Interagency Compliance Network", "identify compliance opportunities and obstacles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/g", some 16⟩, [⟨.duty, "Interagency Compliance Network", "create coordinated worker classification enforcement process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/h", some 17⟩, [⟨.duty, "Interagency Compliance Network", "engage in public outreach on worker classification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/i", some 18⟩, [⟨.power, "Interagency Compliance Network", "take appropriate action improving tax or employment compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 19⟩, [⟨.duty, "agencies in subsection (1)(a) to (g)", "enter intergovernmental agreement coordinating efforts", [], [], "", "", "", [], ""⟩,
        ⟨.power, "other interested state agency", "become member by entering agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 20⟩, [⟨.power, "network member agency", "enter agreement providing info to another member", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recipient agency", "use provided info only to enforce compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 21⟩, [⟨.exemption, "Interagency Compliance Network meetings", "ORS 192.610 to 192.705 do not apply", ["for subsection (2) purposes"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s670_705 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "member agencies of network", "prepare biennial report on network activities", [], [], "once every two years", "", "", [], ""⟩,
        ⟨.procedure, "member agencies of network", "provide biennial report to Governor and Legislature", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s670_010, c_s670_020, c_s670_030, c_s670_275, c_s670_280, c_s670_283, c_s670_290, c_s670_300, c_s670_304, c_s670_306, c_s670_310, c_s670_315, c_s670_325, c_s670_335, c_s670_345, c_s670_350, c_s670_380, c_s670_400, c_s670_403, c_s670_406, c_s670_409, c_s670_415, c_s670_600, c_s670_605, c_s670_610, c_s670_700, c_s670_705]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s670_010, c_s670_020, c_s670_030, c_s670_275, c_s670_280, c_s670_283, c_s670_290, c_s670_300, c_s670_304, c_s670_306, c_s670_310, c_s670_315, c_s670_325, c_s670_335, c_s670_345, c_s670_350, c_s670_380, c_s670_400, c_s670_403, c_s670_406, c_s670_409, c_s670_415, c_s670_600, c_s670_605, c_s670_610, c_s670_700, c_s670_705].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T670.N0
