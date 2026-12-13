import UsLaw.Kernel.Norm
import States.OR.Code.T438.S0

namespace States.OR.Rules.Code.T438.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T438.«s438.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T438.«s438.040»
noncomputable abbrev x2 : Sec := States.OR.Code.T438.«s438.060»
noncomputable abbrev x3 : Sec := States.OR.Code.T438.«s438.150»
noncomputable abbrev x4 : Sec := States.OR.Code.T438.«s438.160»
noncomputable abbrev x5 : Sec := States.OR.Code.T438.«s438.220»
noncomputable abbrev x6 : Sec := States.OR.Code.T438.«s438.310»
noncomputable abbrev x7 : Sec := States.OR.Code.T438.«s438.430»
noncomputable abbrev x8 : Sec := States.OR.Code.T438.«s438.435»
noncomputable abbrev x9 : Sec := States.OR.Code.T438.«s438.440»
noncomputable abbrev x10 : Sec := States.OR.Code.T438.«s438.450»
noncomputable abbrev x11 : Sec := States.OR.Code.T438.«s438.605»
noncomputable abbrev x12 : Sec := States.OR.Code.T438.«s438.610»
noncomputable abbrev x13 : Sec := States.OR.Code.T438.«s438.615»
noncomputable abbrev x14 : Sec := States.OR.Code.T438.«s438.620»
noncomputable abbrev x15 : Sec := States.OR.Code.T438.«s438.705»
noncomputable abbrev x16 : Sec := States.OR.Code.T438.«s438.710»
noncomputable abbrev x17 : Sec := States.OR.Code.T438.«s438.715»
noncomputable abbrev x18 : Sec := States.OR.Code.T438.«s438.720»
noncomputable abbrev x19 : Sec := States.OR.Code.T438.«s438.990»
noncomputable abbrev x20 : Sec := States.OR.Code.T438.«s438.994»

