import UsLaw.Kernel.Norm
import States.OR.Code.T396.S0

namespace States.OR.Rules.Code.T396.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T396.«s396.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T396.«s396.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T396.«s396.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T396.«s396.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T396.«s396.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T396.«s396.105»
noncomputable abbrev x6 : Sec := States.OR.Code.T396.«s396.115»
noncomputable abbrev x7 : Sec := States.OR.Code.T396.«s396.117»
noncomputable abbrev x8 : Sec := States.OR.Code.T396.«s396.120»
noncomputable abbrev x9 : Sec := States.OR.Code.T396.«s396.125»
noncomputable abbrev x10 : Sec := States.OR.Code.T396.«s396.128»
noncomputable abbrev x11 : Sec := States.OR.Code.T396.«s396.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T396.«s396.135»
noncomputable abbrev x13 : Sec := States.OR.Code.T396.«s396.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T396.«s396.145»
noncomputable abbrev x15 : Sec := States.OR.Code.T396.«s396.150»
noncomputable abbrev x16 : Sec := States.OR.Code.T396.«s396.155»
noncomputable abbrev x17 : Sec := States.OR.Code.T396.«s396.160»
noncomputable abbrev x18 : Sec := States.OR.Code.T396.«s396.165»
noncomputable abbrev x19 : Sec := States.OR.Code.T396.«s396.170»
noncomputable abbrev x20 : Sec := States.OR.Code.T396.«s396.175»
noncomputable abbrev x21 : Sec := States.OR.Code.T396.«s396.305»
noncomputable abbrev x22 : Sec := States.OR.Code.T396.«s396.310»
noncomputable abbrev x23 : Sec := States.OR.Code.T396.«s396.315»
noncomputable abbrev x24 : Sec := States.OR.Code.T396.«s396.320»
noncomputable abbrev x25 : Sec := States.OR.Code.T396.«s396.325»
noncomputable abbrev x26 : Sec := States.OR.Code.T396.«s396.330»
noncomputable abbrev x27 : Sec := States.OR.Code.T396.«s396.332»
noncomputable abbrev x28 : Sec := States.OR.Code.T396.«s396.335»
noncomputable abbrev x29 : Sec := States.OR.Code.T396.«s396.337»
noncomputable abbrev x30 : Sec := States.OR.Code.T396.«s396.338»
noncomputable abbrev x31 : Sec := States.OR.Code.T396.«s396.340»
noncomputable abbrev x32 : Sec := States.OR.Code.T396.«s396.345»
noncomputable abbrev x33 : Sec := States.OR.Code.T396.«s396.355»
noncomputable abbrev x34 : Sec := States.OR.Code.T396.«s396.360»
noncomputable abbrev x35 : Sec := States.OR.Code.T396.«s396.362»
noncomputable abbrev x36 : Sec := States.OR.Code.T396.«s396.364»
noncomputable abbrev x37 : Sec := States.OR.Code.T396.«s396.375»
noncomputable abbrev x38 : Sec := States.OR.Code.T396.«s396.505»
noncomputable abbrev x39 : Sec := States.OR.Code.T396.«s396.510»
noncomputable abbrev x40 : Sec := States.OR.Code.T396.«s396.515»
noncomputable abbrev x41 : Sec := States.OR.Code.T396.«s396.520»
noncomputable abbrev x42 : Sec := States.OR.Code.T396.«s396.525»
noncomputable abbrev x43 : Sec := States.OR.Code.T396.«s396.530»
noncomputable abbrev x44 : Sec := States.OR.Code.T396.«s396.535»
noncomputable abbrev x45 : Sec := States.OR.Code.T396.«s396.540»
noncomputable abbrev x46 : Sec := States.OR.Code.T396.«s396.545»
noncomputable abbrev x47 : Sec := States.OR.Code.T396.«s396.555»
noncomputable abbrev x48 : Sec := States.OR.Code.T396.«s396.560»
noncomputable abbrev x49 : Sec := States.OR.Code.T396.«s396.565»
noncomputable abbrev x50 : Sec := States.OR.Code.T396.«s396.595»

