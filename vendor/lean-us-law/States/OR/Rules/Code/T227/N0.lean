import UsLaw.Kernel.Norm
import States.OR.Code.T227.S0

namespace States.OR.Rules.Code.T227.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T227.«s227.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T227.«s227.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T227.«s227.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T227.«s227.090»
noncomputable abbrev x4 : Sec := States.OR.Code.T227.«s227.095»
noncomputable abbrev x5 : Sec := States.OR.Code.T227.«s227.100»
noncomputable abbrev x6 : Sec := States.OR.Code.T227.«s227.110»
noncomputable abbrev x7 : Sec := States.OR.Code.T227.«s227.120»
noncomputable abbrev x8 : Sec := States.OR.Code.T227.«s227.160»
noncomputable abbrev x9 : Sec := States.OR.Code.T227.«s227.165»
noncomputable abbrev x10 : Sec := States.OR.Code.T227.«s227.170»
noncomputable abbrev x11 : Sec := States.OR.Code.T227.«s227.172»
noncomputable abbrev x12 : Sec := States.OR.Code.T227.«s227.173»
noncomputable abbrev x13 : Sec := States.OR.Code.T227.«s227.175»
noncomputable abbrev x14 : Sec := States.OR.Code.T227.«s227.178»
noncomputable abbrev x15 : Sec := States.OR.Code.T227.«s227.179»
noncomputable abbrev x16 : Sec := States.OR.Code.T227.«s227.180»
noncomputable abbrev x17 : Sec := States.OR.Code.T227.«s227.181»
noncomputable abbrev x18 : Sec := States.OR.Code.T227.«s227.182»
noncomputable abbrev x19 : Sec := States.OR.Code.T227.«s227.184»
noncomputable abbrev x20 : Sec := States.OR.Code.T227.«s227.185»
noncomputable abbrev x21 : Sec := States.OR.Code.T227.«s227.186»
noncomputable abbrev x22 : Sec := States.OR.Code.T227.«s227.187»
noncomputable abbrev x23 : Sec := States.OR.Code.T227.«s227.188»
noncomputable abbrev x24 : Sec := States.OR.Code.T227.«s227.190»
noncomputable abbrev x25 : Sec := States.OR.Code.T227.«s227.195»
noncomputable abbrev x26 : Sec := States.OR.Code.T227.«s227.215»
noncomputable abbrev x27 : Sec := States.OR.Code.T227.«s227.280»
noncomputable abbrev x28 : Sec := States.OR.Code.T227.«s227.283»
noncomputable abbrev x29 : Sec := States.OR.Code.T227.«s227.286»
noncomputable abbrev x30 : Sec := States.OR.Code.T227.«s227.290»
noncomputable abbrev x31 : Sec := States.OR.Code.T227.«s227.300»
noncomputable abbrev x32 : Sec := States.OR.Code.T227.«s227.320»
noncomputable abbrev x33 : Sec := States.OR.Code.T227.«s227.350»
noncomputable abbrev x34 : Sec := States.OR.Code.T227.«s227.400»
noncomputable abbrev x35 : Sec := States.OR.Code.T227.«s227.450»
noncomputable abbrev x36 : Sec := States.OR.Code.T227.«s227.455»
noncomputable abbrev x37 : Sec := States.OR.Code.T227.«s227.500»
noncomputable abbrev x38 : Sec := States.OR.Code.T227.«s227.505»
noncomputable abbrev x39 : Sec := States.OR.Code.T227.«s227.600»

