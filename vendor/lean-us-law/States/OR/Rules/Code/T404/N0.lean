import UsLaw.Kernel.Norm
import States.OR.Code.T404.S0

namespace States.OR.Rules.Code.T404.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T404.«s404.095»
noncomputable abbrev x1 : Sec := States.OR.Code.T404.«s404.100»
noncomputable abbrev x2 : Sec := States.OR.Code.T404.«s404.105»
noncomputable abbrev x3 : Sec := States.OR.Code.T404.«s404.110»
noncomputable abbrev x4 : Sec := States.OR.Code.T404.«s404.115»
noncomputable abbrev x5 : Sec := States.OR.Code.T404.«s404.120»
noncomputable abbrev x6 : Sec := States.OR.Code.T404.«s404.125»
noncomputable abbrev x7 : Sec := States.OR.Code.T404.«s404.130»
noncomputable abbrev x8 : Sec := States.OR.Code.T404.«s404.135»
noncomputable abbrev x9 : Sec := States.OR.Code.T404.«s404.200»
noncomputable abbrev x10 : Sec := States.OR.Code.T404.«s404.205»
noncomputable abbrev x11 : Sec := States.OR.Code.T404.«s404.210»
noncomputable abbrev x12 : Sec := States.OR.Code.T404.«s404.215»
noncomputable abbrev x13 : Sec := States.OR.Code.T404.«s404.250»
noncomputable abbrev x14 : Sec := States.OR.Code.T404.«s404.255»
noncomputable abbrev x15 : Sec := States.OR.Code.T404.«s404.257»
noncomputable abbrev x16 : Sec := States.OR.Code.T404.«s404.260»
noncomputable abbrev x17 : Sec := States.OR.Code.T404.«s404.265»
noncomputable abbrev x18 : Sec := States.OR.Code.T404.«s404.270»
noncomputable abbrev x19 : Sec := States.OR.Code.T404.«s404.300»
noncomputable abbrev x20 : Sec := States.OR.Code.T404.«s404.305»
noncomputable abbrev x21 : Sec := States.OR.Code.T404.«s404.310»
noncomputable abbrev x22 : Sec := States.OR.Code.T404.«s404.315»
noncomputable abbrev x23 : Sec := States.OR.Code.T404.«s404.325»
noncomputable abbrev x24 : Sec := States.OR.Code.T404.«s404.350»
noncomputable abbrev x25 : Sec := States.OR.Code.T404.«s404.400»
noncomputable abbrev x26 : Sec := States.OR.Code.T404.«s404.410»

