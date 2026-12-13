import UsLaw.Kernel.Norm
import States.OR.Code.T431.S0

namespace States.OR.Rules.Code.T431.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T431.«s431.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T431.«s431.003»
noncomputable abbrev x2 : Sec := States.OR.Code.T431.«s431.035»
noncomputable abbrev x3 : Sec := States.OR.Code.T431.«s431.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T431.«s431.110»
noncomputable abbrev x5 : Sec := States.OR.Code.T431.«s431.115»
noncomputable abbrev x6 : Sec := States.OR.Code.T431.«s431.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T431.«s431.122»
noncomputable abbrev x8 : Sec := States.OR.Code.T431.«s431.123»
noncomputable abbrev x9 : Sec := States.OR.Code.T431.«s431.125»
noncomputable abbrev x10 : Sec := States.OR.Code.T431.«s431.131»
noncomputable abbrev x11 : Sec := States.OR.Code.T431.«s431.132»
noncomputable abbrev x12 : Sec := States.OR.Code.T431.«s431.133»
noncomputable abbrev x13 : Sec := States.OR.Code.T431.«s431.134»
noncomputable abbrev x14 : Sec := States.OR.Code.T431.«s431.135»
noncomputable abbrev x15 : Sec := States.OR.Code.T431.«s431.136»
noncomputable abbrev x16 : Sec := States.OR.Code.T431.«s431.137»
noncomputable abbrev x17 : Sec := States.OR.Code.T431.«s431.138»
noncomputable abbrev x18 : Sec := States.OR.Code.T431.«s431.139»
noncomputable abbrev x19 : Sec := States.OR.Code.T431.«s431.141»
noncomputable abbrev x20 : Sec := States.OR.Code.T431.«s431.142»
noncomputable abbrev x21 : Sec := States.OR.Code.T431.«s431.143»
noncomputable abbrev x22 : Sec := States.OR.Code.T431.«s431.144»
noncomputable abbrev x23 : Sec := States.OR.Code.T431.«s431.145»
noncomputable abbrev x24 : Sec := States.OR.Code.T431.«s431.147»
noncomputable abbrev x25 : Sec := States.OR.Code.T431.«s431.148»
noncomputable abbrev x26 : Sec := States.OR.Code.T431.«s431.149»
noncomputable abbrev x27 : Sec := States.OR.Code.T431.«s431.150»
noncomputable abbrev x28 : Sec := States.OR.Code.T431.«s431.155»
noncomputable abbrev x29 : Sec := States.OR.Code.T431.«s431.157»
noncomputable abbrev x30 : Sec := States.OR.Code.T431.«s431.160»
noncomputable abbrev x31 : Sec := States.OR.Code.T431.«s431.170»
noncomputable abbrev x32 : Sec := States.OR.Code.T431.«s431.175»
noncomputable abbrev x33 : Sec := States.OR.Code.T431.«s431.180»
noncomputable abbrev x34 : Sec := States.OR.Code.T431.«s431.210»
noncomputable abbrev x35 : Sec := States.OR.Code.T431.«s431.220»
noncomputable abbrev x36 : Sec := States.OR.Code.T431.«s431.230»
noncomputable abbrev x37 : Sec := States.OR.Code.T431.«s431.250»
noncomputable abbrev x38 : Sec := States.OR.Code.T431.«s431.330»
noncomputable abbrev x39 : Sec := States.OR.Code.T431.«s431.335»
noncomputable abbrev x40 : Sec := States.OR.Code.T431.«s431.340»
noncomputable abbrev x41 : Sec := States.OR.Code.T431.«s431.350»
noncomputable abbrev x42 : Sec := States.OR.Code.T431.«s431.380»
noncomputable abbrev x43 : Sec := States.OR.Code.T431.«s431.382»
noncomputable abbrev x44 : Sec := States.OR.Code.T431.«s431.405»
noncomputable abbrev x45 : Sec := States.OR.Code.T431.«s431.413»
noncomputable abbrev x46 : Sec := States.OR.Code.T431.«s431.415»
noncomputable abbrev x47 : Sec := States.OR.Code.T431.«s431.417»
noncomputable abbrev x48 : Sec := States.OR.Code.T431.«s431.418»
noncomputable abbrev x49 : Sec := States.OR.Code.T431.«s431.440»
noncomputable abbrev x50 : Sec := States.OR.Code.T431.«s431.443»
noncomputable abbrev x51 : Sec := States.OR.Code.T431.«s431.447»
noncomputable abbrev x52 : Sec := States.OR.Code.T431.«s431.510»
noncomputable abbrev x53 : Sec := States.OR.Code.T431.«s431.520»
noncomputable abbrev x54 : Sec := States.OR.Code.T431.«s431.550»
noncomputable abbrev x55 : Sec := States.OR.Code.T431.«s431.705»
noncomputable abbrev x56 : Sec := States.OR.Code.T431.«s431.710»
noncomputable abbrev x57 : Sec := States.OR.Code.T431.«s431.715»
noncomputable abbrev x58 : Sec := States.OR.Code.T431.«s431.717»
noncomputable abbrev x59 : Sec := States.OR.Code.T431.«s431.720»
noncomputable abbrev x60 : Sec := States.OR.Code.T431.«s431.725»
noncomputable abbrev x61 : Sec := States.OR.Code.T431.«s431.730»
noncomputable abbrev x62 : Sec := States.OR.Code.T431.«s431.735»
noncomputable abbrev x63 : Sec := States.OR.Code.T431.«s431.740»
noncomputable abbrev x64 : Sec := States.OR.Code.T431.«s431.745»
noncomputable abbrev x65 : Sec := States.OR.Code.T431.«s431.750»
noncomputable abbrev x66 : Sec := States.OR.Code.T431.«s431.756»
noncomputable abbrev x67 : Sec := States.OR.Code.T431.«s431.760»
noncomputable abbrev x68 : Sec := States.OR.Code.T431.«s431.990»

