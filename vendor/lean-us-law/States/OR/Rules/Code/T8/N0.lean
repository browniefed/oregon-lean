import UsLaw.Kernel.Norm
import States.OR.Code.T8.S0

namespace States.OR.Rules.Code.T8.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T8.«s8.100»
noncomputable abbrev x1 : Sec := States.OR.Code.T8.«s8.105»
noncomputable abbrev x2 : Sec := States.OR.Code.T8.«s8.110»
noncomputable abbrev x3 : Sec := States.OR.Code.T8.«s8.120»
noncomputable abbrev x4 : Sec := States.OR.Code.T8.«s8.125»
noncomputable abbrev x5 : Sec := States.OR.Code.T8.«s8.130»
noncomputable abbrev x6 : Sec := States.OR.Code.T8.«s8.150»
noncomputable abbrev x7 : Sec := States.OR.Code.T8.«s8.155»
noncomputable abbrev x8 : Sec := States.OR.Code.T8.«s8.160»
noncomputable abbrev x9 : Sec := States.OR.Code.T8.«s8.170»
noncomputable abbrev x10 : Sec := States.OR.Code.T8.«s8.185»
noncomputable abbrev x11 : Sec := States.OR.Code.T8.«s8.195»
noncomputable abbrev x12 : Sec := States.OR.Code.T8.«s8.225»
noncomputable abbrev x13 : Sec := States.OR.Code.T8.«s8.235»
noncomputable abbrev x14 : Sec := States.OR.Code.T8.«s8.245»
noncomputable abbrev x15 : Sec := States.OR.Code.T8.«s8.255»
noncomputable abbrev x16 : Sec := States.OR.Code.T8.«s8.270»
noncomputable abbrev x17 : Sec := States.OR.Code.T8.«s8.340»
noncomputable abbrev x18 : Sec := States.OR.Code.T8.«s8.350»
noncomputable abbrev x19 : Sec := States.OR.Code.T8.«s8.360»
noncomputable abbrev x20 : Sec := States.OR.Code.T8.«s8.415»
noncomputable abbrev x21 : Sec := States.OR.Code.T8.«s8.420»
noncomputable abbrev x22 : Sec := States.OR.Code.T8.«s8.435»
noncomputable abbrev x23 : Sec := States.OR.Code.T8.«s8.440»
noncomputable abbrev x24 : Sec := States.OR.Code.T8.«s8.445»
noncomputable abbrev x25 : Sec := States.OR.Code.T8.«s8.450»
noncomputable abbrev x26 : Sec := States.OR.Code.T8.«s8.455»
noncomputable abbrev x27 : Sec := States.OR.Code.T8.«s8.610»
noncomputable abbrev x28 : Sec := States.OR.Code.T8.«s8.620»
noncomputable abbrev x29 : Sec := States.OR.Code.T8.«s8.630»
noncomputable abbrev x30 : Sec := States.OR.Code.T8.«s8.640»
noncomputable abbrev x31 : Sec := States.OR.Code.T8.«s8.650»
noncomputable abbrev x32 : Sec := States.OR.Code.T8.«s8.660»
noncomputable abbrev x33 : Sec := States.OR.Code.T8.«s8.665»
noncomputable abbrev x34 : Sec := States.OR.Code.T8.«s8.670»
noncomputable abbrev x35 : Sec := States.OR.Code.T8.«s8.675»
noncomputable abbrev x36 : Sec := States.OR.Code.T8.«s8.680»
noncomputable abbrev x37 : Sec := States.OR.Code.T8.«s8.685»
noncomputable abbrev x38 : Sec := States.OR.Code.T8.«s8.690»
noncomputable abbrev x39 : Sec := States.OR.Code.T8.«s8.700»
noncomputable abbrev x40 : Sec := States.OR.Code.T8.«s8.705»
noncomputable abbrev x41 : Sec := States.OR.Code.T8.«s8.710»
noncomputable abbrev x42 : Sec := States.OR.Code.T8.«s8.720»
noncomputable abbrev x43 : Sec := States.OR.Code.T8.«s8.726»
noncomputable abbrev x44 : Sec := States.OR.Code.T8.«s8.730»
noncomputable abbrev x45 : Sec := States.OR.Code.T8.«s8.760»
noncomputable abbrev x46 : Sec := States.OR.Code.T8.«s8.780»
noncomputable abbrev x47 : Sec := States.OR.Code.T8.«s8.790»
noncomputable abbrev x48 : Sec := States.OR.Code.T8.«s8.830»
noncomputable abbrev x49 : Sec := States.OR.Code.T8.«s8.850»
noncomputable abbrev x50 : Sec := States.OR.Code.T8.«s8.852»