noncomputable def c_s404_095 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "search and rescue", "does not include urban search rescue", [], [], "", "", "ORS 404.095 to 404.270", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s404_100 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Director of Emergency Management", "appoint Search and Rescue Coordinator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Search and Rescue Coordinator", "coordinate department search and rescue function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "Search and Rescue Coordinator", "coordinate activities of state federal agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.duty, "Search and Rescue Coordinator", "establish liaison with sheriffs and organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.duty, "Search and Rescue Coordinator", "provide on-scene search and rescue coordination", ["requested by authorized person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.duty, "Search and Rescue Coordinator", "coordinate and process requests for resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.duty, "Search and Rescue Coordinator", "assist developing training and outdoor education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.duty, "Search and Rescue Coordinator", "gather statistics in search rescue operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.duty, "Search and Rescue Coordinator", "gather and disseminate resource information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s404_105 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Department of Emergency Management", "establish maintain air search rescue program", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Emergency Management", "include listed program components", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "3", some 2⟩, [], true⟩,
    ⟨⟨x2, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s404_110 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "county sheriff", "responsible for search and rescue activities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county sheriff", "delegate duty to deputy or person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "county chief executive", "direct county emergency program manager", ["sheriff does not accept responsibility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "sheriff or designee", "notify department and request incident numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [], true⟩,
    ⟨⟨x3, "4/a", some 4⟩, [⟨.duty, "one sheriff or counties", "take charge or form unified command", ["search rescue in multicounty area"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 5⟩, [⟨.duty, "sheriff receiving initial call", "take charge of multicounty search rescue", ["command not assumed under paragraph (a)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s404_115 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "sheriff designee or police", "restrict access to search rescue area", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "unauthorized person", "enter restricted area or interfere", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff designee or police", "provide reasonable access to media", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff designee or police", "restrict access for reasonable necessary time", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s404_120 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "county sheriff", "adopt search and rescue plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "search and rescue plan", "describe activities constituting search and rescue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "search and rescue plan", "identify available volunteer organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "search and rescue plan", "contain procedures for contacting volunteer organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.duty, "search and rescue plan", "contain procedures for requesting other assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [⟨.duty, "search and rescue plan", "contain minimum standards for skilled individuals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 6⟩, [⟨.duty, "search and rescue plan", "require incident fact sheet completion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 7⟩, [⟨.duty, "county sheriff", "review and revise plan annually", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county sheriff", "submit plan to Search Rescue Coordinator", [], [], "annually or after adoption revision", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 8⟩, [⟨.power, "Department of Emergency Management", "establish guidelines for rescue plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 9⟩, [⟨.duty, "Department of Emergency Management", "publish distribute annual resource inventory", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s404_125 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "county sheriff", "conduct critique of incident", ["sheriff deems critique useful"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "county sheriff", "conduct critique of incident", ["requested by involved individual"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.procedure, "county sheriff", "examine report and receive testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "county sheriff", "prepare findings of fact and recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [⟨.duty, "county sheriff", "file amended plan with department", ["amendments proposed and adopted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 6⟩, [⟨.duty, "Department of Emergency Management", "develop standardized critique form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s404_130 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Department of Emergency Management", "assign incident number to each rescue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.procedure, "public body", "reference incident number for workers compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.procedure, "public body", "reference incident number for resource dispatch", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s404_135 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "peace officer", "request subpoena from designated attorneys", ["probable cause individual missing endangered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.power, "peace officer", "petition circuit court for court order", ["person unlikely to comply or refused"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.power, "circuit court", "hold hearing and issue order", ["failure or refusal to comply demonstrated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.procedure, "petitioner", "cause order to be served under ORCP 7", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.duty, "subpoena or court order", "include notice of subsections 5 and 6", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 6⟩, [⟨.power, "designated attorney or court", "direct subpoena or order toward person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 7⟩, [⟨.power, "subpoena or court order", "require person to testify or produce", [], ["subsection 6"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 8⟩, [⟨.right, "recipient of subpoena order", "apply to circuit court for relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 9⟩, [⟨.prohibition, "state or public body", "use evidence to prosecute missing individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 10⟩, [⟨.effect, "confidential evidence", "retains confidential status despite disclosure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s404_200 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.definition, "ORS 404.200 to 404.215", "statutory scope for following definitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "qualified search volunteer", "person registered with department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "qualified search volunteer", "person registered with sheriff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.definition, "qualified search volunteer", "member of registered rescue organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.definition, "qualified search volunteer", "person acknowledged in writing at scene", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 5⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 6⟩, [⟨.definition, "search and rescue activities", "searching for rescuing recovering missing persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 7⟩, [⟨.definition, "search and rescue activities", "training conducted or approved by public body", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s404_205 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "ORS 404.200 to 404.215", "apply only to uncompensated qualified volunteers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s404_210 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "qualified rescue volunteer", "agent of county under Tort Claims Act", [], [], "", "", "within scope of directed rescue duties", [], ""⟩,
        ⟨.duty, "county", "defend and indemnify volunteer for torts", [], [], "", "", "under ORS 30.285", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s404_215 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "county", "deemed to elect workers compensation coverage", [], [], "", "", "for directed or dispatched volunteers", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.effect, "county", "deemed to elect workers compensation coverage", ["volunteer acknowledged by sheriff at scene"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.power, "insurer or self-insured county", "fix assumed wage rates for volunteers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director DCBS", "fix appropriate rates if unreasonable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 5⟩, [⟨.power, "self-insured county", "apply to insurer for volunteer coverage", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assigned risk pool", "provides coverage if insurer declines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 6⟩, [⟨.exemption, "volunteers and beneficiaries", "ineligible if covered under ORS 401.368", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s404_250 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.definition, "employee", "individual rendering personal services for wages", [], ["copartner or independent contractor"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.definition, "employer", "person employing one or more in state", [], ["federal government"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [⟨.power, "employer", "grant leave of absence for rescue", ["employee accepted rescue volunteer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 4⟩, [⟨.effect, "employee position", "considered vacant only during leave", [], [], "", "", "", [], ""⟩,
        ⟨.right, "employee on leave", "not subject to discharge for leave", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 5⟩, [⟨.duty, "employer", "restore employee without loss of benefits", [], [], "upon termination of leave", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 6⟩, [⟨.exemption, "employer", "not required to pay monetary compensation", [], [], "", "", "during leave of absence", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s404_255 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.definition, "ORS 404.255 to 404.265", "statutory scope for following definitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "immediate family", "meaning given in ORS 163.730", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.definition, "private search party", "person participating to profit from search", [], ["governmental agents or qualified volunteers"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x14, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x14, "3", some 6⟩, [⟨.definition, "production", "photograph motion picture video audio recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 7⟩, [⟨.definition, "public body", "meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s404_257 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "private search party", "disclose not governmental to immediate family", [], [], "before engaging in search efforts", "", "", [], ""⟩,
        ⟨.duty, "private search party", "disclose nature of involvement to family", [], [], "before engaging in search efforts", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x15, "2", some 3⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 4⟩, [⟨.duty, "private search party", "notify family if intending charging fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 5⟩, [⟨.duty, "private search party", "notify family if requesting donations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 6⟩, [⟨.duty, "private search party", "notify family if profiting from production", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s404_260 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "private search party", "notify county sheriff of missing person search", [], ["subsection (4)"], "at least 72 hours before", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.duty, "private search party", "include name, address, contact info in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.duty, "private search party", "include date of birth in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.duty, "private search party", "include certifications held in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 5⟩, [⟨.duty, "private search party", "include missing person's identity in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/e", some 6⟩, [⟨.duty, "private search party", "include intention to use dogs in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/f", some 7⟩, [⟨.duty, "private search party", "include anticipated time frame in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/g", some 8⟩, [⟨.duty, "private search party", "include required ORS 404.257 (2) notifications status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 9⟩, [⟨.procedure, "private search party", "notify by phone, in writing, or portal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 10⟩, [⟨.power, "public body law enforcement agency", "authorize search before 72-hour period elapses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s404_265 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "county", "adopt ordinance or resolution imposing civil penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s404_270 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "public body", "collect reimbursement for search and rescue costs", [], [], "", "", "search for wilderness recreation users", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "public body", "collect moneys from each benefited person", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public body", "collect more than $500 from individual", [], [], "", "$500 maximum", "", [], ""⟩,
        ⟨.prohibition, "public body", "collect more than actual search costs total", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.power, "public body", "obtain reimbursement", ["benefited individuals lacked reasonable care"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.power, "public body", "obtain reimbursement", ["benefited individuals violated applicable laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 5⟩, [⟨.right, "charged individual", "appeal fee charge or amount to body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 6⟩, [], true⟩,
    ⟨⟨x18, "5/a", some 7⟩, [⟨.effect, "evidence of reasonable care", "includes appropriate experience and equipment used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/b", some 8⟩, [⟨.effect, "evidence of reasonable care", "includes locating devices or cellphones used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/c", some 9⟩, [⟨.effect, "evidence of reasonable care", "includes departure, return, and route notifications made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/d", some 10⟩, [⟨.effect, "evidence of reasonable care", "includes maps, orienteering equipment, appropriate trails used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 11⟩, [⟨.definition, "public body", "has meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s404_300 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.definition, "electronic signaling device", "includes radio emitting and locating instrument systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.definition, "inherent risks of wilderness travel", "includes dangers integral to activity and rescue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.definition, "wilderness travel", "includes travel in unroaded areas", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s404_305 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "wilderness traveler or mountain climber", "assumes inherent risks of wilderness travel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "recognizes device benefits and unpredictable function limits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s404_310 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "compensated mountain guide", "carry altimeter, contour map, and compass", ["guiding children above timberline"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s404_315 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.prohibition, "person", "sue device manufacturer, distributor, supplier for failure", [], ["paragraphs 1 or 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.exemption, "claimant", "action permitted", ["failure from willful or wanton misconduct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.exemption, "claimant", "action permitted", ["defendant distributed device knowing it unsuitable"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s404_325 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "electronic signaling device", "includes devices under 1/a/A to 1/a/D", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a/A", some 2⟩, [⟨.definition, "electronic signaling device", "electronic signaling devices under ORS 404.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a/B", some 3⟩, [⟨.definition, "electronic signaling device", "emergency locator transmitters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a/C", some 4⟩, [⟨.definition, "electronic signaling device", "Emergency Position Indicator Radio Beacon devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a/D", some 5⟩, [⟨.definition, "electronic signaling device", "wilderness personal locator beacons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/A", some 7⟩, [⟨.definition, "facility", "includes commercial, industrial, hangars, repair facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/A/i", some 8⟩, [⟨.definition, "facility", "commercial and industrial facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/A/ii", some 9⟩, [⟨.definition, "facility", "aircraft hangars for private, commercial, industrial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/A/iii", some 10⟩, [⟨.definition, "facility", "facilities selling, renting, servicing, repairing devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/B", some 11⟩, [⟨.definition, "facility", "excludes dwelling used only as private residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 12⟩, [⟨.definition, "public safety answering point", "has meaning given in ORS 403.105", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d", some 13⟩, [⟨.definition, "9-1-1 service area", "has meaning given in ORS 403.105", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 14⟩, [⟨.duty, "facility owner or operator", "conspicuously post emergency contact phone number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 15⟩, [⟨.exemption, "facility owner or operator", "posting requirement does not apply", ["contact number provided to 9-1-1 PSAP"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s404_350 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "search and rescue personnel", "attempt to rescue companion animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "this section", "does not impose or expand liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s404_400 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Oregon Department of Emergency Management", "contract with sheriffs' nonprofit for card program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.purpose, "card program", "allow voluntary public contributions to search rescue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "department and nonprofit", "agreement must meet ORS 404.410 requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.duty, "department", "submit annual report to legislative committees", [], [], "on or before December 31", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.effect, "card purchase", "does not exempt purchaser from ORS 404.270", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [], true⟩,
    ⟨⟨x25, "6/a", some 6⟩, [⟨.definition, "authorized seller", "entity agreeing to sell cards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6/b", some 7⟩, [⟨.definition, "card", "outdoor recreation search and rescue card", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s404_410 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "nonprofit organization", "design and produce cards for sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.permission, "nonprofit organization", "claim operation under department oversight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "nonprofit organization", "make annual and multiyear cards available", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "nonprofit organization", "issue multiyear cards expiring after five years", [], [], "", "5 years maximum", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.permission, "nonprofit organization", "make family cards available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [], true⟩,
    ⟨⟨x26, "5/a", some 5⟩, [⟨.power, "nonprofit organization", "establish retail price for annual individual card", [], [], "", "maximum $10", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/b", some 6⟩, [⟨.power, "nonprofit organization", "establish retail price for annual family card", [], [], "", "maximum $25", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/c", some 7⟩, [⟨.power, "nonprofit organization", "establish price for multiyear individual card", [], [], "", "maximum $50", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/d", some 8⟩, [⟨.power, "nonprofit organization", "establish price for multiyear family card", [], [], "", "maximum $125", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 9⟩, [⟨.permission, "nonprofit organization", "coordinate with authorized sellers for sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 10⟩, [⟨.power, "nonprofit organization", "establish seller fee not exceeding 5 percent", [], [], "", "maximum 5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8", some 11⟩, [⟨.duty, "nonprofit organization", "establish system to collect revenues from sellers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9/a", some 13⟩, [⟨.duty, "nonprofit organization", "create separate account; deposit revenues and interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9/b", some 14⟩, [⟨.power, "nonprofit organization", "solicit and accept gifts, grants, donations", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "nonprofit organization", "permit seller to retain donation fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "10", some 15⟩, [], true⟩,
    ⟨⟨x26, "10/a", some 16⟩, [⟨.duty, "nonprofit organization", "expend account moneys to reimburse sheriffs' expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "10/b", some 17⟩, [⟨.duty, "nonprofit organization", "expend account moneys to issue sheriffs' grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "10/c", some 18⟩, [⟨.power, "nonprofit organization", "reimburse administrative expenses up to 10 percent", [], [], "", "maximum 10 percent of revenues", "", [], ""⟩], true⟩,
    ⟨⟨x26, "11/a", some 20⟩, [⟨.power, "nonprofit organization", "reimburse county sheriffs' search and rescue costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "11/b", some 21⟩, [⟨.duty, "nonprofit organization", "establish reimbursement claim methodology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "12/a", some 23⟩, [⟨.power, "nonprofit organization", "issue grants to county sheriffs' offices", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "nonprofit organization", "permit applications on behalf of volunteer organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "12/b", some 24⟩, [], true⟩,
    ⟨⟨x26, "12/b/A", some 25⟩, [⟨.duty, "grant recipient", "use moneys exclusively for equipment, training, outreach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "12/b/B", some 26⟩, [⟨.duty, "grant recipient", "expend moneys within one year of disbursement", [], [], "within 1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "12/b/C", some 27⟩, [⟨.duty, "grant recipient", "report to organization on expenditure", [], [], "within 90 days or 15 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "12/c", some 28⟩, [⟨.duty, "nonprofit organization", "establish equitable grant distribution methodology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "12/c/A", some 29⟩, [], true⟩,
    ⟨⟨x26, "12/c/B", some 30⟩, [], true⟩,
    ⟨⟨x26, "12/c/C", some 31⟩, [], true⟩,
    ⟨⟨x26, "13", some 32⟩, [⟨.duty, "nonprofit organization", "report quarterly to department", [], [], "once per quarter", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def all : List Coverage := [c_s404_095, c_s404_100, c_s404_105, c_s404_110, c_s404_115, c_s404_120, c_s404_125, c_s404_130, c_s404_135, c_s404_200, c_s404_205, c_s404_210, c_s404_215, c_s404_250, c_s404_255, c_s404_257, c_s404_260, c_s404_265, c_s404_270, c_s404_300, c_s404_305, c_s404_310, c_s404_315, c_s404_325, c_s404_350, c_s404_400, c_s404_410]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s404_095, c_s404_100, c_s404_105, c_s404_110, c_s404_115, c_s404_120, c_s404_125, c_s404_130, c_s404_135, c_s404_200, c_s404_205, c_s404_210, c_s404_215, c_s404_250, c_s404_255, c_s404_257, c_s404_260, c_s404_265, c_s404_270, c_s404_300, c_s404_305, c_s404_310, c_s404_315, c_s404_325, c_s404_350, c_s404_400, c_s404_410].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T404.N0
