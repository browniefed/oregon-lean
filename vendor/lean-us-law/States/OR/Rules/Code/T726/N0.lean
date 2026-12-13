import UsLaw.Kernel.Norm
import States.OR.Code.T726.S0

namespace States.OR.Rules.Code.T726.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T726.«s726.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T726.«s726.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T726.«s726.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T726.«s726.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T726.«s726.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T726.«s726.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T726.«s726.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T726.«s726.075»
noncomputable abbrev x8 : Sec := States.OR.Code.T726.«s726.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T726.«s726.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T726.«s726.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T726.«s726.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T726.«s726.125»
noncomputable abbrev x13 : Sec := States.OR.Code.T726.«s726.130»
noncomputable abbrev x14 : Sec := States.OR.Code.T726.«s726.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T726.«s726.155»
noncomputable abbrev x16 : Sec := States.OR.Code.T726.«s726.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T726.«s726.180»
noncomputable abbrev x18 : Sec := States.OR.Code.T726.«s726.190»
noncomputable abbrev x19 : Sec := States.OR.Code.T726.«s726.250»
noncomputable abbrev x20 : Sec := States.OR.Code.T726.«s726.255»
noncomputable abbrev x21 : Sec := States.OR.Code.T726.«s726.260»
noncomputable abbrev x22 : Sec := States.OR.Code.T726.«s726.270»
noncomputable abbrev x23 : Sec := States.OR.Code.T726.«s726.280»
noncomputable abbrev x24 : Sec := States.OR.Code.T726.«s726.285»
noncomputable abbrev x25 : Sec := States.OR.Code.T726.«s726.290»
noncomputable abbrev x26 : Sec := States.OR.Code.T726.«s726.300»
noncomputable abbrev x27 : Sec := States.OR.Code.T726.«s726.310»
noncomputable abbrev x28 : Sec := States.OR.Code.T726.«s726.320»
noncomputable abbrev x29 : Sec := States.OR.Code.T726.«s726.330»
noncomputable abbrev x30 : Sec := States.OR.Code.T726.«s726.340»
noncomputable abbrev x31 : Sec := States.OR.Code.T726.«s726.350»
noncomputable abbrev x32 : Sec := States.OR.Code.T726.«s726.360»
noncomputable abbrev x33 : Sec := States.OR.Code.T726.«s726.370»
noncomputable abbrev x34 : Sec := States.OR.Code.T726.«s726.380»
noncomputable abbrev x35 : Sec := States.OR.Code.T726.«s726.390»
noncomputable abbrev x36 : Sec := States.OR.Code.T726.«s726.395»
noncomputable abbrev x37 : Sec := States.OR.Code.T726.«s726.400»
noncomputable abbrev x38 : Sec := States.OR.Code.T726.«s726.410»
noncomputable abbrev x39 : Sec := States.OR.Code.T726.«s726.420»
noncomputable abbrev x40 : Sec := States.OR.Code.T726.«s726.440»
noncomputable abbrev x41 : Sec := States.OR.Code.T726.«s726.450»
noncomputable abbrev x42 : Sec := States.OR.Code.T726.«s726.910»
noncomputable abbrev x43 : Sec := States.OR.Code.T726.«s726.990»

