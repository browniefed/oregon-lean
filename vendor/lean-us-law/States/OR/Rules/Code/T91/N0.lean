import UsLaw.Kernel.Norm
import States.OR.Code.T91.S0

namespace States.OR.Rules.Code.T91.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T91.«s91.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T91.«s91.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T91.«s91.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T91.«s91.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T91.«s91.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T91.«s91.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T91.«s91.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T91.«s91.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T91.«s91.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T91.«s91.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T91.«s91.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T91.«s91.115»
noncomputable abbrev x12 : Sec := States.OR.Code.T91.«s91.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T91.«s91.122»
noncomputable abbrev x14 : Sec := States.OR.Code.T91.«s91.130»
noncomputable abbrev x15 : Sec := States.OR.Code.T91.«s91.140»
noncomputable abbrev x16 : Sec := States.OR.Code.T91.«s91.210»
noncomputable abbrev x17 : Sec := States.OR.Code.T91.«s91.220»
noncomputable abbrev x18 : Sec := States.OR.Code.T91.«s91.225»
noncomputable abbrev x19 : Sec := States.OR.Code.T91.«s91.230»
noncomputable abbrev x20 : Sec := States.OR.Code.T91.«s91.240»
noncomputable abbrev x21 : Sec := States.OR.Code.T91.«s91.245»
noncomputable abbrev x22 : Sec := States.OR.Code.T91.«s91.255»
noncomputable abbrev x23 : Sec := States.OR.Code.T91.«s91.265»

