import UsLaw.Kernel.Norm
import States.OR.Code.T475C.S0

namespace States.OR.Rules.Code.T475C.N2
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T475C.«s475C.877»
noncomputable abbrev x1 : Sec := States.OR.Code.T475C.«s475C.880»
noncomputable abbrev x2 : Sec := States.OR.Code.T475C.«s475C.883»
noncomputable abbrev x3 : Sec := States.OR.Code.T475C.«s475C.886»
noncomputable abbrev x4 : Sec := States.OR.Code.T475C.«s475C.889»
noncomputable abbrev x5 : Sec := States.OR.Code.T475C.«s475C.891»
noncomputable abbrev x6 : Sec := States.OR.Code.T475C.«s475C.892»
noncomputable abbrev x7 : Sec := States.OR.Code.T475C.«s475C.894»
noncomputable abbrev x8 : Sec := States.OR.Code.T475C.«s475C.895»
noncomputable abbrev x9 : Sec := States.OR.Code.T475C.«s475C.897»
noncomputable abbrev x10 : Sec := States.OR.Code.T475C.«s475C.898»
noncomputable abbrev x11 : Sec := States.OR.Code.T475C.«s475C.900»
noncomputable abbrev x12 : Sec := States.OR.Code.T475C.«s475C.903»
noncomputable abbrev x13 : Sec := States.OR.Code.T475C.«s475C.907»
noncomputable abbrev x14 : Sec := States.OR.Code.T475C.«s475C.910»
noncomputable abbrev x15 : Sec := States.OR.Code.T475C.«s475C.913»
noncomputable abbrev x16 : Sec := States.OR.Code.T475C.«s475C.916»
noncomputable abbrev x17 : Sec := States.OR.Code.T475C.«s475C.919»
noncomputable abbrev x18 : Sec := States.OR.Code.T475C.«s475C.930»
noncomputable abbrev x19 : Sec := States.OR.Code.T475C.«s475C.933»
noncomputable abbrev x20 : Sec := States.OR.Code.T475C.«s475C.936»
noncomputable abbrev x21 : Sec := States.OR.Code.T475C.«s475C.939»
noncomputable abbrev x22 : Sec := States.OR.Code.T475C.«s475C.945»
noncomputable abbrev x23 : Sec := States.OR.Code.T475C.«s475C.950»