noncomputable def c_s8_100 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "Judicial Department", "require fingerprints for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "person eligible for fingerprinting", "employed or applying for department employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "person eligible for fingerprinting", "contractor, vendor or volunteer providing services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.power, "Chief Justice of Supreme Court", "adopt rules on fitness for employment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Chief Justice of Supreme Court", "incorporate Department of Administrative Services rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s8_105 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "administrative division of judicial department", "submit proposed compensation change to committee", [], [], "before making change", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "this section", "applies to all judicial department bodies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s8_110 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "office of State Court Administrator", "established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Chief Justice of Supreme Court", "appoint, remove, and compensate Administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "State Court Administrator", "perform duties under Chief Justice direction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s8_120 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "State Court Administrator", "act as court administrator", [], [], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "State Court Administrator", "keep and affix seal of court", [], [], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "State Court Administrator", "record proceedings of court", [], [], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "State Court Administrator", "keep records, files, books and documents", [], [], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "State Court Administrator", "file all delivered documents in action", [], [], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.duty, "State Court Administrator", "attend terms and administer oaths", [], ["excused by court"], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [⟨.duty, "State Court Administrator", "enter orders and judgments under direction", [], [], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h", some 8⟩, [⟨.duty, "State Court Administrator", "authenticate court records, files or proceedings", [], [], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "1/i", some 9⟩, [⟨.duty, "State Court Administrator", "conform to direction of court", [], [], "", "", "Supreme Court and Court of Appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 10⟩, [⟨.power, "State Court Administrator", "establish and operate Central Violations Bureau", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 11⟩, [⟨.power, "State Court Administrator", "delegate powers to designated officers, employees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s8_125 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "State Court Administrator", "assist Chief Justice in administrative authority", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.duty, "State Court Administrator", "supervise personnel plan for court personnel", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.duty, "State Court Administrator", "prescribe form and supervise consolidated budgets", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [⟨.duty, "State Court Administrator", "supervise accounting system for court expenditures", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 5⟩, [⟨.duty, "State Court Administrator", "establish and maintain state property inventory", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.duty, "State Court Administrator", "conduct continuing survey of courts", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.duty, "State Court Administrator", "collect data and report on courts", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 8⟩, [⟨.duty, "State Court Administrator", "establish and supervise statewide public information", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 9⟩, [⟨.duty, "State Court Administrator", "establish and supervise judicial education programs", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 10⟩, [⟨.duty, "State Court Administrator", "provide administrative assistance services", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 11⟩, [⟨.duty, "State Court Administrator", "prepare and maintain long-range improvement plan", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "9", some 12⟩, [⟨.duty, "State Court Administrator", "supervise and maintain judicial law libraries", [], ["county law libraries except ORS 9.825"], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "10", some 13⟩, [⟨.power, "State Court Administrator", "enter into contracts for Judicial Department", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "11", some 14⟩, [⟨.power, "State Court Administrator", "prescribe court records retention schedules, standards", [], [], "", "", "as directed by Chief Justice", [], ""⟩,
        ⟨.duty, "State Court Administrator", "ensure schedules conform with Archivist standards", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩,
    ⟨⟨x4, "12", some 15⟩, [⟨.duty, "State Court Administrator", "implement judge curriculum and training opportunities", [], [], "", "", "as directed by Chief Justice", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s8_130 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "State Court Administrator", "pay collected moneys to State Treasurer", [], ["otherwise provided by law"], "promptly", "", "", [], ""⟩,
        ⟨.effect, "collected moneys", "deposited in General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_150 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "State Court Administrator", "appoint and fix compensation of employees", ["approved by Chief Justice"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_155 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Chief Justice of Supreme Court", "appoint bailiffs under personnel plan", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "bailiffs", "executive officers of respective courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "bailiff or sheriff", "execute process of Supreme Court original jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s8_160 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.prohibition, "Administrator and employees", "engage in private practice of law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_170 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "specified court officers and employees", "state officers or employees in exempt service", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "specified court officers and employees", "not subject to ORS chapter 240", [], [], "", "", "", [], ""⟩,
        ⟨.right, "specified court officers and employees", "dismissal only for just cause", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_185 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "trial court administrator", "established for each judicial district", [], ["otherwise ordered by Chief Justice"], "", "", "", [], ""⟩,
        ⟨.power, "Chief Justice of Supreme Court", "order one administrator for adjoining districts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_195 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "presiding judge", "appoint trial court administrator for district", ["majority of circuit judges approve"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "presiding judge", "appoint administrator for circuit court", ["majority of circuit judges approve"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "presiding judges", "appoint administrator for adjoining districts", ["majority of circuit judges approve"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.power, "appointing presiding judge", "remove trial court administrator from office", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s8_225 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "trial court administrator", "has duties prescribed by law or rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.duty, "trial court administrator", "keep and affix seal of court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.duty, "trial court administrator", "record proceedings of court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.duty, "trial court administrator", "maintain records, files, books and documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 5⟩, [⟨.duty, "trial court administrator", "file all delivered documents in action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/e", some 6⟩, [⟨.duty, "trial court administrator", "attend court, administer oaths, receive verdicts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/f", some 7⟩, [⟨.duty, "trial court administrator", "enter orders and judgments under direction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/g", some 8⟩, [⟨.duty, "trial court administrator", "authenticate court records, files or proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/h", some 9⟩, [⟨.duty, "trial court administrator", "conform to direction of court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 10⟩, [⟨.power, "trial court administrator", "certify proof and acknowledgment of instruments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 11⟩, [⟨.power, "trial court administrator", "delegate powers to employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 12⟩, [⟨.duty, "trial court administrator", "designate transcript coordinator for court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s8_235 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "trial court administrators and nonjudicial personnel", "state officers or employees in exempt service", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "trial court administrators and nonjudicial personnel", "not subject to ORS chapter 240", [], [], "", "", "", [], ""⟩,
        ⟨.right, "trial court administrators and nonjudicial personnel", "dismissal only for just cause", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_245 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "trial court administrators and nonjudicial personnel", "engage in private practice of law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_255 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "State Court Administrator and county", "contract to provide court services via county", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "state", "pay county expenses from available funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "county employees providing services", "be under supervision of court administrator", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "county employees providing services", "not state employees", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county employees providing services", "engage in private practice of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "trial court administrator and county", "contract for circuit court services", ["prior approval of State Court Administrator"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s8_270 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "court officers and employees", "subject to collective bargaining under ORS 243", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_340 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "official reporter", "attend court as directed by judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "Chief Justice of Supreme Court", "appoint circuit reporter under personnel plan", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "justice or municipal court reporters", "not subject to subsection 2", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.definition, "reporter", "officer of court and appellate court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.power, "judge or justice of peace", "order report of proceedings on motion", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge or justice of peace", "order report on request of party", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reporter", "make report of testimony and proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [], true⟩,
    ⟨⟨x17, "5/a", some 5⟩, [⟨.duty, "reporter", "take accurate notes by shorthand or typing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 6⟩, [⟨.duty, "reporter", "make audio records per Administrator procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 7⟩, [⟨.procedure, "reporter", "file notes or audio records with clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/a", some 9⟩, [⟨.right, "any party", "arrange stenographic reporting with reasonable notice", ["court uses audio or video recording"], [], "", "", "", [], ""⟩,
        ⟨.duty, "stenographic reporter", "be certified in shorthand reporting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "arranging party", "provide reporter contact information to court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/b", some 10⟩, [⟨.permission, "parties", "use stenographic reporting during proceedings", ["all parties agree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/c", some 11⟩, [⟨.effect, "stenographic reporting", "official record for transcript on appeal", ["all parties agree"], [], "", "", "", [], ""⟩,
        ⟨.effect, "court reporting technique", "official record for all other purposes", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/d", some 12⟩, [⟨.duty, "arranging party", "pay all costs of reporter and transcripts", [], ["other parties agree to pay"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s8_350 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "official reporter", "cause full typewritten transcripts made", ["court or party requests longhand transcription"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "official reporter", "file certified transcript with court clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_360 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.effect, "certified transcript of official reporter", "prima facie correct statement of proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "party", "read certified transcript in evidence as deposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "duly certified transcript by successor", "same effect as official reporter certification", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s8_415 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "Administrator", "State Court Administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "Advisory committee", "Certified Shorthand Reporters Advisory Committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.definition, "Certified shorthand reporter", "individual certified in stenographic or voicewriting reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.definition, "Stenographic reporting", "verbatim record making by manual or machine shorthand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [], true⟩,
    ⟨⟨x20, "5/a", some 5⟩, [⟨.definition, "Voicewriting reporting", "verbatim record making using voice silencer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/b", some 6⟩, [⟨.definition, "Voicewriting reporting", "verbatim record making using speech-recognition transcription", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s8_420 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "State Court Administrator", "verify shorthand reporter qualifications and issue certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "State Court Administrator", "adopt policies and appoint committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [⟨.power, "State Court Administrator", "adopt policies establishing certification qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [⟨.duty, "State Court Administrator", "determine qualifications of certificate applicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 5⟩, [⟨.power, "State Court Administrator", "adopt policies for examinations and certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d", some 6⟩, [⟨.duty, "State Court Administrator", "grant certificates to qualified applicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/e", some 7⟩, [⟨.power, "State Court Administrator", "establish continuing education requirements for renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/f", some 8⟩, [⟨.power, "State Court Administrator", "collect fees set by administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/g", some 9⟩, [⟨.duty, "State Court Administrator", "require regular renewal of all certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/h", some 10⟩, [⟨.power, "State Court Administrator", "establish code of conduct and disciplinary grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/i", some 11⟩, [⟨.duty, "State Court Administrator", "investigate complaints regarding court reporters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 12⟩, [], true⟩,
    ⟨⟨x21, "4/a", some 13⟩, [⟨.power, "advisory committee", "recommend qualification standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 14⟩, [⟨.power, "advisory committee", "recommend applicant qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/c", some 15⟩, [⟨.power, "advisory committee", "recommend examination and certification procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/d", some 16⟩, [⟨.power, "advisory committee", "recommend granting certificates to qualified applicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/e", some 17⟩, [⟨.power, "advisory committee", "recommend continuing education renewal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/f", some 18⟩, [⟨.power, "advisory committee", "recommend code of conduct and disciplinary grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/g", some 19⟩, [⟨.power, "advisory committee", "investigate complaints at direction of administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/h", some 20⟩, [⟨.power, "advisory committee", "recommend corrective action", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s8_435 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.right, "qualifying person", "granted certificate of certified shorthand reporter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.right, "certificate recipient", "known as certified shorthand reporter and C.S.R.", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "certificate holder", "renew certificate regularly per administrator policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.procedure, "administrator", "renew certificate upon fee, education, and conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.prohibition, "uncertified person", "use certified shorthand reporter title or CSR", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s8_440 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.power, "State Court Administrator", "revoke, suspend or refuse certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.power, "State Court Administrator", "require additional education or training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.power, "State Court Administrator", "revoke, suspend or refuse certificate for violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.power, "State Court Administrator", "require additional training for deficient reporting skills", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s8_445 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "State Court Administrator", "establish and collect reasonable fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "collected fees", "nonrefundable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.prohibition, "State Court Administrator", "exceed cost of administration and enforcement", [], [], "", "cost of administering ORS 8.415 to 8.455", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s8_450 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.appropriation, "State Court Administrator", "fees and revenues continuously appropriated for administration", [], [], "", "", "account in ORS 45.294", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_455 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.establishment, "State Court Administrator", "create Certified Shorthand Reporters Advisory Committee", [], [], "", "max 7 members", "", [], ""⟩,
        ⟨.duty, "appointees", "skilled certified shorthand reporters continuously practicing", ["at least 4 members"], [], "5 years prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "member term", "three years; eligible for reappointment", [], [], "", "3 years", "", [], ""⟩,
        ⟨.procedure, "State Court Administrator", "fill vacancies by appointment for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.procedure, "advisory committee", "elect president and secretary from members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.effect, "majority of committee", "constitute quorum for all purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s8_610 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.procedure, "electors of county", "elect district attorney", [], [], "general or ORS 249.088 election", "", "", [], ""⟩,
        ⟨.effect, "district attorney", "holds office for four years until qualified", [], [], "", "4 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_620 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "person elected district attorney", "file certificate of election with Secretary", [], [], "before entering upon office", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_630 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "person elected district attorney", "have been admitted to Supreme Court practice", [], [], "at time of election", "", "", [], ""⟩,
        ⟨.effect, "district attorneys", "possess constitutional and statutory qualifications and powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_640 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "Governor", "appoint suitable person to fill vacancy", [], [], "until next election and qualification", "", "", [], ""⟩,
        ⟨.duty, "appointee to vacancy", "qualify in same manner as elected", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointee to vacancy", "have like power, compensation and duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_650 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.effect, "district attorney", "is public prosecutor in county", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "appear and prosecute city charter/ordinance violations", [], [], "", "", "circuit court has jurisdiction", [], ""⟩,
        ⟨.duty, "district attorney", "prosecute all city ordinance violations", [], [], "", "", "cities over 300,000 population", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_660 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "district attorney", "attend court terms and conduct prosecutions", [], ["otherwise provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [⟨.prohibition, "district attorney", "conduct prosecutions under section", ["city attorney prosecuting under ORS 153"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 3⟩, [⟨.prohibition, "district attorney", "conduct prosecutions under section", ["prohibited from appearing under ORS 153.076"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s8_665 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.duty, "district attorney", "prosecute violation case upon citation issuance", ["violation appears to have occurred"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_670 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "district attorney", "institute proceedings for arrest before magistrates", ["information of offense committed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "attend upon and advise grand jury", ["when required"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_675 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.duty, "district attorney", "prioritize public assistance and support enforcement", [], ["specifically required", "criminal/juvenile"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_680 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "district attorney", "prosecute penalties and forfeitures to state", [], ["other mode expressly provided by statute"], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "prosecute or defend state actions in county", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_685 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "district attorney", "appear and assist juvenile court", ["upon request of juvenile court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "district attorney", "designate deputy to assist juvenile court", [], [], "", "", "county population over 150,000", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.right, "district attorney", "appear on behalf of state in juvenile court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s8_690 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.duty, "district attorney and deputies", "advise county court and officers on legal questions", ["upon request of county officer"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "defend wrongful act actions against county personnel", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "prosecute and defend county actions and suits", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district attorney", "receive compensation other than salary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_700 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.duty, "district attorney", "keep register of official business proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "deliver register to successor in office", [], [], "at expiration of term", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_705 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x40, "1/a/A", some 2⟩, [⟨.duty, "district attorney", "adopt written policy on obtaining discovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/a/B", some 3⟩, [⟨.duty, "district attorney", "adopt written policy on discovery compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/a/C", some 4⟩, [⟨.duty, "district attorney", "adopt written policy on data agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/a/D", some 5⟩, [⟨.duty, "district attorney", "adopt written policy on discovery costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 6⟩, [⟨.duty, "district attorney", "adopt written policy on prosecutorial ethics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 7⟩, [⟨.duty, "district attorney", "adopt written policy on confidentiality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/d", some 8⟩, [⟨.duty, "district attorney", "adopt written policy on certified law students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e", some 9⟩, [], true⟩,
    ⟨⟨x40, "1/e/A", some 10⟩, [⟨.duty, "district attorney", "adopt written policy on DUII charging", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e/B", some 11⟩, [⟨.duty, "district attorney", "adopt written policy on controlled substance charging", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e/C", some 12⟩, [⟨.duty, "district attorney", "adopt written policy on property offense aggregation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e/D", some 13⟩, [⟨.duty, "district attorney", "adopt written policy on domestic violence charging", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e/E", some 14⟩, [⟨.duty, "district attorney", "adopt written policy on misdemeanor charging", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e/F", some 15⟩, [⟨.duty, "district attorney", "adopt written policy on mandatory minimums charging", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/f", some 16⟩, [⟨.duty, "district attorney", "adopt written policy on death penalty evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/g", some 17⟩, [⟨.duty, "district attorney", "adopt written policy on plea offers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/h", some 18⟩, [⟨.duty, "district attorney", "adopt written policy on civil compromise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/i", some 19⟩, [⟨.duty, "district attorney", "adopt written policy on diversion programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/j", some 20⟩, [⟨.duty, "district attorney", "adopt written policy on fines and fees requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/k", some 21⟩, [⟨.duty, "district attorney", "adopt written policy on early disposition eligibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/L", some 22⟩, [⟨.duty, "district attorney", "adopt written policy on treatment court eligibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/m", some 23⟩, [⟨.duty, "district attorney", "adopt written policy on pre-arrest diversion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/n", some 24⟩, [⟨.duty, "district attorney", "adopt written policy on collateral consequences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/o", some 25⟩, [⟨.duty, "district attorney", "adopt written policy on sentencing programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/p", some 26⟩, [⟨.duty, "district attorney", "adopt written policy on change of judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/q", some 27⟩, [⟨.duty, "district attorney", "adopt written policy on victim engagement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/r", some 28⟩, [⟨.duty, "district attorney", "adopt written policy on pretrial release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/s", some 29⟩, [⟨.duty, "district attorney", "adopt written policy on GEI dispositions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 30⟩, [⟨.duty, "district attorney", "make written policies available on website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 31⟩, [], true⟩,
    ⟨⟨x40, "3/a", some 32⟩, [⟨.duty, "district attorney", "review, revise and readopt policies", [], [], "every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 33⟩, [⟨.duty, "district attorney", "make revised policies available on website", [], [], "every five years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s8_710 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "court", "appoint practicing attorney as special district attorney", ["disqualification circumstances established"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order compensation paid by county", [], ["ORS 25.080 duties performed"], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order compensation paid by DAS", ["ORS 25.080 duties performed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_720 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.prohibition, "district attorney", "receive private fee for criminal services", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district attorney", "act as attorney in related civil action", [], [], "during pendency of prosecution", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_726 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.prohibition, "district attorney and deputies", "engage in private practice of law", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.permission, "district attorney and deputies", "engage in volunteer or pro bono legal work", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s8_730 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.prohibition, "district attorney", "allow partner to handle forbidden cases", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judicial officers", "prohibit unlawful partner practice in cases", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_760 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.power, "county governing body", "empower district attorney to appoint deputies", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county governing body", "fix deputy compensation from county funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_780 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.duty, "district attorney", "appoint deputies", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "deputy district attorney", "has qualifications and functions of district attorney", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_790 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.prohibition, "district attorney and deputies", "receive compensation except as provided by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_830 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.power, "county governing body", "pay additional amounts to compensate officers", ["state salaries not commensurate"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_850 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.duty, "each county", "provide office space, facilities and supplies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8_852 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.duty, "state", "pay monthly salaries under ORS 240.240 plan", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s8_100, c_s8_105, c_s8_110, c_s8_120, c_s8_125, c_s8_130, c_s8_150, c_s8_155, c_s8_160, c_s8_170, c_s8_185, c_s8_195, c_s8_225, c_s8_235, c_s8_245, c_s8_255, c_s8_270, c_s8_340, c_s8_350, c_s8_360, c_s8_415, c_s8_420, c_s8_435, c_s8_440, c_s8_445, c_s8_450, c_s8_455, c_s8_610, c_s8_620, c_s8_630, c_s8_640, c_s8_650, c_s8_660, c_s8_665, c_s8_670, c_s8_675, c_s8_680, c_s8_685, c_s8_690, c_s8_700, c_s8_705, c_s8_710, c_s8_720, c_s8_726, c_s8_730, c_s8_760, c_s8_780, c_s8_790, c_s8_830, c_s8_850, c_s8_852]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s8_100, c_s8_105, c_s8_110, c_s8_120, c_s8_125, c_s8_130, c_s8_150, c_s8_155, c_s8_160, c_s8_170, c_s8_185, c_s8_195, c_s8_225, c_s8_235, c_s8_245, c_s8_255, c_s8_270, c_s8_340, c_s8_350, c_s8_360, c_s8_415, c_s8_420, c_s8_435, c_s8_440, c_s8_445, c_s8_450, c_s8_455, c_s8_610, c_s8_620, c_s8_630, c_s8_640, c_s8_650, c_s8_660, c_s8_665, c_s8_670, c_s8_675, c_s8_680, c_s8_685, c_s8_690, c_s8_700, c_s8_705, c_s8_710, c_s8_720, c_s8_726, c_s8_730, c_s8_760, c_s8_780, c_s8_790, c_s8_830, c_s8_850, c_s8_852].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T8.N0