noncomputable def c_s227_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "council", "representative legislative body", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "city", "create planning commission and provide for operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "city", "create joint planning commission or utilize intergovernmental agency", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s227_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "city officers", "serve on planning commission as nonvoting members", [], [], "", "not more than two", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "appointing authority", "remove member after hearing for misconduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "appointing authority", "fill commission vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.prohibition, "appointing authority", "appoint more than two real estate professionals", ["commission has five or fewer members"], [], "", "maximum 2", "", [], ""⟩,
        ⟨.prohibition, "appointing authority", "appoint more than two members in same occupation", [], [], "", "maximum 2", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s227_090 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.power, "city planning commission", "recommend thoroughfares, housing, zoning, solar and wind access", [], ["otherwise provided by city council"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x3, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x3, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x3, "1/a/D", some 5⟩, [], true⟩,
    ⟨⟨x3, "1/a/E", some 6⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 7⟩, [⟨.power, "city planning commission", "recommend growth, beautification, sanitation, utilities and transportation plans", [], ["otherwise provided by city council"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 8⟩, [⟨.power, "city planning commission", "recommend plans for industrial and economic community needs", [], ["otherwise provided by city council"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 9⟩, [⟨.power, "city planning commission", "advertise city industrial advantages and available real estate", [], ["otherwise provided by city council"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 10⟩, [⟨.power, "city planning commission", "encourage industrial settlement within city", [], ["otherwise provided by city council"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 11⟩, [⟨.power, "city planning commission", "make economic surveys of city industrial needs", [], ["otherwise provided by city council"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 12⟩, [⟨.power, "city planning commission", "study local industries to strengthen employment conditions", [], ["otherwise provided by city council"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h", some 13⟩, [⟨.power, "city planning commission", "perform acts necessary to carry out designated statutes", [], ["otherwise provided by city council"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/i", some 14⟩, [⟨.power, "city planning commission", "study and propose measures promoting public interest", [], ["otherwise provided by city council"], "", "", "city and within six miles", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 15⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 16⟩, [⟨.definition, "Incident solar radiation", "solar energy falling upon given surface area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 17⟩, [⟨.definition, "Wind", "natural air movement at 10 meters averaging 8+ mph", [], [], "", ">= 8 mph at 10m", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s227_095 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.definition, "subdivision and plat", "meanings given in ORS 92.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_100 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "city engineer or municipal officer", "submit plats and plans to commission before approval", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city engineer or municipal officer", "secure written report from commission before approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "subdivider or dedicator", "submit plats within six miles of city to commission", [], [], "", "", "within 6 miles outside city", [], ""⟩,
        ⟨.duty, "subdivider or dedicator", "obtain commission or engineer approval before recording", [], [], "", "", "within 6 miles outside city", [], ""⟩,
        ⟨.effect, "county", "has subdivision jurisdiction under adopted regulations", ["county adopted regulations under ORS 92.044", "land within 6 miles"], ["urban growth management agreement provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "public office", "receive or record unapproved plat or deed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "nearest city indorsement", "satisfies approval requirement when multiple cities near", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "mutually agreed boundary line", "governs city jurisdiction within six miles until superseded", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s227_120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "commission or city engineer", "recommend renaming non-county road to council", [], [], "", "", "within 6 miles of city limits", [], ""⟩,
        ⟨.duty, "city council", "publish notice and afford hearing on street renaming", [], [], "published week prior to hearing week", "", "", [], ""⟩,
        ⟨.duty, "city council", "rename street by ordinance or reject by resolution", [], [], "after hearing opportunity", "", "", [], ""⟩,
        ⟨.duty, "city", "file certified copies of renaming ordinance", [], [], "", "", "county clerk, assessor, surveyor", [], ""⟩,
        ⟨.duty, "county surveyor", "enter new street names in red ink on plats", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "correct or change original recorded plat", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_160 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.definition, "Hearings officer", "planning and zoning hearings officer appointed under ORS 227.165", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "Permit", "discretionary approval of proposed land development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.exemption, "limited land use decision", "excluded from definition of permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.exemption, "zoning classification determination", "excluded from definition of permit", [], [], "", "", "within urban growth boundary", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.exemption, "transportation facility engineering decision", "excluded from definition of permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 5⟩, [⟨.exemption, "expedited land division", "excluded from definition of permit", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s227_165 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "city", "appoint planning and zoning hearings officers", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "planning and zoning hearings officer", "conduct hearings on designated permits and zone changes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_170 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "city council", "prescribe procedures for permit and zone change hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "city council", "prescribe rules requiring factual basis for decisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s227_172 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.definition, "Casino", "facility where casino games played for gambling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x11, "1/b/A", some 3⟩, [⟨.definition, "Tribal casino", "facility used for regulated IGRA gaming", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/B", some 4⟩, [⟨.definition, "Tribal casino", "facility for compact-approved Class III gaming", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/C", some 5⟩, [⟨.definition, "Tribal casino", "facility for gaming under IGRA and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 6⟩, [⟨.prohibition, "any person", "site casino on incorporated city land", [], ["electors of city approve development"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 7⟩, [⟨.duty, "governing body of city", "submit casino siting question to electors", [], [], "before approving casino development permit", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 8⟩, [⟨.exemption, "tribal casino", "subsections (2) and (3) do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s227_173 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "city", "base permit decision on development ordinance standards", [], [], "", "", "development ordinance and comprehensive plan", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "city", "provide clear and objective standards on face", ["required under ORS 197A.400"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "city", "base decision upon explanatory written statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.duty, "city", "give written notice to all parties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s227_175 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.permission, "owner of land", "apply in writing for permit or zone change", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body", "establish permit fees at actual/average cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "governing body of city", "establish consolidated procedure for all permits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "consolidated procedure", "subject to ORS 227.178 time limits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of city", "make consolidated procedure available to applicant", [], [], "by first periodic review", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "hearings officer", "hold at least one public hearing", [], ["subsection (10)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/a", some 4⟩, [⟨.prohibition, "city", "approve application not complying with comprehensive plan", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "include conditions authorized by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b/A", some 6⟩, [⟨.prohibition, "city", "deny housing application complying with clear standards", [], [], "", "", "within urban growth boundary", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b/B", some 7⟩, [], true⟩,
    ⟨⟨x13, "4/b/B/i", some 8⟩, [⟨.exemption, "residential development in ORS 197A.400(2) areas", "paragraph 4/b does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b/B/ii", some 9⟩, [⟨.exemption, "applications under ORS 197A.400(3) process", "paragraph 4/b does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/c", some 10⟩, [⟨.prohibition, "city", "condition housing application on density reduction", ["density authorized", "75% floor area housing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/c/A", some 11⟩, [], true⟩,
    ⟨⟨x13, "4/c/B", some 12⟩, [], true⟩,
    ⟨⟨x13, "4/d", some 13⟩, [⟨.prohibition, "city", "condition housing application on height reduction", ["height authorized", "75% housing", "reduces density"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/A", some 14⟩, [], true⟩,
    ⟨⟨x13, "4/d/B", some 15⟩, [], true⟩,
    ⟨⟨x13, "4/d/C", some 16⟩, [], true⟩,
    ⟨⟨x13, "4/e", some 17⟩, [⟨.power, "city", "condition housing on density or height reduction", [], ["health, safety, habitability, or statewide goal"], "", "", "", [], ""⟩,
        ⟨.duty, "city", "adopt findings supported by substantial evidence", ["conditioning housing on density/height reduction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/f", some 18⟩, [], true⟩,
    ⟨⟨x13, "4/f/A", some 19⟩, [⟨.definition, "Authorized density level", "maximum permitted lots, units, or FAR", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/f/B", some 20⟩, [⟨.definition, "Authorized height level", "maximum structure height permitted under regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/f/C", some 21⟩, [⟨.definition, "Habitability", "compliance with state building code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 22⟩, [⟨.procedure, "city", "hold hearings only after notice under ORS 197.797", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 23⟩, [⟨.duty, "city", "provide zone use hearing notice to airport owner", ["name/address provided", "property within runway distance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6/a", some 24⟩, [], true⟩,
    ⟨⟨x13, "6/b", some 25⟩, [], true⟩,
    ⟨⟨x13, "6/b/A", some 26⟩, [], true⟩,
    ⟨⟨x13, "6/b/B", some 27⟩, [], true⟩,
    ⟨⟨x13, "7", some 28⟩, [⟨.procedure, "city", "provide subsection (6) notice only if structure <35ft", ["structure under 35ft outside approach surface"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 29⟩, [⟨.duty, "governing body", "mail written notice to park tenants", [], [], "20 to 40 days before hearing; a:20 to 40 days", "", "", [], ""⟩,
        ⟨.power, "governing body", "require applicant to pay notice costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 30⟩, [⟨.effect, "failure to receive mailed notice", "does not invalidate zone change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/a/A", some 33⟩, [⟨.power, "hearings officer or designee", "approve or deny permit without hearing", ["gives notice and appeal opportunity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/a/B", some 34⟩, [⟨.duty, "hearings officer or designee", "mail written decision notice to paragraph (c) persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/a/C", some 35⟩, [⟨.procedure, "hearings officer or designee", "comply with ORS 197.797 notice requirements", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city", "establish appeal period less than 12 days", [], [], "", "12 days", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/a/D", some 36⟩, [⟨.procedure, "appellant", "appeal decision without hearing to specified body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/a/E", some 37⟩, [], true⟩,
    ⟨⟨x13, "10/a/E/i", some 38⟩, [⟨.right, "applicant and parties", "present testimony, arguments, and evidence at hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/a/E/ii", some 39⟩, [⟨.prohibition, "decision maker", "limit presentation to issues in appeal notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/a/E/iii", some 40⟩, [⟨.duty, "decision maker", "consider all accepted relevant testimony and evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/b", some 41⟩, [⟨.power, "local government", "charge fee for initial hearing", [], [], "", "cost or $250 max", "", [], ""⟩,
        ⟨.duty, "local government", "refund initial hearing fee", ["appellant prevails at hearing or appeal"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "recognized neighborhood or community organizations", "initial hearing fee does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/c/A", some 43⟩, [], true⟩,
    ⟨⟨x13, "10/c/A/i", some 44⟩, [⟨.duty, "hearings officer or designee", "provide decision notice to specified owners", [], [], "", "", "within 100 feet in UGB", [], ""⟩], true⟩,
    ⟨⟨x13, "10/c/A/ii", some 45⟩, [⟨.duty, "hearings officer or designee", "=", [], [], "", "", "within 250 feet outside UGB", [], ""⟩], true⟩,
    ⟨⟨x13, "10/c/A/iii", some 46⟩, [⟨.duty, "hearings officer or designee", "=", [], [], "", "", "within 750 feet in farm/forest zone", [], ""⟩], true⟩,
    ⟨⟨x13, "10/c/B", some 47⟩, [⟨.duty, "hearings officer or designee", "provide notice to recognized neighborhood organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/c/C", some 48⟩, [⟨.duty, "local government", "provide notice to DLCD", ["at discretion of applicant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "11", some 49⟩, [], true⟩,
    ⟨⟨x13, "11/a", some 50⟩, [⟨.duty, "local government", "enter ORS 227.160(2)(b) decision in public registry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "11/a/A", some 51⟩, [], true⟩,
    ⟨⟨x13, "11/a/B", some 52⟩, [], true⟩,
    ⟨⟨x13, "11/a/C", some 53⟩, [], true⟩,
    ⟨⟨x13, "11/b", some 54⟩, [⟨.effect, "ORS 227.160(2)(b) decision", "subject to LUBA jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "11/c", some 55⟩, [⟨.effect, "ORS 227.160(2)(b) decision", "subject to ORS 197.830(5)(b) appeal period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "12", some 56⟩, [⟨.duty, "local government", "provide notice of decision under ORS 197.797(2)", ["at option of applicant"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "appellant", "file appeal to board within 21 days", [], [], "within 21 days; a:21 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "13", some 57⟩, [⟨.effect, "limited land use decisions", "subject to ORS 197.195 and 197.828", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57]⟩

noncomputable def c_s227_178 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "governing body of city", "take final action on application", [], ["subsections (3), (5), and (11)"], "within 120 days of complete application", "120 days", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "governing body of city", "=", [], ["subsections (3), (5), and (11)"], "within 100 days for affordable housing", "100 days", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.duty, "governing body of city", "=", [], ["subsections (3), (5), and (11)"], "within 63 days for expedited land division", "63 days", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 4⟩, [⟨.duty, "governing body or designee", "notify applicant of missing information in writing", [], [], "within 30 days of receipt", "30 days; i:application is incomplete", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 5⟩, [⟨.effect, "application", "deemed complete upon receipt of missing information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 6⟩, [⟨.effect, "application", "deemed complete on partial information plus notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 7⟩, [⟨.effect, "application", "deemed complete on notice of no information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 9⟩, [], true⟩,
    ⟨⟨x14, "3/a/A", some 10⟩, [⟨.duty, "city", "base decision on standards applicable at submission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a/B", some 11⟩, [⟨.duty, "city", "base decision on standards operative at request", ["housing in UGB", "applicant requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 12⟩, [], true⟩,
    ⟨⟨x14, "3/b/A", some 13⟩, [⟨.effect, "applicable timelines", "restart as new application on request date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/B", some 14⟩, [], true⟩,
    ⟨⟨x14, "3/b/B/i", some 15⟩, [⟨.effect, "application", "not complete until city determines no info required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/B/ii", some 16⟩, [⟨.effect, "application", "not complete until applicant makes subsection (2) submission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/C", some 17⟩, [], true⟩,
    ⟨⟨x14, "3/b/C/i", some 18⟩, [⟨.power, "city", "deny request under paragraph (a)(B)", ["city issued public notice of application"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/C/ii", some 19⟩, [⟨.power, "city", "=", ["request previously made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/D", some 20⟩, [], true⟩,
    ⟨⟨x14, "3/b/D/i", some 21⟩, [⟨.prohibition, "city", "require applicant pay fee", [], ["to cover additional city costs"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/D/ii", some 22⟩, [⟨.prohibition, "city", "require new application or duplicative information", [], ["request affects other application info"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/D/iii", some 23⟩, [⟨.prohibition, "city", "require redundant processes or inapplicable hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 24⟩, [⟨.effect, "application", "void on 181st day after submission", [], [], "on 181st day; a:181 days; i:missing information not submitted", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 25⟩, [], true⟩,
    ⟨⟨x14, "4/b", some 26⟩, [], true⟩,
    ⟨⟨x14, "4/c", some 27⟩, [], true⟩,
    ⟨⟨x14, "5", some 28⟩, [⟨.permission, "governing body or designee", "extend period at applicant's written request", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "governing body or designee", "extend period beyond total 245 days", [], ["mediation under subsection (11)"], "", "245 days", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 29⟩, [], true⟩,
    ⟨⟨x14, "6/a", some 30⟩, [⟨.effect, "subsection (1) period", "applies only to decisions within city authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/b", some 31⟩, [⟨.effect, "subsection (1) period", "applies unless parties agreed to mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 32⟩, [], true⟩,
    ⟨⟨x14, "7/a", some 33⟩, [⟨.exemption, "plan or regulation change to DLCD", "subsection (1) period does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b", some 34⟩, [⟨.exemption, "tentatively approved residential development in UGB", "subsection (1) period extended seven days", [], [], "", "7 days", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 35⟩, [⟨.duty, "city", "refund fees or deposits upon deadline lapse", [], [], "", "unexpended portion or 50%", "", [], ""⟩,
        ⟨.exemption, "applicant", "not liable for subsequent governmental fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "pay costs of additional relevant information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/a", some 37⟩, [], true⟩,
    ⟨⟨x14, "9/a/A", some 38⟩, [⟨.permission, "applicant", "submit written request for refund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/a/B", some 39⟩, [⟨.permission, "applicant", "claim refund in mandamus petition under ORS 227.179", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "award refund amount owed in final order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/b", some 40⟩, [⟨.duty, "city or designee", "determine refund amount within seven calendar days", [], [], "within 7 days of request; a:7 days", "", "", [], ""⟩,
        ⟨.duty, "city or designee", "pay refund or give notice within 30 days", [], [], "within 30 days of request; a:30 days", "", "", [], ""⟩,
        ⟨.effect, "unpaid refund amount", "accrues interest at one percent per month", [], [], "", "1 percent per month", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/c", some 41⟩, [⟨.right, "applicant", "file action for unpaid refund", [], [], "after 120 days from request; a:120 days", "", "", [], ""⟩,
        ⟨.duty, "court", "award prevailing applicant attorney fees and costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "award city attorney fees and costs", ["city prevails and petition frivolous"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10", some 42⟩, [⟨.prohibition, "city", "compel applicant to waive deadlines or remedies", [], ["concurrently filed plan amendment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "11", some 43⟩, [⟨.permission, "applicant and city", "extend periods by up to 90 days", [], [], "", "90 days; i:parties agree to mediate dispute", "", [], ""⟩], true⟩,
    ⟨⟨x14, "12", some 44⟩, [], true⟩,
    ⟨⟨x14, "12/a", some 45⟩, [⟨.definition, "application", "application for a permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "12/b", some 46⟩, [⟨.definition, "application", "application for limited land use decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "12/c", some 47⟩, [⟨.definition, "application", "application for zone change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "12/d", some 48⟩, [⟨.definition, "application", "application for consolidated zone change and permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "12/e", some 49⟩, [⟨.definition, "application", "application for expedited land division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "12/f", some 50⟩, [⟨.definition, "application", "application for middle housing land division plat", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50]⟩

noncomputable def c_s227_179 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "applicant", "file mandamus petition in circuit court", ["city misses ORS 227.178 deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "governing body", "retain jurisdiction until mandamus petition filed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "circuit court", "has jurisdiction upon filing of mandamus petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "mandamus petitioner", "provide written notice to entitled persons", [], [], "same day petition filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.permission, "applicant", "elect to proceed under local regulations or mandamus", ["city misses ORS 227.178 deadline"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "applicant", "file mandamus petition within 14 days", [], [], "within 14 days of preliminary decision; a:14 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.duty, "court", "issue peremptory writ", [], ["approval violates plan or land use regulations"], "", "", "", [], ""⟩,
        ⟨.power, "court", "specify conditions of approval in writ", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s227_180 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1/a", some 1⟩, [⟨.right, "aggrieved party", "appeal hearings officer action", [], [], "", "", "planning commission or council", [], ""⟩,
        ⟨.power, "appellate authority", "review hearings officer action on own motion", [], [], "", "", "", [], ""⟩,
        ⟨.power, "council", "prescribe appeal or review procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/A", some 2⟩, [⟨.duty, "council", "allow at least seven days for appeal", [], [], "", ">= 7 days", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/B", some 3⟩, [⟨.duty, "council", "require hearing at least for argument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/C", some 4⟩, [⟨.duty, "council", "require appellate authority consider record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "hearings officer record", "need not set forth evidence verbatim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 5⟩, [⟨.power, "council", "make hearings officer decision final determination", [], ["paragraph (a)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 6⟩, [⟨.power, "governing body", "prescribe reasonable fees to defray appeal costs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body", "establish reasonable fee for transcript preparation", [], [], "", "up to $500", "", [], ""⟩,
        ⟨.duty, "governing body", "allow party to prepare own transcript", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body", "refund transcript fee to prevailing appellant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 7⟩, [⟨.right, "aggrieved party", "seek review under ORS 197.830-197.845", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 8⟩, [⟨.effect, "decision or action", "not invalid from ex parte contact", ["member complies with paragraphs (a)-(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 9⟩, [⟨.duty, "member receiving contact", "place substance of ex parte communication on record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 10⟩, [⟨.duty, "member receiving contact", "have public announcement made at first hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 11⟩, [⟨.effect, "staff communication", "not considered an ex parte contact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 12⟩, [⟨.exemption, "hearings officer", "subsection (3) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s227_181 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "governing body or designee", "take final action within 120 days", ["LUBA remands decision", "wholly city authority"], [], "within 120 days", "", "", [], ""⟩,
        ⟨.definition, "effective date of final order", "last day for filing judicial review petition", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "120-day period", "tolled until final resolution of review", ["judicial review sought"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.effect, "120-day period", "begins upon applicant written request to proceed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "deem application terminated", ["request not received within 180 days"], [], "180 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.permission, "parties", "extend 120-day period up to 365 days", ["parties enter mediation"], [], "", "up to 365 days", "", [], ""⟩,
        ⟨.duty, "city", "deem application terminated", ["not resolved through mediation within extension"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.effect, "120-day period", "applies only to decisions wholly within authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 5⟩, [⟨.exemption, "comprehensive plan amendment remand", "subsection (1) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s227_182 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.right, "applicant", "petition for writ of mandamus", ["governing body fails to act timely"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "set mandamus matter for trial", [], ["settled"], "within 15 days of responsive pleading", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "court", "order governing body to make final determination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order appropriate remedy in its discretion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "court", "award costs and attorney fees to prevailing applicant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s227_184 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.right, "applicant denied under ORS 227.178", "submit supplemental application for other allowed uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "governing body or designee", "take final action within 240 days", [], [], "within 240 days", "", "", [], ""⟩,
        ⟨.effect, "ORS 227.178 provisions", "apply to supplemental application", [], [], "", "240 days", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "supplemental application", "include request for required rezoning or variance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [], true⟩,
    ⟨⟨x19, "4/a", some 4⟩, [⟨.duty, "governing body or designee", "adopt specific findings for use approval/denial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 5⟩, [⟨.duty, "governing body or designee", "adopt specific findings for rezoning/variance decision", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s227_185 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "governing body or designee", "allow transmission tower over 200 feet", [], [], "", "> 200 feet", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_186 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "owner", "owner of title or contract purchaser of record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "city", "adopt legislative land use acts by ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "city", "mail written individual notice to affected owners", [], ["subsection (6)"], "20 to 40 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.duty, "city", "mail written individual notice of rezoning", [], [], "20 to 40 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.duty, "city", "approve notice describing effect on property use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/a", some 5⟩, [⟨.duty, "city", "contain specified boldfaced notice language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/b", some 6⟩, [⟨.duty, "city", "contain specified public hearing information in body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 7⟩, [⟨.duty, "city", "mail individual notice of periodic review change", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6/a", some 8⟩, [⟨.duty, "city", "contain specified boldfaced notice language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6/b", some 9⟩, [⟨.duty, "city", "contain specified body language regarding LCDC order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 10⟩, [⟨.permission, "city", "include notice with property tax statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 11⟩, [⟨.permission, "city", "mail hearing notice at any time", [], [], "", "", "first class or bulk mail", [], ""⟩], true⟩,
    ⟨⟨x21, "9", some 12⟩, [], true⟩,
    ⟨⟨x21, "9/a", some 13⟩, [⟨.effect, "property", "is rezoned when base zoning changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "9/b", some 14⟩, [⟨.effect, "property", "is rezoned when ordinance limits allowed uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "10", some 15⟩, [⟨.exemption, "legislative acts from state action", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "11", some 16⟩, [⟨.exemption, "governing body of city", "need not provide multiple notices per owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "12", some 17⟩, [⟨.duty, "Department of Land Conservation", "reimburse city for subsection (6) notice costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s227_187 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "city", "maintain comprehensive plan and regulations for sale", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_188 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "city governing body", "authorize commission or hearings officer final decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.right, "person", "appeal or seek review of final decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.right, "participating person", "appeal or petition for governing body review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.exemption, "section", "not subject to ORS 227.178 or 227.179", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 5⟩, [⟨.duty, "decision maker", "comply with post-acknowledgment procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 6⟩, [], true⟩,
    ⟨⟨x23, "5/a", some 7⟩, [⟨.exemption, "exception plan map amendment", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 8⟩, [⟨.exemption, "agricultural or forestland designations", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/c", some 9⟩, [⟨.exemption, "urban growth boundary expansion", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 10⟩, [⟨.effect, "governing body appeal decision", "subject to LUBA review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s227_190 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "city councils", "adopt and implement solar access ordinances", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city councils", "protect solar access to south face", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "city councils", "consider standards for street and lot orientation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "city councils", "consider standards for building placement and height", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "city councils", "consider standards for trees on public property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/d", some 4⟩, [⟨.duty, "city councils", "consider standards for planned uses and densities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 5⟩, [⟨.duty, "State Department of Energy", "encourage and assist solar access efforts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 6⟩, [⟨.definition, "solar heating hours", "hours between three hours around solar noon", [], [], "", "", "on December 21", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s227_195 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "solar access ordinances", "conflict with acknowledged plans and regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_215 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.definition, "development", "building, mining, material change, dividing, or access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "city", "plan, encourage, and regulate land development", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "require development comply with permit and ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 3⟩, [⟨.effect, "development ordinance", "may provide for permits as of right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 4⟩, [⟨.effect, "development ordinance", "may provide for discretionary permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/c", some 5⟩, [⟨.effect, "development ordinance", "may provide for development without permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/d", some 6⟩, [⟨.effect, "development ordinance", "may provide for exempt development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 7⟩, [⟨.power, "city", "divide city into districts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s227_280 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.power, "council", "provide for enforcement of development legislation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_283 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.prohibition, "city land use regulations", "consider use interrupted during declared emergency", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_286 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "city land use ordinances", "apply to publicly owned property", [], ["ordinances prescribe to contrary"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_290 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "governing body of city", "establish or alter building setback lines", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body of city", "prohibit and penalize building beyond setback line", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of city", "enact notice and hearing ordinances before establishing", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "governing body of city", "establish setbacks without removing existing buildings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "council", "consider slope and tree cover for solar", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "council", "restrict construction where solar energy collection unfeasible", [], ["existing sun plane not impaired"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.power, "council", "consider impact on available wind resources", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "council", "protect existing wind system wind source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.duty, "council", "exercise powers preserving constitutional rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s227_300 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "governing body of city", "establish or alter setbacks via eminent domain", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of city", "enact ordinances for notice and hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of city", "provide for ascertaining and paying just compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_320 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "city", "establish residential demolition program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "demolition program", "require person to acquire city demolition permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.duty, "demolition program", "require certified lead-based paint proof", ["contractor", "pre-1978 residential building"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [⟨.duty, "demolition program", "require compliance with OHA best practices", ["pre-1978 residential building"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/d", some 4⟩, [⟨.permission, "demolition program", "require asbestos survey copy and abatement notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/e", some 5⟩, [⟨.permission, "demolition program", "disseminate FAQ document on abatement and practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/e/A", some 6⟩, [⟨.other, "FAQ document", "cover lead containment best practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/e/B", some 7⟩, [⟨.other, "FAQ document", "cover required asbestos survey", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/e/C", some 8⟩, [⟨.other, "FAQ document", "cover required pre-demolition asbestos abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 9⟩, [⟨.exemption, "pre-1978 residential demolition", "paragraphs (1)(b) and (c) do not apply", ["certified inspector determines no lead paint"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a", some 11⟩, [⟨.power, "city", "adopt further regulations for residential demolitions", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/b", some 12⟩, [⟨.prohibition, "city", "adopt additional lead containment best practices", ["OHA best practices developed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12]⟩

noncomputable def c_s227_350 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "city", "notify department, applicant, and owner", ["within areas identified as wetlands"], [], "within five working days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "city", "notify regarding subdivision applications", ["within areas identified as wetlands"], [], "within five working days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "city", "notify regarding new structure building permits", ["within areas identified as wetlands"], [], "within five working days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.duty, "city", "notify regarding excavation or grading permits", ["within areas identified as wetlands"], [], "within five working days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [⟨.duty, "city", "notify regarding conditional uses or variances", ["within areas identified as wetlands"], [], "within five working days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/e", some 5⟩, [⟨.duty, "city", "notify regarding planned unit developments", ["within areas identified as wetlands"], [], "within five working days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 6⟩, [⟨.exemption, "city", "subsection (1) notice requirements", ["department permit already issued"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 7⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 8⟩, [⟨.duty, "city", "include notice that permit required", [], [], "", "", "approval of subsection (1) activity", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 9⟩, [⟨.duty, "city", "include notice that no permit required", [], [], "", "", "approval of subsection (1) activity", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 10⟩, [⟨.duty, "city", "include notice permit required upon proposal", [], [], "", "", "approval of subsection (1) activity", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 11⟩, [⟨.power, "city", "issue approval with written notice", ["department fails to respond"], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 12⟩, [⟨.power, "city", "issue local approval for wetlands parcels", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 13⟩, [⟨.duty, "city", "notify department of conservation activities", [], [], "within five days following approval", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7", some 14⟩, [⟨.effect, "failure to provide notice", "does not invalidate city approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s227_400 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.prohibition, "city council", "establish or revise truck route", [], ["public notice and hearing held"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "city council", "publish notice once weekly", [], [], "two consecutive weeks", "", "", [], ""⟩,
        ⟨.procedure, "city council", "publish second notice", [], [], "not later than fifth day before", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.procedure, "notice", "state time, place, and route description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [], true⟩,
    ⟨⟨x34, "4/a", some 4⟩, [⟨.definition, "truck", "motor truck or truck tractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/b", some 5⟩, [⟨.definition, "truck route", "roads or streets designated for trucks", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s227_450 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.other, "multiunit housing", "should include adequate collection space", [], [], "", "more than 10 units", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.other, "commercial, industrial, or institutional building", "should include adequate collection space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.definition, "commercial", "meaning given in ORS 459.005", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "recyclable material", "meaning given in ORS 459.005", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "solid waste", "meaning given in ORS 459.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s227_455 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "each city", "adopt clustered mailbox standards and specifications", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s227_500 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "city", "allow reasonable use for religious activities", ["nonresidential place of worship is allowed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.right, "place of worship", "use property for worship services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.right, "place of worship", "use property for religion classes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.right, "place of worship", "use property for weddings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/d", some 4⟩, [⟨.right, "place of worship", "use property for funerals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/e", some 5⟩, [⟨.right, "place of worship", "use property for meal programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/f", some 6⟩, [⟨.right, "place of worship", "use property for child care education", [], ["K-12 or higher education"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 7⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 8⟩, [⟨.power, "city", "subject property to reasonable regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 9⟩, [⟨.power, "city", "prohibit or regulate place of worship", ["public facilities service level inadequate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 10⟩, [⟨.power, "city", "allow private or parochial school siting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s227_505 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.effect, "solar photovoltaic or thermal energy system", "outright permitted use on residential structure", [], [], "", "", "zones allowing residential structures", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.effect, "solar photovoltaic or thermal energy system", "outright permitted use on commercial structure", [], [], "", "", "zones allowing commercial structures", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.effect, "permit application approval", "is a ministerial function", ["no footprint or peak height increase", "plane parallel to roof slope"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x38, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x38, "4", some 5⟩, [], true⟩,
    ⟨⟨x38, "4/a", some 6⟩, [⟨.prohibition, "city", "charge permit processing fee under 227.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/b", some 7⟩, [⟨.prohibition, "city", "require extensive surveys or site evaluations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/c", some 8⟩, [⟨.power, "city", "charge building permit fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 9⟩, [], true⟩,
    ⟨⟨x38, "5/a", some 10⟩, [⟨.exemption, "historic building, landmark, or district", "subsections (3) and (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5/b", some 11⟩, [⟨.exemption, "conservation landmark", "subsections (3) and (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5/c", some 12⟩, [⟨.exemption, "significant scenic resource area structure", "subsections (3) and (4)", [], ["anti-reflective or <= 11% reflective"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5/c/A", some 13⟩, [], true⟩,
    ⟨⟨x38, "5/c/B", some 14⟩, [], true⟩,
    ⟨⟨x38, "6", some 15⟩, [⟨.definition, "solar photovoltaic energy system", "meaning given in ORS 757.360", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s227_600 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], true⟩,
    ⟨⟨x39, "1/a", some 1⟩, [⟨.definition, "compost", "meaning given that term in 459.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/b", some 2⟩, [⟨.definition, "disposal site", "meaning given that term in 459.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/c", some 3⟩, [⟨.definition, "local government", "meaning given that term in 174.116", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 4⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 5⟩, [⟨.duty, "applicant", "request and attend preapplication conference", [], [], "before submitting land use application", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 6⟩, [⟨.duty, "applicant", "hold preapplication community meeting", [], [], "before submitting land use application", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 7⟩, [], true⟩,
    ⟨⟨x39, "3/a", some 8⟩, [⟨.effect, "subsection (2)", "applies to commercial composting disposal site", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3/b", some 9⟩, [], true⟩,
    ⟨⟨x39, "3/b/A", some 10⟩, [⟨.effect, "subsection (2)", "applies to existing site accepting nonvegetative", [], [], "", "", "feedstock including meat or dairy", [], ""⟩], true⟩,
    ⟨⟨x39, "3/b/B", some 11⟩, [⟨.effect, "subsection (2)", "applies to existing site increasing tonnage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 12⟩, [], true⟩,
    ⟨⟨x39, "4/a", some 13⟩, [⟨.duty, "applicant", "provide site information and answer questions", [], [], "during preapplication conference", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/b", some 14⟩, [⟨.duty, "city and representatives", "inform applicant of permitting requirements", [], [], "during preapplication conference", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5", some 15⟩, [⟨.duty, "applicant", "submit written request to city", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "planning department and DEQ representatives", "attend preapplication conference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/a", some 16⟩, [⟨.duty, "permitting agency representatives", "attend conference as determined necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/b", some 17⟩, [⟨.duty, "utility or transit representatives", "attend conference as determined necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/b/A", some 18⟩, [], false⟩,
    ⟨⟨x39, "5/b/B", some 19⟩, [], false⟩,
    ⟨⟨x39, "5/b/C", some 20⟩, [], false⟩,
    ⟨⟨x39, "5/c", some 21⟩, [⟨.duty, "affected city or county representatives", "attend conference as determined necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/d", some 22⟩, [⟨.duty, "DLCD representative", "attend conference as determined necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/e", some 23⟩, [⟨.duty, "State Department of Agriculture representative", "attend conference as determined necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "6", some 24⟩, [⟨.power, "city with land use jurisdiction", "use acknowledged preapplication procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "6/a", some 25⟩, [⟨.duty, "city with land use jurisdiction", "notify entities of preapplication conference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "6/b", some 26⟩, [⟨.duty, "city with land use jurisdiction", "hold conference within specified timeframe", [], [], "20 to 40 days after", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "6/c", some 27⟩, [⟨.duty, "city with land use jurisdiction", "provide preapplication notes to attendees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7", some 28⟩, [], true⟩,
    ⟨⟨x39, "7/a", some 29⟩, [⟨.duty, "applicant", "hold community meeting within 60 days", [], [], "within 60 days after conference", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7/a/A", some 30⟩, [⟨.procedure, "applicant", "hold meeting in public city location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7/a/B", some 31⟩, [⟨.procedure, "applicant", "hold meeting nonholiday weekday or Saturday", [], [], "start between 6 and 8 p.m.", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7/b", some 32⟩, [], true⟩,
    ⟨⟨x39, "7/b/A", some 33⟩, [⟨.duty, "applicant", "notify property owners within half mile", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7/b/B", some 34⟩, [⟨.duty, "applicant", "notify resident or occupant if non-owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7/b/C", some 35⟩, [⟨.duty, "applicant", "notify recognized neighborhood organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7/b/D", some 36⟩, [⟨.duty, "applicant", "notify qualifying newspaper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7/b/E", some 37⟩, [⟨.duty, "applicant", "notify local media via press release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7/b/F", some 38⟩, [⟨.duty, "applicant", "notify subsection (5) entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "8", some 39⟩, [⟨.duty, "applicant", "provide information and respond to questions", [], [], "", "", "during community meeting", [], ""⟩], true⟩,
    ⟨⟨x39, "9", some 40⟩, [], true⟩,
    ⟨⟨x39, "9/a", some 41⟩, [⟨.procedure, "community meeting notice", "include brief description of disposal site", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "9/b", some 42⟩, [⟨.procedure, "community meeting notice", "include address of community meeting location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "9/c", some 43⟩, [⟨.procedure, "community meeting notice", "include date and time of meeting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43]⟩

noncomputable def all : List Coverage := [c_s227_010, c_s227_020, c_s227_030, c_s227_090, c_s227_095, c_s227_100, c_s227_110, c_s227_120, c_s227_160, c_s227_165, c_s227_170, c_s227_172, c_s227_173, c_s227_175, c_s227_178, c_s227_179, c_s227_180, c_s227_181, c_s227_182, c_s227_184, c_s227_185, c_s227_186, c_s227_187, c_s227_188, c_s227_190, c_s227_195, c_s227_215, c_s227_280, c_s227_283, c_s227_286, c_s227_290, c_s227_300, c_s227_320, c_s227_350, c_s227_400, c_s227_450, c_s227_455, c_s227_500, c_s227_505, c_s227_600]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s227_010, c_s227_020, c_s227_030, c_s227_090, c_s227_095, c_s227_100, c_s227_110, c_s227_120, c_s227_160, c_s227_165, c_s227_170, c_s227_172, c_s227_173, c_s227_175, c_s227_178, c_s227_179, c_s227_180, c_s227_181, c_s227_182, c_s227_184, c_s227_185, c_s227_186, c_s227_187, c_s227_188, c_s227_190, c_s227_195, c_s227_215, c_s227_280, c_s227_283, c_s227_286, c_s227_290, c_s227_300, c_s227_320, c_s227_350, c_s227_400, c_s227_450, c_s227_455, c_s227_500, c_s227_505].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s227_600].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T227.N0
