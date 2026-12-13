import UsLaw.Kernel.Norm
import States.OR.Code.T443.S0

namespace States.OR.Rules.Code.T443.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T443.«s443.825»
noncomputable abbrev x1 : Sec := States.OR.Code.T443.«s443.830»
noncomputable abbrev x2 : Sec := States.OR.Code.T443.«s443.835»
noncomputable abbrev x3 : Sec := States.OR.Code.T443.«s443.836»
noncomputable abbrev x4 : Sec := States.OR.Code.T443.«s443.850»
noncomputable abbrev x5 : Sec := States.OR.Code.T443.«s443.860»
noncomputable abbrev x6 : Sec := States.OR.Code.T443.«s443.861»
noncomputable abbrev x7 : Sec := States.OR.Code.T443.«s443.864»
noncomputable abbrev x8 : Sec := States.OR.Code.T443.«s443.867»
noncomputable abbrev x9 : Sec := States.OR.Code.T443.«s443.869»
noncomputable abbrev x10 : Sec := States.OR.Code.T443.«s443.875»
noncomputable abbrev x11 : Sec := States.OR.Code.T443.«s443.878»
noncomputable abbrev x12 : Sec := States.OR.Code.T443.«s443.880»
noncomputable abbrev x13 : Sec := States.OR.Code.T443.«s443.881»
noncomputable abbrev x14 : Sec := States.OR.Code.T443.«s443.886»
noncomputable abbrev x15 : Sec := States.OR.Code.T443.«s443.887»
noncomputable abbrev x16 : Sec := States.OR.Code.T443.«s443.889»
noncomputable abbrev x17 : Sec := States.OR.Code.T443.«s443.890»
noncomputable abbrev x18 : Sec := States.OR.Code.T443.«s443.895»
noncomputable abbrev x19 : Sec := States.OR.Code.T443.«s443.991»