noncomputable def c_s431_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.right, "Oregon resident", "basic public health services to preserve life", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "governmental public health framework is necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "provide statutory public health framework", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s431_003 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Foundational capability", "knowledge, skill or ability for public health activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Foundational program", "public health program necessary for residents' health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.definition, "Governing body of local authority", "governing body of county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.definition, "Governing body of local authority", "board described in ORS 431.443 (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 5⟩, [⟨.definition, "Governing body of local authority", "board established under ORS 431.443 (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 6⟩, [⟨.definition, "Governing body of local authority", "board of intergovernmental entity providing public health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [⟨.definition, "Local health department", "agency established by local authority administering programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 8⟩, [], true⟩,
    ⟨⟨x1, "5/a", some 9⟩, [⟨.definition, "Local health officer", "licensed physician administrator appointed under ORS 431.418", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/b", some 10⟩, [⟨.definition, "Local health officer", "licensed physician employed or contracted under 431.418", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/c", some 11⟩, [⟨.definition, "Local health officer", "licensed physician appointed under ORS 431.045", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 12⟩, [⟨.definition, "Local public health administrator", "individual appointed under ORS 431.418 supervising department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 13⟩, [], true⟩,
    ⟨⟨x1, "7/a", some 14⟩, [⟨.definition, "Local public health authority", "county government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/b", some 15⟩, [⟨.definition, "Local public health authority", "health district formed under ORS 431.443", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/c", some 16⟩, [⟨.definition, "Local public health authority", "intergovernmental entity providing public health services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s431_035 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Director of OHA", "delegate powers, duties or functions to officers", [], [], "", "", "in director's name", [], ""⟩,
        ⟨.power, "officer or employee of OHA", "administer oaths, subpoena witnesses, take evidence", ["specifically delegated in writing by director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "official act of delegate", "deemed official act of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.duty, "Director of OHA", "appoint Public Health Director", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of OHA", "appoint same person as both Directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.duty, "Public Health Director", "be assistant director appointed under ORS 409.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 5⟩, [⟨.duty, "Public Health Director", "delegate duties under 431A.015 and 433.443", ["absence from state or unavailability", "in writing"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5]⟩

noncomputable def c_s431_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Director of OHA", "appoint Public Health Officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "Public Health Officer", "be licensed physician certified by specialty board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "Public Health Officer", "have at least two years public health experience", [], [], "", "2 years", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 4⟩, [⟨.duty, "Public Health Officer", "perform duties imposed by federal law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 5⟩, [⟨.power, "Public Health Officer", "appoint local health officer for transferred county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 6⟩, [⟨.power, "Public Health Officer", "adopt rules to carry out responsibilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s431_110 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "supervise preservation of life and health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "ensure application of foundational capabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "Oregon Health Authority", "administer foundational programs at state level", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "Oregon Health Authority", "oversee and support local foundational programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "Oregon Health Authority", "conduct sanitary surveys and disease investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.duty, "Oregon Health Authority", "investigate, conduct hearings, issue annexation findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 6⟩, [⟨.power, "Oregon Health Authority", "control all communicable diseases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 7⟩, [⟨.power, "Oregon Health Authority", "send representative to any part of state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9", some 8⟩, [⟨.duty, "Oregon Health Authority", "publish and distribute public health information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s431_115 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "Oregon Health Authority", "adopt and update public health modernization assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "Oregon Health Authority", "develop and modify public health modernization plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "Oregon Health Authority", "implement statewide public health modernization plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.duty, "Oregon Health Authority", "develop and modify funding distribution plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [⟨.duty, "Oregon Health Authority", "implement funding distribution plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/f", some 6⟩, [⟨.duty, "Oregon Health Authority", "coordinate administration of foundational programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/g", some 7⟩, [⟨.duty, "Oregon Health Authority", "approve local foundational plans under ORS 431.417", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/h", some 8⟩, [⟨.duty, "Oregon Health Authority", "monitor local progress in public health goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/i", some 9⟩, [⟨.duty, "Oregon Health Authority", "consult and consider local authority cost recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/j", some 10⟩, [⟨.duty, "Oregon Health Authority", "use accountability metrics for local health services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/k", some 11⟩, [⟨.duty, "Oregon Health Authority", "use incentives for local health services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/L", some 12⟩, [⟨.duty, "Oregon Health Authority", "seek funding, including federal grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/m", some 13⟩, [⟨.duty, "Oregon Health Authority", "coordinate and collaborate with federal agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 14⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 15⟩, [⟨.duty, "Oregon Health Authority", "solicit input establishing capabilities and programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 16⟩, [⟨.duty, "Oregon Health Authority", "solicit input adopting and updating assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 17⟩, [⟨.duty, "Oregon Health Authority", "solicit input developing and modifying modernization plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/d", some 18⟩, [⟨.duty, "Oregon Health Authority", "solicit input developing and modifying funding plans", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s431_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "enforce health laws, rules and policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "conduct epidemiological investigations of SIDS cases", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Oregon Health Authority", "conduct SIDS investigations through local departments", ["uniform data collection method adopted by rule"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "Oregon Health Authority", "adopt rules for drinking water improvement loans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "coordinate rulemaking with specified departments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "Oregon Health Authority", "administer certificate of need program", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s431_122 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.definition, "Community-based organization", "nongovernmental organization providing culturally responsive services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.definition, "Rural", "geographic area at least 10 miles from population center", [], [], "", ">= 10 miles; >= 40000 residents", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.definition, "Urban", "geographic area under 10 miles from population center", [], [], "", "< 10 miles; >= 40000 residents", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 5⟩, [⟨.establishment, "Oregon Public Health Advisory Board", "established to advise OHA and OHPB", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/A", some 6⟩, [⟨.duty, "Governor", "appoint eighteen members to advisory board", [], [], "", "18 members", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/B", some 7⟩, [⟨.effect, "Public Health Director or designee", "member of advisory board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/C", some 8⟩, [⟨.effect, "State Health Officer or designee", "member of advisory board", ["Public Health Director is not State Health Officer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/D", some 9⟩, [⟨.effect, "representative from OHA", "member of advisory board", ["Public Health Director is State Health Officer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/E", some 10⟩, [⟨.effect, "designee of OHPB", "member of advisory board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 11⟩, [], true⟩,
    ⟨⟨x7, "2/b/A", some 12⟩, [⟨.duty, "Governor", "appoint state employee with public health expertise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/B", some 13⟩, [⟨.duty, "Governor", "appoint local administrator from specified large counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/C", some 14⟩, [⟨.duty, "Governor", "appoint local administrator from specified mid-sized counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/D", some 15⟩, [⟨.duty, "Governor", "appoint local administrator from specified coastal/central counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/E", some 16⟩, [⟨.duty, "Governor", "appoint local administrator from specified eastern counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/F", some 17⟩, [⟨.duty, "Governor", "appoint local health officer not an administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/G", some 18⟩, [⟨.duty, "Governor", "appoint representative of Conference of Local Health Officials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/H", some 19⟩, [⟨.duty, "Governor", "appoint member or representative of Indian tribe", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/I", some 20⟩, [⟨.duty, "Governor", "appoint representative of coordinated care organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/J", some 21⟩, [⟨.duty, "Governor", "appoint representative of non-coordinated care health organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/K", some 22⟩, [⟨.duty, "Governor", "appoint representative of direct public health providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/L", some 23⟩, [⟨.duty, "Governor", "appoint public health academic expert", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/M", some 24⟩, [⟨.duty, "Governor", "appoint population health metrics expert", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/N", some 25⟩, [⟨.duty, "Governor", "appoint health equity expert", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/O", some 26⟩, [⟨.duty, "Governor", "appoint representative of rural community-based organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/P", some 27⟩, [⟨.duty, "Governor", "appoint representative of urban community-based organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/Q", some 28⟩, [⟨.duty, "Governor", "appoint representative of early learning-through-high school education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b/R", some 29⟩, [⟨.duty, "Governor", "appoint at-large member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 31⟩, [⟨.effect, "appointed board member", "serves four-year term at Governor's pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor before member term expiration", [], [], "begins on January 1 next following", "", "", [], ""⟩,
        ⟨.right, "member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint member for unexpired term upon vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 32⟩, [⟨.effect, "state official members", "nonvoting ex officio members of board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 33⟩, [⟨.effect, "majority of voting members", "constitutes quorum for transaction of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 34⟩, [⟨.effect, "official action by board", "requires approval of voting majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 35⟩, [⟨.duty, "board", "elect voting member as chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 36⟩, [⟨.duty, "board", "meet upon call of chairperson or majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 37⟩, [⟨.power, "board", "adopt rules for operation of board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 38⟩, [⟨.power, "board", "establish committees and subcommittees for operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10", some 39⟩, [⟨.right, "voting members", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39]⟩

noncomputable def c_s431_123 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend statewide public health policies and goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend on impacts of other statewide priorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend on foundational capabilities, programs, and activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend on public health modernization assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend on public health modernization plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.duty, "Oregon Public Health Advisory Board", "establish accountability metrics for public health progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 6⟩, [], true⟩,
    ⟨⟨x8, "7/a", some 7⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend on funding distribution plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7/b", some 8⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend on total cost to local authorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 9⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend on use of accountability metrics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 10⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend on incorporation and use of incentives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "10", some 11⟩, [⟨.duty, "Oregon Public Health Advisory Board", "provide support to local authorities on plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11", some 12⟩, [⟨.duty, "Oregon Public Health Advisory Board", "monitor local progress toward public health goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "12", some 13⟩, [⟨.duty, "Oregon Public Health Advisory Board", "assist OHA in seeking funding and grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "13", some 14⟩, [⟨.duty, "Oregon Public Health Advisory Board", "assist OHA in coordinating with federal agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s431_125 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "Oregon Health Policy Board", "policy-making and oversight body for foundational capabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Oregon Health Policy Board", "provide advice to OHA based on recommendations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s431_131 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "establish by rule foundational capabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.duty, "Oregon Health Authority", "establish assessment and epidemiology capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.duty, "Oregon Health Authority", "establish emergency preparedness and response capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.duty, "Oregon Health Authority", "establish communications capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/d", some 5⟩, [⟨.duty, "Oregon Health Authority", "establish policy and planning capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/e", some 6⟩, [⟨.duty, "Oregon Health Authority", "establish leadership and organizational competencies capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/f", some 7⟩, [⟨.duty, "Oregon Health Authority", "establish health equity and cultural responsiveness capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/g", some 8⟩, [⟨.duty, "Oregon Health Authority", "establish community partnership development capability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s431_132 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to respond to outbreaks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to analyze outbreak data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to conduct health surveys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to maintain vital records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to process multi-source data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/f", some 6⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to analyze health indicators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/g", some 7⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to analyze disease burden data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/h", some 8⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to prioritize and answer requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/i", some 9⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to identify disproportionately affected populations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/j", some 10⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to conduct community health assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/k", some 11⟩, [⟨.definition, "assessment and epidemiology", "knowledge, skills, abilities to use data for improvement plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 12⟩, [⟨.power, "Oregon Health Authority", "adopt rules differentiating state and local capabilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s431_133 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.definition, "emergency preparedness and response", "knowledge, skills, abilities to maintain response plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.definition, "emergency preparedness and response", "knowledge, skills, abilities to coordinate emergency responders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.definition, "emergency preparedness and response", "knowledge, skills, abilities to activate emergency personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.definition, "emergency preparedness and response", "knowledge, skills, abilities to use communications systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [⟨.definition, "emergency preparedness and response", "knowledge, skills, abilities to maintain continuity of operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [⟨.definition, "emergency preparedness and response", "knowledge, skills, abilities to enforce emergency health orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 7⟩, [⟨.definition, "emergency preparedness and response", "knowledge, skills, abilities to respond to potential disasters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/h", some 8⟩, [⟨.definition, "emergency preparedness and response", "knowledge, skills, abilities to address vulnerable populations' needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 9⟩, [⟨.power, "Oregon Health Authority", "adopt rules differentiating state and local capabilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s431_134 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.definition, "communications", "knowledge, skills, abilities for two-way public communication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.definition, "communications", "knowledge, skills, abilities to use mass media", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.definition, "communications", "knowledge, skills, abilities to communicate culturally appropriately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.definition, "communications", "knowledge, skills, abilities for educational and preventive programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e", some 5⟩, [⟨.definition, "communications", "knowledge, skills, abilities for timely emergency public information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 6⟩, [⟨.power, "Oregon Health Authority", "adopt rules differentiating state and local capabilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s431_135 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.definition, "policy and planning", "knowledge, skills, abilities to inform policy development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.definition, "policy and planning", "knowledge, skills, abilities to coordinate policy planning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.definition, "policy and planning", "knowledge, skills, abilities to develop policy options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.definition, "policy and planning", "knowledge, skills, abilities to use public health law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 5⟩, [⟨.definition, "policy and planning", "knowledge, skills, abilities to analyze policy impacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/f", some 6⟩, [⟨.definition, "policy and planning", "knowledge, skills, abilities to implement health improvement plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 7⟩, [⟨.power, "Oregon Health Authority", "adopt rules differentiating state and local capabilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s431_136 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.definition, "leadership and organizational competencies", "skills to define strategic direction and align stakeholders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.definition, "leadership and organizational competencies", "skills to use public health law principles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.definition, "leadership and organizational competencies", "skills to promote objectives and quality of service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.definition, "leadership and organizational competencies", "skills to maintain competent workforce", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/e", some 5⟩, [⟨.definition, "leadership and organizational competencies", "skills to provide training for competent workforce", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/f", some 6⟩, [⟨.definition, "leadership and organizational competencies", "skills to partner with higher education institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/g", some 7⟩, [⟨.definition, "leadership and organizational competencies", "skills to ensure workforce reflects demographics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/h", some 8⟩, [⟨.definition, "leadership and organizational competencies", "skills to maintain technology and protect confidential information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/i", some 9⟩, [⟨.definition, "leadership and organizational competencies", "skills to use accounting and business practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 10⟩, [⟨.power, "Oregon Health Authority", "adopt rules differentiating state and local governance competencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s431_137 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.definition, "health equity and cultural responsiveness", "skills to support policies promoting health equity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.definition, "health equity and cultural responsiveness", "skills to implement processes creating health equity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.definition, "health equity and cultural responsiveness", "skills to recognize and address specific health inequities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.definition, "health equity and cultural responsiveness", "skills to communicate transparently and inclusively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.definition, "health equity and cultural responsiveness", "skills to provide access to statutory data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 6⟩, [⟨.definition, "health equity and cultural responsiveness", "skills to engage diverse populations in health planning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 7⟩, [⟨.power, "Oregon Health Authority", "adopt rules differentiating state and local governance competencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s431_138 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "community partnership development", "skills to convene relationships with diverse partners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.definition, "community partnership development", "skills to foster community involvement in policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.definition, "community partnership development", "skills to engage community in health improvement plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.definition, "community partnership development", "skills to expand cross-discipline connections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 5⟩, [⟨.power, "Oregon Health Authority", "adopt rules differentiating state and local governance competencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s431_139 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "submit formula report to Legislative Fiscal Office", [], [], "each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.definition, "formula report", "statement of state foundational moneys received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.definition, "formula report", "description of distributions to local authorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.definition, "formula report", "statement of funded work and accountability metrics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [⟨.duty, "Oregon Public Health Advisory Board", "recommend foundational capability and program priorities to authority", [], [], "each biennium", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s431_141 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "establish foundational programs by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.duty, "Oregon Health Authority", "establish communicable disease control programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.duty, "Oregon Health Authority", "establish environmental public health programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 4⟩, [⟨.duty, "Oregon Health Authority", "establish injury/disease prevention and health promotion programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d", some 5⟩, [⟨.duty, "Oregon Health Authority", "establish clinical preventive services programs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s431_142 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "communicable disease control programs", "identify, prevent and control infectious public health threats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "communicable disease control programs", "recognizing, identifying and responding to outbreaks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "communicable disease control programs", "maintaining list of communicable diseases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.definition, "communicable disease control programs", "analyzing laboratory results and physician reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.definition, "communicable disease control programs", "supporting recognition of communicable diseases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.definition, "communicable disease control programs", "conducting community-based disease prevention programs", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s431_143 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "environmental public health programs", "protect public from environmental hazards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "environmental public health programs", "testing and analysis for environmental health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "environmental public health programs", "preventing and investigating environmental health hazards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [⟨.definition, "environmental public health programs", "inspecting and educating food service establishment operators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [⟨.definition, "environmental public health programs", "inspecting and educating recreation and pool operators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 5⟩, [⟨.definition, "environmental public health programs", "inspecting and educating septic system operators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d", some 6⟩, [⟨.definition, "environmental public health programs", "inspecting and educating potable water system operators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/e", some 7⟩, [⟨.definition, "environmental public health programs", "inspecting and educating radiological equipment operators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/f", some 8⟩, [⟨.definition, "environmental public health programs", "inspecting and educating health care facility operators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 9⟩, [⟨.definition, "environmental public health programs", "promoting land use planning creating positive health", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s431_144 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.definition, "prevention and health promotion programs", "prevention and control of tobacco use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.definition, "prevention and health promotion programs", "improving nutrition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.definition, "prevention and health promotion programs", "improving oral health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.definition, "prevention and health promotion programs", "improving maternal, prenatal and child health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e", some 5⟩, [⟨.definition, "prevention and health promotion programs", "incentivizing increased physical activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/f", some 6⟩, [⟨.definition, "prevention and health promotion programs", "decreasing occurrence and impacts of injuries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 7⟩, [⟨.duty, "prevention and health promotion programs", "be based on evidence-based or emerging practices", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s431_145 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "clinical preventive services", "assess public access to immunizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "clinical preventive services", "assess public access to prenatal care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "clinical preventive services", "assess access to disease screening", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.duty, "clinical preventive services", "assess access to STI screening", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [⟨.duty, "clinical preventive services", "assess access to tuberculosis treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 5⟩, [⟨.duty, "clinical preventive services", "assess access to cost-effective preventive care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 6⟩, [⟨.duty, "clinical preventive services", "assess access to laboratory services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s431_147 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Oregon Health Authority", "establish other public health programs or activities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_148 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "Oregon Health Authority", "adopt rules on evidence-based best practices", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "best practice rules", "are non-mandatory implementation assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_149 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Oregon Health Authority", "adopt rules implementing public health statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_150 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "enforce public health laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Oregon Health Authority", "supervise local administrators in statutory enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "local public health administrator", "administer and enforce public health laws", [], [], "", "", "within local authority jurisdiction", [], ""⟩,
        ⟨.duty, "local public health administrator", "report known public health violations to authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.power, "Oregon Health Authority or local administrator", "investigate irregularity or public health violations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local public health administrator", "aid authority upon request in investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 5⟩, [⟨.duty, "district attorney", "promptly commence proceedings for reported violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 6⟩, [⟨.duty, "Attorney General", "assist authority upon request in law enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6]⟩

noncomputable def c_s431_155 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "institute circuit court proceedings for injunctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.effect, "injunctive relief authority", "is in addition to other enforcement provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_157 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "local public health administrator", "exercise powers granted under ORS 431.155", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_160 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "district attorney, county attorney or AG", "institute public health prosecutions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_170 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Director of Oregon Health Authority", "take charge of local health functions", ["local administrator fails to enforce laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.power, "Director of Oregon Health Authority", "request assistance for delinquent local health functions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local public health authority", "bear expense of assistance taken by director", [], ["local authority requests transfer"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_175 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "Director, Fire Marshal or officer", "appear before magistrate and require warrant", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_180 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.exemption, "individual", "interference with health provider or treatment choice", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "person treating by spiritual means", "interference with religious practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.exemption, "sanitary requirements", "exemption in subsection (1) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_210 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.establishment, "General Fund", "Public Health Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "transfer public health moneys to State Treasurer", [], [], "by 10th of succeeding month", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "credit received moneys to Public Health Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.appropriation, "Public Health Account moneys", "continuously appropriated to authority for expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s431_220 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.duty, "Oregon Health Authority", "keep source and withdrawal records of account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_230 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "request payment draw for emergency fund", [], [], "", "up to $25,000", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "draw payment on account when requested", [], [], "", "up to $25,000", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.appropriation, "emergency or revolving fund", "deposited with Treasurer at director's disposal", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Director of Oregon Health Authority", "use revolving fund for advances or expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.procedure, "claimant", "submit reimbursement claims to authority for approval", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Department of Administrative Services", "draw payments to reimburse revolving fund", ["claims approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.power, "Oregon Health Authority", "establish petty cash funds within revolving fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s431_250 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.establishment, "Oregon Health Authority", "state agency to receive federal health grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 2⟩, [⟨.duty, "Oregon Health Authority", "disburse or supervise disbursement of grant funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 3⟩, [⟨.duty, "Oregon Health Authority", "adopt and administer statewide plans meeting approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s431_330 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.establishment, "Conference of Local Health Officials", "created", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "Conference of Local Health Officials", "local administrators, officers and other designated personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "conference", "select chairperson, vice chairperson and secretary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "chairperson", "appoint executive committee from members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "chairperson and executive committee", "advise director in administering specified sections", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_335 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Conference of Local Health Officials", "meet at least annually", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Conference of Local Health Officials", "meet specially when considered necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "Director of Oregon Health Authority", "give at least 10 days' notice", [], [], "at least 10 days before", "", "", [], ""⟩,
        ⟨.duty, "chairperson", "preside at all conference meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.right, "conference member", "reimbursement for actual and necessary travel expenses", [], [], "", "up to two meetings annually", "", [], ""⟩,
        ⟨.right, "chairperson or executive committee member", "reimbursement for travel expenses from authority", [], [], "", "up to six meetings annually", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s431_340 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], true⟩,
    ⟨⟨x40, "1", some 0⟩, [⟨.power, "Conference of Local Health Officials", "recommend foundational capabilities, programs and activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.power, "Conference of Local Health Officials", "recommend modernization assessment adoption and updating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.power, "Conference of Local Health Officials", "recommend statewide modernization plan modifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 3⟩, [⟨.power, "Conference of Local Health Officials", "recommend adoption of rules under ORS 431.350", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s431_350 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "Oregon Health Authority", "adopt administration rules upon written conference approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_380 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "make payments to local authorities", [], [], "", "", "foundational capabilities and programs", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "submit distribution formula each biennium", [], [], "", "", "to Board and Legislative Fiscal Office", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.duty, "Oregon Health Authority", "incorporate base distribution method into formula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.duty, "Oregon Health Authority", "incorporate matching funds method into formula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.duty, "Oregon Health Authority", "incorporate incentives method into formula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 4⟩, [⟨.procedure, "Oregon Health Authority", "submit formula to Board and Office", [], [], "by June 30 of even-numbered years", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "submit funding estimate with formula", [], [], "by June 30 of even-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 5⟩, [⟨.power, "Oregon Health Authority", "adopt incentives and metrics process by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 6⟩, [⟨.permission, "Oregon Health Authority", "distribute moneys individually, competitively, or by need", ["moneys insufficient for statewide basis"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s431_382 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.power, "county or local authority governing body", "adopt ordinance transferring duties to Authority", ["Authority funds less than estimate"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county or local authority governing body", "specify funding disparity in ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.power, "Oregon Health Authority", "prescribe form and manner of notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.effect, "transfer of responsibility", "takes effect 180 days after adoption", [], ["Authority agrees to earlier date"], "180 days after adoption", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 3⟩, [⟨.exemption, "transferring local authority", "not eligible for ORS 431.380 moneys", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "use moneys to provide public health programs", [], [], "", "", "within transferring authority jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x43, "5", some 4⟩, [], true⟩,
    ⟨⟨x43, "5/a", some 5⟩, [⟨.exemption, "Oregon Health Authority", "not obligated to provide public health programs", [], [], "", "", "within transferring authority jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x43, "5/b", some 6⟩, [⟨.power, "Oregon Health Authority", "has local authority and administrator powers", [], [], "", "", "within former authority jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x43, "6/a", some 8⟩, [⟨.permission, "county or local authority governing body", "request transfer of responsibilities back", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/b", some 9⟩, [⟨.duty, "Authority and governing body", "enter into transfer schedule agreement", ["request made under subsection"], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body", "repeal transfer ordinance or resolution", [], [], "upon completion of agreement terms", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/c", some 10⟩, [⟨.prohibition, "county or local authority governing body", "request transfer back within four years", [], ["criteria met and Authority agrees", "earlier date under subsection 3"], "within four years", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "establish criteria by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/d", some 11⟩, [⟨.procedure, "governing body", "include rationale in transfer back request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/e", some 12⟩, [⟨.effect, "preexisting Authority contract", "not altered or terminated before term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "7/a", some 14⟩, [⟨.duty, "county or local authority governing body", "enter written transfer agreement with Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "7/b", some 15⟩, [⟨.duty, "county or local authority governing body", "enter written transfer back agreement; include reasons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "7/c", some 16⟩, [⟨.power, "Oregon Health Authority", "determine form and manner of records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16]⟩

noncomputable def c_s431_405 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.purpose, "ORS 431.380 to 431.510", "encourage improvement and standardization of departments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_413 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [], true⟩,
    ⟨⟨x45, "1/a", some 1⟩, [⟨.duty, "local public health authority", "administer and enforce public health laws", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/b", some 2⟩, [⟨.duty, "local public health authority", "adopt and update modernization assessment", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x45, "1/c/A", some 4⟩, [⟨.duty, "local public health authority", "adopt and implement capabilities/programs plan", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/c/B", some 5⟩, [⟨.duty, "local public health authority", "include other necessary health programs", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/d", some 6⟩, [⟨.duty, "local public health authority", "coordinate with CCOs and Early Learning Hubs", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/e", some 7⟩, [⟨.duty, "local public health authority", "impose civil penalties and enforce rules", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/f", some 8⟩, [⟨.duty, "local public health authority", "perform other duties imposed by law", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 9⟩, [], true⟩,
    ⟨⟨x45, "2/a", some 10⟩, [⟨.permission, "local public health authority", "perform duties as individual county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/b", some 11⟩, [⟨.permission, "local public health authority", "perform duties jointly with another county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/c", some 12⟩, [⟨.permission, "local public health authority", "perform duties as district or intergovernmental entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 13⟩, [⟨.permission, "local public health authority", "contract for performance of services", [], ["functions related to governance"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s431_415 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [⟨.duty, "governing body of local authority", "develop public health policies and goals", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 2⟩, [⟨.duty, "governing body of local authority", "adopt necessary ordinances and rules", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/c", some 3⟩, [⟨.duty, "governing body of local authority", "adopt civil penalties for violations", ["subject to available funds", "penalty up to $1,000 daily"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/d", some 4⟩, [⟨.duty, "governing body of local authority", "review and recommend on modernization plan", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/e", some 5⟩, [⟨.duty, "governing body of local authority", "monitor progress meeting public health goals", ["subject to available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 6⟩, [⟨.duty, "governing body of local authority", "adopt rules to carry out duties", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "governing body of local authority", "adopt rules inconsistent or less strict", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 7⟩, [⟨.power, "governing body of local authority", "adopt fee schedules not exceeding costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local health department", "charge fees in accordance with schedule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s431_417 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "require by rule plan for moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.power, "Oregon Health Authority", "enter agreement detailing work and funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.power, "Oregon Health Authority", "enter agreements distributing federal or other funds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "adopt rule for incentive documentation process", [], [], "before entering agreement", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s431_418 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.duty, "local public health authority", "appoint qualified local public health administrator", [], ["responsibility transferred under ORS 431.382"], "", "", "", [], ""⟩,
        ⟨.procedure, "local public health authority", "consider Authority standards for administrator selection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/a", some 2⟩, [⟨.permission, "local public health administrator", "serve as local health officer", ["administrator is licensed physician"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b", some 3⟩, [⟨.duty, "local public health administrator", "employ or contract licensed physician officer", ["administrator does not serve as officer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/c", some 4⟩, [⟨.duty, "health officer physician", "responsible to administrator for medical aspects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 5⟩, [], true⟩,
    ⟨⟨x48, "3/a", some 6⟩, [⟨.duty, "local public health administrator", "serve as executive secretary and administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/b", some 7⟩, [⟨.power, "local public health administrator", "appoint staff subject to authority approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/c", some 8⟩, [⟨.duty, "local public health administrator", "provide regular information; submit annual budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/d", some 9⟩, [⟨.duty, "local public health administrator", "act as Authority agent enforcing laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/e", some 10⟩, [⟨.duty, "local public health administrator", "perform other duties required by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 11⟩, [⟨.procedure, "local public health administrator", "serve until removed by appointing authority", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "local public health administrator", "engage in conflicting occupation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local public health administrator", "devote sufficient time to fulfilling duties", [], [], "", "", "", [], ""⟩,
        ⟨.power, "local public health authority", "require less than full-time work", ["board not under 431.443(3)", "Director approves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5", some 12⟩, [⟨.right, "local public health administrator", "receive fixed salary and expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s431_440 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.power, "local public health administrator", "exercise powers of constables or peace officers", [], [], "", "", "matters pertaining to public health", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_443 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.power, "two or more contiguous counties", "combine to form health district", ["governing bodies adopt resolutions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [⟨.power, "governing bodies of member counties", "transact business as district health board", ["majority of members present"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 2⟩, [⟨.power, "governing bodies of member counties", "appoint district board by two-thirds vote", [], ["member under paragraph (f)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/a", some 3⟩, [⟨.effect, "district board of health", "includes one member per county governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/b", some 4⟩, [⟨.effect, "district board of health", "includes one school administrative unit member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/c", some 5⟩, [⟨.effect, "district board of health", "includes one city administrative staff member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/d", some 6⟩, [⟨.effect, "district board of health", "includes two resident licensed physicians", [], [], "", "2 physicians", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/e", some 7⟩, [⟨.effect, "district board of health", "includes one resident licensed dentist", [], [], "", "1 dentist", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/f", some 8⟩, [⟨.power, "appointed board members", "appoint one resident health district member", [], [], "", "1 resident", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4", some 9⟩, [⟨.effect, "district board members", "four-year terms expiring February 1", [], ["first appointments staggered 1-4 years"], "4 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5", some 10⟩, [⟨.power, "governing bodies of member counties", "appoint public health advisory board", [], [], "4 years", "", "", [], ""⟩,
        ⟨.duty, "public health advisory board", "meet regularly to advise district board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/a", some 11⟩, [⟨.effect, "public health advisory board", "consists of licensed health care practitioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/b", some 12⟩, [⟨.effect, "public health advisory board", "consists of well-informed public health persons", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s431_447 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.power, "governing body of local authority", "appoint public health advisory board", [], [], "4 years", "", "", [], ""⟩,
        ⟨.duty, "public health advisory board", "meet regularly to advise governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1", some 0⟩, [⟨.effect, "public health advisory board", "consists of licensed health care practitioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [⟨.effect, "public health advisory board", "consists of well-informed public health persons", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s431_510 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [⟨.duty, "governing body of county", "provide adequate facilities and appropriate funds", [], [], "", "", "local authority and department", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 1⟩, [⟨.duty, "governing body of participating county", "appropriate funds annually for district authority", ["health district established under ORS 431.443"], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_520 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.permission, "local health departments and clinics", "dispose of public records under rules", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Archivist", "require maintenance beyond seven years", [], [], "7 years from last entry", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_550 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [⟨.effect, "ORS 431.380 to 431.510", "does not limit Authority information collection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_705 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "", none⟩, [], true⟩,
    ⟨⟨x55, "1", some 0⟩, [⟨.definition, "affected territory", "area subject to proceedings facing health danger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 1⟩, [⟨.definition, "boundary commission", "local government boundary commission created under statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3", some 2⟩, [⟨.definition, "commission", "Environmental Quality Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4", some 3⟩, [⟨.definition, "danger to public health", "communicable disease conditions exposing public to illness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4/a", some 4⟩, [⟨.definition, "danger to public health", "includes impure or inadequate domestic water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4/b", some 5⟩, [⟨.definition, "danger to public health", "includes inadequate sewage or garbage installations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4/c", some 6⟩, [⟨.definition, "danger to public health", "includes inadequate surface water drainage improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5", some 7⟩, [], true⟩,
    ⟨⟨x55, "5/a", some 8⟩, [⟨.definition, "district", "metropolitan service district under chapter 268", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5/b", some 9⟩, [⟨.definition, "district", "county service district under chapter 451", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5/c", some 10⟩, [⟨.definition, "district", "sanitary district under ORS 450.005-450.245", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5/d", some 11⟩, [⟨.definition, "district", "sanitary, water, or joint water authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5/e", some 12⟩, [⟨.definition, "district", "domestic water supply district under chapter 264", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "6", some 13⟩, [⟨.definition, "requesting body", "county court or local public health authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "7", some 14⟩, [⟨.definition, "service facilities", "water or sewer installations or works", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s431_710 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "1", some 0⟩, [⟨.exemption, "affected territory", "ORS 431.705 to 431.760 inapplicable", ["subject to ORS 222.840-222.915 annexation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "initiate district formation or annexation proceedings", ["finds danger removable by service facilities"], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "order district to provide service facilities", ["affected territory located within authorized district"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_715 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [], true⟩,
    ⟨⟨x57, "1/a", some 1⟩, [⟨.duty, "county court or authority", "describe boundaries of affected territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/b", some 2⟩, [⟨.duty, "county court or authority", "describe alleged dangerous conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/c", some 3⟩, [⟨.duty, "county court or authority", "request authority ascertain danger and remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/d", some 4⟩, [⟨.duty, "county court or authority", "recommend district to include territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/e", some 5⟩, [⟨.duty, "county court or authority", "recommend existing district provide facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 6⟩, [⟨.duty, "requesting body", "forward resolution, schedule, and plans to authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3", some 7⟩, [⟨.duty, "requesting body", "cause study and preliminary plans prepared", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "requesting body", "prepare schedule of operational steps and time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "4", some 8⟩, [⟨.duty, "requesting body", "submit copy of documents to commission", ["plans involve facilities under commission jurisdiction"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon Health Authority", "adopt order or findings under specified sections", [], ["plans approved by commission"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s431_717 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "1", some 0⟩, [⟨.permission, "adversely affected person", "seek mandamus compelling resolution adoption", [], [], "", "", "under ORS 34.105 to 34.240", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 1⟩, [⟨.right, "prevailing party", "reasonable attorney fees, costs, and disbursements", [], [], "", "", "proceeding authorized by subsection (1)", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_720 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "1", some 0⟩, [⟨.duty, "Environmental Quality Commission", "review documents for public health alleviation", [], [], "", "", "facilities subject to commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x59, "2", some 1⟩, [⟨.duty, "Environmental Quality Commission", "approve jurisdictional plans and certify approval", ["facilities and schedule adequate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "3", some 2⟩, [⟨.duty, "Environmental Quality Commission", "disapprove plans and certify disapproval", ["facilities or schedule inadequate"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Environmental Quality Commission", "inform requesting body of decision and reasons", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "requesting body", "submit additional or revised plans", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s431_725 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "contact body and schedule review", [], [], "within 30 days of receipt", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "investigate conditions per agreed schedule", [], ["both parties agree to extension"], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "order time and place for hearing", ["substantial evidence of danger exists"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon Health Authority", "hold hearing within or near territory", [], [], "30 to 50 days after order", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "publish order and resolution in newspaper", [], [], "weekly for two successive weeks", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "post order in four public places", [], [], "prior to hearing", "4 places", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_730 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1", some 0⟩, [⟨.right, "interested person", "reasonable opportunity to be heard or write", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "hearing on resolution", "determine danger and potential alleviation", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "administrative law judge", "conduct hearing under ORS chapter 183", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "publish notice of findings and recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2", some 1⟩, [⟨.right, "affected person or district", "petition director to present arguments", [], [], "within 15 days after notice", "", "", [], ""⟩,
        ⟨.power, "Director of OHA", "set time and place for argument", ["petition is received"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_735 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [⟨.duty, "Director of OHA", "issue order terminating proceedings", ["no danger or facilities cannot alleviate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "2", some 1⟩, [⟨.duty, "Director of OHA", "enter findings in order setting facilities", ["danger exists and facilities can alleviate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3", some 2⟩, [⟨.power, "Director of OHA", "reduce boundaries of affected territory", ["conditions exist or alleviated in part", "area not surrounded or served"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of OHA", "describe reduced boundaries in findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "4", some 3⟩, [⟨.permission, "Director of OHA", "consider interference or illogical boundary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "5", some 4⟩, [⟨.duty, "requesting body or commission", "aid determinations and cause study when requested", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s431_740 : Coverage :=
  ⟨x63, [
    ⟨⟨x63, "1", some 0⟩, [⟨.duty, "Director of OHA", "file findings and order with commission", ["boundary commission has jurisdiction"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of OHA", "file findings and order with court", ["territory not under boundary commission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "2", some 1⟩, [⟨.duty, "OHA and EQC", "enforce construction conforming to approved plans", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_745 : Coverage :=
  ⟨x64, [
    ⟨⟨x64, "1", some 0⟩, [⟨.permission, "electors in affected territory", "file petition suggesting alternative plan", ["signed by at least 51 percent"], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioners", "state intent and accompany proposed plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "forward petition to EQC", ["facilities subject to EQC jurisdiction"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "forward petition to body and court/commission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "direct stay of proceedings pending review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_750 : Coverage :=
  ⟨x65, [
    ⟨⟨x65, "1", some 0⟩, [⟨.duty, "Environmental Quality Commission", "review and decide alternative plan", [], [], "within 30 days of filing", "", "", [], ""⟩,
        ⟨.duty, "Environmental Quality Commission", "disapprove alternative plan and inform authority", ["original plan better and most expeditious"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "order proceedings to resume", ["alternative plan disapproved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2", some 1⟩, [⟨.right, "petitioners", "six months to present required information", ["alternative plan preferable"], [], "within 6 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/a", some 2⟩, [⟨.duty, "petitioners", "show annexation and assured financing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/b", some 3⟩, [⟨.duty, "petitioners", "show detailed plans and specifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/c", some 4⟩, [⟨.duty, "petitioners", "show time schedule for construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/d", some 5⟩, [⟨.duty, "petitioners", "show facilities will satisfactorily alleviate danger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "3", some 6⟩, [⟨.duty, "Environmental Quality Commission", "certify whether requirements met to authority", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "certify alternative plan and direct proceeding", ["requirements met"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "certify failure and direct original proceeding", ["requirements not met"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s431_756 : Coverage :=
  ⟨x66, [
    ⟨⟨x66, "", none⟩, [⟨.procedure, "aggrieved party", "judicial review under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s431_760 : Coverage :=
  ⟨x67, [
    ⟨⟨x67, "1", some 0⟩, [⟨.prohibition, "property owner or resident", "participate in official capacity in proceedings", [], [], "", "", "within affected territory", [], ""⟩,
        ⟨.duty, "Director of OHA", "inform Governor of conflict", ["director owns property or resides"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint substitute person to fulfill duties", ["director has conflict"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x67, "2", some 1⟩, [⟨.exemption, "member of county court", "conflict rule does not excuse voting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s431_990 : Coverage :=
  ⟨x68, [
    ⟨⟨x68, "", none⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], ["otherwise specifically provided by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s431_001, c_s431_003, c_s431_035, c_s431_045, c_s431_110, c_s431_115, c_s431_120, c_s431_122, c_s431_123, c_s431_125, c_s431_131, c_s431_132, c_s431_133, c_s431_134, c_s431_135, c_s431_136, c_s431_137, c_s431_138, c_s431_139, c_s431_141, c_s431_142, c_s431_143, c_s431_144, c_s431_145, c_s431_147, c_s431_148, c_s431_149, c_s431_150, c_s431_155, c_s431_157, c_s431_160, c_s431_170, c_s431_175, c_s431_180, c_s431_210, c_s431_220, c_s431_230, c_s431_250, c_s431_330, c_s431_335, c_s431_340, c_s431_350, c_s431_380, c_s431_382, c_s431_405, c_s431_413, c_s431_415, c_s431_417, c_s431_418, c_s431_440, c_s431_443, c_s431_447, c_s431_510, c_s431_520, c_s431_550, c_s431_705, c_s431_710, c_s431_715, c_s431_717, c_s431_720, c_s431_725, c_s431_730, c_s431_735, c_s431_740, c_s431_745, c_s431_750, c_s431_756, c_s431_760, c_s431_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s431_001, c_s431_003, c_s431_035, c_s431_045, c_s431_110, c_s431_115, c_s431_120, c_s431_122, c_s431_123, c_s431_125, c_s431_131, c_s431_132, c_s431_133, c_s431_134, c_s431_135, c_s431_136, c_s431_137, c_s431_138, c_s431_139, c_s431_141, c_s431_142, c_s431_143, c_s431_144, c_s431_145, c_s431_147, c_s431_148, c_s431_149, c_s431_150, c_s431_155, c_s431_157, c_s431_160, c_s431_170, c_s431_175, c_s431_180, c_s431_210, c_s431_220, c_s431_230, c_s431_250, c_s431_330, c_s431_335, c_s431_340, c_s431_350, c_s431_380, c_s431_382].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s431_405, c_s431_413, c_s431_415, c_s431_417, c_s431_418, c_s431_440, c_s431_443, c_s431_447, c_s431_510, c_s431_520, c_s431_550, c_s431_705, c_s431_710, c_s431_715, c_s431_717, c_s431_720, c_s431_725, c_s431_730, c_s431_735, c_s431_740, c_s431_745, c_s431_750, c_s431_756, c_s431_760, c_s431_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T431.N0
