import UsLaw.Kernel.Norm
import States.OR.Code.T209.S0

namespace States.OR.Rules.Code.T209.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T209.«s209.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T209.«s209.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T209.«s209.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T209.«s209.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T209.«s209.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T209.«s209.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T209.«s209.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T209.«s209.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T209.«s209.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T209.«s209.115»
noncomputable abbrev x10 : Sec := States.OR.Code.T209.«s209.130»
noncomputable abbrev x11 : Sec := States.OR.Code.T209.«s209.140»
noncomputable abbrev x12 : Sec := States.OR.Code.T209.«s209.150»
noncomputable abbrev x13 : Sec := States.OR.Code.T209.«s209.155»
noncomputable abbrev x14 : Sec := States.OR.Code.T209.«s209.200»
noncomputable abbrev x15 : Sec := States.OR.Code.T209.«s209.220»
noncomputable abbrev x16 : Sec := States.OR.Code.T209.«s209.230»
noncomputable abbrev x17 : Sec := States.OR.Code.T209.«s209.250»
noncomputable abbrev x18 : Sec := States.OR.Code.T209.«s209.255»
noncomputable abbrev x19 : Sec := States.OR.Code.T209.«s209.260»
noncomputable abbrev x20 : Sec := States.OR.Code.T209.«s209.270»
noncomputable abbrev x21 : Sec := States.OR.Code.T209.«s209.300»
noncomputable abbrev x22 : Sec := States.OR.Code.T209.«s209.990»

