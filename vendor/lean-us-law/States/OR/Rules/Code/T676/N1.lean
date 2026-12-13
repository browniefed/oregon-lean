import UsLaw.Kernel.Norm
import States.OR.Code.T676.S0

namespace States.OR.Rules.Code.T676.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T676.«s676.786»
noncomputable abbrev x1 : Sec := States.OR.Code.T676.«s676.789»
noncomputable abbrev x2 : Sec := States.OR.Code.T676.«s676.802»
noncomputable abbrev x3 : Sec := States.OR.Code.T676.«s676.806»
noncomputable abbrev x4 : Sec := States.OR.Code.T676.«s676.810»
noncomputable abbrev x5 : Sec := States.OR.Code.T676.«s676.815»
noncomputable abbrev x6 : Sec := States.OR.Code.T676.«s676.820»
noncomputable abbrev x7 : Sec := States.OR.Code.T676.«s676.825»
noncomputable abbrev x8 : Sec := States.OR.Code.T676.«s676.830»
noncomputable abbrev x9 : Sec := States.OR.Code.T676.«s676.850»
noncomputable abbrev x10 : Sec := States.OR.Code.T676.«s676.855»
noncomputable abbrev x11 : Sec := States.OR.Code.T676.«s676.860»
noncomputable abbrev x12 : Sec := States.OR.Code.T676.«s676.863»
noncomputable abbrev x13 : Sec := States.OR.Code.T676.«s676.866»
noncomputable abbrev x14 : Sec := States.OR.Code.T676.«s676.870»
noncomputable abbrev x15 : Sec := States.OR.Code.T676.«s676.875»
noncomputable abbrev x16 : Sec := States.OR.Code.T676.«s676.880»
noncomputable abbrev x17 : Sec := States.OR.Code.T676.«s676.885»
noncomputable abbrev x18 : Sec := States.OR.Code.T676.«s676.890»
noncomputable abbrev x19 : Sec := States.OR.Code.T676.«s676.990»
noncomputable abbrev x20 : Sec := States.OR.Code.T676.«s676.992»

