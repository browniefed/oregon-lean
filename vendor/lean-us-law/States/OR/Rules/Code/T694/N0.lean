import UsLaw.Kernel.Norm
import States.OR.Code.T694.S0

namespace States.OR.Rules.Code.T694.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T694.«s694.015»
noncomputable abbrev x1 : Sec := States.OR.Code.T694.«s694.025»
noncomputable abbrev x2 : Sec := States.OR.Code.T694.«s694.032»
noncomputable abbrev x3 : Sec := States.OR.Code.T694.«s694.036»
noncomputable abbrev x4 : Sec := States.OR.Code.T694.«s694.042»
noncomputable abbrev x5 : Sec := States.OR.Code.T694.«s694.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T694.«s694.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T694.«s694.085»
noncomputable abbrev x8 : Sec := States.OR.Code.T694.«s694.115»
noncomputable abbrev x9 : Sec := States.OR.Code.T694.«s694.142»
noncomputable abbrev x10 : Sec := States.OR.Code.T694.«s694.147»
noncomputable abbrev x11 : Sec := States.OR.Code.T694.«s694.155»
noncomputable abbrev x12 : Sec := States.OR.Code.T694.«s694.165»
noncomputable abbrev x13 : Sec := States.OR.Code.T694.«s694.170»
noncomputable abbrev x14 : Sec := States.OR.Code.T694.«s694.991»

