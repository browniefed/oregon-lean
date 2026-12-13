import UsLaw.Kernel.Norm
import States.OR.Code.T571.S0

namespace States.OR.Rules.Code.T571.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T571.«s571.615»
noncomputable abbrev x1 : Sec := States.OR.Code.T571.«s571.620»
noncomputable abbrev x2 : Sec := States.OR.Code.T571.«s571.625»
noncomputable abbrev x3 : Sec := States.OR.Code.T571.«s571.650»
noncomputable abbrev x4 : Sec := States.OR.Code.T571.«s571.655»
noncomputable abbrev x5 : Sec := States.OR.Code.T571.«s571.660»
noncomputable abbrev x6 : Sec := States.OR.Code.T571.«s571.665»
noncomputable abbrev x7 : Sec := States.OR.Code.T571.«s571.670»
noncomputable abbrev x8 : Sec := States.OR.Code.T571.«s571.991»
noncomputable abbrev x9 : Sec := States.OR.Code.T571.«s571.993»
noncomputable abbrev x10 : Sec := States.OR.Code.T571.«s571.995»
noncomputable abbrev x11 : Sec := States.OR.Code.T571.«s571.997»

noncomputable def c_s571_615 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "Oregon Business Development Department", "provide or fund workforce training assistance", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Oregon Business Development Department", "provide training assistance directly or by contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "Oregon Business Development Department", "give preference to basic worker skills", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "department and entities", "enter into cooperative agreements for workforce training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.purpose, "cooperative agreements", "identify workforce needs and training needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.purpose, "cooperative agreements", "provide workforce training assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.duty, "department", "design training for local area workforce needs", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "department", "give training preference to unemployed local individuals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s571_620 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Institute for Natural Resources", "identify and map marketable western juniper stands", [], [], "", "", "in consultation with specified agencies", [], ""⟩,
        ⟨.duty, "Institute for Natural Resources", "maximize use of remote sensing technology", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Institute for Natural Resources", "make mapping information available without charge", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Institute for Natural Resources", "periodically review and update information", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s571_625 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.establishment, "State Treasury", "establish Western Juniper Industry Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Business Development Department", "moneys continuously appropriated for specified activities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasury", "credit interest and keep subaccounts separate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s571_650 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "cultivated ginseng", "ginseng grown in tilled beds under shade", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "dealer", "person buying cultivated ginseng for resale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.definition, "ginseng", "parts of Panax quinquefolius L. with exceptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.definition, "grower", "person growing and selling cultivated ginseng", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s571_655 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "person", "act as ginseng grower or dealer without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "person required to be licensed", "comply with licensing statutes and rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s571_660 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "department", "establish licensing system for ginseng growers and dealers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "department", "prescribe application form, content, times and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "department", "prescribe license term and cost-based fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "department", "prescribe certification requirements for interstate commerce", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "department", "establish advisory committee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s571_665 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "department", "revoke, suspend, deny or refuse license", ["violation of ORS 571.655 or 571.660"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "Director of Agriculture", "impose civil penalty for violation", [], [], "", "max $1,000 first, $2,000 second", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "department", "adopt civil penalty schedule by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "State Treasurer", "deposit penalties in Department of Agriculture Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "continuously appropriated penalties for carrying out statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s571_670 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "State Treasurer", "deposit fees in Department of Agriculture Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "continuously appropriated fees for carrying out statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s571_991 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.penalty, "violator of ORS 571.005 to 571.230", "fine of not more than $5,000", [], [], "", "at most $5,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s571_993 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.penalty, "violator of ORS 571.655", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s571_995 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.penalty, "violator of ORS 571.525, 571.570 or 571.575", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s571_997 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.penalty, "violator of ORS 571.055 or 571.525", "civil penalty not exceeding $10,000", [], [], "", "at most $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "every violation", "separate offense subject to separate civil penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 3⟩, [⟨.duty, "department", "develop penalty schedules consulting committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 4⟩, [⟨.duty, "department", "develop penalty guidelines and policies consulting committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 5⟩, [⟨.duty, "department", "biannually review penalty cases consulting committees", [], [], "at least biannually", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 6⟩, [⟨.effect, "civil penalty imposition", "subject to ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 7⟩, [⟨.duty, "State Treasurer", "deposit civil penalties in Department of Agriculture Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 8⟩, [⟨.appropriation, "department", "continuously appropriated 571.055 penalties for nursery laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 9⟩, [⟨.appropriation, "department", "continuously appropriated 571.525 penalties for Christmas tree laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def all : List Coverage := [c_s571_615, c_s571_620, c_s571_625, c_s571_650, c_s571_655, c_s571_660, c_s571_665, c_s571_670, c_s571_991, c_s571_993, c_s571_995, c_s571_997]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s571_615, c_s571_620, c_s571_625, c_s571_650, c_s571_655, c_s571_660, c_s571_665, c_s571_670, c_s571_991, c_s571_993, c_s571_995, c_s571_997].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T571.N1