noncomputable def c_s676_786 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Health Licensing Office", "adopt rules with board advice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s676_789 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "ORS 676.750 to 676.789", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s676_802 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.definition, "Applied behavior analysis", "environmental modifications to improve human social behavior", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.definition, "Applied behavior analysis", "does not mean specified psychological treatments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.definition, "Licensed health care professional", "individual whose scope includes applied behavior analysis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x2, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x2, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x2, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x2, "2/e", some 8⟩, [], true⟩,
    ⟨⟨x2, "2/f", some 9⟩, [], true⟩,
    ⟨⟨x2, "2/g", some 10⟩, [], true⟩,
    ⟨⟨x2, "2/h", some 11⟩, [], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s676_806 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "Behavior Analysis Regulatory Board", "created within Health Licensing Office", [], [], "", "9 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint four licensed behavior analysis members", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "Governor", "appoint one psychiatrist with autism experience", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "Governor", "appoint one psychologist with autism experience", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "Governor", "appoint one developmental pediatrician with experience", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "Governor", "appoint one public member without interest", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.duty, "Governor", "appoint one autism patient family member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 7⟩, [⟨.prohibition, "Governor", "appoint more than one insurer employee", [], [], "", "maximum 1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [⟨.procedure, "Senate", "confirm appointments under ORS 171.562, 171.565", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 9⟩, [⟨.effect, "board member", "term is four years", [], [], "", "4 years; pleasure of Governor", "", [], ""⟩,
        ⟨.procedure, "Governor", "appoint successor before term expiration", [], [], "term begins November 1", "", "", [], ""⟩,
        ⟨.right, "board member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Governor", "appoint immediately for unexpired term vacancies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 10⟩, [⟨.right, "board member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 11⟩, [⟨.power, "board", "select chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 12⟩, [⟨.effect, "majority of members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 13⟩, [⟨.duty, "board", "meet at least once every year", [], [], "at least annually", "", "", [], ""⟩,
        ⟨.power, "board", "meet at call of chair or majority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s676_810 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "Behavior Analysis Regulatory Board", "adopt licensing criteria for behavior analysts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "Behavior Analysis Regulatory Board", "adopt licensing criteria for assistant analysts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 4⟩, [⟨.duty, "Behavior Analysis Regulatory Board", "require criminal records check and fingerprinting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x4, "2/b/A", some 6⟩, [⟨.permission, "Behavior Analysis Regulatory Board", "require Behavior Analyst Certification Board certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/B", some 7⟩, [⟨.permission, "Behavior Analysis Regulatory Board", "require compliance with 2013 declaration requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 8⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 9⟩, [⟨.duty, "Behavior Analysis Regulatory Board", "require criminal records check and fingerprinting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 10⟩, [], true⟩,
    ⟨⟨x4, "3/b/A", some 11⟩, [⟨.permission, "Behavior Analysis Regulatory Board", "require assistant behavior analyst certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b/B", some 12⟩, [⟨.permission, "Behavior Analysis Regulatory Board", "require supervision by licensed behavior analyst", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 13⟩, [⟨.duty, "Behavior Analysis Regulatory Board", "adopt rules establishing professional method guidelines", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s676_815 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "establish registration criteria for interventionists", [], [], "", "", "by rule", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "applicant", "have high school diploma or equivalent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "applicant", "be at least 18 years old", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "applicant", "complete fingerprint criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.duty, "applicant", "complete 40 hours approved ABA training", [], [], "", "40 hours", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [⟨.duty, "applicant", "receive ongoing training and supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 6⟩, [⟨.duty, "Health Licensing Office", "adopt rules establishing professional method guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 7⟩, [⟨.duty, "Health Licensing Office", "adopt rules establishing provisional registration process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 8⟩, [⟨.duty, "Health Licensing Office", "issue provisional registration to eligible applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 9⟩, [⟨.duty, "Health Licensing Office", "issue provisional registration within five days", [], [], "within 5 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 10⟩, [⟨.effect, "provisional registration", "expires upon issuance or denial of registration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s676_820 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "licensed or registered individual", "practice applied behavior analysis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "unlicensed or unregistered individual", "use specified behavior analyst titles", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s676_825 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Health Licensing Office", "impose discipline listed in ORS 676.612", [], [], "", "", "contested cases under ORS 183", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s676_830 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "health benefit plan", "establish ABA provider credentialing requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s676_850 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "board", "State Board of Speech-Language and Audiology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "board", "State Board of Chiropractic Examiners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.definition, "board", "State Board of Licensed Social Workers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.definition, "board", "Oregon Board of Licensed Counselors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/e", some 5⟩, [⟨.definition, "board", "Oregon Board of Dentistry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/f", some 6⟩, [⟨.definition, "board", "Board of Licensed Dietitians", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/g", some 7⟩, [⟨.definition, "board", "State Board of Massage Therapists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/h", some 8⟩, [⟨.definition, "board", "Oregon Board of Naturopathic Medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/i", some 9⟩, [⟨.definition, "board", "Oregon State Board of Nursing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/j", some 10⟩, [⟨.definition, "board", "Long Term Care Administrators Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/k", some 11⟩, [⟨.definition, "board", "Oregon Board of Optometry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/L", some 12⟩, [⟨.definition, "board", "State Board of Pharmacy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/m", some 13⟩, [⟨.definition, "board", "Oregon Medical Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/n", some 14⟩, [⟨.definition, "board", "Occupational Therapy Licensing Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/o", some 15⟩, [⟨.definition, "board", "Oregon Board of Physical Therapy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/p", some 16⟩, [⟨.definition, "board", "Oregon Board of Psychology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/q", some 17⟩, [⟨.definition, "board", "Board of Medical Imaging", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/r", some 18⟩, [⟨.definition, "board", "State Board of Direct Entry Midwifery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/s", some 19⟩, [⟨.definition, "board", "State Board of Denture Technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/t", some 20⟩, [⟨.definition, "board", "Respiratory and Polysomnographic Licensing Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/u", some 21⟩, [⟨.definition, "board", "Home Care Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/v", some 22⟩, [⟨.definition, "board", "Oregon Health Authority licensing EMS providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/w", some 23⟩, [⟨.definition, "board", "Health Licensing Office licensing lactation consultants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 25⟩, [⟨.duty, "board", "require cultural competency continuing education", [], [], "", "", "by rule", [], ""⟩,
        ⟨.effect, "cultural competency continuing education", "condition of license renewal alternate cycles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 26⟩, [⟨.permission, "authorized professional", "take cultural competency courses additionally or instead", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 27⟩, [⟨.duty, "board", "consider course availability when setting credits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 28⟩, [⟨.power, "board", "encourage approved cultural competency continuing education", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board", "require completion of authority-approved continuing education", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "accept continuing education meeting authority skills requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 29⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 30⟩, [⟨.exemption, "retired nonpracticing authorized professional", "subsection (2) requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 31⟩, [⟨.exemption, "authorized professional not practicing in state", "subsection (2) requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 32⟩, [⟨.exemption, "resident authorized professional not practicing anywhere", "subsection (2) requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s676_855 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "public university or community college", "require campus health workers' cultural competency", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s676_860 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x11, "1/a/A", some 2⟩, [⟨.definition, "board", "Occupational Therapy Licensing Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a/B", some 3⟩, [⟨.definition, "board", "Oregon Board of Naturopathic Medicine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a/C", some 4⟩, [⟨.definition, "board", "Oregon Medical Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a/D", some 5⟩, [⟨.definition, "board", "Oregon State Board of Nursing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a/E", some 6⟩, [⟨.definition, "board", "Oregon Board of Physical Therapy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a/F", some 7⟩, [⟨.definition, "board", "State Board of Chiropractic Examiners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 8⟩, [], true⟩,
    ⟨⟨x11, "1/b/A", some 9⟩, [⟨.definition, "licensee", "occupational therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/B", some 10⟩, [⟨.definition, "licensee", "certified registered nurse anesthetist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/C", some 11⟩, [⟨.definition, "licensee", "chiropractic physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/D", some 12⟩, [⟨.definition, "licensee", "clinical nurse specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/E", some 13⟩, [⟨.definition, "licensee", "naturopathic physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/F", some 14⟩, [⟨.definition, "licensee", "nurse practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/G", some 15⟩, [⟨.definition, "licensee", "physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/H", some 16⟩, [⟨.definition, "licensee", "physician associate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/I", some 17⟩, [⟨.definition, "licensee", "physical therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/J", some 18⟩, [⟨.definition, "licensee", "physical therapist assistant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 19⟩, [⟨.duty, "board", "require licensees report suicide continuing education", [], [], "upon reauthorization", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 20⟩, [⟨.duty, "licensee", "report suicide continuing education to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 22⟩, [], true⟩,
    ⟨⟨x11, "4/a/A", some 23⟩, [⟨.duty, "board", "document number completing suicide continuing education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a/B", some 24⟩, [⟨.duty, "board", "document percentage completing suicide continuing education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a/C", some 25⟩, [⟨.duty, "board", "document counties where completing licensees practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a/D", some 26⟩, [⟨.duty, "board", "document contact info for willing licensees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 27⟩, [⟨.duty, "board", "remove personally identifiable information from data", [], ["willing licensees"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/c", some 28⟩, [⟨.power, "board", "require licensees submit completion documentation", [], [], "", "", "by rule", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 29⟩, [⟨.duty, "board", "report documented data to authority", [], [], "biennially by March 1 even years", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 30⟩, [⟨.duty, "Oregon Health Authority", "report suicide education data to legislature", [], [], "biennially by August 1 even years", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 31⟩, [⟨.power, "Oregon Health Authority", "use data to develop opportunities and improvements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s676_863 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "develop suicide continuing education list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.duty, "Oregon Health Authority", "consider programs recommended by advocacy organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.duty, "Oregon Health Authority", "consult higher education institutions and experts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s676_866 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/a/A", some 2⟩, [⟨.definition, "board", "Oregon Board of Psychology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/B", some 3⟩, [⟨.definition, "board", "Board of Licensed Counselors and Therapists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/C", some 4⟩, [⟨.definition, "board", "State Board of Licensed Social Workers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/D", some 5⟩, [⟨.definition, "board", "Teacher Standards and Practices Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/E", some 6⟩, [⟨.definition, "board", "Traditional Health Workers Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 7⟩, [], true⟩,
    ⟨⟨x13, "1/b/A", some 8⟩, [⟨.definition, "licensee", "clinical social worker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/B", some 9⟩, [⟨.definition, "licensee", "regulated social worker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/C", some 10⟩, [⟨.definition, "licensee", "licensed marriage and family therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/D", some 11⟩, [⟨.definition, "licensee", "licensed psychologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/E", some 12⟩, [⟨.definition, "licensee", "licensed professional counselor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/F", some 13⟩, [⟨.definition, "licensee", "school counselor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G", some 14⟩, [], true⟩,
    ⟨⟨x13, "1/b/G/i", some 15⟩, [⟨.definition, "licensee", "qualified mental health associate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/ii", some 16⟩, [⟨.definition, "licensee", "qualified mental health professional", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/iii", some 17⟩, [⟨.definition, "licensee", "certified alcohol and drug counselor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/iv", some 18⟩, [⟨.definition, "licensee", "prevention specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/v", some 19⟩, [⟨.definition, "licensee", "problem gambling treatment provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/vi", some 20⟩, [⟨.definition, "licensee", "recovery mentor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/vii", some 21⟩, [⟨.definition, "licensee", "community health worker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/viii", some 22⟩, [⟨.definition, "licensee", "personal health navigator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/ix", some 23⟩, [⟨.definition, "licensee", "personal support specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/x", some 24⟩, [⟨.definition, "licensee", "peer wellness specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/xi", some 25⟩, [⟨.definition, "licensee", "doula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/xii", some 26⟩, [⟨.definition, "licensee", "family support specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/xiii", some 27⟩, [⟨.definition, "licensee", "youth support specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/G/xiv", some 28⟩, [⟨.definition, "licensee", "peer support specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 30⟩, [⟨.duty, "authority and board", "require licensees complete suicide continuing education", [], [], "", "2 or 3 hours", "", [], ""⟩,
        ⟨.duty, "authority and board", "align suicide continuing education with renewal timelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 31⟩, [⟨.duty, "authority and board", "approve relevant continuing education opportunities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "encourage opportunities recommended by authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 32⟩, [⟨.duty, "licensee", "report suicide continuing education to board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "report suicide continuing education to authority", ["listed in subsection (1)(b)(G)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/a", some 34⟩, [⟨.duty, "authority and board", "document completion of suicide continuing education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 35⟩, [⟨.duty, "board", "require documentation submission by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/c", some 36⟩, [⟨.duty, "Oregon Health Authority", "require documentation submission by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 37⟩, [], false⟩,
    ⟨⟨x13, "5/a", some 38⟩, [⟨.power, "authority and board", "adopt rules identifying training for exemption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5/b", some 39⟩, [⟨.power, "authority and board", "adopt rules allowing concurrent continuing education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 40⟩, [⟨.duty, "board", "report documentation and implementation to authority", [], [], "biennially by March 1 odd years", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 41⟩, [⟨.duty, "Oregon Health Authority", "report suicide education data to legislature", [], [], "biennially by August 1 odd years", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "remove personally identifiable information from report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 42⟩, [⟨.power, "Oregon Health Authority", "use collected information to facilitate improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9/a", some 44⟩, [⟨.power, "authority and board", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9/b", some 45⟩, [⟨.power, "Oregon Health Authority", "adopt rules defining and regulating professions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 30, some 31, some 32, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 44, some 45]⟩

noncomputable def c_s676_870 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.definition, "health care facility", "hospital or ambulatory surgical center", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "health care facility", "hospital or ambulatory surgical center", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.definition, "rural or medically underserved community", "area 10+ miles from 40k center", [], [], "", "10+ miles from 40,000+", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.definition, "surgical technology", "intraoperative surgical patient care tasks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x14, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x14, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x14, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x14, "3/d/A", some 7⟩, [], true⟩,
    ⟨⟨x14, "3/d/B", some 8⟩, [], true⟩,
    ⟨⟨x14, "3/d/C", some 9⟩, [], true⟩,
    ⟨⟨x14, "3/d/D", some 10⟩, [], true⟩,
    ⟨⟨x14, "3/d/E", some 11⟩, [], true⟩,
    ⟨⟨x14, "3/d/F", some 12⟩, [], true⟩,
    ⟨⟨x14, "3/d/G", some 13⟩, [], true⟩,
    ⟨⟨x14, "3/d/H", some 14⟩, [], true⟩,
    ⟨⟨x14, "3/d/I", some 15⟩, [], true⟩,
    ⟨⟨x14, "3/d/J", some 16⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s676_875 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.prohibition, "health care facility", "allow uncredentialed person practice surgical technology", [], ["person provides required documentation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a/A", some 2⟩, [⟨.procedure, "surgical technology practitioner", "complete accredited educational program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x15, "1/a/B/i", some 4⟩, [⟨.procedure, "surgical technology practitioner", "hold approved surgical technologist certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a/B/ii", some 5⟩, [⟨.procedure, "surgical technology practitioner", "hold approved subspecialty surgical certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 6⟩, [⟨.procedure, "surgical technology practitioner", "complete approved registered apprenticeship program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b/A", some 7⟩, [⟨.effect, "apprenticeship program", "approved under ORS 660.002 to 660.210", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b/B", some 8⟩, [⟨.effect, "apprenticeship program", "requires NCCT certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b/C", some 9⟩, [⟨.effect, "apprenticeship program", "includes sufficient educational component", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b/D", some 10⟩, [⟨.effect, "apprenticeship program", "awards NCCA accredited certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b/E", some 11⟩, [⟨.effect, "apprenticeship program", "approved by authority by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c/A", some 13⟩, [⟨.procedure, "surgical technology practitioner", "complete military or USPHS training program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c/B", some 14⟩, [⟨.duty, "surgical technology practitioner", "complete 16 hours approved continuing education", [], [], "every two years", "16 hours", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d/A", some 16⟩, [⟨.procedure, "surgical technology practitioner", "practiced surgical technology two of three years", [], [], "two years before 2017-01-01", "2 of 3 years", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d/A/i", some 17⟩, [⟨.procedure, "surgical technology practitioner", "practiced in Oregon or state facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d/A/ii", some 18⟩, [⟨.procedure, "surgical technology practitioner", "practiced as federal agency employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d/B", some 19⟩, [⟨.duty, "surgical technology practitioner", "complete 16 hours approved continuing education", [], [], "every two years", "16 hours", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 20⟩, [⟨.permission, "health care facility", "allow uncertified graduate perform surgical technology", [], [], "for 12 months after graduation", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 21⟩, [⟨.permission, "health care facility", "allow uncertified apprentice perform surgical technology", ["directly supervised enrolled apprentice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 22⟩, [⟨.effect, "apprentice", "actively enrolled in registered apprenticeship program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 23⟩, [⟨.duty, "health care facility", "provide apprentice adequate direct supervision at all times", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s676_880 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.exemption, "health care facility", "ORS 676.875 does not apply", ["licensed practitioner acting within scope"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s676_885 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.permission, "health care facility", "allow enrolled student practice surgical technology", [], [], "", "", "rural or underserved community", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.exemption, "enrolled student", "ORS 676.875 does not apply", [], [], "three years from practice start", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s676_890 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "Oregon Health Authority", "adopt rules and penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s676_990 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.penalty, "violator of ORS 676.110 to 676.130", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s676_992 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Health Licensing Office", "impose civil penalty up to $5000", [], ["subsection (3)"], "", "$5,000 max", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x20, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x20, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x20, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x20, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x20, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x20, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x20, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x20, "1/L", some 12⟩, [], true⟩,
    ⟨⟨x20, "1/m", some 13⟩, [], true⟩,
    ⟨⟨x20, "1/n", some 14⟩, [], true⟩,
    ⟨⟨x20, "1/o", some 15⟩, [], true⟩,
    ⟨⟨x20, "1/p", some 16⟩, [], true⟩,
    ⟨⟨x20, "1/q", some 17⟩, [], true⟩,
    ⟨⟨x20, "1/r", some 18⟩, [], true⟩,
    ⟨⟨x20, "1/s", some 19⟩, [], true⟩,
    ⟨⟨x20, "1/t", some 20⟩, [], true⟩,
    ⟨⟨x20, "2", some 21⟩, [⟨.power, "Health Licensing Office", "take proper disciplinary action; assess costs", [], [], "", "$5,000 max", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 22⟩, [⟨.effect, "subsection (1)", "does not limit penalty under ORS 694.042", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 23⟩, [], true⟩,
    ⟨⟨x20, "4/a", some 24⟩, [⟨.duty, "office", "consider threat to public health or safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b", some 25⟩, [⟨.duty, "office", "consider prior violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/c", some 26⟩, [⟨.duty, "office", "consider history of steps to correct violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/d", some 27⟩, [⟨.duty, "office", "consider aggravating or mitigating factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 28⟩, [⟨.procedure, "office", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 29⟩, [⟨.appropriation, "Health Licensing Office Account", "penalties continuously appropriated to office", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def all : List Coverage := [c_s676_786, c_s676_789, c_s676_802, c_s676_806, c_s676_810, c_s676_815, c_s676_820, c_s676_825, c_s676_830, c_s676_850, c_s676_855, c_s676_860, c_s676_863, c_s676_866, c_s676_870, c_s676_875, c_s676_880, c_s676_885, c_s676_890, c_s676_990, c_s676_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s676_786, c_s676_789, c_s676_802, c_s676_806, c_s676_810, c_s676_815, c_s676_820, c_s676_825, c_s676_830, c_s676_850, c_s676_855, c_s676_860, c_s676_863, c_s676_866, c_s676_870, c_s676_875, c_s676_880, c_s676_885, c_s676_890, c_s676_990, c_s676_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T676.N1
