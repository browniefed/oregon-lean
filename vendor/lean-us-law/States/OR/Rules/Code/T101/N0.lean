import UsLaw.Kernel.Norm
import States.OR.Code.T101.S0

namespace States.OR.Rules.Code.T101.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T101.«s101.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T101.«s101.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T101.«s101.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T101.«s101.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T101.«s101.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T101.«s101.052»
noncomputable abbrev x6 : Sec := States.OR.Code.T101.«s101.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T101.«s101.065»
noncomputable abbrev x8 : Sec := States.OR.Code.T101.«s101.070»
noncomputable abbrev x9 : Sec := States.OR.Code.T101.«s101.080»
noncomputable abbrev x10 : Sec := States.OR.Code.T101.«s101.090»
noncomputable abbrev x11 : Sec := States.OR.Code.T101.«s101.100»
noncomputable abbrev x12 : Sec := States.OR.Code.T101.«s101.110»
noncomputable abbrev x13 : Sec := States.OR.Code.T101.«s101.112»
noncomputable abbrev x14 : Sec := States.OR.Code.T101.«s101.115»
noncomputable abbrev x15 : Sec := States.OR.Code.T101.«s101.120»
noncomputable abbrev x16 : Sec := States.OR.Code.T101.«s101.140»
noncomputable abbrev x17 : Sec := States.OR.Code.T101.«s101.150»
noncomputable abbrev x18 : Sec := States.OR.Code.T101.«s101.160»

