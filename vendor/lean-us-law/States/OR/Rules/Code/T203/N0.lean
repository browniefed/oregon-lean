import UsLaw.Kernel.Norm
import States.OR.Code.T203.S0

namespace States.OR.Rules.Code.T203.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T203.«s203.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T203.«s203.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T203.«s203.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T203.«s203.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T203.«s203.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T203.«s203.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T203.«s203.055»
noncomputable abbrev x7 : Sec := States.OR.Code.T203.«s203.060»
noncomputable abbrev x8 : Sec := States.OR.Code.T203.«s203.065»
noncomputable abbrev x9 : Sec := States.OR.Code.T203.«s203.075»
noncomputable abbrev x10 : Sec := States.OR.Code.T203.«s203.085»
noncomputable abbrev x11 : Sec := States.OR.Code.T203.«s203.105»
noncomputable abbrev x12 : Sec := States.OR.Code.T203.«s203.111»
noncomputable abbrev x13 : Sec := States.OR.Code.T203.«s203.115»
noncomputable abbrev x14 : Sec := States.OR.Code.T203.«s203.132»
noncomputable abbrev x15 : Sec := States.OR.Code.T203.«s203.135»
noncomputable abbrev x16 : Sec := States.OR.Code.T203.«s203.145»
noncomputable abbrev x17 : Sec := States.OR.Code.T203.«s203.148»
noncomputable abbrev x18 : Sec := States.OR.Code.T203.«s203.230»
noncomputable abbrev x19 : Sec := States.OR.Code.T203.«s203.240»
noncomputable abbrev x20 : Sec := States.OR.Code.T203.«s203.710»
noncomputable abbrev x21 : Sec := States.OR.Code.T203.«s203.720»
noncomputable abbrev x22 : Sec := States.OR.Code.T203.«s203.725»
noncomputable abbrev x23 : Sec := States.OR.Code.T203.«s203.730»
noncomputable abbrev x24 : Sec := States.OR.Code.T203.«s203.740»
noncomputable abbrev x25 : Sec := States.OR.Code.T203.«s203.750»
noncomputable abbrev x26 : Sec := States.OR.Code.T203.«s203.760»
noncomputable abbrev x27 : Sec := States.OR.Code.T203.«s203.770»
noncomputable abbrev x28 : Sec := States.OR.Code.T203.«s203.810»