noncomputable def c_s438_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Authority", "Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Certificate", "clinical laboratory certificate under CLIA 1988", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Clinical laboratory", "facility performing human examinations for diagnosis/treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Custody chain", "handling of specimens supporting legal testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Dentist", "person licensed by Board of Dentistry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Health screen testing", "tests identifying health risks and referring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Operator", "person managing substances of abuse facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "Physician", "person licensed by Oregon Medical Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 8⟩, [⟨.definition, "Specimen", "materials derived from a human body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 9⟩, [⟨.definition, "Substances of abuse", "ethanol, cannabis and controlled substances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 10⟩, [⟨.definition, "Substances of abuse on-site screening facility", "location performing on-site screening tests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 11⟩, [⟨.definition, "Substances of abuse on-site screening test", "portable test meeting FDA/NHTSA requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s438_040 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "verify qualifications and issue certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "clinical laboratory", "operate in state without certificate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s438_060 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "clinical laboratory", "perform health screen testing without permit", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "employer", "contract with permitted third party", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s438_150 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1/a", some 1⟩, [⟨.permission, "clinical laboratory", "apply for health screen testing permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.power, "Oregon Health Authority", "issue health screen testing permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.duty, "Oregon Health Authority", "adopt rules administering section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 4⟩, [⟨.power, "Oregon Health Authority", "establish application procedures and fees by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 5⟩, [⟨.power, "Oregon Health Authority", "establish quality assurance practices by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 6⟩, [⟨.power, "Oregon Health Authority", "establish personnel qualifications by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 7⟩, [⟨.power, "Oregon Health Authority", "list allowable clinical laboratory tests by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/e", some 8⟩, [⟨.power, "Oregon Health Authority", "establish counseling and referral standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/f", some 9⟩, [⟨.power, "Oregon Health Authority", "establish reporting standards for testing locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 10⟩, [⟨.power, "Oregon Health Authority", "limit time laboratory remains in location", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s438_160 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Oregon Health Authority", "refuse, suspend or revoke certificate/permit", [], [], "", "", "subject to ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.other, "Oregon Health Authority", "ground: intentional false statements or misrepresentations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.other, "Oregon Health Authority", "ground: demonstrated incompetence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.other, "Oregon Health Authority", "ground: intentionally falsified report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.other, "Oregon Health Authority", "ground: specimen referral to uncertified laboratory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.other, "Oregon Health Authority", "ground: misrepresented scope of service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.other, "Oregon Health Authority", "ground: uncredited report of another laboratory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 6⟩, [⟨.other, "Oregon Health Authority", "ground: improper connection with uncertified laboratory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 7⟩, [⟨.other, "Oregon Health Authority", "ground: untimely analysis or reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9", some 8⟩, [⟨.other, "Oregon Health Authority", "ground: failure to permit entry/inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "10", some 9⟩, [⟨.other, "Oregon Health Authority", "ground: violation of ORS 438.010 to 438.450", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s438_220 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "chiropractic physician", "qualified as chiropractic college laboratory director", ["licensed and possesses special qualifications"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s438_310 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Oregon Health Authority", "require owner/director submit communicable disease findings", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "owner or director", "include patient name and physician info", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "communicable disease report", "not a diagnosis; no liability for breach", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s438_430 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "clinical laboratory", "examine specimens only on authorized request", [], ["otherwise provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "person", "report test results to unauthorized persons", [], ["patient representative or authorized practitioner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.procedure, "person", "report to patient unless information-blocking exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.procedure, "person", "report to authorized practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.duty, "clinical laboratory", "provide results in writing to patient", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s438_435 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "set on-site screening facility standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.permission, "operator", "use on-site screening tests", [], ["for diagnosis, prevention or treatment"], "", "", "", [], ""⟩,
        ⟨.duty, "entity using test", "pay yearly fee and file application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.procedure, "entity using test", "state entity details and contact individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x8, "2/b/A", some 4⟩, [⟨.procedure, "entity using test", "certify tests administered per FDA insert", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/B", some 5⟩, [⟨.procedure, "entity using test", "certify administration per manufacturer instructions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/C", some 6⟩, [⟨.procedure, "entity using test", "certify custody chain followed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/D", some 7⟩, [⟨.procedure, "entity using test", "certify operators trained by manufacturer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/E", some 8⟩, [⟨.procedure, "entity using test", "certify positive test confirmed before release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 9⟩, [⟨.power, "Oregon Health Authority", "set screening standards for correctional agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 10⟩, [⟨.duty, "entity using test", "conduct confirmatory test in certified laboratory", ["initial positive used for employment/benefit"], [], "", "", "", [], ""⟩,
        ⟨.power, "correctional facility", "hold adult in custody pending outcome", ["screening test or confirmation positive"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 11⟩, [⟨.duty, "person using out-of-state test", "prove test meets state standards", ["used for employment or benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 12⟩, [⟨.permission, "certified clinical laboratory", "perform substances of abuse on-site screening", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s438_440 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.appropriation, "Oregon Health Authority", "moneys credited to Public Health Account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s438_450 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Oregon Health Authority", "make rules carrying out provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s438_605 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.definition, "Accrediting authority", "interagency officials directing accreditation program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "Accrediting authority", "official accrediting authority for environmental program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.definition, "Authority", "Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.definition, "Environmental laboratory", "facility performing environmental sample testing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.definition, "Environmental testing", "laboratory analysis of regulated matter/contaminant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x11, "4/b", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s438_610 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "adopt environmental testing laboratory standards", ["in concurrence with accrediting authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "cooperate with EPA and other agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.other, "standards", "may address testing, records, disposal, practices", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s438_615 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "Oregon Health Authority", "establish environmental laboratory accreditation program", ["in concurrence with accrediting authority"], [], "", "", "", [], ""⟩,
        ⟨.other, "standards for accreditation", "may not exceed national program standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s438_620 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "establish and collect laboratory accreditation fee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "limit accreditation fee to program administrative cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "obtain approval of Administrative Services; report to committee", [], [], "prior to imposing fee", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "Oregon Health Authority", "deposit collected moneys in dedicated account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Health Authority", "continuously appropriates moneys to pay administrative costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s438_705 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.definition, "anatomical material", "body, cells, or body part of dead human", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.definition, "donor", "meaning given in ORS 97.953", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 3⟩, [⟨.definition, "nontransplant anatomical research recovery organization", "person recovering or distributing anatomical material for research", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x15, "3/b/A", some 5⟩, [⟨.definition, "nontransplant anatomical research recovery organization", "excludes hospital or other health care facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b/B", some 6⟩, [⟨.definition, "nontransplant anatomical research recovery organization", "excludes public corporation under ORS 353.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b/C", some 7⟩, [⟨.definition, "nontransplant anatomical research recovery organization", "excludes public or private higher education institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b/D", some 8⟩, [], true⟩,
    ⟨⟨x15, "3/b/D/i", some 9⟩, [⟨.definition, "nontransplant anatomical research recovery organization", "excludes certified clinical laboratory under common hospital ownership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b/D/ii", some 10⟩, [⟨.definition, "nontransplant anatomical research recovery organization", "excludes certified clinical laboratory under common hospital ownership", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s438_710 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.prohibition, "person", "act as nontransplant organization without authority license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "Oregon Health Authority", "adopt rules establishing license application and fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "limit license or renewal fee to $1,750", [], [], "", "maximum $1,750", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.effect, "license", "expires two years after issuance or renewal", [], [], "2 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.effect, "license required by section", "in addition to any other license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [⟨.duty, "Oregon Health Authority", "deposit fees into Health Authority Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Health Authority", "continuously appropriates deposited fees to authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s438_715 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "organization", "maintain record of each donor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "organization", "include donation purpose documentation in record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "organization", "include previous possessors' names and addresses in record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.duty, "organization", "include disposition documentation and recipients' information in record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.duty, "organization", "disclose whether all or part returned", ["returning anatomical material to relative or representative"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 5⟩, [⟨.duty, "organization", "dispose of unreturned material per human remains laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 6⟩, [⟨.duty, "organization", "provide notice regarding transportation and disposition cost coverage", ["accepting donation offer"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s438_720 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.power, "Oregon Health Authority", "adopt rules to implement sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "Oregon Health Authority", "inspect organization premises and records for compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.power, "Oregon Health Authority", "accept approved accrediting body accreditation instead of inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 5⟩, [⟨.duty, "accrediting body", "require organization documentation of recovery, handling, distribution", [], [], "", "", "to be approved", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 6⟩, [⟨.duty, "accrediting body", "require organization retain records for 10 years", [], [], "at least 10 years", "", "to be approved", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 7⟩, [], true⟩,
    ⟨⟨x18, "2/c/A", some 8⟩, [⟨.duty, "accrediting body", "conduct regular inspections regarding donor intake", [], [], "", "", "to be approved", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c/B", some 9⟩, [⟨.duty, "accrediting body", "conduct regular inspections regarding material handling and storage", [], [], "", "", "to be approved", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c/C", some 10⟩, [⟨.duty, "accrediting body", "conduct regular on-site inspections of organization facilities", [], [], "", "", "to be approved", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s438_990 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.penalty, "violator of ORS 438.040", "Class A misdemeanor; each day separate offense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s438_994 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.power, "Oregon Health Authority", "impose civil penalty up to $1,000 per violation", [], [], "", "not to exceed $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.power, "Oregon Health Authority", "suspend or revoke license for violation of ORS 438.715", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.duty, "Oregon Health Authority", "deposit penalties into Health Authority Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Health Authority", "continuously appropriates deposited penalties to authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s438_010, c_s438_040, c_s438_060, c_s438_150, c_s438_160, c_s438_220, c_s438_310, c_s438_430, c_s438_435, c_s438_440, c_s438_450, c_s438_605, c_s438_610, c_s438_615, c_s438_620, c_s438_705, c_s438_710, c_s438_715, c_s438_720, c_s438_990, c_s438_994]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s438_010, c_s438_040, c_s438_060, c_s438_150, c_s438_160, c_s438_220, c_s438_310, c_s438_430, c_s438_435, c_s438_440, c_s438_450, c_s438_605, c_s438_610, c_s438_615, c_s438_620, c_s438_705, c_s438_710, c_s438_715, c_s438_720, c_s438_990, c_s438_994].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T438.N0