noncomputable def c_s101_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "Legislative Assembly", "declare policy for continuing care communities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s101_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "affiliated organization", "specified legal entity meeting statutory relationship criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.definition, "affiliated organization", "lessor of provider facilities real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.definition, "affiliated organization", "entity identified pursuant to ORS 101.050 (1)(e)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.definition, "affiliated organization", "entity where provider insider has financial interest", [], [], "", "over $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.definition, "applicant", "provider submitting application and disclosure statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.definition, "application fee", "fee charged prior to residency agreement execution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 6⟩, [⟨.definition, "audited financial statement", "provider financial statement CPA-audited under GAAP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 7⟩, [⟨.definition, "closed bed long term care facility", "licensed facility exclusively for residency agreement residents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 8⟩, [⟨.definition, "continuing care", "housing and health services over one year", [], [], "", "over 1 year", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 9⟩, [⟨.definition, "continuing care retirement community or CCRC", "registered provider furnishing continuing care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 10⟩, [⟨.definition, "entrance fee", "transfer of money or property for acceptance", [], ["less than annual periodic charges"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 11⟩, [⟨.definition, "health related services", "nursing, daily living, long term, rehabilitative services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 12⟩, [⟨.definition, "living unit", "area set aside for resident exclusive use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 13⟩, [⟨.definition, "manager", "entity contractually managing continuing care retirement community", [], ["employees or affiliated entities"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 14⟩, [⟨.definition, "new continuing care retirement community", "community registered on or after January 1, 1990", [], ["remodeling or expansion on adjacent site"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 15⟩, [⟨.definition, "omit a material fact", "failure to state required material fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14", some 16⟩, [⟨.definition, "open bed long term care facility", "licensed facility admitting non-residency agreement persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15", some 17⟩, [⟨.definition, "provider", "owner or operator providing continuing care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16", some 18⟩, [⟨.definition, "regular periodic charges", "basic monthly fees charged on ongoing basis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "17", some 19⟩, [⟨.definition, "residency agreement", "contract providing continuing care over one year", [], [], "", "over 1 year", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18", some 20⟩, [⟨.definition, "resident", "person entering or designated in residency agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "19", some 21⟩, [⟨.definition, "residents’ council", "body of elected residents recognized by provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "20", some 22⟩, [⟨.definition, "solicit", "actions seeking application fees or residency agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s101_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "new CCRC provider", "register with department before executing agreement", [], [], "before entering agreement", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "new CCRC provider", "register with department before soliciting fees", [], [], "before soliciting", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "new CCRC provider", "register with department before collecting entrance fee", [], [], "before collecting fee", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.procedure, "provider", "apply for registration on prescribed forms", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "include disclosure statement explaining entrance fee refunds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [⟨.duty, "department", "issue notice of filing within 10 business days", [], [], "within 10 business days", "", "", [], ""⟩,
        ⟨.duty, "department", "register provider or reject within 60 days", [], [], "within 60 days", "", "", [], ""⟩,
        ⟨.effect, "provider", "considered registered if no rejection order entered", [], ["written extension agreed"], "60 days; extended time", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 6⟩, [⟨.duty, "department", "enter registration order if statutory requirements met", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "notify applicant of corrections needed within 30 days", ["requirements not met"], [], "within 30 days", "", "", [], ""⟩,
        ⟨.power, "department", "enter order rejecting registration", ["requirements not met in time"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "department", "rejection order effective 20 days after period", [], [], "20 days after period", "", "", [], ""⟩,
        ⟨.right, "applicant", "petition for reconsideration and receive hearing", [], [], "during 20-day period", "", "", [], ""⟩,
        ⟨.procedure, "rejection order", "does not take effect until ALJ sustains rejection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s101_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.appropriation, "applicant", "pay initial registration fee of $500", [], [], "", "$500", "", [], ""⟩,
        ⟨.appropriation, "registered provider", "pay annual fee of $250 per facility", [], [], "", "$250 per facility", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s101_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "provider", "notify prospective residents of review right", [], [], "after registration, before agreement", "", "", [], ""⟩,
        ⟨.duty, "provider", "make initial disclosure statement available upon request", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "initial disclosure statement", "available in business office during regular hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "provider", "disclose rights and requirements in ORS 101.115", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "provider", "disclose provider identity, officers, directors, and duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "provider", "disclose business address and legal entity type", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.duty, "provider", "disclose persons having over 10 percent interest", [], [], "", "over 10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e/A", some 6⟩, [⟨.duty, "provider", "disclose affiliations and affiliate responsibility for obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e/B", some 7⟩, [⟨.duty, "provider", "disclose tax exemption Internal Revenue Code provision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 8⟩, [⟨.duty, "provider", "disclose community description, units, beds, and facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f/A", some 9⟩, [⟨.duty, "provider", "disclose estimated completion dates for proposed facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f/B", some 10⟩, [⟨.duty, "provider", "disclose whether facility construction has begun", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f/C", some 11⟩, [⟨.duty, "provider", "disclose contingencies deferring facility construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/g", some 12⟩, [⟨.duty, "provider", "disclose number of open beds operated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/h", some 13⟩, [], true⟩,
    ⟨⟨x4, "1/h/A", some 14⟩, [⟨.duty, "provider", "disclose health services furnished, locations, and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/h/B", some 15⟩, [⟨.duty, "provider", "disclose services available at extra charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i", some 16⟩, [], true⟩,
    ⟨⟨x4, "1/i/A", some 17⟩, [⟨.duty, "provider", "disclose terms for remaining when unable to pay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i/B", some 18⟩, [⟨.duty, "provider", "disclose agreement cancellation terms and death provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i/C", some 19⟩, [⟨.duty, "provider", "disclose refund percentage and calculation method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i/D", some 20⟩, [⟨.duty, "provider", "disclose conditions for reassigning resident living units", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i/E", some 21⟩, [⟨.duty, "provider", "disclose manner of adjusting regular periodic charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i/F", some 22⟩, [⟨.duty, "provider", "disclose marriage, divorce, and spousal entry fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i/G", some 23⟩, [⟨.duty, "provider", "disclose terms and conditions for resident transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/j", some 24⟩, [⟨.duty, "provider", "include audited financial statement from past 16 months", [], [], "within past 16 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/k", some 25⟩, [⟨.duty, "provider", "include copies of residency agreements offered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/L", some 26⟩, [⟨.duty, "provider", "include required department non-endorsement disclaimer on cover", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/m", some 27⟩, [⟨.duty, "provider", "include copies of primary brochures and materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/n", some 28⟩, [⟨.duty, "provider", "describe affiliate contracts and financial impacts on residents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/o", some 29⟩, [⟨.duty, "provider", "include affidavit confirming application completeness and accuracy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 30⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 31⟩, [⟨.duty, "disclosed person or manager", "disclose business experience in care facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 32⟩, [⟨.duty, "disclosed person or manager", "disclose whether convicted of a crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 33⟩, [⟨.duty, "disclosed person or manager", "disclose adverse civil judgments or injunctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 34⟩, [⟨.duty, "disclosed person or manager", "disclose permit suspensions, revocations, or program disqualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/e", some 35⟩, [⟨.duty, "disclosed person or manager", "disclose ownership interest in entities provider employs", [], [], "", "10 percent or greater", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 36⟩, [⟨.duty, "person", "disclose anticipated costs to provider", ["subsection (2)(e) applies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 37⟩, [⟨.duty, "provider", "submit statement of funds for new CCRC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a", some 38⟩, [⟨.duty, "provider", "estimate CCRC purchase, construction, and equipping costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 39⟩, [⟨.duty, "provider", "describe CCRC mortgage or long term financing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/c", some 40⟩, [⟨.duty, "provider", "estimate total entrance fees received prior to operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/d", some 41⟩, [⟨.duty, "provider", "estimate funds needed for start-up losses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s101_052 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "provider", "file annual disclosure statement with department", [], ["extended by department"], "within 4 months after fiscal year", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.duty, "provider", "include audited financial statement for preceding year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.duty, "provider", "disclose any change in ownership or manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.duty, "provider", "disclose frequency and dates of council meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/d", some 5⟩, [⟨.duty, "provider", "include copies of periodic charge change notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.procedure, "provider", "file all amended documents and new materials", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s101_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "provider", "maintain debt service liquid reserve for 12 months", [], [], "", "12 months payments", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "provider", "maintain operating liquid reserve for three months", [], [], "", "3 months operating expenses", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.power, "Department of Human Services", "require provider place reserves in escrow account", ["reserve requirements not met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "provider", "state reserve compliance in audited financial notes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [⟨.power, "department", "allow withdrawal or borrowing from reserves", [], ["emergency, catastrophe, default debt service"], "", "not exceeding 20 percent", "", [], ""⟩,
        ⟨.prohibition, "provider", "withdraw or borrow from reserve without approval", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "repay borrowed funds within 18 months", [], [], "within 18 months", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s101_065 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "resident claims under residency agreements", "have priority over unperfected claims", ["provider is liquidated"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s101_070 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Department of Human Services", "require provider establish escrow account for entrance fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Department of Human Services", "approve release of escrow funds on written request", ["conditions in 2/a, 2/b, 2/c met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.effect, "first escrow condition", "certificate of occupancy and entrance fee thresholds", [], [], "", "10% fee for 50% units", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x8, "2/b/A", some 4⟩, [⟨.effect, "financing threshold for costs", "funds equal at least 50 percent of costs", [], [], "", "at least 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/B", some 5⟩, [⟨.effect, "financing threshold for start-up losses", "funds equal 50 percent of start-up losses", [], [], "", "50 percent of losses", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 6⟩, [⟨.effect, "permanent financing condition", "long term financing commitment substantially satisfied", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 7⟩, [⟨.prohibition, "provider", "refund entrance fee before prospective resident unit resold", ["prospective resident withdraws prior to occupancy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 8⟩, [⟨.duty, "escrow agent", "return entrance fees to residents after 48 months", [], ["extension granted by department"], "within 48 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 9⟩, [⟨.exemption, "nonrefundable application fee", "escrow requirements do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 10⟩, [⟨.power, "escrow agent", "return entrance fee to payor upon notice", [], [], "at any time", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s101_080 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "provider", "refund percentage of entrance fee upon termination", ["terminated within first six months"], ["death of resident"], "within first six months", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "provider", "disclose refund percentage and calculation in boldface", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s101_090 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "closed bed long term care facility", "exempt from certificate of need process", [], ["accepts nonresident patients after initiating services"], "", "", "", [], ""⟩,
        ⟨.duty, "closed bed long term care facility", "undergo certificate of need review", ["initiates services and accepts nonresidents"], [], "when nonresident admitted", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s101_100 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "provider", "transfer provider registration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "registered provider", "obtain department approval before selling community", [], [], "prior to sale or transfer", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s101_110 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "provider registration", "remains in effect until revoked", [], ["notice and hearing", "Department findings"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.effect, "DHS revocation finding", "provider violated chapter, rule, or order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.effect, "DHS revocation finding", "provider failed to file annual disclosure", [], [], "", "", "ORS 101.052", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.effect, "DHS revocation finding", "provider failed to disclose to residents", [], [], "", "", "ORS 101.050 and 101.052", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.effect, "DHS revocation finding", "provider delivered materially false disclosure statement", [], [], "", "", "ORS 101.050 and 101.052", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [⟨.effect, "DHS revocation finding", "provider violated cease and desist order", [], [], "", "", "ORS 101.120", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [⟨.effect, "DHS revocation finding", "provider failed to maintain reserves", [], [], "", "", "ORS 101.060", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 7⟩, [⟨.effect, "DHS revocation finding", "provider failed to escrow reserves", [], [], "", "", "ORS 101.060", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 8⟩, [⟨.procedure, "DHS", "accompany statutory findings with concise factual statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 9⟩, [⟨.power, "DHS", "issue cease and desist order", ["provider committed revocable violation"], [], "", "", "", [], ""⟩,
        ⟨.power, "DHS", "order registration revoked", ["cease and desist order ineffective"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 10⟩, [⟨.duty, "provider", "supply resident names and addresses to DHS", ["department revokes registration"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s101_112 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "provider governing body or representative", "hold meetings with residents' council or residents", [], [], "at least twice a year", "", "", [], ""⟩,
        ⟨.duty, "provider governing body or representative", "open meetings to designated personal representative", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "present timely identified issues for discussion", [], [], "14 days before meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "provider", "give 45 days' notice of changes", [], [], "", "45 days", "", [], ""⟩,
        ⟨.duty, "provider", "hold meeting regarding fee increase", [], [], "at least 30 days before increase", "", "", [], ""⟩,
        ⟨.duty, "provider", "post and provide meeting agenda", [], [], "at least 14 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.duty, "provider", "make available current fiscal year income/expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.duty, "provider", "make available projected following year income/expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.duty, "provider", "make available current charges and proposed increases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.duty, "provider", "review budget with council or committee", [], [], "during budget planning process", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 6⟩, [⟨.duty, "provider", "make available comparative financial statement", [], [], "at least twice each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 7⟩, [⟨.duty, "provider", "maintain and provide governing body minutes", [], [], "upon request", "", "", [], ""⟩,
        ⟨.permission, "provider", "remove executive or confidential matters from minutes", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "provider", "remove budget, fee, debt, expansion info", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "retain minutes for at least three years", [], [], "three years from creation", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 8⟩, [⟨.duty, "governing body of provider", "allow resident representative to participate", [], [], "", "at least 1 resident", "", [], ""⟩,
        ⟨.permission, "governing body of provider", "exclude resident representative from executive session", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "governing body of provider", "exclude resident representative from budget discussions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 9⟩, [⟨.duty, "residents' council or residents", "elect resident representative and alternate", [], [], "", "", "majority vote", [], ""⟩,
        ⟨.duty, "resident representative", "submit contact info to provider", [], [], "", "", "", [], ""⟩,
        ⟨.power, "provider", "establish representative terms and election procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 10⟩, [⟨.duty, "provider", "send meeting notice and materials to representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 11⟩, [⟨.duty, "provider", "pay travel expenses for resident representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10", some 12⟩, [⟨.exemption, "provider", "minimum chapter requirements do not limit participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10/a", some 13⟩, [], true⟩,
    ⟨⟨x13, "10/b", some 14⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s101_115 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "provider", "assist resident in exercising citizen rights", ["upon request"], [], "", "", "", [], ""⟩,
        ⟨.right, "resident", "exercise rights not infringing on others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.right, "resident", "review provider's disclosure statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.prohibition, "provider", "discriminate based on protected characteristics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "provider", "make reasonable accommodations for disabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.duty, "provider", "treat residents with respect and dignity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "ensure privacy during care or treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 5⟩, [⟨.right, "resident", "associate and communicate privately; unopened mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 6⟩, [⟨.right, "resident", "be free from abuse", [], [], "", "", "ORS 124.005", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 7⟩, [⟨.right, "residents' council", "meet with provider twice yearly with free discussion", [], [], "", "at least twice yearly", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 8⟩, [⟨.right, "resident", "participate in social, religious, community activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10", some 9⟩, [⟨.right, "resident", "be informed of services and Medicare/Medicaid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "11", some 10⟩, [⟨.right, "resident", "refuse medication, treatment, care, or research", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "12", some 11⟩, [⟨.right, "resident", "obtain health care from unaffiliated providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "13", some 12⟩, [⟨.right, "resident", "submit grievances without fear of reprisal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "adopt written grievance resolution procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "14", some 13⟩, [⟨.right, "resident", "peaceful enjoyment free from harassment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "15", some 14⟩, [⟨.duty, "provider", "keep resident records confidential", [], [], "", "", "", [], ""⟩,
        ⟨.right, "resident or authorized representative", "inspect records promptly", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "provide records copies at reasonable charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "16", some 15⟩, [⟨.right, "resident", "receive notice of fee/service changes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "allow reasonable opportunity to comment on changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "17", some 16⟩, [⟨.duty, "provider", "maintain procedure for staff sex requests", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "accommodate staff sex request", [], ["unable to do so"], "", "", "", [], ""⟩,
        ⟨.duty, "provider", "notify resident in writing if unable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s101_120 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "DHS", "issue cease and desist or affirmative order", ["after notice and hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "DHS", "issue temporary cease and desist order", ["public interest irreparably harmed by delay"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "DHS", "hold hearing within 10 days of request", [], [], "", "10 days", "", [], ""⟩,
        ⟨.procedure, "DHS", "serve temporary order by certified mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "DHS", "bring circuit court action for injunction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "grant injunctive relief or temporary restraining order", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "DHS", "not required to post bond in court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s101_140 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.establishment, "DHS Director or designee", "Continuing Care Retirement Community Advisory Council", [], [], "", "9 members", "", [], ""⟩,
        ⟨.duty, "advisory council members", "be Oregon residents", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "advisory council members", "three members represent registered providers", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "advisory council members", "include business management representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "advisory council members", "include certified public accountant", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "advisory council members", "include attorney", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.duty, "advisory council members", "include three community residents or consumers", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 5⟩, [⟨.effect, "member of council", "term of office is three years", [], [], "", "3 years", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 6⟩, [⟨.exemption, "member of council", "serve without pay", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "DHS", "reimburse member traveling expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 7⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 8⟩, [⟨.power, "council", "elect chairperson and secretary", [], [], "one year terms", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 9⟩, [⟨.duty, "council", "hold annual meeting and other meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 10⟩, [⟨.duty, "council", "keep record of proceedings open to inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 11⟩, [⟨.duty, "council", "act in advisory capacity to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e", some 12⟩, [⟨.duty, "council", "recommend on proposed chapter rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s101_150 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "DHS", "implement provisions of chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "DHS", "adopt rules necessary to enforce chapter", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DHS", "submit proposed rules to advisory council", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DHS", "consider advisory council comments on rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "DHS", "adopt complaint procedure for residents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 3⟩, [⟨.duty, "DHS", "respond to complainant within 14 days", [], [], "within 14 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 4⟩, [⟨.duty, "DHS", "complete complaint investigation within 90 days", [], [], "within 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 5⟩, [⟨.duty, "DHS", "provide written investigation report to parties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s101_160 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "chapter", "cited as CCRC Provider Registration Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s101_010, c_s101_020, c_s101_030, c_s101_040, c_s101_050, c_s101_052, c_s101_060, c_s101_065, c_s101_070, c_s101_080, c_s101_090, c_s101_100, c_s101_110, c_s101_112, c_s101_115, c_s101_120, c_s101_140, c_s101_150, c_s101_160]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s101_010, c_s101_020, c_s101_030, c_s101_040, c_s101_050, c_s101_052, c_s101_060, c_s101_065, c_s101_070, c_s101_080, c_s101_090, c_s101_100, c_s101_110, c_s101_112, c_s101_115, c_s101_120, c_s101_140, c_s101_150, c_s101_160].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T101.N0
