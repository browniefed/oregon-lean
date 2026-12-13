import UsLaw.Kernel.Norm
import States.OR.Code.T651.S0

namespace States.OR.Rules.Code.T651.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T651.«s651.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T651.«s651.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T651.«s651.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T651.«s651.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T651.«s651.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T651.«s651.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T651.«s651.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T651.«s651.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T651.«s651.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T651.«s651.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T651.«s651.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T651.«s651.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T651.«s651.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T651.«s651.125»
noncomputable abbrev x14 : Sec := States.OR.Code.T651.«s651.135»
noncomputable abbrev x15 : Sec := States.OR.Code.T651.«s651.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T651.«s651.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T651.«s651.185»
noncomputable abbrev x18 : Sec := States.OR.Code.T651.«s651.190»
noncomputable abbrev x19 : Sec := States.OR.Code.T651.«s651.195»
noncomputable abbrev x20 : Sec := States.OR.Code.T651.«s651.200»
noncomputable abbrev x21 : Sec := States.OR.Code.T651.«s651.205»
noncomputable abbrev x22 : Sec := States.OR.Code.T651.«s651.990»

noncomputable def c_s651_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Bureau", "Bureau of Labor and Industries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Commissioner", "Commissioner of Bureau of Labor and Industries", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s651_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.establishment, "state", "Bureau of Labor and Industries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s651_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Commissioner of Bureau of Labor", "control Bureau of Labor and Industries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.procedure, "Commissioner of Bureau of Labor", "elected for four-year term", [], [], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "Commissioner of Bureau of Labor", "be citizen and resident over five years", [], [], "", "5 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s651_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Commissioner of Bureau of Labor", "execute bond to state for $5,000", [], [], "before entering upon duties", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "Attorney General", "approve bond form", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Commissioner of Bureau of Labor", "file bond with Secretary of State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.appropriation, "bureau funds or appropriations", "pay premium on commissioner's bond", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s651_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Commissioner of Bureau of Labor", "enforce employment laws for adults and minors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Commissioner of Bureau of Labor", "enforce workplace health and safety laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "Commissioner of Bureau of Labor", "enforce laws protecting employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "Commissioner of Bureau of Labor", "enforce citizenship rights surrender misdemeanor laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "Commissioner of Bureau of Labor", "enforce apprenticeable trade qualification laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s651_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Commissioner of Bureau of Labor", "conduct investigations, issue subpoenas, take testimony", ["relevant to lawful investigation", "reasonable scope"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Commissioner of Bureau of Labor", "testimony taken in vicinity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Commissioner of Bureau of Labor", "adopt subpoena and testimony gathering rules", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Commissioner of Bureau of Labor", "rules must include party objection procedures", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Commissioner of Bureau of Labor", "petition circuit court for show-cause order", ["subpoenaed person refuses compliance"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Commissioner of Bureau of Labor", "serve show-cause order per ORCP 55 D", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "order compliance with subpoena; may hold contempt", ["person fails to show cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "bureau", "pay subpoenaed witness fees and mileage", [], [], "", "", "from appropriated bureau fund", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Commissioner of Bureau of Labor", "employ deputy commissioner and necessary personnel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Commissioner of Bureau of Labor", "prescribe employee duties and delegate powers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "deputy commissioner and assistants", "perform commissioner's duties under direction", ["in absence of commissioner"], [], "", "", "", [], ""⟩,
        ⟨.effect, "commissioner", "responsible for acts of employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.power, "commissioner", "adopt reasonable rules to administer jurisdiction statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.power, "commissioner", "conduct and charge fees for information programs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s651_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Commissioner of Bureau of Labor", "issue warrant for unpaid amounts", ["unpaid within 30 days after judgment"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Commissioner of Bureau of Labor", "file warrant in County Clerk Lien Record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Commissioner of Bureau of Labor", "include debt, interest, and costs in warrant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "bureau", "mail copy of warrant to debtor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "county clerk", "enter warrant in County Clerk Lien Record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrant", "enforceable as provided by statute", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s651_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Bureau of Labor and Industries", "prepare model respectful workplace policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "Bureau of Labor and Industries", "create workplace bullying materials for employers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s651_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.establishment, "Bureau of Labor and Industries", "Employer Assistance Division", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s651_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "advisory opinion", "meaning given in ORS 651.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x9, "1/b/A/i", some 4⟩, [⟨.definition, "discussion communications", "communications in discussions between employer and division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b/A/ii", some 5⟩, [⟨.definition, "discussion communications", "materials prepared or submitted for employer-division discussion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b/B", some 6⟩, [⟨.definition, "discussion communications", "excludes communications after employer requests advisory opinion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c/A", some 8⟩, [⟨.definition, "penalty", "financial sanction or specified civil penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c/A/i", some 9⟩, [], true⟩,
    ⟨⟨x9, "1/c/A/ii", some 10⟩, [], true⟩,
    ⟨⟨x9, "1/c/B", some 11⟩, [⟨.definition, "penalty", "excludes moneys owing to employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c/B/i", some 12⟩, [], true⟩,
    ⟨⟨x9, "1/c/B/ii", some 13⟩, [], true⟩,
    ⟨⟨x9, "1/c/B/iii", some 14⟩, [], true⟩,
    ⟨⟨x9, "1/c/B/iv", some 15⟩, [], true⟩,
    ⟨⟨x9, "1/d", some 16⟩, [⟨.definition, "requesting employer", "employer requesting assistance from division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 17⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 18⟩, [⟨.exemption, "discussion communications", "not subject to public records disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 19⟩, [⟨.prohibition, "bureau", "disclose or admit communications in adjudicatory proceeding", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 20⟩, [⟨.prohibition, "division", "disclose identity of requesting employer", [], ["otherwise required by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/a", some 22⟩, [⟨.exemption, "subsections 2 and 3", "do not apply to subsection (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 23⟩, [⟨.permission, "requesting employer", "disclose and admit communications to show reliance", [], [], "", "", "subsequent adjudicatory proceeding", [], ""⟩], true⟩,
    ⟨⟨x9, "5/a", some 25⟩, [⟨.prohibition, "bureau", "impose penalty on employer relying in good faith", [], ["paragraph (b)"], "", "", "", [], ""⟩,
        ⟨.duty, "requesting employer", "prove same law and substantially similar facts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/a/A", some 26⟩, [], true⟩,
    ⟨⟨x9, "5/a/B", some 27⟩, [], true⟩,
    ⟨⟨x9, "5/b", some 28⟩, [⟨.exemption, "bureau", "paragraph (a) inapplicable if material facts omitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 29⟩, [⟨.power, "Bureau of Labor and Industries", "adopt rules to implement and enforce section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 22, some 23, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s651_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "advisory opinion", "written guidance on law interpretation or topics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.power, "Employer Assistance Division", "issue and publish written advisory opinions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Employer Assistance Division", "publish opinions on bureau website promptly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 5⟩, [⟨.effect, "advisory opinions and post-request communications", "not confidential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 6⟩, [⟨.effect, "advisory opinions and post-request communications", "subject to public records disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 7⟩, [⟨.effect, "advisory opinions and post-request communications", "admissible as evidence in bureau proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 8⟩, [⟨.duty, "administrative law judge", "consider good faith reliance on advisory opinion", [], ["opinion revised or revoked"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s651_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.permission, "Bureau of Labor and Industries", "assist and cooperate with US Department of Labor", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Bureau of Labor and Industries", "reimbursed by US Department of Labor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Bureau of Labor and Industries", "keep records confidential to same extent as federal", [], ["available to proper US agencies"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s651_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.power, "Commissioner of Bureau of Labor", "enter workplaces at reasonable time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.power, "Commissioner of Bureau of Labor", "examine workplace dangers and sanitary conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.prohibition, "workplace owner or occupant", "refuse entry to bureau inspector or employee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s651_125 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Bureau of Labor and Industries", "enter interagency agreement for business information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.exemption, "public records and information", "remain exempt from public records disclosure", ["furnished under agreement", "original considerations remain"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.definition, "state agency", "meaning given that term in ORS 190.255", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s651_135 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Commissioner of Bureau of Labor", "enter settlement regarding jurisdiction violations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Commissioner of Bureau of Labor", "take steps to settle through alternative dispute processes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "parties", "contain settlement terms in written agreement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "written settlement agreement", "include terms allowed in final order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.right, "party to settlement agreement", "seek enforcement by mandamus or civil action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "commissioner", "enter order based on signed settlement agreement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "settlement order", "recordable and enforceable under lien statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.duty, "bureau", "keep alternative dispute resolution communications confidential", [], ["allowed under ORS 36.222"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/a", some 5⟩, [⟨.exemption, "settlement agreement and order", "not subject to confidentiality provision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/b", some 6⟩, [⟨.effect, "settlement agreement and order", "subject to public disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/c", some 7⟩, [⟨.effect, "settlement agreement and order", "admissible into evidence in any proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 8⟩, [⟨.exemption, "complaints under ORS 659A.820 or 659A.825", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s651_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.establishment, "General Fund", "establishes Bureau of Labor and Industries Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Bureau of Labor and Industries", "fees and collected moneys credited to account", [], ["as otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Bureau of Labor and Industries", "account moneys continuously appropriated for expenses", [], ["as otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Bureau of Labor and Industries", "ORS 651.060(5) fees appropriated for public information", [], [], "", "", "ORS 651.060(5)", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "Commissioner of BOLI", "keep record of account deposits and withdrawals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s651_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Commissioner of BOLI", "incur necessary expense and employ clerical aids", [], [], "", "", "ORS 651.030, 651.050, 651.060, 651.120", [], ""⟩,
        ⟨.power, "Oregon Department of Administrative Services", "draw warrants for commissioner-approved expenses", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Commissioner of BOLI", "exceed appropriated amounts for expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s651_185 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.establishment, "General Fund", "creates Prevailing Wage Education and Enforcement Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Commissioner of BOLI", "account moneys continuously appropriated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.purpose, "Commissioner of BOLI", "administer, investigate and enforce prevailing wage provisions", [], [], "", "", "ORS 279C.800 to 279C.870", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.purpose, "Commissioner of BOLI", "provide public contracting and purchasing educational programs", [], [], "", "", "ORS 279.835-279.855, chs 279A, 279B, 279C", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.purpose, "Commissioner of BOLI", "conduct surveys to determine prevailing wages", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s651_190 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.definition, "Hospital", "has meaning given in ORS 442.015", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.definition, "Report", "workforce demographic report required by federal agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b/A", some 3⟩, [⟨.definition, "Report", "workforce demographic report required under 42 USC 2000e-8(c)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b/B", some 4⟩, [⟨.definition, "Report", "workforce demographic report required under 20 USC 1094", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 5⟩, [⟨.duty, "hospital", "file report copy with commissioner", [], [], "within 90 days after federal due date", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 6⟩, [⟨.duty, "Commissioner of BOLI", "post submitted reports to bureau website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 7⟩, [⟨.duty, "Oregon Health Authority", "annually provide list of reporting hospitals", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 8⟩, [⟨.power, "Commissioner of BOLI", "assess civil penalty for failure to report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 9⟩, [⟨.power, "Commissioner of BOLI", "extend filing deadline", ["extension requested prior to deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 10⟩, [], true⟩,
    ⟨⟨x18, "7/a", some 11⟩, [⟨.power, "Commissioner of BOLI", "prescribe form and manner for filing reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7/b", some 12⟩, [⟨.power, "Commissioner of BOLI", "prescribe procedure for extending filing deadline", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s651_195 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.procedure, "Commissioner of BOLI", "impose civil penalties under ORS 183.745", [], [], "", "maximum $500 per day", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "Commissioner of BOLI", "apply penalty sums toward enforcement costs first", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Commissioner of BOLI", "pay remaining penalty sums to Department of State Lands", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Lands", "issue receipt for penalty moneys to commissioner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s651_200 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "Live entertainment", "presentation given in major part by humans to live audience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "Live entertainment facility", "qualifying place of public accommodation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.definition, "Live entertainment facility", "place with 600 or fewer fixed seats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.definition, "Live entertainment facility", "place operated for profit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.definition, "Live entertainment facility", "place privately owned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 5⟩, [⟨.definition, "Live entertainment facility", "place where live entertainment contributes to revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/e", some 6⟩, [⟨.definition, "Live entertainment facility", "place where entertainment contractors exceed employees 2+ days/week", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s651_205 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "operator of live entertainment facility", "display workplace rights poster conspicuously", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.duty, "Commissioner of BOLI", "develop workplace rights poster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a/A", some 3⟩, [⟨.duty, "Commissioner of BOLI", "include summary of live entertainer rights in poster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a/B", some 4⟩, [⟨.duty, "Commissioner of BOLI", "include hotline description and number in poster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a/C", some 5⟩, [⟨.power, "Commissioner of BOLI", "include additional necessary information in poster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 6⟩, [⟨.duty, "Bureau of Labor and Industries", "publish poster on website and provide free", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 8⟩, [⟨.duty, "Bureau of Labor and Industries", "implement and maintain toll-free live entertainment hotline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 9⟩, [⟨.right, "caller to hotline", "remain anonymous and request confidentiality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 10⟩, [⟨.duty, "Bureau of Labor and Industries", "staff hotline half-time with qualified persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d", some 11⟩, [⟨.power, "Bureau of Labor and Industries", "share nonconfidential information with specified agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s651_990 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.penalty, "person subpoenaed under ORS 651.060", "Class C misdemeanor", ["willful neglect or refusal to attend or testify"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.penalty, "violator of ORS 651.120(2)", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s651_010, c_s651_020, c_s651_030, c_s651_040, c_s651_050, c_s651_060, c_s651_065, c_s651_070, c_s651_080, c_s651_090, c_s651_100, c_s651_110, c_s651_120, c_s651_125, c_s651_135, c_s651_160, c_s651_170, c_s651_185, c_s651_190, c_s651_195, c_s651_200, c_s651_205, c_s651_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s651_010, c_s651_020, c_s651_030, c_s651_040, c_s651_050, c_s651_060, c_s651_065, c_s651_070, c_s651_080, c_s651_090, c_s651_100, c_s651_110, c_s651_120, c_s651_125, c_s651_135, c_s651_160, c_s651_170, c_s651_185, c_s651_190, c_s651_195, c_s651_200, c_s651_205, c_s651_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T651.N0