noncomputable def c_s91_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "tenancy", "deemed to exist upon letting realty", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "tenancy types", "classified into seven recognized holdings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "tenancy by entirety or life", "defined by laws of Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.definition, "tenant at sufferance", "lawful possessor holding over wrongfully after term", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "landlord", "no notice required to terminate tenancy", [], [], "", "", "tenancy at sufferance", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.definition, "tenant at will", "consensual nonfreehold possessor without contrary intent", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "notice to terminate tenancy at will", "sufficient if equal to payment interval", ["rent payable at less than three months"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "landlord or tenant", "give notice for prescribed period", [], [], "prior to expiration of rent period", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.definition, "tenant from year to year", "consensual possessor paying annual rent without term", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "notice to terminate year-to-year tenancy", "sufficient if given 60 days prior", [], [], "60 days prior to period expiration", "60 days", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.definition, "tenant from month to month", "lessee holding lands under monthly rental", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "landlord or tenant", "give at least 30 days written notice", [], ["otherwise provided by statute or agreement"], "at least 30 days prior", "30 days", "", [], ""⟩,
        ⟨.effect, "month-to-month tenancy", "terminates on date designated in notice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "tenant", "fix date of expiration by lease terms", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "landlord", "no notice required after fixed term expiration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "tenancy", "terminates upon rent nonpayment for 10 days", [], ["different period stipulated in lease"], "10 days after rent due", "10 days", "", [], ""⟩,
        ⟨.exemption, "landlord", "no notice to quit or pay required", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lease", "reinstated for full period if landlord accepts", ["landlord accepts payment after default"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.permission, "person under written lease", "waive notice prescribed by ORS 91.050-91.070", [], [], "", "", "by lease terms", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "person giving notice", "notice must be in writing", [], [], "", "", "under ORS 91.050-91.070 and 105.120", [], ""⟩,
        ⟨.procedure, "person giving notice", "serve tenant personally, by posting, or abode", [], [], "", "", "under ORS 91.050-91.070 and 105.120", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_115 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "tenant", "deny landlord's title at commencement of relation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.procedure, "landlord", "evict employee under ORS 105.100-105.168 after notice", [], [], "at least 24 hours written notice", "24 hours", "", [], ""⟩,
        ⟨.effect, "ORS 91.120", "does not create landlord-tenant relationship", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_122 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "dwelling unit", "dwelling unit as defined in ORS 90.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.procedure, "resident", "evict employee or household after notice", [], [], "at least 24 hours written notice", "24 hours", "ORS 105.100 to 105.168", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "ORS 91.122", "does not create landlord-tenant relationship", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s91_130 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "seller or purchaser", "evict party under ORS 105.100-105.168 after notice", [], [], "at least 24 hours written notice", "24 hours", "", [], ""⟩,
        ⟨.effect, "ORS 91.130", "does not create landlord-tenant relationship", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_140 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "owner or landlord", "take possession from squatter after notice", [], [], "after 24 hours written notice", "24 hours", "ORS 105.100 to 105.168", [], ""⟩,
        ⟨.duty, "owner or landlord", "specify vacate date and squatter status", [], [], "", "", "in written notice", [], ""⟩,
        ⟨.effect, "notice of termination", "does not create occupancy or tenancy right", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_210 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "reserved rents", "due and payable in advance", [], ["expressly provided otherwise"], "", "", "", [], ""⟩,
        ⟨.duty, "tenant", "pay or tender rent on or before first", [], [], "on or prior to first day", "", "", [], ""⟩,
        ⟨.exemption, "landlord", "demand unnecessary to render tenant in default", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_220 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "person in possession of land", "pay proportion of rent due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.right, "landlord", "recover rent in action at law", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "either party", "use deed of demise or instrument in evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.effect, "ORS 91.220", "does not deprive landlords of other remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s91_225 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "declare housing rent control matter of statewide concern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.prohibition, "city or county", "enact ordinance or resolution controlling rent", [], ["subsections (3) to (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.right, "state agency, city, county, or renewal agency", "reserve rent controls under contract providing benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.permission, "cities and counties", "include rent limitations in condominium conversion ordinances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.power, "cities, counties and state agencies", "impose temporary rent controls during disaster", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "cities, counties and state agencies", "remove temporary rent controls when supply restored", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [⟨.definition, "dwelling unit", "dwelling unit as defined in ORS 90.100", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "rent", "rent as defined in ORS 90.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 6⟩, [⟨.effect, "ORS 91.225", "applicable throughout state and in all localities", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "electors or governing body", "enact or enforce inconsistent ordinance or regulation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s91_230 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.right, "farm tenant", "free access to cultivate and harvest crops", [], [], "after termination of lease or occupancy", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_240 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "any person", "let or rent place for gambling purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "gambling rental contracts", "void between parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.power, "person letting or renting place", "terminate lease and recover immediate possession", ["used for gambling purposes"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s91_245 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.penalty, "violator of ORS 91.240(1)", "forfeiture of twice six months' rent", [], [], "", "twice 6 months' rent", "", [], ""⟩,
        ⟨.power, "district attorney", "recover forfeiture by action in state's name", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s91_255 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.definition, "municipal utility", "city, county or district delivering utility services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.prohibition, "utility company", "transfer tenant claim to owner without consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.prohibition, "municipal utility", "transfer claim without timely delinquency notice", [], [], "within 30 days from payment due", "30 days", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.prohibition, "municipal utility", "shut off service to subsequent tenant", [], ["owner notified of delinquency at sending"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.prohibition, "municipal utility", "provide service to tenant with unpaid bill", [], ["repayment plan agreed to"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 5⟩, [⟨.duty, "municipal utility", "have uniform disconnection policy for single family residences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 6⟩, [⟨.duty, "municipal utility", "provide tenant account status to owner promptly", [], [], "within reasonable amount of time", "", "", [], ""⟩,
        ⟨.exemption, "municipal utility", "not liable for disclosure to unauthorized person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "8", some 7⟩, [⟨.effect, "subsections (5) and (6)", "apply only if utility intends lien or denial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "9", some 8⟩, [⟨.effect, "subsection (7)", "applies only if utility intends lien or denial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "10", some 9⟩, [⟨.effect, "ORS 91.255", "does not alter authority to transfer claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "11", some 10⟩, [⟨.effect, "ORS 91.255", "does not abridge procedural due process protections", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s91_265 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "landlord", "owner, lessor, sublessor, or authorized manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.definition, "rental unit", "structure used as commercial space by tenant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.definition, "tenant", "individual or organization entitled to commercial space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 4⟩, [⟨.permission, "tenant", "submit application to install EV charging station", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 5⟩, [⟨.power, "landlord", "prohibit charging station only if insufficient parking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 6⟩, [⟨.duty, "landlord", "approve completed application within 60 days", ["tenant complies or agrees to comply"], ["delay based on reasonable request"], "within 60 days", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 7⟩, [], true⟩,
    ⟨⟨x23, "5/a", some 8⟩, [⟨.power, "landlord", "require written approval of charging station installer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 9⟩, [⟨.power, "landlord", "require charging station be certified electrical product", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/c", some 10⟩, [⟨.power, "landlord", "require installer post payment and performance bonds", [], [], "", "at least 125 percent of cost", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/d", some 11⟩, [⟨.power, "landlord", "require compliance with reasonable nonburdensome restrictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/e", some 12⟩, [⟨.power, "landlord", "require charging station meet architectural standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/f", some 13⟩, [], true⟩,
    ⟨⟨x23, "5/f/A/i", some 15⟩, [⟨.power, "landlord", "require tenant maintain $1 million liability insurance", [], [], "", "not less than $1 million", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/f/A/ii", some 16⟩, [⟨.power, "landlord", "require landlord named as additional insured", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/f/B", some 17⟩, [⟨.power, "landlord", "require reimbursement for liability insurance cost", ["owner unable to obtain policy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 18⟩, [⟨.duty, "tenant", "have station installed and removed by journeyman", [], [], "", "", "licensed under ORS 479.530", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 19⟩, [], true⟩,
    ⟨⟨x23, "7/a", some 20⟩, [⟨.effect, "charging station", "deemed personal property of tenant", [], ["landlord and tenant negotiate different outcome"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/b", some 21⟩, [⟨.duty, "tenant", "bear all costs of installation and use", [], ["landlord and tenant negotiate different outcome"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/b/A", some 22⟩, [], true⟩,
    ⟨⟨x23, "7/b/B", some 23⟩, [], true⟩,
    ⟨⟨x23, "7/b/C", some 24⟩, [], true⟩,
    ⟨⟨x23, "7/c", some 25⟩, [⟨.power, "landlord", "require tenant to remove station and restore", [], ["landlord and tenant negotiate different outcome"], "upon termination of rental agreement", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/c/A", some 26⟩, [], true⟩,
    ⟨⟨x23, "7/c/B", some 27⟩, [], true⟩,
    ⟨⟨x23, "7/c/C", some 28⟩, [], true⟩,
    ⟨⟨x23, "8", some 29⟩, [⟨.duty, "landlord", "assess and collect cost of infrastructure improvements", ["cumulative electricity use requires additional infrastructure"], [], "", "", "", [], ""⟩,
        ⟨.duty, "tenant with charging station", "pay cost of additional infrastructure improvements", ["cumulative electricity use requires additional infrastructure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "9", some 30⟩, [⟨.right, "prevailing party", "award of attorney fees and costs", [], [], "", "", "action to enforce ORS 91.265", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def all : List Coverage := [c_s91_010, c_s91_020, c_s91_030, c_s91_040, c_s91_050, c_s91_060, c_s91_070, c_s91_080, c_s91_090, c_s91_100, c_s91_110, c_s91_115, c_s91_120, c_s91_122, c_s91_130, c_s91_140, c_s91_210, c_s91_220, c_s91_225, c_s91_230, c_s91_240, c_s91_245, c_s91_255, c_s91_265]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s91_010, c_s91_020, c_s91_030, c_s91_040, c_s91_050, c_s91_060, c_s91_070, c_s91_080, c_s91_090, c_s91_100, c_s91_110, c_s91_115, c_s91_120, c_s91_122, c_s91_130, c_s91_140, c_s91_210, c_s91_220, c_s91_225, c_s91_230, c_s91_240, c_s91_245, c_s91_255, c_s91_265].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T91.N0
