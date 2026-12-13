import UsLaw.Kernel.Norm
import States.OR.Code.T819.S0

namespace States.OR.Rules.Code.T819.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T819.«s819.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T819.«s819.012»
noncomputable abbrev x2 : Sec := States.OR.Code.T819.«s819.014»
noncomputable abbrev x3 : Sec := States.OR.Code.T819.«s819.016»
noncomputable abbrev x4 : Sec := States.OR.Code.T819.«s819.018»
noncomputable abbrev x5 : Sec := States.OR.Code.T819.«s819.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T819.«s819.040»
noncomputable abbrev x7 : Sec := States.OR.Code.T819.«s819.100»
noncomputable abbrev x8 : Sec := States.OR.Code.T819.«s819.110»
noncomputable abbrev x9 : Sec := States.OR.Code.T819.«s819.120»
noncomputable abbrev x10 : Sec := States.OR.Code.T819.«s819.140»
noncomputable abbrev x11 : Sec := States.OR.Code.T819.«s819.150»
noncomputable abbrev x12 : Sec := States.OR.Code.T819.«s819.160»
noncomputable abbrev x13 : Sec := States.OR.Code.T819.«s819.170»
noncomputable abbrev x14 : Sec := States.OR.Code.T819.«s819.180»
noncomputable abbrev x15 : Sec := States.OR.Code.T819.«s819.185»
noncomputable abbrev x16 : Sec := States.OR.Code.T819.«s819.190»
noncomputable abbrev x17 : Sec := States.OR.Code.T819.«s819.200»
noncomputable abbrev x18 : Sec := States.OR.Code.T819.«s819.210»
noncomputable abbrev x19 : Sec := States.OR.Code.T819.«s819.215»
noncomputable abbrev x20 : Sec := States.OR.Code.T819.«s819.280»
noncomputable abbrev x21 : Sec := States.OR.Code.T819.«s819.300»
noncomputable abbrev x22 : Sec := States.OR.Code.T819.«s819.310»
noncomputable abbrev x23 : Sec := States.OR.Code.T819.«s819.400»
noncomputable abbrev x24 : Sec := States.OR.Code.T819.«s819.410»
noncomputable abbrev x25 : Sec := States.OR.Code.T819.«s819.420»
noncomputable abbrev x26 : Sec := States.OR.Code.T819.«s819.430»
noncomputable abbrev x27 : Sec := States.OR.Code.T819.«s819.440»
noncomputable abbrev x28 : Sec := States.OR.Code.T819.«s819.480»
noncomputable abbrev x29 : Sec := States.OR.Code.T819.«s819.482»