noncomputable def c_s475C_877 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "person responsible for site", "assign responsibility to another person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "assignee", "submit proof of meeting statutory requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.power, "Oregon Health Authority", "prescribe form and manner of submitting proof", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s475C_880 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.right, "secured party", "continue operations at site or dispensary", ["site ceases operations", "submits proof"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.power, "Oregon Health Authority", "prescribe form and manner of submitting proof", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s475C_883 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "registry identification cardholder", "exempt from state marijuana criminal laws", [], ["ORS 475C.886"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "card applicant with documentation", "exempt from state marijuana criminal laws", [], ["ORS 475C.886", "until application decided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.exemption, "designated primary caregiver", "exempt from state marijuana criminal laws", [], ["ORS 475C.886"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.exemption, "grow site person or employee", "exempt from state marijuana criminal laws", [], ["ORS 475C.886"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.exemption, "processing site owner or employee", "exempt from state marijuana criminal laws", [], ["ORS 475C.886"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.exemption, "dispensary owner or employee", "exempt from state marijuana criminal laws", [], ["ORS 475C.886"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s475C_886 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "person driving under marijuana influence", "claim criminal exemption or affirmative defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.prohibition, "person using marijuana in public", "claim criminal exemption or affirmative defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.prohibition, "person delivering to unauthorized person", "claim criminal exemption or affirmative defense", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s475C_889 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.right, "person charged with marijuana crime", "affirmative defense", ["diagnosed within 12 months", "permitted quantities"], ["ORS 475C.886"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.effect, "affirmative defense", "lawful registry card not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.right, "person engaged in medical use", "present choice of evils defense", ["quantities permitted", "substantial compliance step"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x4, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x4, "4", some 8⟩, [⟨.procedure, "defendant", "file serve notice of affirmative defense", [], [], "at least five days before trial", "", "", [], ""⟩,
        ⟨.power, "court", "order otherwise for good cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s475C_891 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "health professional licensing boards", "discipline provider for medical marijuana advice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "health professional licensing boards", "discipline provider for completing registry documentation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s475C_892 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "professional licensing board", "discipline licensee for lawful medical use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.right, "licensed health care professional", "administer medical marijuana in health facility", ["within scope", "resident has card"], ["in public place", "under 18 present"], "", "", "", [], ""⟩,
        ⟨.duty, "licensed health care professional", "provide adequate ventilation", ["medical marijuana is smoked"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x6, "2/b/A", some 4⟩, [⟨.exemption, "licensed health care professional", "not required to administer medical marijuana", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b/B", some 5⟩, [⟨.exemption, "licensed health care facility", "not required to accommodate administration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s475C_894 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "registration or proof of registration", "not probable cause for search or inspection", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "inspect registered marijuana grow, processing, dispensary", [], [], "at any reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "law enforcement agency", "harm, neglect, injure or destroy seized property", [], ["live marijuana plants"], "", "", "", [], ""⟩,
        ⟨.prohibition, "law enforcement agency", "forfeit seized medical marijuana property interest", [], ["criminal conviction sentence"], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agency", "return seized marijuana and equipment immediately", ["DA determines person entitled to protections"], [], "", "", "", [], ""⟩,
        ⟨.effect, "DA nonprosecution, dismissal, acquittal", "evidences determination of protections entitlement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475C_895 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "impose civil penalty per violation", [], [], "", "max $500 per day", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.procedure, "Oregon Health Authority", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.appropriation, "moneys collected under section", "deposited in Oregon Health Authority Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys collected under section", "continuously appropriated to authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s475C_897 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "reasonable regulations", "limitations on operating hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "reasonable regulations", "conditions on manner of transfers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.definition, "reasonable regulations", "requirements related to public's access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.definition, "reasonable regulations", "limitations on location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 5⟩, [⟨.power, "city or county governing body", "adopt ordinances imposing reasonable regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s475C_898 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "State Dept of Agriculture, OLCC", "assist Oregon Health Authority upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475C_900 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.exemption, "OHA, ODA, OLCC, personnel", "immune from causes of action for duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475C_903 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "OHA, ODA, OLCC", "possess, seize or dispose of marijuana", [], ["provisions of ORS chapter 183"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475C_907 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "seeds of plant Cannabis", "propagant of nursery stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.exemption, "production and processing of seeds", "labeling and requirements of specified statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475C_910 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "ORS 475C.770 to 475C.919", "does not protect undescribed criminal conduct", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475C_913 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.right, "any person", "petition OHA to include debilitating condition", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "adopt rules establishing petition filing procedure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "adopt rules requiring decision within 180 days", [], [], "within 180 days of receipt", "180 days", "", [], ""⟩,
        ⟨.effect, "denial of petition", "final agency action subject judicial review", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475C_916 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.permission, "licensed nurse", "discuss medical marijuana with patient", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475C_919 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "adopt rules necessary to implement statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Oregon Health Authority", "adopt rules necessary for public health, safety", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475C_930 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.establishment, "Oregon Cannabis Commission", "established within Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.definition, "commission member", "Public Health Officer or designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "Governor", "appoint eight commission members", [], [], "", "8 members", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x18, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x18, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x18, "1/b/D", some 6⟩, [], true⟩,
    ⟨⟨x18, "1/b/E", some 7⟩, [], true⟩,
    ⟨⟨x18, "1/b/F", some 8⟩, [], true⟩,
    ⟨⟨x18, "1/b/G", some 9⟩, [], true⟩,
    ⟨⟨x18, "1/b/H", some 10⟩, [], true⟩,
    ⟨⟨x18, "2", some 11⟩, [⟨.effect, "commission member", "term four years; serves at pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor before term expiration", [], [], "term begins following January 1", "", "", [], ""⟩,
        ⟨.right, "member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 12⟩, [⟨.procedure, "appointment of member", "subject to Senate confirmation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 13⟩, [⟨.prohibition, "members of commission", "compensation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "members of commission", "reimbursement for travel and expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s475C_933 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Oregon Cannabis Commission", "select chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "majority of commission members", "constitutes quorum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "commission", "meet at least once every quarter", [], [], "", "once every quarter", "", [], ""⟩,
        ⟨.permission, "commission", "meet at times specified by call", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s475C_936 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "Oregon Health Authority", "provide staff support and services to commission", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475C_939 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Oregon Cannabis Commission", "advise OHA regarding ORS 475C.770-475C.919", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "Oregon Cannabis Commission", "advise OLCC regarding ORS 475C.005-475C.525", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "Oregon Cannabis Commission", "develop strategic plan ensuring cannabis therapeutic option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.duty, "Oregon Cannabis Commission", "develop strategic plan ensuring cannabis affordability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.duty, "Oregon Cannabis Commission", "monitor and study federal marijuana laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s475C_945 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "city or county governing body", "amend ordinance to regulate exclusive medical licensees", [], ["referring amendment to electors"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s475C_950 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "city or county governing body", "adopt ordinances prohibiting or allowing specified entities", [], [], "", "", "area subject to jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x23, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x23, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x23, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x23, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x23, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x23, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x23, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x23, "2", some 12⟩, [⟨.duty, "city or county governing body", "submit ordinance measure at general election", [], [], "next statewide general election", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 13⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 14⟩, [⟨.duty, "city or county governing body", "provide ordinance text to OHA", ["ordinance concerns dispensary or processing site"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 15⟩, [⟨.duty, "city or county governing body", "provide ordinance text to OLCC", ["ordinance concerns licensed premises"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/a", some 17⟩, [⟨.duty, "Oregon Health Authority", "discontinue registering entities upon prohibition notice", [], [], "until next statewide general election", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 18⟩, [⟨.duty, "OLCC", "discontinue licensing premises upon prohibition notice", [], [], "until next statewide general election", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/a", some 20⟩, [⟨.duty, "Oregon Health Authority", "begin registering allowed entities", ["allowance approved at general election"], [], "first business day of January", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 21⟩, [⟨.duty, "OLCC", "begin licensing allowed premises", ["allowance approved at general election"], [], "first business day of January", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 22⟩, [⟨.power, "city or county governing body", "amend approved ordinance to regulate other entities", [], ["referring amendment to electors"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 23⟩, [⟨.prohibition, "city or county", "impose tax or fee on marijuana", ["ordinance prohibits establishment under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "8", some 24⟩, [⟨.exemption, "medical marijuana dispensary", "ordinance adopted under section", ["registered on/before adoption", "completed land use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "8/a", some 25⟩, [], true⟩,
    ⟨⟨x23, "8/b", some 26⟩, [], true⟩,
    ⟨⟨x23, "9", some 27⟩, [⟨.exemption, "marijuana processing site", "ordinance adopted under section", ["registered on/before adoption", "completed land use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "9/a", some 28⟩, [], true⟩,
    ⟨⟨x23, "9/b", some 29⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def all : List Coverage := [c_s475C_877, c_s475C_880, c_s475C_883, c_s475C_886, c_s475C_889, c_s475C_891, c_s475C_892, c_s475C_894, c_s475C_895, c_s475C_897, c_s475C_898, c_s475C_900, c_s475C_903, c_s475C_907, c_s475C_910, c_s475C_913, c_s475C_916, c_s475C_919, c_s475C_930, c_s475C_933, c_s475C_936, c_s475C_939, c_s475C_945, c_s475C_950]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s475C_877, c_s475C_880, c_s475C_883, c_s475C_886, c_s475C_889, c_s475C_891, c_s475C_892, c_s475C_894, c_s475C_895, c_s475C_897, c_s475C_898, c_s475C_900, c_s475C_903, c_s475C_907, c_s475C_910, c_s475C_913, c_s475C_916, c_s475C_919, c_s475C_930, c_s475C_933, c_s475C_936, c_s475C_939, c_s475C_945, c_s475C_950].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T475C.N2