noncomputable def c_s726_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "pawnbroker", "person lending money over 10 percent interest", [], [], "", "", "pledge of personal property", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "pawnbroker", "person repurchasing personal property exceeding 10 percent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.definition, "pawnbroker", "warehouse operator lending over 10 percent interest", [], [], "", "", "goods or property pledged", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x0, "2/a/A", some 6⟩, [⟨.definition, "personal property", "tangible property including chattels and movables", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/B", some 7⟩, [⟨.definition, "personal property", "tangible property including non-registered pledges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/C", some 8⟩, [⟨.definition, "personal property", "tangible property including snowmobiles under ORS 801.490", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/D", some 9⟩, [⟨.definition, "personal property", "tangible property including trailers under 8,000 pounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/E", some 10⟩, [⟨.definition, "personal property", "tangible property including farming equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 11⟩, [], true⟩,
    ⟨⟨x0, "2/b/A", some 12⟩, [⟨.definition, "personal property", "excludes Department of Transportation registered pledges", [], ["snowmobile or specified trailer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b/B", some 13⟩, [⟨.definition, "personal property", "excludes choses in action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b/C", some 14⟩, [⟨.definition, "personal property", "excludes securities or printed debt evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b/D", some 15⟩, [⟨.definition, "personal property", "excludes intangible property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 16⟩, [⟨.definition, "pledge", "personal property deposited with pawnbroker in business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 17⟩, [⟨.definition, "pledgor", "person delivering pledge to pawnbroker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 18⟩, [⟨.definition, "pledge loan", "loan pawnbroker makes secured by pledge", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s726_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "Pawnbrokers Act", "short title and application to regulated persons", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "chapter", "does not limit money lending rights under law", ["person complies with applicable law"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "any person", "act as pawnbroker or advertise without license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.prohibition, "Director of DCBS", "issue license to entity or assumed name", [], ["requirements in subsections (1) to (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "applicant limited liability entity", "file required documents under chapter 63 or 67", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "applicant using assumed business name", "register name under ORS chapter 648", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "applicant corporation", "be in good standing or legally qualified", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s726_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "applicant for license", "submit written application prescribed by director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.duty, "applicant for license", "include name and addresses of individual applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.duty, "applicant for license", "include member names and addresses for partnership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.duty, "applicant for license", "include officer and director information for corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/d", some 5⟩, [⟨.duty, "applicant for license", "include county, city and street address of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/e", some 6⟩, [⟨.duty, "applicant for license", "include other information required by director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 7⟩, [⟨.duty, "applicant for license", "pay nonrefundable application fee of $500", [], [], "at time of application", "$500", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s726_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "applicant for license", "submit and maintain $25,000 bond or credit", [], [], "", "$25,000", "", [], ""⟩,
        ⟨.duty, "Attorney General", "approve form of bond or letter of credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.right, "aggrieved person", "maintain action on bond or letter of credit", ["judgment returned unsatisfied"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "furnish certified copy of bond or credit", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified copy of bond or credit", "prima facie evidence of execution and delivery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s726_075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "Director of DCBS", "grant license", ["named person insolvent or financially unsafe"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "Director of DCBS", "grant license", ["named person engaged in dishonest or illegal conduct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.prohibition, "Director of DCBS", "grant license", ["named person willfully violated financial acts"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.prohibition, "Director of DCBS", "grant license", ["named person convicted of crime of fraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.prohibition, "Director of DCBS", "grant license", ["named person not qualified by training or experience"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.prohibition, "Director of DCBS", "grant license", ["named person enjoined involving pawnbroker business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 6⟩, [⟨.prohibition, "Director of DCBS", "grant license", ["named person subject to director penalty or removal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 7⟩, [⟨.prohibition, "Director of DCBS", "grant license", ["named person subject to out-of-state order"], [], "within past five years", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s726_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Director of DCBS", "issue pawnbroker license", ["applicant complies", "fees paid", "bond filed"], ["warranted refusal under ORS 726.075"], "within 45 days after complete application", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Director of DCBS", "indorse Disapproved with date and advise applicant", ["application denied"], [], "immediately upon denial", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s726_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "Director", "prescribe form of pawnbroker license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "keep license conspicuously posted in business", [], [], "", "", "place of business", [], ""⟩,
        ⟨.prohibition, "pawnbroker", "transfer or assign license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.prohibition, "pawnbroker", "transact business under different name or place", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "issue multiple licenses to same pawnbroker", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "issue each license for distinct business place", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "pawnbroker", "give written notice and surrender license", ["changes business place within city"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "issue new license for new location", ["business place changed within city"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "pawnbroker", "change business place outside city under license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_125 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "pawnbroker", "pay annual license fee to Director", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Director", "charge and collect license fee by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "consider costs, other moneys, and emergency fund", [], [], "", "", "fee schedule setting", [], ""⟩,
        ⟨.procedure, "pawnbroker", "pay license fee upon approval or renewal", [], [], "by Dec 15 or rule date", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "pawnbroker", "pay actual cost of extra service", ["Director devotes extra attention"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s726_130 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "pawnbroker", "submit annual report to Director", [], [], "on or before January 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "pawnbroker", "report pledge loans and outstanding amounts at year start", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "pawnbroker", "report loans made and aggregate amount during year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "pawnbroker", "report loans canceled and aggregate amount during year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.duty, "pawnbroker", "report pledge loans and outstanding amounts at year close", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.duty, "pawnbroker", "report other information requested by Director", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s726_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.power, "Director", "revoke license for unpaid fees or violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.power, "Director", "revoke license for violation of chapter or rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.power, "Director", "revoke license for preexisting disqualifying fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 4⟩, [⟨.power, "Director", "suspend license without notice up to 30 days", [], [], "pending investigation; max 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 5⟩, [⟨.power, "Director", "revoke or suspend only specific license", [], ["grounds apply generally"], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "revoke or suspend all applicable licenses", ["grounds are of general application"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s726_155 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "licensee or applicant", "hearing opportunity under ORS chapter 183", ["refusal, revocation, or suspension proposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.procedure, "party", "seek judicial review under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s726_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Director", "reinstate suspended license or issue new license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "pay $25 fee for reinstatement or reissuance", [], [], "", "$25", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_180 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "license", "remains in force until surrendered, revoked, suspended", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revocation, suspension, or surrender", "does not impair preexisting lawful contract obligation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_190 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.permission, "pawnbroker", "surrender license by written notice to Director", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "surrender of license", "does not affect civil or criminal liability", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_250 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1/a", some 1⟩, [⟨.power, "Director", "investigate loans and examine books and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x19, "1/b/A", some 3⟩, [⟨.duty, "pawnbroker or suspected pawnbroker", "give department free access to premises and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x19, "1/b/B/i", some 5⟩, [⟨.power, "Director or employee", "compel attendance of witnesses under oath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/B/ii", some 6⟩, [⟨.power, "Director or employee", "require production of documents or records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 7⟩, [⟨.duty, "person examined", "pay actual cost of examination to Director", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "maintain action in court to recover costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 8⟩, [⟨.duty, "Director or employee", "examine pledge loans, records, and files", [], [], "", "", "at licensed location", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 9⟩, [⟨.duty, "licensed pawnbroker", "submit prescribed records to Director for examination", [], [], "", "", "at Director's office", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s726_255 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Director", "administer oaths, subpoena witnesses, and require documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "circuit court judge", "compel obedience to subpoena on application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.right, "subpoenaed witness", "receive fees and mileage under ORS 44.415", [], ["witness called by other parties"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.power, "Director", "cause depositions of witnesses to be taken", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s726_260 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Director", "administer and enforce this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "Director", "adopt rules and make rulings under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "Director", "submit copy of rule to each pawnbroker", [], [], "before adopting rule", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s726_270 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.prohibition, "pawnbroker", "transact business between 9pm and 7am", [], ["Saturday up to 10 p.m."], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.prohibition, "pawnbroker", "accept pledge from person under 18", [], [], "", "under 18", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.prohibition, "pawnbroker", "dispose of unredeemed pledge before expiration", [], ["forfeited under ORS 726.400"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s726_280 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "pawnbroker", "keep register of loan details in ink/electronic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x23, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x23, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x23, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x23, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x23, "2", some 9⟩, [⟨.duty, "pawnbroker", "make entries in English open to inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 10⟩, [⟨.duty, "pawnbroker", "maintain alphabetical file of pledgor obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 11⟩, [⟨.power, "Director", "prescribe form of other books and records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "preserve records for at least two years", [], [], "at least two years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s726_285 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "pawnbroker", "record transaction and pledgor identification details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "pawnbroker", "deliver record copies to local police agency", [], [], "within three days after transaction", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.permission, "pawnbroker", "keep and deliver firearms register electronically", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s726_290 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "pawnbroker", "require pledgor signature and address on record", [], [], "at time of making loan", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "record identification info if pledgor signs mark", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_300 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "pawnbroker", "deliver pawn ticket with specified details", [], [], "at time of making loan", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x26, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x26, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x26, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x26, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x26, "2", some 10⟩, [⟨.duty, "pawnbroker", "exercise reasonable care in safekeeping articles", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s726_310 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.right, "holder of pawn ticket", "redeem pledge associated with ticket", [], ["otherwise provided in chapter"], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "deliver pledge upon payment of principal and interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "pawnbroker", "return off-premises pledge within two business days", [], [], "within two business days", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s726_320 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "pawnbroker", "pack and forward pledge per mail instructions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "notify remitter of deficiency or send COD", ["mail remittance insufficient"], [], "", "", "", [], ""⟩,
        ⟨.effect, "pawnbroker liability", "ceases upon delivery to carrier", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_330 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.exemption, "pawnbroker", "delivering pledge without surrender of pawn ticket", [], ["ticket impounded or enjoined"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_340 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "pledgor", "notify pawnbroker in writing of lost ticket", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "treat lost ticket notice as stop against loan", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "pawnbroker", "require loss affidavit and charge fee up to $3", [], [], "", "max $3", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "permit redemption or issue new ticket", [], [], "within five days after notice", "", "", [], ""⟩,
        ⟨.exemption, "pawnbroker", "liability for permitting redemption or issuing ticket", [], ["prior written notice of adverse claim"], "", "", "", [], ""⟩,
        ⟨.effect, "pawnbroker legal liability", "unaffected if goods stolen or title defective", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_350 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "pawnbroker", "deliver pledge per original terms despite alteration", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "pawnbroker", "other liability to pledgor or holder", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_360 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "pawnbroker", "seize and retain spurious pawn ticket", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "deliver spurious ticket and explanation to Director", [], [], "immediately", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_370 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.exemption, "pawnbroker", "liability for refusing delivery pending adjudication", [], ["failure to verify lien on vehicles"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x33, "2", some 5⟩, [⟨.right, "pawnbroker", "require all known claimants to interplead", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 6⟩, [⟨.permission, "pawnbroker", "dispose of pledge if no action brought", [], [], "after 30 days from notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s726_380 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "pawnbroker", "exercise reasonable care including maintaining sufficient insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.permission, "pawnbroker", "store large items off-premises", ["written agreement", "licensed premises", "site complies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x34, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x34, "2/a/C", some 5⟩, [], true⟩,
    ⟨⟨x34, "2/b", some 6⟩, [⟨.prohibition, "pawnbroker", "have more than one off-premises location per business", [], [], "", "1 off-premises location", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 7⟩, [⟨.duty, "pawnbroker", "hold specified vehicle pledge in gated secured facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c/A", some 8⟩, [], true⟩,
    ⟨⟨x34, "2/c/B", some 9⟩, [], true⟩,
    ⟨⟨x34, "2/c/C", some 10⟩, [], true⟩,
    ⟨⟨x34, "2/c/D", some 11⟩, [], true⟩,
    ⟨⟨x34, "2/d", some 12⟩, [⟨.power, "Director", "define large items by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 13⟩, [⟨.effect, "pawnbroker", "has burden of proof to establish due care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 14⟩, [⟨.effect, "pawnbroker", "has first lien on pledge for loan and interest", [], ["goods stolen or prior lien exists"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s726_390 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1/a", some 1⟩, [⟨.prohibition, "pawnbroker", "charge interest exceeding three percent per month", [], ["paragraph (b)"], "", "3 percent per month", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.permission, "pawnbroker", "charge one month interest or $3 for first month", [], [], "", "$3", "", [], ""⟩,
        ⟨.prohibition, "pawnbroker", "compound interest or deduct interest in advance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [⟨.permission, "pawnbroker", "charge set-up fee of 10 percent", [], [], "", "min $2, max $250", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [⟨.permission, "pawnbroker", "charge storage fee up to seven percent", [], [], "", "max 7 percent; min $2, max $250", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 5⟩, [⟨.prohibition, "pawnbroker", "charge amount exceeding interest provided by law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s726_395 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.permission, "pawnbroker", "charge $5 fee for firearm placement", [], [], "", "$5", "", [], ""⟩,
        ⟨.permission, "pawnbroker", "charge $3 fee to renew firearm placement", [], [], "", "$3", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.permission, "pawnbroker", "charge fee imposed by government entity for firearm", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s726_400 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "pawnbroker", "make pledge loan for 60 days", [], ["longer loan period agreed and written"], "", "60 days", "", [], ""⟩,
        ⟨.right, "pledgor", "redeem pledge and repay loan", [], [], "before loan period expires", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "state loan expiration date on ticket", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.permission, "pledgor and pawnbroker", "renew pledge loan for 60+ days", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "renewal of original loan", "interest and fees or principal paid", [], [], "", "", "same pledge same day", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [], true⟩,
    ⟨⟨x37, "3/a", some 3⟩, [⟨.prohibition, "pawnbroker", "deem pledge forfeited before notice sent", [], ["pledge loan $500 or less"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/b", some 4⟩, [⟨.prohibition, "pawnbroker", "deem pledge forfeited before redemption opportunity", [], ["pledge loan $500 or less"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4/a", some 6⟩, [⟨.duty, "pawnbroker", "deliver written notice postpaid by regular mail", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4/b", some 7⟩, [⟨.permission, "pledgor", "agree in writing to electronic notice", [], [], "loan made or renewed", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5/a", some 9⟩, [⟨.effect, "delivery of notice", "occurs when mailed or sent electronically", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "bear postal costs for notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5/b", some 10⟩, [], true⟩,
    ⟨⟨x37, "5/b/A", some 11⟩, [⟨.duty, "pawnbroker", "keep copy and returned envelope", [], [], "at least two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5/b/B", some 12⟩, [⟨.duty, "pawnbroker", "keep electronic record of sent notice", [], [], "at least two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6", some 13⟩, [⟨.right, "pledgor", "30-day grace period to redeem or renew", [], [], "", "30 days", "", [], ""⟩,
        ⟨.effect, "renewal loan", "has no grace period after expiration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "7", some 14⟩, [⟨.effect, "pledge", "forfeited if not redeemed within period", [], [], "", "", "", [], ""⟩,
        ⟨.right, "pawnbroker", "acquires title and disposal rights in pledge", ["pledge forfeited"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s726_410 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.duty, "pawnbroker", "keep fully itemized indelible forfeiture record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "pawnbroker", "record number of pledge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "pawnbroker", "record name and address of pledgor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.duty, "pawnbroker", "record loan date or last payment date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 3⟩, [⟨.duty, "pawnbroker", "record date of mailing notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 4⟩, [⟨.duty, "pawnbroker", "record date of forfeiture", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s726_420 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.effect, "pledge loan", "void", ["excess interest, fees or charges charged"], [], "", "", "", [], ""⟩,
        ⟨.effect, "pawnbroker", "forfeits right to collect principal, interest, charges", ["excess interest, fees or charges charged"], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "return pledge free from lien upon order", ["excess interest, fees or charges charged"], [], "", "", "", [], ""⟩,
        ⟨.duty, "pawnbroker", "pay collected payments and fees to county", ["excess interest, fees or charges charged"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_440 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.power, "Director of DCBS", "issue cease and desist order", ["reason to believe violation occurred"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.power, "Director of DCBS", "issue order to file annual report", ["reason to believe annual report omitted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 3⟩, [⟨.power, "Director of DCBS", "issue order to correct filing", ["reason to believe false information filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/d", some 4⟩, [⟨.power, "Director of DCBS", "issue order to remedy bond failure", ["reason to believe bond not maintained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/a", some 6⟩, [⟨.duty, "Director of DCBS", "serve order on person named", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/b", some 7⟩, [⟨.effect, "order", "effective upon service on person named", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/c", some 8⟩, [⟨.procedure, "director", "ORS 183.413 to 183.470 apply to order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/d", some 9⟩, [⟨.prohibition, "person named", "obtain hearing on order", [], ["hearing requested in writing within 20 days"], "within 20 days after service", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/e", some 10⟩, [⟨.prohibition, "person not requesting hearing", "obtain judicial review of order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/f", some 11⟩, [⟨.power, "director", "vacate or modify issued order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "modified order", "effective upon service on person named", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 12⟩, [⟨.effect, "authority under section", "in addition to director's other authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s726_450 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.power, "city or county", "impose fee up to $1 per loan", [], ["renewal of pledge loan"], "", "up to $1", "", [], ""⟩,
        ⟨.permission, "pawnbroker", "charge pledgor only imposed city/county fee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s726_910 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.penalty, "violator", "forfeit civil penalty up to $2,500", [], [], "", "up to $2,500", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "receive civil penalty credited under ORS 705.145", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "revoke license of violator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.procedure, "State of Oregon", "recover civil penalty in court or ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.power, "court", "review penalty liability and reasonableness of amount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s726_990 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.penalty, "violator of chapter", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.prohibition, "licensing authority", "grant license to convict, spouse, or entity", [], [], "until two years after conviction", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s726_010, c_s726_020, c_s726_030, c_s726_040, c_s726_050, c_s726_060, c_s726_070, c_s726_075, c_s726_080, c_s726_090, c_s726_100, c_s726_110, c_s726_125, c_s726_130, c_s726_150, c_s726_155, c_s726_170, c_s726_180, c_s726_190, c_s726_250, c_s726_255, c_s726_260, c_s726_270, c_s726_280, c_s726_285, c_s726_290, c_s726_300, c_s726_310, c_s726_320, c_s726_330, c_s726_340, c_s726_350, c_s726_360, c_s726_370, c_s726_380, c_s726_390, c_s726_395, c_s726_400, c_s726_410, c_s726_420, c_s726_440, c_s726_450, c_s726_910, c_s726_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s726_010, c_s726_020, c_s726_030, c_s726_040, c_s726_050, c_s726_060, c_s726_070, c_s726_075, c_s726_080, c_s726_090, c_s726_100, c_s726_110, c_s726_125, c_s726_130, c_s726_150, c_s726_155, c_s726_170, c_s726_180, c_s726_190, c_s726_250, c_s726_255, c_s726_260, c_s726_270, c_s726_280, c_s726_285, c_s726_290, c_s726_300, c_s726_310, c_s726_320, c_s726_330, c_s726_340, c_s726_350, c_s726_360, c_s726_370, c_s726_380, c_s726_390, c_s726_395, c_s726_400, c_s726_410, c_s726_420, c_s726_440, c_s726_450, c_s726_910, c_s726_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T726.N0