noncomputable def c_s694_015 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Dealing in hearing aids", "sale rental or ordering with hearing evaluation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.definition, "Hearing aid", "prosthetic device aiding or improving hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/b/A", some 4⟩, [⟨.definition, "Hearing aid", "excludes surgically implanted or inserted device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b/B", some 5⟩, [⟨.definition, "Hearing aid", "excludes over-the-counter hearing aid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 6⟩, [⟨.definition, "Over-the-counter hearing aid", "meaning given in 21 CFR 800.30", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s694_025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "person", "deal in hearing aids without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.exemption, "licensed audiologist", "ORS 694.015 to 694.170 inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.exemption, "licensed physician", "ORS 694.015 to 694.170 inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.exemption, "seller of over-the-counter hearing aid", "ORS 694.015 to 694.170 inapplicable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s694_032 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person", "offer or sell hearing aid by mail", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "person offering or selling", "include availability of fitting in state", [], [], "prior to sale; s:in this state", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.exemption, "person advertising or delivering", "direct mail prohibition inapplicable", ["fitting and sale completed in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.exemption, "seller of OTC hearing aid", "direct mail prohibition inapplicable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s694_036 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "person dealing in hearing aids", "deliver written signed statement to purchaser", [], [], "prior to consummating sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "person dealing in hearing aids", "include purchaser name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "person dealing in hearing aids", "include date of sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "person dealing in hearing aids", "include make serial and model numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "person dealing in hearing aids", "include seller address or principal place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "person dealing in hearing aids", "state whether aid is used or reconditioned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.duty, "person dealing in hearing aids", "include hearing aid specialist license number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [⟨.duty, "person dealing in hearing aids", "include guarantee or warranty terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h", some 8⟩, [⟨.duty, "person dealing in hearing aids", "include office address and complaint procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/i", some 9⟩, [⟨.duty, "person dealing in hearing aids", "include bordered advisory statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/j", some 10⟩, [⟨.duty, "person dealing in hearing aids", "obtain prospective purchaser signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 11⟩, [⟨.duty, "person selling hearing aid", "keep duplicate statement for seven years", [], [], "7 years", "", "", [], ""⟩,
        ⟨.duty, "person selling hearing aid", "make duplicate statement available to office", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s694_042 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.right, "purchaser of hearing aid", "rescind transaction", ["physician advises against aid in writing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.right, "purchaser of hearing aid", "rescind transaction", ["seller violates practice or statement rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.right, "purchaser of hearing aid", "rescind transaction", ["instrument fitting fails industry standards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.right, "purchaser of hearing aid", "rescind transaction", ["licensee fails standard affecting transaction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 5⟩, [⟨.procedure, "purchaser of hearing aid", "return product and give notice", ["rescinding for other than seller breach"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 6⟩, [⟨.procedure, "purchaser of hearing aid", "return product with certified mail notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 7⟩, [⟨.procedure, "purchaser of hearing aid", "return product with notice to representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 8⟩, [⟨.duty, "purchaser of hearing aid", "state transaction canceled pursuant to section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 9⟩, [⟨.procedure, "purchaser of hearing aid", "postmark notice within 30 days", [], [], "within 30 days of delivery", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 10⟩, [⟨.procedure, "purchaser of hearing aid", "postmark notice within written extended period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 11⟩, [⟨.duty, "seller of hearing aid", "issue refund within 10 days", [], [], "within 10 days after cancellation", "", "", [], ""⟩,
        ⟨.permission, "hearing aid specialist", "retain portion of price per rule", [], [], "during 30-day rescission period", "", "", [], ""⟩,
        ⟨.duty, "seller of hearing aid", "return all traded-in goods promptly", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "purchaser of hearing aid", "no additional liability for cancellation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s694_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "applicant for licensure", "pay applicable fees under ORS 676.576", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "applicant for licensure", "be 18 years or older", [], [], "", "at least 18", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "applicant for licensure", "have graduated high school or equivalent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "applicant for licensure", "complete required training and experience", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s694_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "applicant for examination", "meet office training and experience rules", [], [], "before taking qualifying examination", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "applicant for examination", "meet audiologist or otolaryngology training requirements", [], [], "before taking qualifying examination", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.duty, "applicant for examination", "meet NBC-HIS certification requirements", [], [], "before taking qualifying examination", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 4⟩, [⟨.duty, "applicant seeking training", "obtain trainee registration from office", [], [], "", "", "", [], ""⟩,
        ⟨.right, "trainee registration holder", "obtain training under licensed supervisor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "audiologist supervising trainees", "comply with ORS 694.015 to 694.170", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 5⟩, [⟨.duty, "Health Licensing Office", "hold examinations at least quarterly", [], [], "at least once each quarter", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 6⟩, [⟨.duty, "Health Licensing Office", "give timely notice of examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 7⟩, [⟨.power, "Health Licensing Office", "adopt examination standards and format rules", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Health Licensing Office", "thorough examination via written oral practical", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s694_085 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "grant hearing aid specialist license", ["qualifications met, exam passed, fees paid"], [], "", "", "", [], ""⟩,
        ⟨.effect, "hearing aid specialist license", "effective for one year", [], [], "1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "waive examination and grant license", ["ASHA certified or equivalent", "state exam"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.duty, "applicant seeking waiver", "hold ASHA certification or equivalent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "applicant seeking waiver", "pass Oregon law exam and pay fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.power, "Health Licensing Office", "adopt rules for temporary licenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s694_115 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "licensee", "notify office in writing of business address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "keep record of licensee business places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.procedure, "Health Licensing Office", "mail required notices to last known address", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s694_142 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "Health Licensing Office", "adopt standards of practice rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "hearing aid specialist", "observe and interview for specified conditions", [], [], "before fitting or dispensing", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "hearing aid specialist", "check for ear deformity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "hearing aid specialist", "check for ear drainage within 90 days", [], [], "within previous 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "hearing aid specialist", "check for rapid hearing loss within 90 days", [], [], "within previous 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.duty, "hearing aid specialist", "check for dizziness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/e", some 5⟩, [⟨.duty, "hearing aid specialist", "check for sudden unilateral hearing loss", [], [], "within 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/f", some 6⟩, [⟨.duty, "hearing aid specialist", "check for air-bone gap >= 15 dB", [], [], "", ">= 15 dB", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/g", some 7⟩, [⟨.duty, "hearing aid specialist", "check for other office-established conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 8⟩, [⟨.duty, "hearing aid specialist", "refer person to ear physician", ["condition found"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 9⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 10⟩, [⟨.duty, "person dispensing aid", "refer minor to otolaryngologist", [], [], "within 90 days prior; i:person under 18", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 11⟩, [⟨.duty, "person dispensing aid", "refer minor to medical physician", [], [], "within 90 days prior; i:person under 18", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 12⟩, [⟨.duty, "person dispensing aid", "refer minor to audiologist and physician", [], [], "within 90 days prior; i:person under 18", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 13⟩, [⟨.exemption, "person replacing minor hearing aid", "no physician referral required", ["identical aid within one year", "t:within 1 year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/a", some 15⟩, [⟨.duty, "hearing aid specialist", "accurately represent credentials and terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/b", some 16⟩, [⟨.duty, "temporary licensee", "deal in hearing aids under supervision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "supervising audiologist", "comply with ORS 694.015 to 694.170", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/c", some 17⟩, [⟨.duty, "hearing aid specialist", "maintain business address and telephone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/d", some 18⟩, [⟨.prohibition, "person", "sell hearing aid by direct mail", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "sale by direct mail", "excludes mail replacement of aid or parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 19⟩, [⟨.duty, "person dealing in hearing aids", "obtain certificate of medical opinion refusal", ["person or guardian refuses referral"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person dealing in hearing aids", "disparage or discourage medical opinion referral", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "compliance with section", "does not constitute practice of medicine", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s694_147 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "Health Licensing Office", "discipline hearing aid dealer under ORS 183", ["statutory grounds or rule violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.power, "Health Licensing Office", "discipline dealer for unfulfilled representations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.power, "Health Licensing Office", "discipline dealer for deceptive product advertising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.power, "Health Licensing Office", "discipline dealer for practice standard failure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s694_155 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Health Licensing Office", "authorize disbursements to administer chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "determine training prerequisites and administer examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "Health Licensing Office", "provide for examination waivers by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.duty, "Health Licensing Office", "license qualified applicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.power, "Health Licensing Office", "purchase, maintain, or rent audiometric equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.power, "Health Licensing Office", "issue and renew licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.power, "Health Licensing Office", "suspend or revoke licenses under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 7⟩, [⟨.power, "Health Licensing Office", "appoint examination supervisors and representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 8⟩, [⟨.duty, "Health Licensing Office", "designate examination time and place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10", some 9⟩, [⟨.power, "Health Licensing Office", "adopt rules to administer chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11", some 10⟩, [⟨.duty, "Health Licensing Office", "prescribe sanitation rules and inspect facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "12", some 11⟩, [⟨.power, "Health Licensing Office", "appoint or employ subordinate personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "13", some 12⟩, [⟨.power, "Health Licensing Office", "adopt rules specifying assistive listening exemptions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s694_165 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.establishment, "Health Licensing Office", "Advisory Council on Hearing Aids established", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint seven council members", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "members of council", "be residents of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "members of council", "be member or employee of office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 3⟩, [⟨.duty, "Governor", "appoint licensed otolaryngologist", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 4⟩, [⟨.duty, "Governor", "appoint certified audiologist", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 5⟩, [⟨.duty, "Governor", "appoint members experienced in hearing aids", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/d", some 6⟩, [⟨.duty, "Governor", "appoint hearing aid consumer member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 7⟩, [⟨.effect, "term of council member", "four years; at Governor's pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.duty, "Governor", "fill vacancies for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "member of council", "hold office until successor qualifies", [], [], "", "", "", [], ""⟩,
        ⟨.right, "member of council", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "member of council", "serve on council after 2 terms", [], [], "at least four years elapsed; after 2 consecutive terms", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 8⟩, [⟨.right, "members of council", "receive compensation and expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s694_170 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "council", "advise Health Licensing Office on ORS 694", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "council", "prepare examinations subject to office approval", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "council", "assist office in carrying out ORS 694", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "consider and be guided by council recommendations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s694_991 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.penalty, "violator of ORS 694.025 or 694.032", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "justice courts", "concurrent jurisdiction with circuit courts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s694_015, c_s694_025, c_s694_032, c_s694_036, c_s694_042, c_s694_055, c_s694_065, c_s694_085, c_s694_115, c_s694_142, c_s694_147, c_s694_155, c_s694_165, c_s694_170, c_s694_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s694_015, c_s694_025, c_s694_032, c_s694_036, c_s694_042, c_s694_055, c_s694_065, c_s694_085, c_s694_115, c_s694_142, c_s694_147, c_s694_155, c_s694_165, c_s694_170, c_s694_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T694.N0