noncomputable def c_s209_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Control point", "horizontal or vertical survey position set", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "County surveyor", "individual appointed or elected county surveyor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Deputy county surveyor", "individual appointed deputy county surveyor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Geodetic control", "horizontal or vertical survey reference monuments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Monument", "permanent object indicating survey station position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Public land survey corner", "section or land boundary survey corner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Registered professional land surveyor", "meaning given in ORS 672.002", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s209_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "county surveyor and agents", "enter land and establish monuments", [], ["subsection 3"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "person entering land", "cause no unnecessary damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.prohibition, "county surveyor and agents", "enter land or monument without notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s209_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "county surveyor", "execute court orders for land surveys", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county surveyor", "charge and collect county reimbursement fee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "court", "direct survey order to adjoining surveyor", ["disputed lands divided by line"], [], "", "", "", [], ""⟩,
        ⟨.power, "county surveyor", "charge and collect county reimbursement fee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "court", "direct survey to disinterested surveyor", ["county surveyor is interested"], [], "", "", "", [], ""⟩,
        ⟨.power, "substitute surveyor", "administer oaths and receive surveyor fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "county surveyor", "keep correct record of all surveys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "county surveyor", "number surveys progressively and state parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "county surveyor", "provide survey copy on fee payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "county surveyor", "make legal subdivision surveys per manual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.duty, "county surveyor", "maintain public land survey corners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.duty, "county surveyor", "reestablish public land survey corners", ["upon county court order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.duty, "county surveyor", "transfer all records to successor", [], [], "expiration of term of office", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s209_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "county court or commissioners", "determine county surveyor compensation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "pay surveyor compensation from county treasury", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "county court", "procure survey field notes and plats", [], [], "", "", "from Bureau of Land Management", [], ""⟩,
        ⟨.duty, "county surveyor", "file BLM survey notes and plats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "certified copies of BLM records", "prima facie evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s209_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "county surveyor or deputy", "administer oaths for surveys and evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_115 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "county surveyor or deputy", "be registered professional land surveyor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_130 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "county surveyor", "set durable monument at corner", [], ["witness corner when impracticable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "county surveyor", "witness corners by durable references", [], [], "", "at least 2 or 4", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.power, "county surveyor", "establish coordinates on survey corners", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s209_140 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "person or agency", "notify county surveyor prior to interference", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county surveyor", "lower witness or replace monument", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county surveyor", "charge reimbursement fee for monument work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "person or agency", "cause surveyor to preserve monument", ["emergency and surveyor unavailable"], [], "", "", "", [], ""⟩,
        ⟨.duty, "registered professional land surveyor", "notify surveyor of references", [], [], "within two business days", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s209_150 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "person or agency", "cause surveyor to replace monument", [], [], "within 90 days of removal", "", "", [], ""⟩,
        ⟨.duty, "registered professional land surveyor", "notify county surveyor of action", [], [], "within two business days", "", "", [], ""⟩,
        ⟨.duty, "person or agency", "pay costs of replacing survey monument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "county surveyor", "authorize surveyor to remove monument", [], ["public land survey corner"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s209_155 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.exemption, "responsible person or agency", "not replace removed road survey monument", ["original location in new right-of-way", "surveyor files map prior to construction"], ["public land survey corner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.exemption, "responsible person or agency", "not replace removed road survey monument", ["original location in new right-of-way", "surveyor files map prior to construction"], ["public land survey corner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 4⟩, [⟨.procedure, "responsible person or agency", "delineate right-of-way by monumented centerline", [], [], "survey filed within 180 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 5⟩, [⟨.procedure, "responsible person or agency", "delineate right-of-way by control network", [], [], "map filed within 180 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 6⟩, [⟨.effect, "types of monuments", "shall be as in ORS 92.060", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [⟨.duty, "survey maps", "comply with ORS 209.250 and law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 8⟩, [⟨.procedure, "responsible person or agency", "locate monument by establishing coordinates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 9⟩, [⟨.definition, "date of completion of construction", "date substantial road improvements are completed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s209_200 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "surveyor", "treat original corners as permanent corners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "surveyor", "reestablish corner at identical spot", ["identical spot can be determined"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "surveyor", "reestablish corner with reference to manual", ["identical spot cannot be determined"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s209_220 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "surveyor employee", "take oath faithfully to execute duties", [], [], "before commencing assigned duty", "", "", [], ""⟩,
        ⟨.duty, "county surveyor or deputy", "administer oath to each employee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_230 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "county surveyor", "procure materials for ORS 209.100-209.230", [], [], "", "", "at expense of county", [], ""⟩,
        ⟨.duty, "county court", "pay expenses from county general fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_250 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "registered professional land surveyor", "submit permanent map to county surveyor", [], [], "within 45 days of establishing monument", "", "", [], ""⟩,
        ⟨.effect, "permanent map filed", "permanent public record in county surveyor office", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "registered professional land surveyor", "comply with public land survey laws", [], [], "", "", "establishing public land survey corner", [], ""⟩,
        ⟨.duty, "registered professional land surveyor", "provide delay notice, estimate, temporary map", ["unable to complete within 45 days"], [], "within 45 days; max 180 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "permanent map", "have written narrative", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "permanent map", "reference map and narrative to each other", ["narrative is separate document"], [], "", "", "", [], ""⟩,
        ⟨.duty, "permanent map", "use suitable drafting material in required size", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "permanent map", "lettering be of sufficient size and clarity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "permanent map", "narrative explain survey purpose and controlling data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.duty, "separate narrative", "contain survey location by section, Township, Range", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.duty, "separate narrative", "contain date of survey", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.duty, "separate narrative", "contain surveyor's seal and original signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [⟨.duty, "separate narrative", "contain surveyor's business name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 6⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 7⟩, [⟨.duty, "permanent map", "show location by section, Township and Range", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 8⟩, [⟨.duty, "permanent map", "show date of survey", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 9⟩, [⟨.duty, "permanent map", "show scale of drawing and North Arrow", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/d", some 10⟩, [⟨.duty, "permanent map", "show distance and course of all lines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/e", some 11⟩, [⟨.duty, "permanent map", "show measured bearings, angles and distances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/f", some 12⟩, [⟨.duty, "permanent map", "show monuments set and relation to older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/g", some 13⟩, [⟨.duty, "permanent map", "show surveyor's seal and original signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/h", some 14⟩, [⟨.duty, "permanent map", "show surveyor's business name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 16⟩, [⟨.duty, "county surveyor", "review map for compliance with section, ordinances", [], [], "within 30 days of receipt", "", "", [], ""⟩,
        ⟨.duty, "county surveyor", "index map within 30 days of compliance", [], [], "within 30 days of determination", "", "", [], ""⟩,
        ⟨.duty, "county surveyor", "comply with subsections (1), (2), (3)", [], [], "", "", "surveys prepared by county surveyor", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 17⟩, [⟨.duty, "county surveyor", "return noncompliant survey map for correction", [], [], "within 30 days of receipt", "", "", [], ""⟩,
        ⟨.duty, "surveyor", "return corrected survey map to county surveyor", [], [], "within 30 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c", some 18⟩, [⟨.power, "county surveyor", "forward uncorrected map to Board of Examiners", [], [], "if not corrected within time", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/d", some 19⟩, [⟨.prohibition, "any person", "maintain action against county surveyor for recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/e", some 20⟩, [⟨.prohibition, "any person", "maintain action against surveyor refusing to file", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/a", some 22⟩, [⟨.duty, "registered professional land surveyor", "file geodetic control survey report", ["funded entirely or partly by public"], [], "within 45 days after completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 23⟩, [⟨.power, "governing body of county", "waive filing of geodetic survey report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 24⟩, [⟨.permission, "geodetic survey report", "include maps or diagrams", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "geodetic survey report", "reference maps or diagrams to each other", ["maps or diagrams included"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/a", some 25⟩, [⟨.duty, "geodetic survey report", "contain name and number of each monument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 26⟩, [⟨.duty, "geodetic survey report", "contain location by Section, Township and Range", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/c", some 27⟩, [⟨.duty, "geodetic survey report", "contain horizontal component by Oregon Coordinate System", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/d", some 28⟩, [⟨.duty, "geodetic survey report", "contain vertical component by height and separation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/e", some 29⟩, [⟨.duty, "geodetic survey report", "contain date of survey", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/f", some 30⟩, [⟨.duty, "geodetic survey report", "contain business name and address of surveyor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/g", some 31⟩, [⟨.duty, "geodetic survey report", "contain description of all monuments set/found", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/h", some 32⟩, [⟨.duty, "geodetic survey report", "contain explanatory statement of purpose, equipment, procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/i", some 33⟩, [⟨.duty, "geodetic survey report", "contain scale and North Arrow if included", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/j", some 34⟩, [⟨.duty, "geodetic survey report", "contain seal and original signature of surveyor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/k", some 35⟩, [⟨.duty, "geodetic survey report", "contain statement regarding network and local accuracy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 36⟩, [⟨.duty, "county surveyor", "file and index compliant geodetic reports", [], [], "within 30 days of compliance", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 37⟩, [⟨.duty, "registered professional land surveyor", "durably and visibly mark or tag monument", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public officer", "mark monument with official office title", ["monument set by public officer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9", some 38⟩, [⟨.duty, "registered professional land surveyor", "submit record of changes to corner/accessories", ["changes found or made to corner"], [], "within 45 days of corner visits", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10", some 39⟩, [⟨.effect, "signature and stamp of surveyor", "constitutes certification of compliance with chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "11", some 40⟩, [⟨.penalty, "registered professional land surveyor", "subject to disciplinary action by Board", ["failing to comply with survey requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "12", some 41⟩, [⟨.duty, "public agencies and districts", "comply with this section", [], [], "", "", "making survey of lands in state", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s209_255 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.power, "registered professional land surveyor", "amend survey map/narrative by affidavit", [], [], "", "", "show omitted courses or distances", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "registered professional land surveyor", "amend survey map/narrative by affidavit", [], [], "", "", "correct error in courses or distances", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.power, "registered professional land surveyor", "amend survey map/narrative by affidavit", [], [], "", "", "correct error in real property description", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.power, "registered professional land surveyor", "amend survey map/narrative by affidavit", [], [], "", "", "correct errors ascertainable from recorded data", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 5⟩, [⟨.prohibition, "any person", "change courses/distances to redesign parcel configurations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 6⟩, [⟨.duty, "registered professional land surveyor", "prepare affidavit of correction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county surveyor", "prepare affidavit of correction", ["surveyor deceased, disabled or retired"], [], "", "", "", [], ""⟩,
        ⟨.duty, "affiant surveyor", "set forth corrections; affix seal and signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 7⟩, [⟨.duty, "county surveyor", "certify affidavit examined and changes permitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 8⟩, [⟨.duty, "surveyor preparing affidavit", "cause affidavit recorded in county recorder office", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "promptly return recorded affidavit to county surveyor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county surveyor", "note correction and filing info on original", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county surveyor", "obliterate portion of original survey or narrative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 9⟩, [⟨.duty, "county clerk", "collect fee set by county governing body", [], [], "", "", "in addition to ORS 205.320 fees", [], ""⟩,
        ⟨.duty, "county clerk", "collect fee to pay county surveyor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s209_260 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "county governing body", "establish filing and indexing fee for surveyor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_270 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "county surveyor", "locate records in designated county facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.right, "county surveyor", "be provided reasonable facilities for public records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s209_300 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "Department of Transportation", "provide copy of railroad abandonment notice", [], [], "", "", "to county surveyor of affected county", [], ""⟩,
        ⟨.duty, "railroad", "provide reproducible right of way plat copies", ["upon written request from county surveyor"], [], "prior to abandonment at no cost", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s209_990 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.right, "prevailing party", "recover corner reestablishment costs and attorney fees", [], [], "", "", "in civil action", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.right, "any person", "obtain injunctive relief against monument disturbance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.penalty, "county surveyor", "fine not exceeding $100", ["failing to perform required duties"], [], "", "up to $100", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s209_005, c_s209_015, c_s209_020, c_s209_030, c_s209_040, c_s209_070, c_s209_080, c_s209_090, c_s209_100, c_s209_115, c_s209_130, c_s209_140, c_s209_150, c_s209_155, c_s209_200, c_s209_220, c_s209_230, c_s209_250, c_s209_255, c_s209_260, c_s209_270, c_s209_300, c_s209_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s209_005, c_s209_015, c_s209_020, c_s209_030, c_s209_040, c_s209_070, c_s209_080, c_s209_090, c_s209_100, c_s209_115, c_s209_130, c_s209_140, c_s209_150, c_s209_155, c_s209_200, c_s209_220, c_s209_230, c_s209_250, c_s209_255, c_s209_260, c_s209_270, c_s209_300, c_s209_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T209.N0