noncomputable def c_s203_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "each county", "sue and be sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "each county", "purchase and hold lands and personalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.power, "each county", "make all necessary contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.power, "each county", "do necessary acts regarding county property", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s203_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "county", "contract to purchase or lease-option property", ["repayment within 30 years", "payments subject to appropriation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.effect, "section powers", "are in addition to existing county powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s203_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.definition, "governing body", "representative body vested with legislative power", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s203_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "county governing body or electors", "exercise authority over county concern by ordinance", [], [], "", "", "within county", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.purpose, "ORS 203.035", "grant power liberally to counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "county officer selection change ordinance", "takes effect upon elector approval", [], [], "primary, general, or odd-year November", "", "", [], ""⟩,
        ⟨.prohibition, "county governing body", "change mode of selecting county assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.purpose, "ORS 203.035", "preserves elector initiative powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s203_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.prohibition, "county", "apply police power ordinance inside city", [], ["city consent", "inactive city without elected officials"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s203_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.exemption, "charter county or other statutory ordinance", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.effect, "county governing body ordinance", "shall read specified ordaining clause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.effect, "elector ordinance", "shall read specified ordaining clause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.procedure, "county governing body", "read ordinance in open meeting", [], ["subsections (4) and (5)"], "two days 13 days apart", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.procedure, "county governing body", "adopt emergency ordinance at single meeting", [], ["taxation ordinances", "subsection (5)", "no quorum"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [], true⟩,
    ⟨⟨x5, "5/a", some 7⟩, [⟨.procedure, "county governing body", "read ordinance by title only", ["no member requests full reading"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 8⟩, [⟨.procedure, "county governing body", "read ordinance by title only", ["copies available", "notice given"], [], "one week before first reading", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b/A", some 9⟩, [], true⟩,
    ⟨⟨x5, "5/b/B", some 10⟩, [], true⟩,
    ⟨⟨x5, "6", some 11⟩, [⟨.effect, "ordinance read by title", "void if substantially changed", [], ["changed sections read in full"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 12⟩, [⟨.procedure, "county governing body", "record ayes and nays in proceedings", [], [], "upon final vote", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 13⟩, [⟨.duty, "chairperson and recording secretary", "sign adopted ordinance with date and titles", [], [], "upon adoption", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 14⟩, [⟨.effect, "nonemergency ordinance", "takes effect on 90th day", [], ["later date", "elector referral"], "", "", "", [], ""⟩,
        ⟨.effect, "referred ordinance", "takes effect upon majority approval", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "emergency ordinance", "may take effect immediately upon adoption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s203_055 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "county taxation ordinance", "takes effect only upon elector approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s203_060 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "county ordinances", "subject to judicial review and invalidation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s203_065 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.penalty, "violator of county ordinance", "Class A violation", [], ["ORS 153.025"], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "establish higher specific fine violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.permission, "county", "prosecute violator or bring civil proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "declared nuisance", "constitutes nuisance in all proceedings", [], ["declared void by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "court clerk", "pay remainder to county treasurer", [], [], "after deducting court costs", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.power, "peace officer", "enforce ordinance adopted under ORS 203.035", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s203_075 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "charter, ordinance, or other statute", "prevails over listed improvement statutes", ["conflict arises"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s203_085 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.procedure, "county", "hold referred measure or office election", [], ["subsection (3)"], "second Tuesday in March", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.procedure, "county", "hold referred measure or office election", [], ["subsection (3)"], "third Tuesday in May", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.procedure, "county", "hold referred measure or office election", [], ["subsection (3)"], "fourth Tuesday in August", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.procedure, "county", "hold referred measure or office election", [], ["subsection (3)"], "first Tuesday after first Monday November", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 5⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 6⟩, [⟨.procedure, "county", "hold non-referred measure election", [], ["subsection (3)"], "third Tuesday in May", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 7⟩, [⟨.procedure, "county", "hold non-referred measure election", [], ["subsection (3)"], "first Tuesday after first Monday November", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 8⟩, [⟨.power, "county governing body", "hold emergency election on other date", ["emergency found by resolution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 11⟩, [⟨.duty, "county governing body", "hold public hearing on emergency findings", [], [], "before scheduling emergency election", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 14⟩, [⟨.procedure, "county", "file election notice and documents", [], [], "at least 47 days before", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 11, some 14]⟩

noncomputable def c_s203_105 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.establishment, "Governor's office", "service delivery technical assistance program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.power, "service delivery program", "award and administer service delivery innovation grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.power, "service delivery program", "contract to provide technical assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.power, "service delivery program", "convene task forces and work groups", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s203_111 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.establishment, "county court", "governing body of county; quorum majority", [], ["provided by charter"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s203_115 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "county governing body", "change statutory fee amount", [], [], "within six months after setting", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s203_132 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "county governing body", "include outside or city property in assessment", [], ["conditions (1)(a) to (1)(d)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.effect, "outside or city property assessment", "county must have financing authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "other governing body", "approve improvement by resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.duty, "other governing body", "approve assessment of property by resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.duty, "county governing body", "exercise assessment authority same as within county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 5⟩, [⟨.right, "owners of assessed outside property", "same rights and remedies as county owners", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s203_135 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "county governing body", "exercise eminent domain under ORS chapter 35", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "3", some 2⟩, [], true⟩,
    ⟨⟨x15, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s203_145 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.definition, "board", "board of county commissioners or court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "board", "appoint legal counsel; provide facilities", [], ["charter provides otherwise"], "", "", "", [], ""⟩,
        ⟨.duty, "board", "reimburse counsel for necessary expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.effect, "appointed legal counsel", "has civil authority of district attorney", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s203_148 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "county governing body", "establish Public Land Corner Preservation Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Public Land Corner Preservation Fund", "pay surveyor expenses for survey corners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "county governing body", "establish recording fee under ORS 205.130", ["notice and hearing held"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "county clerk", "deposit collections monthly with county treasurer", [], [], "at least once monthly", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s203_230 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "county court", "abolish county judge; create third commissioner", [], ["county charter", "judicial functions exist"], "", "", "", [], ""⟩,
        ⟨.power, "county court", "refer abolition order to people", [], [], "primary or general election", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.effect, "nominees for county judge", "become candidates for county commissioner", ["operative after primary, before general"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.effect, "person elected county judge", "takes office as county commissioner", ["operative after general election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.duty, "former county judge", "serve as third commissioner until term ends", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county electors", "elect third commissioner at next general election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 5⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 6⟩, [⟨.power, "county court", "specify different compensation for third commissioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 7⟩, [⟨.power, "county court", "specify different powers and duties for commissioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/c", some 8⟩, [⟨.power, "county court", "specify commissioner serves as board chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 9⟩, [⟨.duty, "former county judge", "serve as board chairperson until term ends", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s203_240 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.effect, "board of county commissioners", "has powers, duties of county court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.effect, "board of county commissioners", "consists of three commissioners; quorum majority", [], ["charter or ordinance provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.duty, "board of county commissioners", "appoint chairperson from among number", [], ["ORS 203.230", "order issued"], "until first Monday in January", "", "", [], ""⟩,
        ⟨.effect, "longest-serving commissioner", "acts as chairperson", ["two members cannot agree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 4⟩, [⟨.effect, "statutory references to county court", "considered reference to county commissioners", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s203_710 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "county officer designations", "extend to officers designated under charter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "references to county court", "include board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.definition, "legally called election", "primary or general election held countywide", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s203_720 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "electors of county", "adopt, amend, revise, repeal charter", [], [], "", "", "at legally called election", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "charter or county legislation", "provide method for electors to amend charter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.effect, "charter amendment provisions", "prevail over conflicting state statutes", [], ["statutes effective after Jan 1 1961"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/a", some 4⟩, [⟨.procedure, "electors of county", "decide charter adoption or change by majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 5⟩, [⟨.power, "county", "amend charter to require heightened vote", [], [], "", "", "revenue-generating measures", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5]⟩

noncomputable def c_s203_725 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "proposed charter amendment sponsor", "embrace only one subject and connected matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.procedure, "county governing body", "submit multiple charter amendments separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.effect, "single-subject charter rules", "prevail over conflicting charter or local legislation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s203_730 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "appointed committee", "propose county charter", ["resolution or petition filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.procedure, "county court", "adopt resolution requesting charter committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.procedure, "electors of county", "file petition requesting charter committee", [], [], "", "at least 4 percent of gubernatorial vote", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.duty, "county clerk", "give written notice of resolution", [], [], "within 5 days of filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.duty, "county clerk", "verify petition signatures; certify sufficiency findings", [], [], "within 15 days of filing", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "give written notice of sufficient petition", [], [], "immediately upon finding sufficiency", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s203_740 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "appointing authorities", "appoint charter committee", [], [], "within 60 days", "", "", [], ""⟩,
        ⟨.effect, "charter committee", "only one in existence at once", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x24, "2/a/A", some 3⟩, [⟨.right, "county court majority", "appoint four charter committee members", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/B", some 4⟩, [⟨.right, "county legislative delegation majority", "appoint four additional members", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/C", some 5⟩, [⟨.right, "majority of eight appointees", "appoint one additional member", [], [], "", "at least 5 of 8", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 6⟩, [⟨.duty, "county clerk", "call meeting of appointing authority", ["appointment not made within 45 days"], [], "within 15 days of 45-day period", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 7⟩, [⟨.duty, "charter committee members", "be county electors", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "charter committee members", "engage in county business inconsistent with duties", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "appointing authority", "deliver signed written appointment notice to clerk", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "appointive authority member", "serve on charter committee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "make appointment", ["authority fails within 60 days"], [], "within 10 days of 60-day period", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 8⟩, [⟨.effect, "committee member terms", "run from sufficiency certification or resolution filing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "committee member terms", "expire on charter election or two years", [], ["county court extends term by resolution"], "", "", "", [], ""⟩,
        ⟨.duty, "appointing authority", "fill committee vacancy for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "fill committee vacancy", ["authority fails within 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 9⟩, [⟨.duty, "committee members", "meet and organize", [], [], "within 80 days after terms run", "", "", [], ""⟩,
        ⟨.effect, "majority of committee", "constitutes quorum", [], [], "", "", "", [], ""⟩,
        ⟨.power, "committee", "adopt operational rules", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "committee", "prohibit public attendance at meetings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s203_750 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.appropriation, "county court", "make available committee funds", [], ["ORS 294.305 to 294.565"], "", "at least $500 or $0.01/elector", "", [], ""⟩,
        ⟨.duty, "committee members", "serve without pay", [], [], "", "", "", [], ""⟩,
        ⟨.power, "committee", "employ persons or contract for services", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "committee employees", "exempt from civil service", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "furnish free adequate office space", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "county court", "appropriate additional money for committee", [], ["ORS 294.305 to 294.565"], "", "", "", [], ""⟩,
        ⟨.duty, "committee", "submit expenditure budget to county court", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "approved budget", "limits authorized committee expenditures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "transfer unexpended balance to general fund", [], ["other provision at appropriation"], "", "", "", [], ""⟩,
        ⟨.power, "county treasurer", "disburse committee funds on its order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "committee", "conduct interviews and make investigations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officials and employees", "cooperate and provide assistance to committee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s203_760 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "committee", "submit proposed charter to clerk", [], [], "not later than 90th day before election", "", "", [], ""⟩,
        ⟨.duty, "committee", "conduct at least one public hearing", [], [], "before submitting to county clerk", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "submit proposed charter to district attorney", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ballot title", "subject to judicial review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "proposed charter", "takes effect on fixed day", ["approved by majority vote"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.effect, "charter receiving greatest affirmative votes", "adopted", ["two or more conflicting charters approved"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s203_770 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "canvassing body", "make duplicate certificates of adopted charter", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "canvassing body", "deposit one copy with Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "keep one copy as permanent record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "all courts", "take judicial notice of either copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "section requirements", "apply to charter amendments, revisions, repeals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s203_810 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.definition, "County law", "charter and county legislation or ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.definition, "County offense", "crime or offense defined by county law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 4⟩, [⟨.effect, "justice and circuit courts", "jurisdiction of county offenses", [], ["provided otherwise by county law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 5⟩, [⟨.duty, "district attorney", "prosecute county offenses", [], ["county governing body elects county counsel", "provided otherwise by county law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 6⟩, [⟨.procedure, "courts and prosecutor", "follow state practice and procedure", [], ["provided otherwise by county law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 7⟩, [⟨.effect, "justice and circuit courts", "jurisdiction of county civil proceedings", [], ["provided otherwise by county law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 8⟩, [⟨.procedure, "court", "enforce county offense judgments per ORS 52.600", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def all : List Coverage := [c_s203_010, c_s203_015, c_s203_030, c_s203_035, c_s203_040, c_s203_045, c_s203_055, c_s203_060, c_s203_065, c_s203_075, c_s203_085, c_s203_105, c_s203_111, c_s203_115, c_s203_132, c_s203_135, c_s203_145, c_s203_148, c_s203_230, c_s203_240, c_s203_710, c_s203_720, c_s203_725, c_s203_730, c_s203_740, c_s203_750, c_s203_760, c_s203_770, c_s203_810]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s203_010, c_s203_015, c_s203_030, c_s203_035, c_s203_040, c_s203_045, c_s203_055, c_s203_060, c_s203_065, c_s203_075, c_s203_085, c_s203_105, c_s203_111, c_s203_115, c_s203_132, c_s203_135, c_s203_145, c_s203_148, c_s203_230, c_s203_240, c_s203_710, c_s203_720, c_s203_725, c_s203_730, c_s203_740, c_s203_750, c_s203_760, c_s203_770, c_s203_810].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T203.N0
