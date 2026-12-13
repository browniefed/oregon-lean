import UsLaw.Kernel.Norm
import States.OR.Code.T683.S0

namespace States.OR.Rules.Code.T683.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T683.«s683.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T683.«s683.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T683.«s683.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T683.«s683.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T683.«s683.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T683.«s683.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T683.«s683.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T683.«s683.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T683.«s683.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T683.«s683.110»
noncomputable abbrev x10 : Sec := States.OR.Code.T683.«s683.120»
noncomputable abbrev x11 : Sec := States.OR.Code.T683.«s683.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T683.«s683.140»
noncomputable abbrev x13 : Sec := States.OR.Code.T683.«s683.155»
noncomputable abbrev x14 : Sec := States.OR.Code.T683.«s683.165»
noncomputable abbrev x15 : Sec := States.OR.Code.T683.«s683.170»
noncomputable abbrev x16 : Sec := States.OR.Code.T683.«s683.180»
noncomputable abbrev x17 : Sec := States.OR.Code.T683.«s683.190»
noncomputable abbrev x18 : Sec := States.OR.Code.T683.«s683.200»
noncomputable abbrev x19 : Sec := States.OR.Code.T683.«s683.210»
noncomputable abbrev x20 : Sec := States.OR.Code.T683.«s683.220»
noncomputable abbrev x21 : Sec := States.OR.Code.T683.«s683.230»
noncomputable abbrev x22 : Sec := States.OR.Code.T683.«s683.240»
noncomputable abbrev x23 : Sec := States.OR.Code.T683.«s683.250»
noncomputable abbrev x24 : Sec := States.OR.Code.T683.«s683.260»
noncomputable abbrev x25 : Sec := States.OR.Code.T683.«s683.270»
noncomputable abbrev x26 : Sec := States.OR.Code.T683.«s683.278»
noncomputable abbrev x27 : Sec := States.OR.Code.T683.«s683.290»
noncomputable abbrev x28 : Sec := States.OR.Code.T683.«s683.310»
noncomputable abbrev x29 : Sec := States.OR.Code.T683.«s683.325»
noncomputable abbrev x30 : Sec := States.OR.Code.T683.«s683.330»
noncomputable abbrev x31 : Sec := States.OR.Code.T683.«s683.335»
noncomputable abbrev x32 : Sec := States.OR.Code.T683.«s683.340»
noncomputable abbrev x33 : Sec := States.OR.Code.T683.«s683.510»
noncomputable abbrev x34 : Sec := States.OR.Code.T683.«s683.520»
noncomputable abbrev x35 : Sec := States.OR.Code.T683.«s683.525»
noncomputable abbrev x36 : Sec := States.OR.Code.T683.«s683.530»
noncomputable abbrev x37 : Sec := States.OR.Code.T683.«s683.990»