noncomputable def c_s396_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "Active service", "includes active service of the state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "Active service", "includes full-time duty under Title 10", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.definition, "Active service", "includes non-Governor full-time duty under Title 32", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.definition, "Active service of the state", "Governor-authorized full-time duty of organized militia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 5⟩, [⟨.definition, "State active duty", "state-funded Governor-authorized full-time duty of organized militia", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s396_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "militia terms", "include any unit, component, or member thereof", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "provide for Military Department and State Militia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.procedure, "officials", "decide unprovided militia matters by US customs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "chapter and ORS 398-399", "not deemed impliedly repealed by subsequent legislation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "invalid provision of laws", "severable from remainder of chapters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "chapters 396, 398, 399", "control over inconsistent acts or local laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_105 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "militia of state", "divided into organized and unorganized militia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "organized militia", "composed of National Guard, Civil Defense, additions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "unorganized militia", "consists of able-bodied resident non-members 18-45", [], [], "", "ages 18 to 45", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s396_115 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.exemption, "persons exempt under federal law", "exempt from militia service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.exemption, "ministers, church officials, religious practitioners", "exempt from militia service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.exemption, "theological and divinity students", "exempt from militia service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.exemption, "conscientious objectors", "exempt from militia service", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s396_117 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "Adjutant General", "place or retain sibling of deceased servicemember", ["notice of unit Title 10 deployment"], ["prior notice provided to Governor"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.procedure, "Adjutant General", "include documentation of military necessity in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.procedure, "Adjutant General", "include servicemember request for deployment in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.power, "Oregon Military Department", "adopt regulations to carry out section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.effect, "this section", "does not require action degrading readiness", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s396_120 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "designated militia persons", "administer oaths for military administration purposes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "designated militia persons", "exercise general powers of notary public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.effect, "State and Assistant Judge Advocates", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.effect, "law specialists", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.effect, "summary courts-martial", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.effect, "adjutants and equivalent persons", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e", some 5⟩, [⟨.effect, "legal officers", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/f", some 6⟩, [⟨.effect, "courts-martial officers and counsel", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/g", some 7⟩, [⟨.effect, "court of inquiry officers", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/h", some 8⟩, [⟨.effect, "officers designated to take depositions", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/i", some 9⟩, [⟨.effect, "persons detailed to conduct investigations", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/j", some 10⟩, [⟨.effect, "persons designated by Governor regulations", "may administer oaths and act as notary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 11⟩, [⟨.effect, "signature without seal with title", "prima facie evidence of authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s396_125 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.definition, "Governor", "Commander in Chief of the militia", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "issue military regulations for militia governance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "regulations issued by Governor", "full force and effect of law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "regulations issued by Governor", "supersede conflicting state law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.permission, "regulations issued by Governor", "consider federal and state laws and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "regulations issued by Governor", "delegate regulatory authority to Adjutant General", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s396_128 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Adjutant General", "specify operative date in regulations", ["regulations issued under ORS 396.125"], [], "", "", "", [], ""⟩,
        ⟨.effect, "regulation under this section", "supersedes conflicting provision or law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.definition, "Oregon Code of Military Justice", "operative regulations issued under this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Governor", "order organized militia to serve outside borders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "ORS chapters 396, 398, 399", "apply to militia serving outside state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_135 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "Governor", "order out organized militia for service", ["militia called forth under federal law"], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "call for unorganized militia volunteers", ["available number is insufficient"], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "direct unorganized militia drafted into organized", ["available number is insufficient"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Governor", "direct unorganized militia to submit registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.penalty, "unorganized militia member", "misdemeanor", ["fails to appear when ordered"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_145 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.establishment, "military staff of Governor", "Chief of Staff and personal aides-de-camp", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "Adjutant General", "Chief of Staff to Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "Governor", "select personal aides-de-camp from specified officers", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "officers detailed under section", "not relieved except on duty with Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "military staff of Governor", "perform ceremonial functions and duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s396_150 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Governor", "appoint Adjutant General", [], [], "", "4-year term", "", [], ""⟩,
        ⟨.effect, "current term of Adjutant General", "continues while serving federal active duty", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "voluntary entry onto extended active duty", "automatic resignation of Adjutant General", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.right, "person", "eligible for Adjutant General appointment", ["meeting specified rank and service requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Governor", "appoint Adjutant General in specified grade", [], [], "", "lieutenant colonel to lieutenant general", "", [], ""⟩,
        ⟨.power, "Governor", "promote Adjutant General to higher grade", [], [], "", "not exceeding lieutenant general", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s396_155 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.right, "Adjutant General", "receive salary fixed by law or Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "Adjutant General", "give fidelity bond before entering duties", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "military department", "pay premium for fidelity bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.right, "Adjutant General", "reimbursement for actual necessary travel expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s396_160 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "Adjutant General", "Director of department; Chief of Staff; Commander", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "Adjutant General", "supervise administration, discipline, mobilization, organization, training", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Adjutant General", "collaborate with Superintendent and county sheriffs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "Adjutant General", "perform duties required by federal and state law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.power, "Adjutant General", "employ and fix compensation of personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.duty, "Adjutant General", "supervise preparation and submission of federal reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 5⟩, [⟨.duty, "Adjutant General", "serve as official military correspondence channel", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Adjutant General", "report annually to Governor", [], [], "on or before November 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 6⟩, [⟨.duty, "Adjutant General", "serve as custodian of personnel records", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Adjutant General", "deposit historical records with State Archivist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 7⟩, [⟨.duty, "Adjutant General", "attest, record commissions and keep roll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9", some 8⟩, [⟨.duty, "Adjutant General", "record, authenticate and communicate orders and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10", some 9⟩, [⟨.duty, "Adjutant General", "procure, print and circulate militia publications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "11", some 10⟩, [⟨.duty, "Adjutant General", "maintain seal of office and affix to certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "12", some 11⟩, [⟨.duty, "Adjutant General", "render aid, assistance and perform ordered duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "13", some 12⟩, [⟨.duty, "Adjutant General", "perform quartermaster and chief of ordnance duties", [], [], "", "", "in time of peace", [], ""⟩], true⟩,
    ⟨⟨x17, "14", some 13⟩, [⟨.power, "Adjutant General", "issue regulations described in ORS 396.125 (1)", ["authority delegated by Governor"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s396_165 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "Adjutant General", "appoint four Assistant Adjutants General", [], [], "", "4 assistants", "", [], ""⟩,
        ⟨.effect, "voluntary entry onto extended active duty", "automatic resignation of Assistant Adjutant General", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.right, "person", "eligible for Assistant Adjutant General appointment", ["meeting specified rank and service requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.power, "Governor", "appoint Assistant Adjutant General in grade", [], [], "", "lieutenant colonel to brigadier general", "", [], ""⟩,
        ⟨.power, "Governor", "promote Assistant Adjutant General", ["upon receipt of federal recognition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.duty, "Assistant Adjutants General", "perform duties assigned by Adjutant General", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.right, "Assistant Adjutants General", "receive compensation determined by DAS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [⟨.power, "Governor or Adjutant General", "designate Assistant as Acting Adjutant General", ["Adjutant General absent or unable"], [], "", "", "", [], ""⟩,
        ⟨.effect, "senior Assistant Adjutant General", "assumes powers as Acting Adjutant General", [], ["another Assistant designated"], "", "", "", [], ""⟩,
        ⟨.right, "Acting Adjutant General", "receive authorized salary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Acting Adjutant General", "serve until regular appointment or ability restored", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Acting Adjutant General", "give fidelity bond to state", [], [], "within 30 days after assuming duties", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s396_170 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Governor", "appoint Acting Adjutant General from eligible officers", ["National Guard, Adjutant, Assistants called federally"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x19, "2", some 4⟩, [⟨.power, "Governor", "designate Acting Adjutant General", ["Adjutant General vacancy and no Assistant"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Acting Adjutant General", "have same qualifications as Adjutant General", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 5⟩, [⟨.right, "Acting Adjutant General", "receive compensation determined by Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 6⟩, [⟨.duty, "Acting Adjutant General", "give approved fidelity bond to state", [], [], "before entering duties", "", "", [], ""⟩,
        ⟨.duty, "military department", "pay fidelity bond premium", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s396_175 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "Adjutant General", "recommend qualified officer for appointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint United States Property and Fiscal Officer", [], ["subject to federal secretarial approval"], "", "", "", [], ""⟩,
        ⟨.duty, "United States Property and Fiscal Officer", "function under direction of Adjutant General", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "United States Property and Fiscal Officer", "serve until 60 years of age", [], [], "", "until age 60", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.exemption, "state or appointed individual", "no further bonding action required", ["covered by federal Position Schedule Bond"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_305 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.establishment, "Oregon Military Department", "established to supervise military affairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "military department", "promulgate regulations for militia", [], ["subject to Governor approval"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "military department", "conform military organization to federal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.duty, "military department", "fix unit locations and reassign units", [], ["subject to National Guard Bureau approval"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.power, "military department", "establish awards, decorations and approve design", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s396_310 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "ORS 396.305 to 396.360, 396.505 to 396.545", "not exclusive nor limiting other department powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_315 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.effect, "military department", "under supervision and control of Adjutant General", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "Adjutant General", "perform department and Governor-prescribed duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_320 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "Adjutant General", "organize and reorganize military department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Adjutant General", "obtain Governor approval prior to implementation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_325 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "army and air technicians", "subject to Adjutant General jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_330 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "Adjutant General", "require non-Guard employees join Civil Defense", [], ["not subject to collective bargaining"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "members ordered to state active duty", "considered military service and temporary employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "Governor", "order department employees to state active duty", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "ordered employees", "be in authorized leave status from employment", [], [], "during period on active duty", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.effect, "state employees of military department", "subject to ORS chapter 240 or 243", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.exemption, "Oregon National Guard members serving federally", "not eligible for state public employee benefits", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Oregon National Guard members serving federally", "specified state employment statutes do not apply", [], ["as required by federal law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s396_332 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.power, "Oregon Military Department", "require fingerprints for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.power, "Oregon Military Department", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.power, "Oregon Military Department", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.power, "Oregon Military Department", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 5⟩, [⟨.power, "Oregon Military Department", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s396_335 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.procedure, "State Treasury", "draw and pay warrants for approved bills", [], ["otherwise specially provided"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_337 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "Oregon Military Department", "enter cooperative agreements with National Guard Bureau", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.power, "Oregon Military Department", "select payment method option for agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.prohibition, "Oregon Military Department", "incur obligation under advance payment method", [], ["sufficient uncommitted moneys available in Treasury"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x29, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x29, "4", some 5⟩, [⟨.power, "Oregon Military Department", "adopt rules to maintain advance payment eligibility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s396_338 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "State Treasurer", "create separate accounts in State Treasury", ["requested under cooperative agreement"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "credit earned interest to account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in created accounts", "continuously appropriated to Oregon Military Department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_340 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "Adjutant General", "accept federal moneys for maintenance service contracts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Adjutant General", "deposit received federal moneys in State Treasury", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_345 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "Adjutant General", "deposit fines and miscellaneous moneys in General Fund", [], ["ORS 279A.280, 279A.285 and 283.110"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_355 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.definition, "settle", "consider, ascertain, adjust, determine and dispose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 2⟩, [⟨.power, "Governor or Adjutant General", "settle and pay real property claim", [], [], "", "not more than $500", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 3⟩, [⟨.power, "Governor or Adjutant General", "settle and pay personal property claim", [], [], "", "not more than $500", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 5⟩, [⟨.effect, "claim under subsection (2)", "allowed only if presented within year", [], [], "within one year after accrual", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 6⟩, [⟨.effect, "claim under subsection (2)", "allowed only if not payable under federal statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 7⟩, [⟨.effect, "claim under subsection (2)", "allowed only if not caused by claimant negligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/d", some 8⟩, [⟨.effect, "claim under subsection (2)", "allowed only if substantiated per regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 9⟩, [⟨.prohibition, "military department", "pay claim", [], ["tendered amount accepted in full satisfaction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 10⟩, [⟨.effect, "claim settlement under section", "final and conclusive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 11⟩, [⟨.appropriation, "military department", "claims paid from moneys available to department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s396_360 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "Oregon Military Department", "adopt policies for voluntary at-risk youth programs", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Oregon Military Department", "include drug testing policies in programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.procedure, "military department", "adopt policies by regulation or notice before enrollment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.duty, "military department", "use drug test results solely for eligibility", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "prosecutor", "use drug test results in criminal prosecution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s396_362 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.establishment, "Oregon Military Department", "Oregon Military Emergency Financial Assistance Program", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Oregon Military Emergency Financial Assistance Program", "provide hardship grants and loans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "Oregon Military Department", "adopt regulations implementing subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.definition, "immediate family", "spouse, child or stepchild", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s396_364 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.establishment, "State Treasury", "Oregon Military Emergency Financial Assistance Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "fund consists of appropriations and checkoff contributions", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Military Department", "moneys continuously appropriated for grants and loans", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Military Emergency Financial Assistance Fund", "interest credited to fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_375 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "Oregon Military Department", "report on military cultural barriers", [], [], "on or before October 1 even-numbered years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_505 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.definition, "armory", "building and grounds used for military property/training", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_510 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.power, "military department", "control armories and prescribe governing regulations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commanders of troops", "responsible for armory property care and protection", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "occupied armories", "considered military posts under commanding officer's jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.power, "military department", "control specified military reservations and leased property", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_515 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.power, "Oregon Military Department", "sell, exchange or lease unsuitable real property", [], ["restriction in subsection (4)"], "", "", "", [], ""⟩,
        ⟨.duty, "Adjutant General", "determine property unsuitability and transaction necessity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.procedure, "Adjutant General", "sign deed in name of State", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "received real property", "titled to State and controlled by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.effect, "joint or restricted property", "subject to chapter with federal authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 3⟩, [⟨.duty, "military department", "submit proposed sale for legislative approval", [], [], "prior to sale", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s396_520 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.effect, "real property transaction", "subject to ORS 270.020 and 273.225-273.241", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_525 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.establishment, "State Treasury", "Military Department Construction Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Military Department Construction Account", "sale moneys deposited and continuously appropriated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.appropriation, "Military Department Construction Account", "interest accrues to account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_530 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.permission, "military department", "construct armories in inadequate locations", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "title to armory and grounds", "vests in State of Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_535 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.power, "military department", "body corporate to acquire property and make contracts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "military department", "obtain Attorney General approval for contract form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.appropriation, "military department", "acquisition costs paid from appropriated funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_540 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.permission, "organized militia", "use armories in accordance with regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.permission, "veterans' organizations and auxiliaries", "use armories", ["no interference", "written request", "payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.permission, "public agencies or Armed Forces", "use armories for official business", ["no interference", "approved by officers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "4", some 3⟩, [⟨.permission, "other persons or entities", "rent armories", ["approved by officers", "no interference"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "5", some 4⟩, [⟨.permission, "Oregon National Guard Association", "use military facilities at no cost", ["approved by officers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "6", some 5⟩, [⟨.permission, "Civil Air Patrol", "use military facilities at no cost", ["official business", "no interference", "approved"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s396_545 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.duty, "rental applicant", "execute and deliver written agreement with terms", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "military department", "govern agreement terms by regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.effect, "rental agreement", "effective only after approval by officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [⟨.prohibition, "renter", "assign or sublet armory space", [], ["first approved in writing by officer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 3⟩, [⟨.definition, "use fees", "moneys paid for use of armory", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "recipient of moneys", "immediately pay over to officer in charge", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "officer in charge", "forward moneys for deposit in State Treasury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5", some 4⟩, [⟨.power, "Adjutant General", "require contract for armory use by agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s396_555 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.establishment, "Camp Withycombe", "Oregon Military Museum", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Military Department", "establish official repository in museum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.power, "Oregon Military Department", "enter into agreements with artifact contributors", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s396_560 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.power, "Oregon Military Department", "solicit and administer museum grants and donations", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Military Department", "grants and donations continuously appropriated", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_565 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.power, "Oregon Military Department", "dispose of unneeded museum property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon Military Department", "disposal manner appropriate to historic/intrinsic value", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s396_595 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.other, "State of Oregon", "May 8 is Military Family Appreciation Day", [], [], "annually on May 8", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s396_005, c_s396_015, c_s396_025, c_s396_035, c_s396_045, c_s396_105, c_s396_115, c_s396_117, c_s396_120, c_s396_125, c_s396_128, c_s396_130, c_s396_135, c_s396_140, c_s396_145, c_s396_150, c_s396_155, c_s396_160, c_s396_165, c_s396_170, c_s396_175, c_s396_305, c_s396_310, c_s396_315, c_s396_320, c_s396_325, c_s396_330, c_s396_332, c_s396_335, c_s396_337, c_s396_338, c_s396_340, c_s396_345, c_s396_355, c_s396_360, c_s396_362, c_s396_364, c_s396_375, c_s396_505, c_s396_510, c_s396_515, c_s396_520, c_s396_525, c_s396_530, c_s396_535, c_s396_540, c_s396_545, c_s396_555, c_s396_560, c_s396_565, c_s396_595]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s396_005, c_s396_015, c_s396_025, c_s396_035, c_s396_045, c_s396_105, c_s396_115, c_s396_117, c_s396_120, c_s396_125, c_s396_128, c_s396_130, c_s396_135, c_s396_140, c_s396_145, c_s396_150, c_s396_155, c_s396_160, c_s396_165, c_s396_170, c_s396_175, c_s396_305, c_s396_310, c_s396_315, c_s396_320, c_s396_325, c_s396_330, c_s396_332, c_s396_335, c_s396_337, c_s396_338, c_s396_340, c_s396_345, c_s396_355, c_s396_360, c_s396_362, c_s396_364, c_s396_375, c_s396_505, c_s396_510, c_s396_515, c_s396_520, c_s396_525, c_s396_530, c_s396_535, c_s396_540, c_s396_545, c_s396_555, c_s396_560, c_s396_565, c_s396_595].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T396.N0