noncomputable def c_s443_825 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.appropriation, "recipient", "deposit penalties in Quality Care Fund", ["physical disability home paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.appropriation, "recipient", "deposit in Long Term Care Ombudsman", ["mental illness or disability home"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s443_830 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], false⟩,
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.definition, "child", "under 18 receiving developmental services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.definition, "child", "18 to 22 receiving foster services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.definition, "department", "Department of Human Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a", some 5⟩, [⟨.definition, "developmental disability child foster home", "home caring for unrelated eligible child", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x1, "3/b/A", some 7⟩, [⟨.exemption, "boarding school", "not developmental disability child foster home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/B", some 8⟩, [⟨.exemption, "school district room and board", "not developmental disability child foster home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/C", some 9⟩, [⟨.exemption, "child-caring agency foster home", "not developmental disability child foster home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 10⟩, [⟨.definition, "developmental disability services", "meaning given in ORS 427.101", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 11⟩, [⟨.definition, "individual support plan team", "team developing annual written plan", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s443_835 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person", "operate child foster home without certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.right, "person", "apply for child foster home certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "Department of Human Services", "investigate applicant and home", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "determine issuance of certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.power, "Department of Human Services", "deny refuse or revoke certificate", [], [], "after notice and hearing", "", "", [], ""⟩,
        ⟨.right, "applicant", "appeal decision to Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.power, "Department of Human Services", "adopt rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s443_836 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.definition, "child", "resident receiving developmental disability services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x3, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x3, "1/a/C", some 4⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 5⟩, [⟨.definition, "developmental disability child foster home", "meaning given in ORS 443.830", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 6⟩, [⟨.definition, "developmental disability services", "meaning given in ORS 427.101", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 7⟩, [⟨.definition, "individual support plan team", "meaning given in ORS 443.830", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 8⟩, [⟨.prohibition, "child", "be attended by parent without approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 9⟩, [⟨.right, "child aged 18 to 26", "continue residing in foster home", ["approved by department"], [], "", "18 to 26 years", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 10⟩, [⟨.power, "Department of Human Services", "adopt rules for granting approvals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s443_850 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], false⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "hospice program", "coordinated palliative home and inpatient program", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "hospice program", "institution for ORS 146.100 purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "hospice services", "palliative items and services provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.definition, "interdisciplinary team", "coordinated hospice care team", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x4, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x4, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x4, "3/e", some 7⟩, [], true⟩,
    ⟨⟨x4, "3/f", some 8⟩, [], true⟩,
    ⟨⟨x4, "3/g", some 9⟩, [], true⟩,
    ⟨⟨x4, "3/h", some 10⟩, [], true⟩,
    ⟨⟨x4, "3/i", some 11⟩, [], true⟩,
    ⟨⟨x4, "3/j", some 12⟩, [], true⟩,
    ⟨⟨x4, "3/k", some 13⟩, [], true⟩,
    ⟨⟨x4, "4", some 14⟩, [⟨.definition, "patient-family unit", "individual with life-threatening disease and connections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 15⟩, [⟨.definition, "person", "individuals, organizations and groups of organizations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s443_860 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "person", "operate hospice program without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.power, "Oregon Health Authority", "adopt hospice rules with triennial inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.power, "Oregon Health Authority", "accept federal certification or accreditation", ["conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/A", some 4⟩, [⟨.duty, "certification or accreditation", "meet CMS hospice standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/B", some 5⟩, [⟨.duty, "hospice program", "invite authority to exit interview", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/C", some 6⟩, [⟨.duty, "hospice program", "provide copies of requested documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 7⟩, [⟨.effect, "hospice program license fee", "$1,140", [], [], "", "$1,140", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 8⟩, [⟨.power, "Oregon Health Authority", "prescribe application form and manner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "issue license to qualified applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 9⟩, [⟨.effect, "hospice license", "valid for one year; not transferable", [], [], "one year", "", "", [], ""⟩,
        ⟨.right, "licensee", "renew license upon fee and compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s443_861 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.appropriation, "Oregon Health Authority", "deposit hospice moneys into Public Health Account", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "use moneys for statutory hospice duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s443_864 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Oregon Health Authority", "suspend revoke or refuse hospice license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s443_867 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.exemption, "licensed hospice program", "in-home care agency license not required", [], [], "", "", "to provide palliative care", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s443_869 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Director of Oregon Health Authority", "impose civil penalty on hospice", [], [], "", "$1,000 daily up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.other, "director", "impose penalty for license violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.other, "director", "impose penalty for rule violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.other, "director", "impose penalty for specific order violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.other, "director", "impose penalty for ORS 443.860 violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.procedure, "Director of Oregon Health Authority", "impose civil penalty under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.appropriation, "State Treasury", "credit penalties to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s443_875 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "DHS or OHA", "notify facility immediately of abuse findings", [], [], "immediately upon substantiating abuse", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "facility", "provide written notice of abuse findings", [], [], "upon receipt of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "facility", "inquire on application about abuse findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [], false⟩,
    ⟨⟨x10, "4/a", some 4⟩, [⟨.definition, "abuse", "meaning given in ORS 430.735", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x10, "4/b/A", some 6⟩, [⟨.definition, "facility", "residential facility under ORS 443.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b/B", some 7⟩, [⟨.definition, "facility", "adult foster home under ORS 443.705", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s443_878 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.definition, "elderly person", "person 65 years of age older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.definition, "person with a disability", "meaning given in ORS 410.040", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.definition, "psychotropic medication", "meaning given in ORS 418.517", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.power, "Department of Human Services", "adopt psychotropic medication rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x11, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x11, "2/c", some 7⟩, [], true⟩,
    ⟨⟨x11, "3", some 8⟩, [⟨.exemption, "elderly or disabled in hospice", "section requirements do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 9⟩, [], true⟩,
    ⟨⟨x11, "4/a", some 10⟩, [⟨.duty, "primary or mental health provider", "review non-primary psychotropic prescription", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a/A", some 11⟩, [⟨.purpose, "department", "limit adverse side effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a/B", some 12⟩, [⟨.purpose, "department", "ensure lowest possible effective dosage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 13⟩, [⟨.duty, "prescribing health care practitioner", "notify primary provider of prescription", [], [], "within 24 hours of issuing", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/c", some 14⟩, [⟨.permission, "prescribing health care practitioner", "prescribe seven-day supply psychotropic medication", [], [], "", "7-day supply", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/d", some 15⟩, [], true⟩,
    ⟨⟨x11, "4/d/A", some 16⟩, [⟨.duty, "facility or home", "demonstrate person-centered assessment performed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/d/B", some 17⟩, [⟨.duty, "facility or home", "demonstrate best treatment course followed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 18⟩, [⟨.power, "Department of Human Services", "adopt other necessary rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s443_880 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "admission to residential facility", "creates no authority over resident's property", [], ["necessary for safety, management", "required here"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.prohibition, "facility owner, administrator, employee", "act as guardian, conservator, trustee, attorney-in-fact", [], ["relative within third degree consanguinity"], "", "", "", [], ""⟩,
        ⟨.exemption, "facility owner, administrator, employee", "act as representative payee for resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "residential facility", "provide for safekeeping of resident's property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.duty, "residential facility", "keep records of property received for safekeeping", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "residential facility", "hold resident funds and property in trust", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "residential facility", "furnish certified statement detailing funds and property", ["upon request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.definition, "residential facility", "domiciliary, long-term, foster, or registered facility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s443_881 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "owner, employee, administrator", "cause resident to deliver property through undue-influence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.definition, "undue influence", "substituting own will for resident's will", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s443_886 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "facility", "obtain memory care endorsement on license", ["intending care via endorsed memory community"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "Department of Human Services", "adopt rules ensuring quality memory care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x14, "3", some 5⟩, [⟨.power, "Department of Human Services", "adopt fee schedule for memory care endorsement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 6⟩, [⟨.duty, "Department of Human Services", "enforce memory care endorsement rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "allow endorsement retention only during compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 7⟩, [⟨.effect, "memory care endorsement", "suspendable or revocable like license or registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 8⟩, [], true⟩,
    ⟨⟨x14, "6/a", some 9⟩, [⟨.prohibition, "facility", "advertise Alzheimer's unit or memory care", [], ["obtained memory care endorsement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/b", some 10⟩, [⟨.prohibition, "facility", "market Alzheimer's unit or memory care", [], ["obtained memory care endorsement"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s443_887 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.definition, "Acuity-based staffing tool", "tool under ORS 443.432 or departmental rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.definition, "Endorsed memory care community", "locked or secured special care unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.definition, "Facility", "residential care facility under ORS 443.400", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s443_889 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "Department of Human Services", "adopt rules establishing tool requirements and frequency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "Department of Human Services", "adopt rules establishing tool design requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "Department of Human Services", "adopt rules for carrying out subsection (5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.duty, "Department of Human Services", "assess impact on facilities, residents, staff", [], [], "before finalizing rule changes", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [⟨.duty, "Department of Human Services", "assess facility staffing levels", [], [], "during survey, approval, renewal, or investigation", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x16, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x16, "3/c", some 8⟩, [], true⟩,
    ⟨⟨x16, "3/d", some 9⟩, [], true⟩,
    ⟨⟨x16, "4", some 10⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 11⟩, [⟨.duty, "Department of Human Services", "determine if acuity-based staffing tool meets requirements", [], [], "", "", "assessment under subsection (3)", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 12⟩, [⟨.duty, "Department of Human Services", "determine if staffing patterns recalculated at required frequency", [], [], "", "", "assessment under subsection (3)", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 13⟩, [⟨.duty, "Department of Human Services", "determine if consistently staffing to indicated levels", [], [], "", "", "assessment under subsection (3)", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 14⟩, [⟨.duty, "Department of Human Services", "determine if meeting scheduled and unscheduled needs", [], [], "", "", "assessment under subsection (3)", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 15⟩, [], true⟩,
    ⟨⟨x16, "5/a", some 16⟩, [⟨.duty, "Department of Human Services", "require facility to adopt department tool", ["facility not using staffing tool"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 17⟩, [], true⟩,
    ⟨⟨x16, "5/b/A", some 18⟩, [⟨.duty, "Department of Human Services", "place condition on facility's license", ["using tool but not meeting needs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b/B", some 19⟩, [⟨.duty, "Department of Human Services", "establish staffing levels in action plan", ["using tool but not meeting needs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b/C", some 20⟩, [⟨.power, "Department of Human Services", "impose fines, penalties or conditions", ["using tool but not meeting needs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b/D", some 21⟩, [⟨.duty, "Department of Human Services", "monitor facility for compliance for six months", ["using tool but not meeting needs"], [], "six months or until condition removed", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/c", some 22⟩, [], true⟩,
    ⟨⟨x16, "5/c/A", some 23⟩, [⟨.duty, "Department of Human Services", "assess whether facility meets scheduled, unscheduled needs", ["tool noncompliant or not timely reviewed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/c/B", some 24⟩, [⟨.power, "Department of Human Services", "impose fines, penalties or conditions", ["tool noncompliant or not timely reviewed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s443_890 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "Facility", "facility with endorsement under ORS 443.886", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.definition, "Independent family council", "group of residents, family, representatives meeting privately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.definition, "Resident", "individual residing in a facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.right, "resident", "organize and participate in resident groups", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 5⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 6⟩, [⟨.duty, "facility", "provide written notice of group rights", [], [], "at resident admission", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 7⟩, [⟨.duty, "facility", "provide information on existing independent family councils", [], [], "at resident admission", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 8⟩, [], true⟩,
    ⟨⟨x17, "4/a", some 9⟩, [⟨.duty, "facility", "provide entry space to display council information", ["independent family council formed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 10⟩, [⟨.duty, "facility", "provide space within facility for meetings", ["independent family council formed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c", some 11⟩, [⟨.duty, "facility", "make persons aware of upcoming council meetings", ["requested by council"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/d", some 12⟩, [⟨.prohibition, "staff and visitors", "attend council meetings without council invitation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "visitors", "comply with general facility visitor policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/e", some 13⟩, [⟨.duty, "facility", "designate staff person to respond to requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/f", some 14⟩, [⟨.duty, "facility", "respond in timely manner to council requests", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "facility", "not required to implement council requests", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility", "provide written rationale for decision upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 15⟩, [⟨.prohibition, "independent family council", "override rights of a resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 16⟩, [], true⟩,
    ⟨⟨x17, "6/a", some 17⟩, [⟨.prohibition, "facility", "discriminate or retaliate against resident regarding council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 18⟩, [⟨.prohibition, "facility", "willfully interfere with independent family council", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s443_895 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1/a", some 1⟩, [⟨.power, "owner of long-term care facility", "apply for essential community provider certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.procedure, "owner of long-term care facility", "apply after close of calendar year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.duty, "applicant", "submit application in form prescribed by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x18, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x18, "3", some 6⟩, [⟨.duty, "Department of Human Services", "act upon application", [], [], "within 15 days after complete filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 7⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 8⟩, [⟨.duty, "Department of Human Services", "certify facility as essential community provider", ["nursing, assisted, care facility", "50% Medicaid rate"], [], "", "50 percent or more", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 9⟩, [⟨.duty, "Department of Human Services", "certify adult foster home as provider", ["adult foster home", "60% Medicaid rate"], [], "", "60 percent or more", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 10⟩, [⟨.duty, "Department of Human Services", "send certification to applicant stating tax year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 11⟩, [⟨.effect, "certification", "valid for tax year beginning following July 1", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 12⟩, [⟨.definition, "long term care facility", "nursing, assisted living, residential care, foster home", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s443_991 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.penalty, "violator of ORS 443.015", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.penalty, "violator of ORS 443.400 to 443.455", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.power, "Department of Human Services", "commence action to enjoin facility operation", ["operating without license or after revocation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x19, "4", some 5⟩, [⟨.power, "Oregon Health Authority", "commence action to enjoin facility operation", ["operating without license or after revocation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/a", some 6⟩, [], true⟩,
    ⟨⟨x19, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x19, "5", some 8⟩, [⟨.penalty, "violator of ORS 443.725", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 9⟩, [⟨.penalty, "violator of ORS 443.755", "Class B misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "commence action to enjoin foster home", ["operating without license or after revocation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/a", some 10⟩, [], true⟩,
    ⟨⟨x19, "6/b", some 11⟩, [], true⟩,
    ⟨⟨x19, "7", some 12⟩, [⟨.penalty, "violator of ORS 443.881", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def all : List Coverage := [c_s443_825, c_s443_830, c_s443_835, c_s443_836, c_s443_850, c_s443_860, c_s443_861, c_s443_864, c_s443_867, c_s443_869, c_s443_875, c_s443_878, c_s443_880, c_s443_881, c_s443_886, c_s443_887, c_s443_889, c_s443_890, c_s443_895, c_s443_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s443_825, c_s443_830, c_s443_835, c_s443_836, c_s443_850, c_s443_860, c_s443_861, c_s443_864, c_s443_867, c_s443_869, c_s443_875, c_s443_878, c_s443_880, c_s443_881, c_s443_886, c_s443_887, c_s443_889, c_s443_890, c_s443_895, c_s443_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T443.N1