noncomputable def c_s819_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "person destroying vehicle", "give notice to department", [], [], "at least 7 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "person destroying vehicle", "complete destruction within 30 days", ["visible from public right of way"], [], "within 30 days of commencement", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.duty, "person destroying vehicle", "deliver title, plates, registration card", ["vehicle registered by this state"], [], "within 30 days after destruction", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.duty, "person destroying vehicle", "notify department under rules", ["no certificate of title issued"], [], "within 30 days after destruction", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.duty, "person destroying vehicle", "apply for salvage title", ["required under ORS 819.016"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 6⟩, [⟨.exemption, "holder of dismantler certificate", "section does not apply", [], [], "", "", "acting within scope of certificate", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 7⟩, [⟨.penalty, "person failing to follow destruction requirements", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s819_012 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "registered owner of totaled vehicle", "surrender title to department or insurer", ["totaled under ORS 801.527 (1)"], [], "within 30 days of declaration", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "registered owner of totaled vehicle", "notify department of vehicle status", ["totaled under ORS 801.527 (2)"], [], "within 30 days of status", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.duty, "registered owner of totaled vehicle", "surrender title to department", ["totaled under ORS 801.527 (3)"], [], "within 30 days of status", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.duty, "purchaser or receiver of totaled vehicle", "surrender title to department", [], [], "within 30 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 5⟩, [⟨.exemption, "person unable to obtain certificate", "not required to surrender certificate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person unable to obtain certificate", "notify department of status and reason", ["unable to obtain certificate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 7⟩, [⟨.exemption, "person transferring interest to tower", "not required to surrender title", ["pursuant to ORS 822.235"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 8⟩, [⟨.exemption, "tower receiving and transferring interest", "not required to surrender title", [], [], "within 30 days of receiving interest", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 9⟩, [⟨.duty, "person with non-certificate title", "notify department and follow rule procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 10⟩, [⟨.penalty, "person failing to follow totaled procedures", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s819_014 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "declaring insurer", "obtain title and surrender to department", [], [], "within 30 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "declaring insurer", "notify department and registered owner", ["insurer does not obtain title"], [], "within 30 days of declaration", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.duty, "declaring insurer", "notify department and follow rule procedures", ["title issued in non-certificate form"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.penalty, "insurer failing to follow totaled procedures", "Insurance Code violation under ORS 746.308", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s819_016 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "person required to surrender or acquiring", "apply to department for salvage title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "person with non-certificate title", "follow procedures adopted by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 5⟩, [⟨.exemption, "person not rebuilding, repairing or transferring", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 6⟩, [⟨.exemption, "person rebuilding as assembled, reconstructed, replica", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6]⟩

noncomputable def c_s819_018 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "person selling totaled vehicle", "provide salvage title or comply with rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.penalty, "non-insurer seller failing to notify", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s819_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Department of Transportation", "cancel and retire registration and title", ["satisfied vehicle is wrecked or dismantled"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "register or title vehicle again", [], ["reconstructed, assembled, replica, or error"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.exemption, "Department of Transportation", "may reregister or retitle vehicle", ["surrendered, submitted or canceled in error"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.exemption, "Department of Transportation", "may register or title vehicle", ["assembled, reconstructed, or replica vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.power, "Department of Transportation", "issue proof of compliance form", ["satisfied wrecked", "no salvage title issued"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 5⟩, [⟨.power, "Department of Transportation", "issue salvage title and cancel title", ["satisfied vehicle is totaled"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 6⟩, [⟨.power, "Department of Transportation", "issue branded title", ["satisfied vehicle is totaled"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 7⟩, [⟨.power, "person", "apply to keep plates and registration", ["theft-recovered or branded title issued"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "allow owner to keep registration plates", ["plates legible and usable for identification"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 8⟩, [⟨.power, "person", "apply to transfer plates from totaled vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 9⟩, [⟨.right, "owner of canceled vehicle", "administrative review of notification correctness", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s819_040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.permission, "person engaged in salvage", "accept vehicles from certified dismantlers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.prohibition, "person engaged in salvage", "accept vehicles from uncertified persons", [], ["meets conditions under (A) and (B)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/A", some 3⟩, [⟨.duty, "uncertified person delivering salvage", "comply with 819.010 or possess title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/B", some 4⟩, [⟨.duty, "uncertified person delivering salvage", "display salvage title, compliance or sale certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 5⟩, [⟨.permission, "person engaged in salvage", "accept compliance copy, sale or salvage certificate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person engaged in salvage", "surrender copy or certificate to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 6⟩, [⟨.permission, "person engaged in salvage", "accept vehicles from authorized tow businesses", ["given copy of notification to department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 7⟩, [⟨.permission, "person engaged in salvage", "accept documents per rule for non-certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 8⟩, [⟨.penalty, "violator of salvage requirements", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s819_100 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "person", "abandon vehicle on highway or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "owner shown by records", "responsible for abandonment and towing costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "abandoned vehicle", "subject to towing and sale provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.penalty, "person abandoning vehicle", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s819_110 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "authority under ORS 819.140", "take vehicle into custody and tow", ["reason to believe disabled or abandoned", "on public way over 24 hours"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.effect, "power under this section", "in addition to ORS 819.120 power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.effect, "vehicles and contents", "subject to lien under ORS 819.160", [], ["ORS 819.150"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.duty, "person towing vehicle", "have vehicle appraised by certified appraiser", [], [], "within reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.effect, "vehicles taken into custody", "subject to sale or disposal", ["not reclaimed or returned"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s819_120 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "authority under ORS 819.140", "immediately take custody and tow vehicle", ["disabled, abandoned, or unattended hazard"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.definition, "hazard or obstruction", "vehicle extending within paved travel lane", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x9, "2/b/A", some 4⟩, [⟨.definition, "hazard or obstruction", "freeway shoulder vehicle 26000 lbs or less", [], [], "", "", "city limits", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b/B", some 5⟩, [⟨.definition, "hazard or obstruction", "freeway shoulder vehicle over 26000 lbs", [], [], "7-9 am and 4-6 pm", "", "city limits", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b/C", some 6⟩, [⟨.definition, "hazard or obstruction", "vehicle on freeway shoulder near ramp", [], [], "", "", "within 1000 feet of ramp", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b/D", some 7⟩, [⟨.definition, "hazard or obstruction", "highway shoulder vehicle presenting clear danger", [], [], "between sunset and sunrise", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 8⟩, [⟨.definition, "hazard or obstruction", "excludes designated parking or temporary shoulder parking", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 9⟩, [⟨.duty, "authority taking custody", "give notice and requested hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 10⟩, [⟨.effect, "power under this section", "in addition to ORS 819.110 power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 11⟩, [⟨.effect, "vehicles and contents", "subject to lien under ORS 819.160", [], ["ORS 819.150"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 12⟩, [⟨.duty, "person towing vehicle", "have vehicle appraised by certified appraiser", [], [], "within reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 13⟩, [⟨.effect, "vehicles taken into custody", "subject to sale or disposal", ["not reclaimed or returned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 14⟩, [⟨.power, "Oregon Transportation Commission", "establish additional criteria for immediate custody", [], [], "", "", "state and interstate highways", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s819_140 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "section", "establishes agency authority, notice and hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "State Police or Transportation Department", "take vehicle into custody and exercise powers", [], [], "", "", "state highway, interstate, state property", [], ""⟩,
        ⟨.exemption, "State Police or Transportation Department", "action not subject to ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "county sheriff or county agency", "take vehicle into custody and exercise powers", [], [], "", "", "county road or property in county", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.power, "city police or city agency", "take vehicle into custody and exercise powers", [], [], "", "", "city street, alley or city property", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 4⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 5⟩, [⟨.permission, "agency taking custody", "use own personnel, equipment and facilities", [], ["otherwise provided by section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 6⟩, [⟨.permission, "agency taking custody", "hire other personnel, equipment and facilities", [], ["otherwise provided by section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s819_150 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "owner or person with interest", "liable for towing, preservation and custody costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.exemption, "owner or person with interest", "not liable for storage over 20 days", [], ["written notice under ORS 819.160"], "", "", "", [], ""⟩,
        ⟨.prohibition, "authority", "require storage charges over 60 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.exemption, "security interest holder", "not liable for costs and expenses", [], ["reclaims vehicle"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.right, "owner or person with interest", "reclaim vehicle before sale or disposal", ["proof of ownership and payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.right, "owner or person with interest", "request and have hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.effect, "owner or person with interest", "no further right, title or claim", ["vehicle sold or disposed of"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 6⟩, [⟨.right, "owner or person with interest", "claim balance of sale proceeds", ["vehicle sold under ORS 819.210"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 7⟩, [⟨.exemption, "owner or person with interest", "no right to hearing", ["vehicle disposed of under ORS 819.215"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s819_160 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.effect, "person towing vehicle", "has lien on vehicle and contents", ["abandoned vehicle appraised over $1,000"], [], "", "over $1000", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.effect, "person towing vehicle", "has lien on vehicle and contents", [], ["abandoned vehicle appraised at $1,000 or less"], "", "$1000 or less", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.effect, "person towing vehicle", "has lien on vehicle and contents", ["vehicle parked violating parking statutes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 4⟩, [⟨.effect, "lien under this section", "covers just and reasonable charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 5⟩, [⟨.effect, "lien under this section", "does not attach to contents", [], [], "until 15 days after custody", "", "taken from public property", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 6⟩, [⟨.effect, "lien under this section", "does not attach to contents", ["taken for parking violations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 7⟩, [⟨.duty, "person towing vehicle", "transmit written hearing notice by mail", [], ["abandoned vehicle appraised $1000 or less"], "by third business day in storage", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s819_170 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "authority", "provide notice and hearing procedures explanation", ["proposing custody under ORS 819.110"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.procedure, "authority", "affix notice to vehicle", [], [], "at least 24 hours before custody", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.procedure, "notice", "state vehicle subject to custody and towing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.procedure, "notice", "state statute, ordinance or rule violated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.procedure, "notice", "state custody place or authority contact info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 5⟩, [⟨.procedure, "notice", "state towing, storage charges and lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e", some 6⟩, [⟨.procedure, "notice", "state vehicle will be sold if unpaid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/f", some 7⟩, [⟨.procedure, "notice", "state right to hearing before impoundment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/g", some 8⟩, [⟨.procedure, "notice", "state right to challenge charge reasonableness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/h", some 9⟩, [⟨.procedure, "notice", "state time and method to request hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s819_180 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "authority", "provide written notice by certified mail", [], [], "within 48 hours of towing", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.procedure, "notice", "state custody, towing, authority identity and statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.procedure, "notice", "state vehicle location or authority contact info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.procedure, "notice", "state accrued charges and daily storage charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/d", some 5⟩, [⟨.procedure, "notice", "state lien and impending sale if unpaid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/e", some 6⟩, [⟨.procedure, "notice", "state right to prompt hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/f", some 7⟩, [⟨.procedure, "notice", "state time and method to request hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/g", some 8⟩, [⟨.procedure, "notice", "state reclamation procedure and security options", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s819_185 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.exemption, "authority", "not required to provide notice", ["no VIN, plates or identifying markings"], [], "", "", "", [], ""⟩,
        ⟨.effect, "unidentifiable vehicle", "may be towed and disposed of", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s819_190 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.right, "person notified or with interest", "request hearing to contest towing and custody", [], [], "within five days from notice mailing", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.prohibition, "authority", "tow vehicle after hearing request", [], ["vehicle constitutes a hazard"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.procedure, "request for hearing", "be in writing and state grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "appropriate authority", "set hearing and provide notice", [], [], "within 72 hours of request receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [⟨.duty, "appropriate authority", "order immediate release of vehicle", ["custody and towing found invalid"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "person released to", "not liable for towing or storage", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authority", "reimburse person for paid charges", ["charges already paid"], [], "", "", "", [], ""⟩,
        ⟨.effect, "new storage costs", "do not accrue until after 24 hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 5⟩, [⟨.duty, "appropriate authority", "order vehicle held or towed", ["custody and towing found valid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 6⟩, [⟨.exemption, "person failing to appear", "not entitled to another hearing", [], ["satisfactory reasons provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 7⟩, [⟨.effect, "appropriate authority", "only required to provide one hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 8⟩, [⟨.power, "hearings officer", "determine reasonableness of towing and storage charges", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "statutory or rule charges", "reasonable for purposes of subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 9⟩, [⟨.duty, "authority", "provide written results to requesting person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "9", some 10⟩, [⟨.procedure, "hearing", "may be informal but evidence follows ORS 183.450", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "10", some 11⟩, [⟨.effect, "hearings officer", "may be official but without prior participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "11", some 12⟩, [⟨.effect, "determination of hearings officer", "final and not subject to appeal", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s819_200 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.exemption, "vehicle held in criminal investigation", "not subject to notice and hearing", [], ["investigation relates to vehicle theft"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s819_210 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "person that towed vehicle", "sell vehicle and contents at public auction", ["not reclaimed within 30 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.permission, "person that towed vehicle", "dispose of vehicle under local ordinance", ["not reclaimed within 30 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.effect, "vehicle contents", "subject to same conditions of sale", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s819_215 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "person that towed vehicle", "notify registered owner and secured parties", ["abandoned vehicle appraised $1,000 or less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.duty, "person that towed vehicle", "photograph vehicle", ["abandoned vehicle appraised $1,000 or less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.duty, "person that towed vehicle", "notify department vehicle will be disposed of", ["abandoned vehicle appraised $1,000 or less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.duty, "person that towed vehicle", "dispose of vehicle to certified dismantler", [], ["vehicle claimed within 15 days of notice"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 5⟩, [⟨.duty, "authority requesting towing", "provide written statement with owner/interest information", [], [], "at tow or as soon as possible", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 6⟩, [⟨.duty, "person that tows vehicle", "give written notice to listed persons", [], [], "within 48 hours after written statement", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 7⟩, [⟨.permission, "person that tows vehicle", "dispose of vehicle under ORS 819.210", ["statement not provided within 48 hours"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 8⟩, [⟨.effect, "disposal to dismantler", "extinguishes all prior ownership and possessory rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 9⟩, [⟨.power, "Department of Transportation", "adopt rules specifying notification form and info", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person that tows vehicle", "submit notification copy instead of title documents", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s819_280 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.permission, "person in lawful possession", "request authority dispose of vehicle on private property", ["appraised at $1,000 or less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.duty, "authority choosing to dispose", "photograph vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.duty, "authority choosing to dispose", "verify person in lawful possession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.duty, "authority choosing to dispose", "provide notification to requestor and department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c/A", some 5⟩, [], true⟩,
    ⟨⟨x20, "2/c/B", some 6⟩, [], true⟩,
    ⟨⟨x20, "2/c/C", some 7⟩, [], true⟩,
    ⟨⟨x20, "2/c/D", some 8⟩, [], true⟩,
    ⟨⟨x20, "2/c/E", some 9⟩, [], true⟩,
    ⟨⟨x20, "2/d", some 10⟩, [⟨.duty, "authority choosing to dispose", "dispose of vehicle to certified dismantler", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 11⟩, [⟨.permission, "authority choosing to dispose", "charge fee to dispose of vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 12⟩, [⟨.effect, "disposal to dismantler", "extinguishes all prior ownership and possessory rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 13⟩, [⟨.power, "Department of Transportation", "adopt rules specifying notification form and info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 14⟩, [⟨.permission, "authority disposing of vehicle", "submit notification copy instead of title documents", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s819_300 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "person possessing stolen vehicle", "commits possession of a stolen vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.penalty, "possession of a stolen vehicle", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s819_310 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "person trafficking stolen vehicle", "commits trafficking in stolen vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.penalty, "trafficking in stolen vehicles", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s819_400 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "Department of Transportation", "provide VINs for registered vehicles and components", ["vehicles or components lack VINs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Department of Transportation", "assign VIN and prescribe permanent attachment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "Department of Transportation", "furnish provided VIN", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "Department of Transportation", "affix VIN on vehicle or component", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "allow custodial police agency to affix VIN", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [], true⟩,
    ⟨⟨x23, "4/a", some 4⟩, [⟨.power, "Department of Transportation", "assign VIN if inspected under ORS 819.440", ["assigned VIN was removed or altered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 5⟩, [⟨.power, "Department of Transportation", "assign VIN if inspected by specialist", ["assigned VIN was removed or altered"], [], "", "", "", [], ""⟩,
        ⟨.duty, "inspector or police officer", "check located number with NCIC stolen list", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s819_410 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.effect, "vehicle owner", "commits failure to obtain vehicle identification number", ["vehicle unnumbered", "does not obtain VIN"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.exemption, "exempt vehicles", "section does not apply", [], [], "", "", "exempt under ORS 803.305 or 803.030", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s819_420 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "person", "commits failure to obtain vehicle identification number", ["vehicle returned under ORS 819.440", "no VIN"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s819_430 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.effect, "person", "commits trafficking in vehicles with altered numbers", ["knowingly possesses or deals altered-VIN vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s819_440 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.power, "police officer", "seize and hold vehicle with altered VIN", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "custodial police agency", "have qualified officer inspect for identification number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "custodial police agency", "check located number with NCIC stolen list", ["identification number is found"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "custodial police agency", "apply to DOT for renumbering", ["identification number is not found"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [], true⟩,
    ⟨⟨x27, "4/a", some 4⟩, [⟨.duty, "custodial police agency", "return property to seized person", ["not stolen", "number established", "person is owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 5⟩, [⟨.duty, "custodial police agency", "return property to seized person", ["not stolen", "number established", "person executes bond"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/c", some 6⟩, [⟨.duty, "custodial police agency", "return property to seized person", ["not stolen", "number established", "certified dealer/dismantler"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 7⟩, [⟨.duty, "custodial police agency", "make reasonable efforts to determine interested persons", ["returned person does not establish ownership"], [], "", "", "", [], ""⟩,
        ⟨.duty, "custodial police agency", "notify owner by mail of property disposition", ["owner names and addresses determined"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 8⟩, [], true⟩,
    ⟨⟨x27, "6/a", some 9⟩, [⟨.duty, "custodial police agency", "notify persons of right to respond", ["number unestablished or reported stolen", "within 60 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6/b", some 10⟩, [⟨.duty, "custodial police agency", "advertise taking, description, and response rights", ["number unestablished or reported stolen"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6/c", some 11⟩, [⟨.procedure, "custodial police agency", "publish notice in newspaper and handbills", [], [], "once weekly for two weeks", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 12⟩, [⟨.duty, "sheriff or police agency", "sell property at public auction", ["no court action within 60 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8", some 13⟩, [⟨.duty, "Department of State Police", "deliver seized property to county sheriff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9", some 14⟩, [], true⟩,
    ⟨⟨x27, "9/a", some 15⟩, [⟨.duty, "sheriff or police agency", "pay established security interests from proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/b", some 16⟩, [⟨.duty, "sheriff or police agency", "pay balance of proceeds into general fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s819_480 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "holder of certificate", "qualified to appraise any vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "Department of Transportation", "adopt rules for vehicle appraiser certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.procedure, "Department of Transportation", "establish method to ascertain appraiser qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.procedure, "Department of Transportation", "establish system for issuing certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [⟨.procedure, "Department of Transportation", "establish procedures for certificate revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/d", some 5⟩, [⟨.procedure, "Department of Transportation", "establish procedure for certificate renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 6⟩, [⟨.power, "Department of Transportation", "adopt educational requirements for certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 7⟩, [], true⟩,
    ⟨⟨x28, "4/a", some 8⟩, [⟨.effect, "certificate", "expires three years from issuance", [], ["renewed according to rules"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/b", some 9⟩, [⟨.prohibition, "Department of Transportation", "issue certificate before fee paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/c", some 10⟩, [⟨.prohibition, "Department of Transportation", "renew certificate before renewal fee paid", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s819_482 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.effect, "person", "commits acting as appraiser without certificate", ["appraises vehicle for consideration without certificate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.exemption, "certified vehicle dealer", "section does not apply", [], [], "", "", "appraising in operation of business", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.exemption, "out-of-state appraiser", "section does not apply", [], [], "", "", "substantially similar certification requirements", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.exemption, "authorized insurance adjuster", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/d", some 5⟩, [⟨.exemption, "licensed real estate appraiser", "section does not apply", [], [], "", "", "appraising value of manufactured structures", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 6⟩, [⟨.penalty, "violator", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s819_010, c_s819_012, c_s819_014, c_s819_016, c_s819_018, c_s819_030, c_s819_040, c_s819_100, c_s819_110, c_s819_120, c_s819_140, c_s819_150, c_s819_160, c_s819_170, c_s819_180, c_s819_185, c_s819_190, c_s819_200, c_s819_210, c_s819_215, c_s819_280, c_s819_300, c_s819_310, c_s819_400, c_s819_410, c_s819_420, c_s819_430, c_s819_440, c_s819_480, c_s819_482]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s819_010, c_s819_012, c_s819_014, c_s819_016, c_s819_018, c_s819_030, c_s819_040, c_s819_100, c_s819_110, c_s819_120, c_s819_140, c_s819_150, c_s819_160, c_s819_170, c_s819_180, c_s819_185, c_s819_190, c_s819_200, c_s819_210, c_s819_215, c_s819_280, c_s819_300, c_s819_310, c_s819_400, c_s819_410, c_s819_420, c_s819_430, c_s819_440, c_s819_480, c_s819_482].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T819.N0