noncomputable def c_s683_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Licensed optometrist", "optometrist licensed under specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Optometric nontopical formulary", "formulary adopted under ORS 683.240 (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Practice of optometry", "statutorily defined eye diagnosis and treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Trial frames or test lenses", "frame or lens used for testing eye", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s683_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "person", "practice optometry without Board license", [], ["ORS 676.347"], "", "", "", [], ""⟩,
        ⟨.effect, "use of test frames/lenses", "prima facie evidence of optometry practice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "licensed physician and surgeon", "treating or fitting glasses to human eye", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "seller at permanent business", "good faith sale of ready-to-wear glasses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.exemption, "supervised personnel", "vision care under licensed optometrist direct supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 4⟩, [⟨.exemption, "school or education provider employees", "vision screening under ORS 336.211", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 5⟩, [⟨.exemption, "designated vision screening entities", "student vision screening under ORS 336.211", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 6⟩, [⟨.exemption, "Department of Transportation employees", "vision screening", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s683_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "state or municipal agency", "discriminate against duly licensed optometrists", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state or municipal agency", "pay for optometric services under standard manner", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "applicant to practice optometry", "show evidence of approved optometry graduation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.duty, "applicant using pharmaceutical agents", "complete approved optometric pharmacology course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.duty, "applicant using pharmaceutical agents", "demonstrate clinical competency in formulary pharmaceuticals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s683_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "applicant to be examined", "pay fee determined by board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Board of Optometry", "examine applicant in specified optometry subjects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Oregon Board of Optometry", "accept National Board examination certificate in lieu", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "Oregon Board of Optometry", "permit re-examinations after second failure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "petitioning person", "pass pharmaceutical examination and demonstrate competency", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s683_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "Oregon Board of Optometry", "issue certificate of licensure to qualified applicant", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certificate of licensure", "continues in force for period board establishes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.right, "holder of 1905 Act certificate", "continue practicing optometry under chapter", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "holder of 1905 Act certificate", "certificate subject to renewal, revocation, suspension", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "optometrist", "notify board in writing of practice address", [], [], "before engaging in practice", "", "", [], ""⟩,
        ⟨.duty, "optometrist", "notify board of practice place changes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "optometrist", "bear responsibility for location advertisements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Oregon Board of Optometry", "keep record of registered optometrist addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.procedure, "Oregon Board of Optometry", "give notice by postpaid mail to address", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s683_110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "optometrist practicing away from business", "deliver detailed signed receipt to customer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "practicing optometrist", "pay renewal fee and post license conspicuously", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "inactive, disabled or nonresident optometrist", "pay renewal fee on date established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.procedure, "delinquent licensee", "renew license with penalty fee", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.effect, "licensee delinquent over 30 days", "license automatically suspended upon 30-day notice", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "send certified letter notice to last-known address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "licensee delinquent over 60 days", "take examination and pay examination fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "waive examination requirement upon application", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s683_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "approved optometry university or college", "operate clinic in conjunction with institution", [], [], "", "", "", [], ""⟩,
        ⟨.power, "out-of-state licensed faculty optometrist", "sign clinic optometric prescriptions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "in-state licensed faculty optometrist", "sign clinic optometric prescriptions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_140 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.penalty, "optometrist or person", "discipline for qualifying crime conviction", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified conviction record", "conclusive evidence of conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.penalty, "optometrist or person", "discipline for securing license by fraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.penalty, "optometrist or person", "discipline for unprofessional conduct, ignorance, or inefficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.penalty, "optometrist or person", "discipline for obtaining fee by fraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [⟨.penalty, "optometrist or person", "discipline for employing suspended or unlicensed optometrist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [⟨.penalty, "optometrist or person", "discipline for false or misleading advertising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 7⟩, [⟨.penalty, "optometrist or person", "discipline for impairment under ORS 676.303", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/h", some 8⟩, [⟨.penalty, "optometrist or person", "discipline for permitting another to use license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/i", some 9⟩, [⟨.penalty, "optometrist or person", "discipline for improper advertisement of locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/j", some 10⟩, [⟨.penalty, "optometrist or person", "discipline for advertising professional superiority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/k", some 11⟩, [⟨.penalty, "optometrist or person", "discipline for continuing education noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/L", some 12⟩, [⟨.penalty, "optometrist or person", "discipline for federal Controlled Substances Act violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/m", some 13⟩, [⟨.penalty, "optometrist or person", "discipline for improper controlled substance prescribing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/n", some 14⟩, [⟨.penalty, "optometrist or person", "discipline for failing to report adverse actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/o", some 15⟩, [⟨.penalty, "optometrist or person", "discipline for out-of-state board discipline", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified disciplinary record", "conclusive evidence of action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/p", some 16⟩, [⟨.penalty, "optometrist or person", "discipline for violation of chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 17⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 18⟩, [⟨.power, "Oregon Board of Optometry", "deny initial license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 19⟩, [⟨.power, "Oregon Board of Optometry", "revoke, suspend or refuse renewal of license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 20⟩, [⟨.power, "Oregon Board of Optometry", "place optometrist on probation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 21⟩, [⟨.power, "Oregon Board of Optometry", "impose limitations on optometrist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/e", some 22⟩, [⟨.power, "Oregon Board of Optometry", "take disciplinary action or assess civil penalty", [], [], "", "up to $10,000 per violation", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s683_155 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.right, "optometrist or licensee", "opportunity for hearing under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.right, "affected person", "judicial review under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s683_165 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "information obtained under ORS 683.140", "confidential pursuant to ORS 676.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.exemption, "good faith informant to board", "civil damages liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s683_170 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "Oregon Board of Optometry", "set aside disciplinary sanction upon application", [], ["subsections (1)(a) and (1)(b)", "civil penalty"], "within 6 months", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Optometry", "require regular examination before setting aside revocation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_180 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.prohibition, "person", "sell or barter board license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.prohibition, "person", "purchase or procure license by barter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.prohibition, "person", "materially alter license with fraudulent intent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.prohibition, "person", "use or attempt to use fraudulent license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [⟨.prohibition, "person", "practice optometry under false or assumed name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 5⟩, [⟨.prohibition, "person", "willfully make material false statement in application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 6⟩, [⟨.prohibition, "person", "practice optometry without valid unrevoked license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 7⟩, [⟨.prohibition, "person", "falsely advertise or represent being an optometrist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "9", some 8⟩, [⟨.prohibition, "person", "dispense or sell ophthalmic contact lenses without prescription", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "ophthalmic contact lens", "contact lens with or without refractive power", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s683_190 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "unlicensed person", "accept lens for duplication", [], ["licensed optometrist"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "optician", "grind and supply lens per optometrist prescription", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "licensed optometrist", "provide written corrective prescription immediately after examination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s683_200 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "optometrist utilizing pharmaceutical agents", "subject to physician standard of liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "optometrist", "remove superficial foreign bodies from eye", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.duty, "optometrist treating glaucoma", "consult with ophthalmologist", ["glaucoma progression", ">2 drugs", "secondary glaucoma"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a/A", some 4⟩, [], true⟩,
    ⟨⟨x18, "3/a/B", some 5⟩, [], true⟩,
    ⟨⟨x18, "3/a/C", some 6⟩, [], true⟩,
    ⟨⟨x18, "3/b", some 7⟩, [⟨.definition, "glaucoma progression", "specified reproducible worsening of field, nerve, or pressure", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "glaucoma under control", "target eye pressure maintained without progression", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c", some 8⟩, [⟨.effect, "two-agent combination medication", "considered one medication", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s683_210 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "licensed optometrist", "satisfactorily complete continuing education courses", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Oregon Board of Optometry", "maintain and advance optometric skills and care", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Optometry", "determine length, details and nature of education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.procedure, "optometrist", "submit certified completion form to board", [], [], "at least once every two years", "", "", [], ""⟩,
        ⟨.power, "board", "contract for educational programs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "treat continuing education funds as matching funds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board", "mandate more study hours than locally provided", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "waive requirements for illness or undue hardship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.power, "board", "levy additional license renewal fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "board", "promulgate continuing education rules and regulations", ["after written notice and public hearing"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s683_220 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "Oregon Board of Optometry", "grant license by endorsement", ["applicant meets statutory criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "applicant for endorsement", "hold optometry license by examination; disclose discipline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "applicant for endorsement", "continuously practice optometry for two years", [], [], "two years immediately preceding application", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "applicant for endorsement", "have equivalent educational qualifications", [], [], "", "", "NBEO exam or equivalent", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.duty, "applicant for endorsement", "meet Therapeutic Pharmaceutical Agent requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.duty, "applicant for endorsement", "pass Oregon optometric law examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 5⟩, [⟨.duty, "applicant for endorsement", "submit documentation of continuing education hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 6⟩, [⟨.duty, "applicant for endorsement", "pay application fee set by board", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s683_230 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "Eye examination", "assessment of ocular health and visual status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.definition, "Optometric clinical health care services", "assessment consultation diagnosis education care management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.definition, "Store and forward", "transmission of patient information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d/A", some 5⟩, [⟨.definition, "Telehealth", "use of technologies supporting optometric clinical care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d/B", some 6⟩, [⟨.definition, "Telehealth", "excludes email, fax, audio-only phone, automated programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 7⟩, [⟨.definition, "Telemedicine", "delivery of optometric care through telehealth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 8⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 9⟩, [⟨.duty, "licensed optometrist", "provide advance notice of telemedicine practice", ["engaging in telemedicine"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 10⟩, [⟨.duty, "licensed optometrist", "ensure patient physically located in Oregon", ["engaging in telemedicine"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 11⟩, [⟨.duty, "licensed optometrist", "use technology complying with ADA and HIPAA", ["engaging in telemedicine"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 12⟩, [⟨.duty, "licensed optometrist", "have relationship with in-person examination", ["providing initial prescription"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 13⟩, [⟨.permission, "licensed optometrist", "engage in telemedicine through online platform", ["employed by online platform", "conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 14⟩, [⟨.prohibition, "licensed optometrist", "issue initial prescription for corrective lenses", ["telemedicine through online platform"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 15⟩, [⟨.duty, "licensed optometrist", "ensure patient is at least 18", ["telemedicine through online platform"], [], "", "at least 18", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 16⟩, [⟨.power, "Oregon Board of Optometry", "adopt telemedicine rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s683_240 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1/a", some 1⟩, [⟨.establishment, "Council on Optometric Nontopical Formulary", "consists of seven members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/A", some 2⟩, [⟨.duty, "Oregon Board of Optometry", "appoint one board member to council", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/B", some 3⟩, [⟨.duty, "State Board of Pharmacy", "appoint pharmacist or pharmacology advanced degree", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/C", some 4⟩, [⟨.duty, "Oregon Medical Board", "appoint one board member to council", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/D", some 5⟩, [⟨.duty, "Oregon Medical Board", "appoint OHSU medical faculty member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/E", some 6⟩, [⟨.duty, "Oregon Medical Board", "appoint licensed physician from OAO nominees", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/F", some 7⟩, [⟨.duty, "Oregon Board of Optometry", "appoint practicing optometrist from OPA nominees", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/G", some 8⟩, [⟨.duty, "Oregon Board of Optometry", "appoint faculty member of optometry college", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/A", some 10⟩, [⟨.procedure, "Council on Optometric Nontopical Formulary", "elect chair by majority vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/B", some 11⟩, [⟨.effect, "term of council member", "two years and until successor appointed", [], [], "", "2 years", "", [], ""⟩,
        ⟨.procedure, "appointing authority", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/C", some 12⟩, [⟨.effect, "council member", "forfeits office for missing consecutive meetings", [], ["prevented by serious illness"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/D", some 13⟩, [⟨.procedure, "Council on Optometric Nontopical Formulary", "call meetings upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/E", some 14⟩, [⟨.duty, "members of council", "serve without compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 15⟩, [⟨.duty, "Council on Optometric Nontopical Formulary", "determine nontopical formulary substances after hearings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Council on Optometric Nontopical Formulary", "review formulary periodically", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Council on Optometric Nontopical Formulary", "transmit approved formulary to optometry board", [], [], "immediately upon adoption or revision", "", "", [], ""⟩,
        ⟨.duty, "Oregon Board of Optometry", "adopt formulary or portion of formulary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Board of Optometry", "adopt protocols if adopted formulary lists agent", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon Board of Optometry", "expand or add to submitted formulary", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s683_250 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.establishment, "Oregon Board of Optometry", "semi-independent state agency of five members", [], [], "", "5 members", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint board members confirmed by Senate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "members of board", "be residents of state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "members of board", "four must be licensed practicing optometrists", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "members of board", "one member must represent health consumers", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/A", some 3⟩, [⟨.duty, "public board member", "not be otherwise eligible for appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/B", some 4⟩, [⟨.duty, "public board member", "not be related to doctor of optometry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/C", some 5⟩, [⟨.duty, "public board member", "have no relation to health care industries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 7⟩, [⟨.power, "Governor", "select optometry members from nominee list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 8⟩, [⟨.duty, "Governor", "strive to balance geographic and ethnic representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/A", some 9⟩, [], false⟩,
    ⟨⟨x23, "2/b/B", some 10⟩, [], false⟩,
    ⟨⟨x23, "3/a", some 12⟩, [⟨.effect, "term of board member", "three years staggered; serves at pleasure", [], [], "", "3 years", "", [], ""⟩,
        ⟨.duty, "Governor", "fill vacancy immediately for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 13⟩, [⟨.duty, "board member", "take and file constitutional oath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 14⟩, [⟨.duty, "Governor", "remove board member immediately", ["nonresident, absent, or unqualified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c/A", some 15⟩, [], false⟩,
    ⟨⟨x23, "3/c/B", some 16⟩, [], false⟩,
    ⟨⟨x23, "3/c/C", some 17⟩, [], false⟩,
    ⟨⟨x23, "4", some 18⟩, [⟨.right, "members of board", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Optometry", "provide higher compensation rate by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 19⟩, [⟨.effect, "majority of members", "constitutes quorum", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s683_260 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.prohibition, "ineligible person", "be member of Board of Optometry", [], [], "", "", "optometry school affiliate", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.prohibition, "member of board", "have financial interest in board purchases", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "member of board", "have financial interest in sales to candidates", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s683_270 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Oregon Board of Optometry", "elect president and vice president annually", [], [], "annual term", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "Oregon Board of Optometry", "adopt and use common seal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.power, "Oregon Board of Optometry", "employ agents, inspectors and necessary assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.duty, "Oregon Board of Optometry", "hold regular annual examination meetings", [], [], "at least once a year", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Optometry", "call special meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.duty, "Oregon Board of Optometry", "keep accurate public records of proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.duty, "Oregon Board of Optometry", "keep accurate property inventory; obtain receipt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 6⟩, [⟨.duty, "Oregon Board of Optometry", "keep register of licensed optometrists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 7⟩, [⟨.power, "Oregon Board of Optometry", "grant or refuse licenses; impose sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "9", some 8⟩, [⟨.power, "Oregon Board of Optometry", "administer oaths and take testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10", some 9⟩, [⟨.power, "Oregon Board of Optometry", "designate topical pharmaceutical agents with Medical Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "11", some 10⟩, [⟨.power, "Oregon Board of Optometry", "adopt rules to carry out chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s683_278 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "Oregon Board of Optometry jurisdiction", "survives license lapse, suspension or surrender", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_290 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.appropriation, "Oregon Board of Optometry", "moneys continuously appropriated for administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "Oregon Board of Optometry", "deposit collected civil penalties into board account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.permission, "Oregon Board of Optometry", "make expenditures for educational purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s683_310 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.exemption, "optometry professional corporations", "exempt from ORS 58.345 regulation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_325 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "Oregon Board of Optometry", "investigate alleged chapter violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.power, "Oregon Board of Optometry", "take evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.power, "Oregon Board of Optometry", "take depositions in civil manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.power, "Oregon Board of Optometry", "compel appearance of witnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/d", some 5⟩, [⟨.power, "Oregon Board of Optometry", "require answers to interrogatories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/e", some 6⟩, [⟨.power, "Oregon Board of Optometry", "compel production of documents and testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 7⟩, [⟨.power, "Oregon Board of Optometry", "issue subpoenas under seal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 8⟩, [⟨.duty, "Oregon Board of Optometry", "conduct investigation under ORS 676.165", ["upon receipt of complaint"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s683_330 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "Attorney General, prosecutor, or board", "maintain action for injunction", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "injunction", "issuable without actual damage proof; preserves remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_335 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "licensed health facility or optometrist", "report suspected chapter violations", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "any other person", "report suspected chapter violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "reported information", "confidential and exempt from public disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.exemption, "good faith reporter", "exempt from civil damage action", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s683_340 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "optometrist", "report prohibited conduct under ORS 676.150", [], ["confidentiality laws prohibit disclosure"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_510 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.definition, "dispensing optician", "person preparing and dispensing lenses on prescription", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_520 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.permission, "dispensing optician", "fabricate and supply ophthalmic lenses per prescription", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_525 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.permission, "dispensing optician", "accept whole lens for duplication", [], ["contact lens"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_530 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.prohibition, "state or municipal agency", "discriminate between opticians and authorized persons", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state or municipal agency", "pay for optician services under standard rates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s683_990 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.penalty, "violator of ORS 683.010 to 683.340", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s683_010, c_s683_020, c_s683_030, c_s683_035, c_s683_040, c_s683_060, c_s683_070, c_s683_080, c_s683_100, c_s683_110, c_s683_120, c_s683_130, c_s683_140, c_s683_155, c_s683_165, c_s683_170, c_s683_180, c_s683_190, c_s683_200, c_s683_210, c_s683_220, c_s683_230, c_s683_240, c_s683_250, c_s683_260, c_s683_270, c_s683_278, c_s683_290, c_s683_310, c_s683_325, c_s683_330, c_s683_335, c_s683_340, c_s683_510, c_s683_520, c_s683_525, c_s683_530, c_s683_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s683_010, c_s683_020, c_s683_030, c_s683_035, c_s683_040, c_s683_060, c_s683_070, c_s683_080, c_s683_100, c_s683_110, c_s683_120, c_s683_130, c_s683_140, c_s683_155, c_s683_165, c_s683_170, c_s683_180, c_s683_190, c_s683_200, c_s683_210, c_s683_220, c_s683_230, c_s683_240, c_s683_250, c_s683_260, c_s683_270, c_s683_278, c_s683_290, c_s683_310, c_s683_325, c_s683_330, c_s683_335, c_s683_340, c_s683_510, c_s683_520, c_s683_525, c_s683_530, c_s683_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T683.N0
