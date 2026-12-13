import UsLaw.Kernel.Norm
import States.OR.Code.T646A.S0

namespace States.OR.Rules.Code.T646A.N2
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T646A.«s646A.773»
noncomputable abbrev x1 : Sec := States.OR.Code.T646A.«s646A.776»
noncomputable abbrev x2 : Sec := States.OR.Code.T646A.«s646A.779»
noncomputable abbrev x3 : Sec := States.OR.Code.T646A.«s646A.781»
noncomputable abbrev x4 : Sec := States.OR.Code.T646A.«s646A.784»
noncomputable abbrev x5 : Sec := States.OR.Code.T646A.«s646A.787»
noncomputable abbrev x6 : Sec := States.OR.Code.T646A.«s646A.790»
noncomputable abbrev x7 : Sec := States.OR.Code.T646A.«s646A.800»
noncomputable abbrev x8 : Sec := States.OR.Code.T646A.«s646A.801»
noncomputable abbrev x9 : Sec := States.OR.Code.T646A.«s646A.803»
noncomputable abbrev x10 : Sec := States.OR.Code.T646A.«s646A.806»
noncomputable abbrev x11 : Sec := States.OR.Code.T646A.«s646A.808»
noncomputable abbrev x12 : Sec := States.OR.Code.T646A.«s646A.810»
noncomputable abbrev x13 : Sec := States.OR.Code.T646A.«s646A.813»
noncomputable abbrev x14 : Sec := States.OR.Code.T646A.«s646A.815»
noncomputable abbrev x15 : Sec := States.OR.Code.T646A.«s646A.820»
noncomputable abbrev x16 : Sec := States.OR.Code.T646A.«s646A.823»
noncomputable abbrev x17 : Sec := States.OR.Code.T646A.«s646A.826»
noncomputable abbrev x18 : Sec := States.OR.Code.T646A.«s646A.829»
noncomputable abbrev x19 : Sec := States.OR.Code.T646A.«s646A.832»
noncomputable abbrev x20 : Sec := States.OR.Code.T646A.«s646A.835»
noncomputable abbrev x21 : Sec := States.OR.Code.T646A.«s646A.838»
noncomputable abbrev x22 : Sec := States.OR.Code.T646A.«s646A.841»
noncomputable abbrev x23 : Sec := States.OR.Code.T646A.«s646A.850»
noncomputable abbrev x24 : Sec := States.OR.Code.T646A.«s646A.853»
noncomputable abbrev x25 : Sec := States.OR.Code.T646A.«s646A.856»
noncomputable abbrev x26 : Sec := States.OR.Code.T646A.«s646A.859»

noncomputable def c_s646A_773 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1/a", some 1⟩, [⟨.effect, "guaranteed asset protection waiver", "not insurance and not subject to code", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "waiver seller complying with provisions", "not subject to Insurance Code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "creditor", "state waiver cost separately in agreement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "waiver cost", "is not finance charge or interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [⟨.exemption, "insurance policy under Insurance Code", "exempt from ORS 646A.770 to 646A.787", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [⟨.exemption, "qualifying debt cancellation contract or suspension", "exempt from ORS 646A.770 to 646A.787", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 6⟩, [⟨.exemption, "state bank or credit union", "exempt from ORS 646A.770 to 646A.787", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d/A", some 8⟩, [⟨.exemption, "qualifying finance agreement addendum sold licensee", "exempt from ORS 646A.770 to 646A.787", ["vehicle total loss or stolen"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d/A/i", some 9⟩, [], true⟩,
    ⟨⟨x0, "2/d/A/ii", some 10⟩, [], true⟩,
    ⟨⟨x0, "2/d/B", some 11⟩, [⟨.effect, "qualifying finance agreement addendum", "not insurance; not subject to code", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s646A_776 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "person", "sell motor vehicle waiver", [], ["disclosures, terms and notice provided"], "", "", "personal, family or household use", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x1, "1/a/A", some 2⟩, [⟨.duty, "waiver seller", "disclose seller contact information in writing", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/B", some 3⟩, [⟨.duty, "waiver seller", "disclose creditor contact information in writing", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/C", some 4⟩, [⟨.duty, "waiver seller", "disclose other obligor contact information writing", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 5⟩, [⟨.duty, "waiver seller", "disclose purchase price of waiver writing", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 6⟩, [], true⟩,
    ⟨⟨x1, "1/c/A", some 7⟩, [⟨.duty, "waiver seller", "disclose conditions under which creditor waives", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c/B", some 8⟩, [⟨.duty, "waiver seller", "disclose methodology for determining waiver amount", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c/C", some 9⟩, [⟨.duty, "waiver seller", "disclose length of evaluation period writing", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 10⟩, [⟨.duty, "waiver seller", "disclose claim contact info and procedure", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 11⟩, [⟨.duty, "waiver seller", "disclose cancellation conditions and procedure writing", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f", some 12⟩, [], true⟩,
    ⟨⟨x1, "1/f/A", some 13⟩, [⟨.duty, "waiver seller", "disclose refund formula upon cancellation writing", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f/B", some 14⟩, [⟨.duty, "waiver seller", "disclose refund formula upon early termination", [], [], "at time of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 15⟩, [⟨.duty, "guaranteed asset protection waiver", "provide 30-day full refund cancellation right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 16⟩, [⟨.duty, "creditor", "state clearly waiver purchase not required", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "guaranteed asset protection waiver", "provide waiver purchase does not affect credit", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s646A_779 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "creditor", "waive difference between cash value and balance", ["insurance covers total loss"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x2, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x2, "1/b", some 4⟩, [⟨.duty, "creditor", "waive difference between guide value and balance", ["insurance does not cover loss"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b/A", some 5⟩, [], true⟩,
    ⟨⟨x2, "1/b/B", some 6⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x2, "2/a/A", some 9⟩, [⟨.exemption, "creditor", "need not waive vehicle insurance deductible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/B", some 10⟩, [⟨.exemption, "creditor", "need not waive delinquent or deferred payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/C", some 11⟩, [⟨.exemption, "creditor", "need not waive late fees or charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/D", some 12⟩, [⟨.exemption, "creditor", "need not waive unearned charges or interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/E", some 13⟩, [⟨.exemption, "creditor", "need not waive unearned rental payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/F", some 14⟩, [⟨.exemption, "creditor", "need not waive taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/G", some 15⟩, [], true⟩,
    ⟨⟨x2, "2/a/G/i", some 16⟩, [⟨.exemption, "creditor", "need not waive service contract charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/G/ii", some 17⟩, [⟨.exemption, "creditor", "need not waive prepaid taxes and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/G/iii", some 18⟩, [⟨.exemption, "creditor", "need not waive credit insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/H", some 19⟩, [⟨.exemption, "creditor", "need not waive specified similar items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 20⟩, [⟨.permission, "guaranteed asset protection waiver", "specify waiver limits on specified ratios amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 21⟩, [⟨.permission, "guaranteed asset protection waiver", "require creditor waive insurance policy deductible", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s646A_781 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1/a", some 1⟩, [⟨.permission, "guaranteed asset protection waiver", "provide cancellation after evaluation or early expiration", [], [], "", "", "", [], ""⟩,
        ⟨.right, "borrower", "pro rata refund of unearned price", ["cancels without receiving benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.procedure, "borrower", "apply in writing for refund", [], [], "within 90 days after cancellation", "", "", [], ""⟩,
        ⟨.duty, "creditor", "provide cancellation refund without claim required", ["waiver canceled upon agreement termination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 4⟩, [⟨.permission, "guaranteed asset protection waiver", "allow cancellation refund paid to creditor", ["borrower financed waiver and default repossession"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 5⟩, [⟨.permission, "guaranteed asset protection waiver", "allow refund applied to outstanding balance", [], ["borrower paid obligation in full"], "", "", "", [], ""⟩,
        ⟨.duty, "creditor", "pay refund to borrower", ["borrower paid obligation in full"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 6⟩, [⟨.effect, "guaranteed asset protection waiver", "remains in effect despite transfer", [], ["canceled under this section"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s646A_784 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [⟨.permission, "creditor", "insure waiver with reimbursement policy", [], ["retail vehicle seller"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "retail vehicle seller", "insure waiver with qualifying reimbursement policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.exemption, "lessor leasing motor vehicle", "need not insure sold waiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 5⟩, [⟨.duty, "reimbursement insurance policy", "state insurer obligation to reimburse creditor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 6⟩, [⟨.duty, "reimbursement insurance policy", "state obligation extends to assignees transferees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 7⟩, [⟨.duty, "reimbursement insurance policy", "state policy remains effective until canceled", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 8⟩, [⟨.duty, "reimbursement insurance policy", "state cancellation preserves obligation for past sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 9⟩, [⟨.duty, "waiver seller", "report sales details and forward funds", [], [], "timely", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s646A_787 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "person subject to statutes", "act in fiduciary capacity regarding held funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.prohibition, "retail waiver seller", "charge over 5 percent of financed amount", [], [], "", "> 5%", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.prohibition, "retail waiver seller", "discriminate based on protected borrower classes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s646A_790 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.penalty, "violator of statutes", "unlawful practice under ORS 646.608", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s646A_800 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.definition, "Cable service", "one-way video or two-way interactive service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x7, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x7, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 5⟩, [⟨.definition, "Cable system", "closed transmission paths and associated signal equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 7⟩, [⟨.permission, "seller of cable service", "assess late fee on delinquent accounts", [], [], "", "balance >= $10", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 8⟩, [⟨.effect, "late fee", "greater of 5 percent or $6", [], [], "", "<= 5% or $6", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 9⟩, [⟨.duty, "seller of cable service", "conspicuously disclose late fee terms on invoice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 10⟩, [⟨.duty, "seller of cable service", "mail written notice to subscriber", [], [], "at least 10 days before", "", "", [], ""⟩,
        ⟨.procedure, "seller of cable service", "mail notice to last-known billing address", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "seller of cable service", "assess fee earlier than 27 days", [], [], "within 27 days of due", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s646A_801 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], false⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.definition, "Hospice program", "meaning given in ORS 443.850", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.definition, "Personal representative", "meaning given in ORS 111.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.definition, "Residential cable service", "transmission of video content to customer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.definition, "Residential telecommunications service", "customer communication system by carrier or utility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 5⟩, [⟨.right, "individual or representative", "terminate residential cable or telecommunications service", ["in hospice or deceased"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 6⟩, [⟨.power, "service provider", "require document establishing hospice status or death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 7⟩, [⟨.effect, "termination of service", "effective on date provider receives notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 8⟩, [⟨.penalty, "Oregon Health Authority", "civil penalty up to $1,000", [], [], "", "<= $1,000", "", [], ""⟩,
        ⟨.appropriation, "Oregon Health Authority", "pay recovered penalties into General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 9⟩, [⟨.power, "Oregon Health Authority", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s646A_803 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "Contest", "procedure awarding prize based on skill", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "Sweepstakes", "procedure awarding prize based on chance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.definition, "Clearly and conspicuously", "conveyed reasonably apparent to directed audience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c/A", some 4⟩, [], true⟩,
    ⟨⟨x9, "1/c/B", some 5⟩, [], true⟩,
    ⟨⟨x9, "1/c/B/i", some 6⟩, [], true⟩,
    ⟨⟨x9, "1/c/B/ii", some 7⟩, [], true⟩,
    ⟨⟨x9, "2", some 8⟩, [⟨.penalty, "solicitor", "unlawful practice", ["solicits contest without clearly disclosing required info"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 9⟩, [], true⟩,
    ⟨⟨x9, "2/b", some 10⟩, [], true⟩,
    ⟨⟨x9, "2/c", some 11⟩, [], true⟩,
    ⟨⟨x9, "2/d", some 12⟩, [], true⟩,
    ⟨⟨x9, "2/e", some 13⟩, [], true⟩,
    ⟨⟨x9, "2/f", some 14⟩, [], true⟩,
    ⟨⟨x9, "2/g", some 15⟩, [], true⟩,
    ⟨⟨x9, "2/h", some 16⟩, [], true⟩,
    ⟨⟨x9, "3", some 17⟩, [⟨.penalty, "solicitor", "unlawful practice", ["solicits sweepstakes without clearly disclosing required info"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 18⟩, [], true⟩,
    ⟨⟨x9, "3/b", some 19⟩, [], true⟩,
    ⟨⟨x9, "3/c", some 20⟩, [], true⟩,
    ⟨⟨x9, "4", some 21⟩, [], true⟩,
    ⟨⟨x9, "4/a", some 22⟩, [⟨.penalty, "solicitor", "unlawful practice", ["falsely represents person won prize"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 23⟩, [⟨.penalty, "solicitor", "unlawful practice", ["falsely represents winner status to >25%"], [], "", "> 25%", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s646A_806 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "arrest website operator", "comply with subsection (2)", ["charges fee for photo removal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.duty, "arrest website operator", "remove photograph and info without fee", ["written request showing charges dropped"], [], "within 30 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x10, "2/b/A", some 6⟩, [], true⟩,
    ⟨⟨x10, "2/b/B", some 7⟩, [], true⟩,
    ⟨⟨x10, "2/b/C", some 8⟩, [], true⟩,
    ⟨⟨x10, "3", some 9⟩, [⟨.effect, "official copies", "constitute written documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 10⟩, [⟨.penalty, "violator of subsection (2)", "unlawful practice under ORS 646.608", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s646A_808 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "personal information", "meaning given in ORS 646A.602", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.prohibition, "person", "induce personal information by misrepresenting identity", [], [], "", "", "website, email, text or electronic means", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x11, "2/b/A", some 4⟩, [⟨.exemption, "law enforcement officer or agency", "prohibition on inducing personal information", ["performing official duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b/B", some 5⟩, [⟨.exemption, "authorized individual", "prohibition on inducing personal information", ["conducting lawful investigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 6⟩, [⟨.penalty, "violator of subsection (2)", "unlawful trade practice enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s646A_810 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.definition, "affiliate", "person controlling, controlled by, or common control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x12, "1/b/A", some 3⟩, [⟨.definition, "complaint", "document filed with dispute adjudication body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b/B", some 4⟩, [⟨.definition, "complaint", "document served to commence patent infringement proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 5⟩, [⟨.definition, "demand", "communication asserting patent infringement or patentee rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 6⟩, [⟨.definition, "patentee", "meaning in 35 USC 100 on 2014-03-03", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 7⟩, [⟨.definition, "person", "meaning given in ORS 646.605", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 8⟩, [⟨.definition, "prosecuting attorney", "Attorney General or county district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 9⟩, [], true⟩,
    ⟨⟨x12, "1/g/A", some 10⟩, [⟨.definition, "recipient", "person receiving demand residing in this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g/B", some 11⟩, [⟨.definition, "recipient", "person receiving demand with business in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g/C", some 12⟩, [⟨.definition, "recipient", "body, officer or agency acting under authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 13⟩, [⟨.prohibition, "person or affiliate", "communicate patent infringement demand in bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 14⟩, [⟨.power, "prosecuting attorney", "serve investigative demand and take action", ["receives bad faith demand accusation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 15⟩, [], true⟩,
    ⟨⟨x12, "4/a", some 16⟩, [⟨.effect, "court", "may consider short deadline bad faith evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 17⟩, [], true⟩,
    ⟨⟨x12, "4/b/A", some 18⟩, [⟨.effect, "court", "may consider missing patent number bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b/B", some 19⟩, [⟨.effect, "court", "may consider missing contact info bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b/C", some 20⟩, [⟨.effect, "court", "may consider missing factual basis bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c", some 21⟩, [⟨.effect, "court", "may consider failure to provide information bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/d", some 22⟩, [], true⟩,
    ⟨⟨x12, "4/d/A", some 23⟩, [⟨.effect, "court", "may consider failure to compare claims bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/d/B", some 24⟩, [⟨.effect, "court", "may consider inadequate claims comparison bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/e", some 25⟩, [⟨.effect, "court", "may consider unreasonable license fee bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/f", some 26⟩, [⟨.effect, "court", "may consider knowing baseless claim bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/g", some 27⟩, [], true⟩,
    ⟨⟨x12, "4/g/A", some 28⟩, [⟨.effect, "court", "may consider prior deficient demand bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/g/B", some 29⟩, [⟨.effect, "court", "may consider prior dismissed complaint bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/h", some 30⟩, [⟨.effect, "court", "may consider AG-identified conduct bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 31⟩, [], true⟩,
    ⟨⟨x12, "5/a", some 32⟩, [⟨.effect, "court", "may consider including required information good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/b", some 33⟩, [⟨.effect, "court", "may consider timely providing requested information good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/c", some 34⟩, [⟨.effect, "court", "may consider pre-demand patent claims comparison good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/d", some 35⟩, [⟨.effect, "court", "may consider good faith settlement negotiation good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/e", some 36⟩, [⟨.effect, "court", "may consider substantial patent investment good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/f", some 37⟩, [], true⟩,
    ⟨⟨x12, "5/f/A", some 38⟩, [⟨.effect, "court", "may consider inventor or assignee status good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/f/B", some 39⟩, [⟨.effect, "court", "may consider higher education institution good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/f/C", some 40⟩, [⟨.effect, "court", "may consider higher education tech transfer affiliate good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/g", some 41⟩, [], true⟩,
    ⟨⟨x12, "5/g/A", some 42⟩, [⟨.effect, "court", "may consider prior successful patent enforcement good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/g/B", some 43⟩, [⟨.effect, "court", "may consider demonstrated patent integrity and good faith good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/h", some 44⟩, [⟨.effect, "court", "may consider AG-identified conduct good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 45⟩, [⟨.penalty, "violator of subsection (2)", "unlawful practice under ORS 646.608", [], [], "", "", "", [], ""⟩,
        ⟨.right, "recipient", "bring action as plaintiff under ORS 646.638", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 46⟩, [], true⟩,
    ⟨⟨x12, "7/a", some 47⟩, [⟨.effect, "this section", "does not limit state or person patent rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b", some 48⟩, [⟨.effect, "this section", "does not limit patent infringement remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 49⟩, [⟨.power, "Attorney General", "adopt implementing rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49]⟩

noncomputable def c_s646A_813 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/a/A", some 2⟩, [⟨.definition, "connected device", "device connecting to Internet for personal use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/B", some 3⟩, [⟨.definition, "connected device", "device assigned IP address or short-range identifier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 4⟩, [⟨.definition, "manufacturer", "person making and selling connected device in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 5⟩, [⟨.definition, "reasonable security features", "methods protecting connected device and stored data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 6⟩, [⟨.duty, "manufacturer", "equip connected device with reasonable security features", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 7⟩, [], true⟩,
    ⟨⟨x13, "2/a/A", some 8⟩, [⟨.permission, "manufacturer", "provide unique preprogrammed password", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a/B", some 9⟩, [⟨.permission, "manufacturer", "require user generate new authentication before access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 10⟩, [⟨.permission, "manufacturer", "comply with applicable federal security requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 11⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 12⟩, [⟨.effect, "this section", "does not require app store verification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 13⟩, [⟨.effect, "this section", "does not require preventing full consumer control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 14⟩, [⟨.effect, "this section", "does not limit law enforcement information authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/d", some 15⟩, [⟨.effect, "this section", "imposes no manufacturer duty for third-party additions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 16⟩, [], true⟩,
    ⟨⟨x13, "4/a", some 17⟩, [⟨.exemption, "connected device", "this section", ["consumer adds unapproved or security-modifying items"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 18⟩, [⟨.exemption, "HIPAA-subject entity or person", "this section", [], [], "", "", "action regulated by HIPAA", [], ""⟩], true⟩,
    ⟨⟨x13, "4/c", some 19⟩, [⟨.exemption, "FDA-regulated connected device", "this section", ["complies with applicable FDA requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 20⟩, [⟨.effect, "duties under this section", "in addition to other applicable law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 21⟩, [⟨.penalty, "violating manufacturer", "unlawful trade practice under ORS 646.607", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s646A_815 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.definition, "beneficiary", "meaning given in ORS 408.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.definition, "compensation", "money, financial benefit or item of value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.definition, "unreasonable fee", "fee determined unreasonable by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c/A", some 4⟩, [], true⟩,
    ⟨⟨x14, "1/c/B", some 5⟩, [], true⟩,
    ⟨⟨x14, "1/c/C", some 6⟩, [], true⟩,
    ⟨⟨x14, "1/c/D", some 7⟩, [], true⟩,
    ⟨⟨x14, "1/c/E", some 8⟩, [], true⟩,
    ⟨⟨x14, "1/c/F", some 9⟩, [], true⟩,
    ⟨⟨x14, "1/c/G", some 10⟩, [], true⟩,
    ⟨⟨x14, "1/c/H", some 11⟩, [], true⟩,
    ⟨⟨x14, "1/c/I", some 12⟩, [], true⟩,
    ⟨⟨x14, "1/d", some 13⟩, [], true⟩,
    ⟨⟨x14, "1/d/A", some 14⟩, [⟨.definition, "veteran", "veteran defined in 5 USC 2108 on 2025-09-26", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d/B", some 15⟩, [⟨.definition, "veteran", "veteran defined in ORS 407.087", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 16⟩, [], true⟩,
    ⟨⟨x14, "1/e/A", some 17⟩, [⟨.definition, "veteran’s benefit", "benefit eligibility determined by federal agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e/B", some 18⟩, [⟨.definition, "veteran’s benefit", "benefit eligibility determined by Department under ORS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 20⟩, [], true⟩,
    ⟨⟨x14, "2/a/A", some 21⟩, [], true⟩,
    ⟨⟨x14, "2/a/A/i", some 22⟩, [⟨.prohibition, "person", "receive compensation for preparing veteran benefit application", [], ["strict accordance with section or federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a/A/ii", some 23⟩, [⟨.prohibition, "person", "receive compensation for advising or appealing benefit", [], ["strict accordance with section or federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a/A/iii", some 24⟩, [⟨.prohibition, "person", "receive compensation for referring veteran or beneficiary", [], ["strict accordance with section or federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a/B", some 27⟩, [⟨.prohibition, "person", "guarantee veteran certain receipt of specific benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a/C", some 28⟩, [⟨.prohibition, "person", "receive excessive or unreasonable fee for services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 29⟩, [⟨.effect, "prohibitions in paragraph (a)", "apply to state benefits available at no charge", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "charge excessive or unreasonable fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 30⟩, [⟨.duty, "person receiving compensation", "specify terms in signed written agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person receiving compensation", "adhere to 38 CFR 14.636(g) criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 31⟩, [], true⟩,
    ⟨⟨x14, "4/a", some 32⟩, [⟨.duty, "Department of Veterans’ Affairs", "identify tribal and county veterans’ service officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b", some 33⟩, [⟨.duty, "Department of Veterans’ Affairs", "locate offices providing services throughout state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c", some 34⟩, [⟨.duty, "Department of Veterans’ Affairs", "describe services provided by service officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 35⟩, [⟨.penalty, "violator of this section", "unlawful practice under ORS 646.608", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s646A_820 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.definition, "customer", "person purchasing or leasing portable electronics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.definition, "enrolled customer", "customer purchasing insurance from vendor policyholder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.definition, "insurer", "ORS 731.106 insurer issuing vendor policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.definition, "limited license", "license authorizing vendor to offer electronics insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.definition, "location", "physical or electronic site for portable electronics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.definition, "person", "individual, partnership, corporation, association or combination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.definition, "portable electronics", "portable electronics device including related accessories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/a", some 8⟩, [⟨.definition, "portable electronics insurance coverage", "insurance covering repair or replacement of electronics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/b", some 9⟩, [], true⟩,
    ⟨⟨x15, "8/b/A", some 10⟩, [⟨.definition, "portable electronics insurance coverage", "excludes ORS 646A.152 service contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/b/B", some 11⟩, [⟨.definition, "portable electronics insurance coverage", "excludes warranty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/b/C", some 12⟩, [⟨.definition, "portable electronics insurance coverage", "excludes ORS 646A.152 maintenance agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/b/D", some 13⟩, [⟨.definition, "portable electronics insurance coverage", "excludes insurance policy covering warranty obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "9", some 14⟩, [⟨.definition, "supervising entity", "ORS 731.106 insurer or 731.104 insurance producer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "10", some 15⟩, [⟨.definition, "vendor", "person selling or leasing portable electronics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "11", some 16⟩, [⟨.definition, "vendor policyholder", "licensed vendor issued policy to offer insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s646A_823 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.prohibition, "vendor", "offer portable electronics insurance without limited license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.procedure, "applicant", "submit application on form with rule-prescribed fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x16, "2/b/A", some 4⟩, [⟨.duty, "vendor", "include designated compliance representative in application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b/B", some 5⟩, [⟨.duty, "vendor", "include designated Oregon agent for service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 6⟩, [⟨.duty, "licensed vendor", "annually update contact information with department", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 8⟩, [⟨.effect, "limited license", "valid for two years", [], ["suspended or revoked by department"], "two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 9⟩, [⟨.procedure, "vendor", "renew license for two years upon fee payment", [], [], "upon expiration", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 10⟩, [⟨.prohibition, "licensed vendor", "hold itself out as licensed for other insurance", [], ["actually licensed for other insurance"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10]⟩

noncomputable def c_s646A_826 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.permission, "vendor policyholder", "bill and collect insurance coverage cost", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "vendor policyholder", "separately itemize coverage charges in writing", ["not included in electronics cost"], [], "", "", "", [], ""⟩,
        ⟨.duty, "vendor policyholder", "clearly disclose in writing coverage inclusion", ["coverage included with electronics purchase"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.exemption, "authorized vendor policyholder", "not required to deposit in segregated account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authorized vendor policyholder", "remit collected amount to insurer or entity", [], [], "within 60 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.effect, "moneys collected by vendor policyholder", "held in trust for insurer or entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.permission, "vendor policyholder", "receive compensation for billing and collecting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.exemption, "vendor policyholders, insurers, entities", "not subject to ORS 744.083 and 744.084", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s646A_829 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "vendor policyholder", "disclose possible duplication of existing coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "vendor policyholder", "disclose coverage not required for electronics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.duty, "vendor policyholder", "disclose insurer or supervising entity contact info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.duty, "vendor policyholder", "disclose deductible amount and payment requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c", some 5⟩, [⟨.duty, "vendor policyholder", "disclose benefits of coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/d", some 6⟩, [⟨.duty, "vendor policyholder", "disclose repair or replacement terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 7⟩, [⟨.duty, "vendor policyholder", "disclose return process, requirements, and applicable fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 8⟩, [⟨.duty, "vendor policyholder", "disclose cancellation right and refund terms", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "insurer or supervising entity", "charge reasonable administrative fee", [], [], "", "up to 10 percent of refund", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s646A_832 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.permission, "employee, agent, or representative", "issue, sell, or offer coverage without license", ["vendor licensed", "training program developed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x19, "1/b/A", some 3⟩, [⟨.duty, "insurer or supervising entity", "ensure training completed by engaging staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/B", some 4⟩, [⟨.duty, "insurer or supervising entity", "include basic instruction and required disclosures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/C", some 5⟩, [⟨.duty, "insurer or supervising entity", "include staff-conducted supplementary education program", ["delivered electronically"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 6⟩, [⟨.prohibition, "unlicensed employee, agent, or representative", "hold self out as licensed", [], ["issued limited license or licensed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 7⟩, [⟨.effect, "acts of authorized staff", "deemed acts of vendor policyholder", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s646A_835 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "insurer or supervising entity", "modify or terminate policy terms", [], ["subsections (2) and (3)", "notice provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.duty, "insurer or supervising entity", "provide notice not less than 30 days", [], [], "at least 30 days before effective date", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x20, "1/b/A", some 3⟩, [⟨.duty, "insurer or supervising entity", "provide vendor with revised policy or endorsement", ["modification only"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b/B", some 4⟩, [⟨.duty, "insurer or supervising entity", "provide customer revised certificate, materials, and summary", ["modification only"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x20, "2/a/A", some 7⟩, [⟨.power, "insurer or supervising entity", "terminate enrolled customer's coverage", ["customer fraud or material misrepresentation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a/B", some 8⟩, [⟨.power, "insurer or supervising entity", "terminate enrolled customer's coverage", ["nonpayment of premium"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 9⟩, [⟨.duty, "insurer or supervising entity", "notify enrolled customer of termination", [], [], "at least 15 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 10⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 11⟩, [⟨.power, "insurer or supervising entity", "immediately terminate enrolled customer coverage", ["active wireless service ceased"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 12⟩, [⟨.power, "insurer or supervising entity", "immediately terminate enrolled customer coverage", ["aggregate liability limit exhausted", "notice sent within 30 days"], [], "", "", "", [], ""⟩,
        ⟨.effect, "coverage", "continues until notice sent", ["timely notice not sent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 13⟩, [⟨.prohibition, "vendor policyholder", "terminate coverage without 30 days notice", [], [], "at least 30 days before", "", "", [], ""⟩,
        ⟨.power, "supervising entity", "provide termination notice on vendor's behalf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/a", some 15⟩, [⟨.permission, "insurer, entity, or vendor", "send required notice as electronic record", [], [], "", "", "to vendor policyholder", [], ""⟩], true⟩,
    ⟨⟨x20, "5/b", some 16⟩, [⟨.permission, "insurer, entity, or vendor", "send required notice as electronic record", ["enrolled customer agrees under ORS 84.001-84.061"], [], "", "", "to enrolled customer", [], ""⟩], true⟩,
    ⟨⟨x20, "5/c", some 17⟩, [], true⟩,
    ⟨⟨x20, "5/c/A", some 18⟩, [⟨.procedure, "insurer, entity, or vendor", "mail or deliver to principal place", [], [], "", "", "vendor notice not sent electronically", [], ""⟩], true⟩,
    ⟨⟨x20, "5/c/B", some 19⟩, [⟨.procedure, "insurer, entity, or vendor", "mail or deliver to last known address", [], [], "", "", "customer notice not sent electronically", [], ""⟩], true⟩,
    ⟨⟨x20, "5/d", some 20⟩, [⟨.duty, "insurer, entity, or vendor", "maintain proof of notice for three years", [], [], "minimum three years after termination", "", "", [], ""⟩,
        ⟨.effect, "proof of mailing or delivery", "sufficient proof of sending notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s646A_838 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "Department of Consumer and Business Services", "adopt rules carrying out ORS 646A.820-646A.838", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s646A_841 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Department of Consumer and Business Services", "suspend or revoke limited license", ["ORS 646A.820-646A.838 or rule violated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.power, "Department of Consumer and Business Services", "modify limited license to limit locations", ["ORS 646A.820-646A.838 or rule violated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.power, "Department of Consumer and Business Services", "modify limited license to limit staff", ["ORS 646A.820-646A.838 or rule violated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 4⟩, [⟨.penalty, "Department of Consumer and Business Services", "civil penalty under ORS 183.745", ["ORS 646A.820-646A.838 or rule violated"], [], "", "up to $1,000 or $10,000", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s646A_850 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x23, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x23, "1/a/A/i", some 3⟩, [⟨.definition, "authorized service provider", "person licensed to use manufacturer's proprietary identification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a/A/ii", some 4⟩, [⟨.definition, "authorized service provider", "person offering consumer equipment repair under warranty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a/B", some 5⟩, [⟨.definition, "authorized service provider", "original equipment manufacturer offering equipment repair services", ["no subparagraph (A) arrangement exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 6⟩, [⟨.definition, "complex rehabilitation technology", "individually configured mobility or adaptive seating equipment", ["meets criteria A through E"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/A", some 7⟩, [], true⟩,
    ⟨⟨x23, "1/b/B", some 8⟩, [], true⟩,
    ⟨⟨x23, "1/b/C", some 9⟩, [], true⟩,
    ⟨⟨x23, "1/b/D", some 10⟩, [], true⟩,
    ⟨⟨x23, "1/b/E", some 11⟩, [], true⟩,
    ⟨⟨x23, "1/b/E/i", some 12⟩, [], true⟩,
    ⟨⟨x23, "1/b/E/ii", some 13⟩, [], true⟩,
    ⟨⟨x23, "1/c", some 14⟩, [⟨.definition, "consumer equipment", "electronic equipment, electric wheelchair, or complex rehabilitation technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c/A", some 15⟩, [], true⟩,
    ⟨⟨x23, "1/c/A/i", some 16⟩, [], true⟩,
    ⟨⟨x23, "1/c/A/ii", some 17⟩, [], true⟩,
    ⟨⟨x23, "1/c/A/iii", some 18⟩, [], true⟩,
    ⟨⟨x23, "1/c/A/iv", some 19⟩, [], true⟩,
    ⟨⟨x23, "1/c/A/v", some 20⟩, [], true⟩,
    ⟨⟨x23, "1/c/B", some 21⟩, [], true⟩,
    ⟨⟨x23, "1/c/C", some 22⟩, [], true⟩,
    ⟨⟨x23, "1/d", some 23⟩, [⟨.definition, "documentation", "guidance or information enabling consumer equipment repair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e", some 24⟩, [], true⟩,
    ⟨⟨x23, "1/e/A", some 25⟩, [⟨.definition, "fair and reasonable terms", "providing documentation at no charge", [], ["costs of printed documentation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e/B", some 26⟩, [⟨.definition, "fair and reasonable terms", "providing tools at no charge", [], ["costs of physical tool shipping"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e/C", some 27⟩, [], true⟩,
    ⟨⟨x23, "1/e/C/i", some 28⟩, [⟨.definition, "fair and reasonable terms", "providing parts to repairers on equivalent terms", [], ["burdens not imposed on authorized providers"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e/C/i/I", some 29⟩, [], true⟩,
    ⟨⟨x23, "1/e/C/i/II", some 30⟩, [], true⟩,
    ⟨⟨x23, "1/e/C/i/III", some 31⟩, [], true⟩,
    ⟨⟨x23, "1/e/C/ii", some 32⟩, [⟨.definition, "fair and reasonable terms", "permitting authorized providers to sell parts", [], ["retaliatory limits or unnecessary burdens"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e/C/ii/I", some 33⟩, [], true⟩,
    ⟨⟨x23, "1/e/C/ii/II", some 34⟩, [], true⟩,
    ⟨⟨x23, "1/f", some 35⟩, [⟨.definition, "independent repair provider", "business repairing equipment with valid unexpired certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/f/A", some 36⟩, [], true⟩,
    ⟨⟨x23, "1/f/B", some 37⟩, [], true⟩,
    ⟨⟨x23, "1/g", some 38⟩, [⟨.definition, "original equipment manufacturer", "person selling or supplying new consumer equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/h", some 39⟩, [⟨.definition, "owner", "person owning or leasing consumer equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/i", some 40⟩, [⟨.definition, "part", "new or used replacement component for equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/j", some 41⟩, [⟨.definition, "parts pairing", "using software to identify component parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/k", some 42⟩, [⟨.definition, "tool", "software, hardware implement, or apparatus for repair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/L", some 43⟩, [⟨.definition, "trade secret", "meaning given in ORS 646.461", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/m/A", some 45⟩, [⟨.definition, "video game console", "computing device primarily for interactive video games", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/m/B", some 46⟩, [⟨.definition, "video game console", "excludes general purpose personal computer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 48⟩, [⟨.duty, "original equipment manufacturer", "make documentation, tools, and parts available", [], [], "", "", "owners and independent repair providers", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 49⟩, [], true⟩,
    ⟨⟨x23, "2/b/A", some 50⟩, [⟨.prohibition, "original equipment manufacturer", "use parts pairing to inhibit part replacement", ["manufactured and sold after January 1, 2025"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/B", some 51⟩, [⟨.prohibition, "original equipment manufacturer", "use parts pairing to reduce equipment performance", ["manufactured and sold after January 1, 2025"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/C", some 52⟩, [⟨.prohibition, "original equipment manufacturer", "cause equipment to display misleading undismissible alerts", ["manufactured and sold after January 1, 2025"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 53⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 54⟩, [⟨.exemption, "original equipment manufacturer", "disclose trade secrets or license intellectual property", [], ["necessary to provide documentation or tools"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 55⟩, [⟨.effect, "section", "does not alter agreements with authorized providers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "waiver provision", "void and unenforceable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 56⟩, [⟨.exemption, "original equipment manufacturer", "liability for damage caused by third-party repairs", [], ["strict liability for design or manufacture"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/d", some 57⟩, [⟨.exemption, "original equipment manufacturer", "make available tools disabling anti-theft measures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/e", some 58⟩, [⟨.exemption, "original equipment manufacturer", "provide discontinued parts no longer provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/f", some 59⟩, [⟨.exemption, "original equipment manufacturer", "parts pairing reducing battery functionality during thermal event", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g", some 60⟩, [], true⟩,
    ⟨⟨x23, "3/g/A", some 61⟩, [⟨.exemption, "motor vehicle manufacturer or franchisee", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/B", some 62⟩, [], true⟩,
    ⟨⟨x23, "3/g/B/i", some 63⟩, [⟨.exemption, "non-retail product or service", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/B/ii", some 64⟩, [⟨.exemption, "medical device", "requirements of this section", [], ["electric wheelchair or complex rehabilitation technology"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/B/iii", some 65⟩, [⟨.exemption, "clinical diagnostic or monitoring product", "requirements of this section", [], ["electric wheelchair or complex rehabilitation technology"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/B/iv", some 66⟩, [⟨.exemption, "HVAC product or service", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/B/v", some 67⟩, [⟨.exemption, "solar energy generation or storage system", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/B/vi", some 68⟩, [⟨.exemption, "video game console", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/B/vii", some 69⟩, [⟨.exemption, "grid-interconnected energy storage system", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/C", some 70⟩, [], true⟩,
    ⟨⟨x23, "3/g/C/i", some 71⟩, [⟨.exemption, "certain non-motor-vehicle internal combustion engines", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/C/ii", some 72⟩, [⟨.exemption, "equipment powered by exempt engine", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/C/iii", some 73⟩, [⟨.exemption, "power sources not used in motor vehicles", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/C/iv", some 74⟩, [⟨.exemption, "maritime engine or power source", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/D", some 75⟩, [⟨.exemption, "off-road equipment manufacturer or dealer", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/E", some 76⟩, [⟨.exemption, "electric toothbrushes", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/g/F", some 77⟩, [⟨.exemption, "alarm system", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 45, some 46, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75, some 76, some 77]⟩

noncomputable def c_s646A_853 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], false⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.definition, "certification entity", "person evaluating and certifying repair provider competence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.definition, "repair certification", "evidence of technical and financial repair capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 3⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 4⟩, [⟨.duty, "authorized service provider", "post or provide customer privacy and security notice", [], [], "before repairing consumer equipment", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/A", some 5⟩, [⟨.duty, "authorized service provider", "specify steps taken to ensure privacy and security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/B", some 6⟩, [⟨.duty, "authorized service provider", "recommend steps customer should take for privacy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/B/i", some 7⟩, [], true⟩,
    ⟨⟨x24, "2/a/B/ii", some 8⟩, [], true⟩,
    ⟨⟨x24, "2/a/B/iii", some 9⟩, [], true⟩,
    ⟨⟨x24, "2/a/C", some 10⟩, [⟨.duty, "authorized service provider", "inform customer of state privacy rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a/D", some 11⟩, [⟨.duty, "authorized service provider", "inform customer of parts safety concerns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 12⟩, [⟨.duty, "authorized service provider", "display all repair certifications", [], [], "before repairing consumer equipment", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 13⟩, [], true⟩,
    ⟨⟨x24, "3/a", some 14⟩, [⟨.duty, "independent repair provider", "disclose provider is not authorized service provider", [], [], "before repairing consumer equipment", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/b", some 15⟩, [⟨.duty, "independent repair provider", "disclose use of used or non-OEM replacement parts", [], [], "before repairing consumer equipment", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s646A_856 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.definition, "cell phone", "handheld cellular radiotelephone product with battery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.effect, "ORS 646A.850", "applies to equipment sold or used in Oregon", [], ["subsection 3", "before January 1, 2025"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [], true⟩,
    ⟨⟨x25, "3/a", some 3⟩, [⟨.exemption, "cell phone", "ORS 646A.850", ["first manufactured and sold before July 1, 2021"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 4⟩, [⟨.exemption, "consumer equipment other than cell phone", "ORS 646A.850", ["first manufactured and sold before July 1, 2015"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s646A_859 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "Attorney General", "execute and serve investigative demand", ["relevant to ORS 646A.850 violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "recipient of demand", "appear and testify under oath", ["required by demand"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "recipient of demand", "answer written interrogatories", ["required by demand"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "recipient of demand", "produce relevant materials for examination", ["required by demand"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 4⟩, [⟨.procedure, "investigative demand", "served under ORS 646.622; enforced under ORS 646.626", [], [], "", "", "", [], ""⟩,
        ⟨.right, "recipient of demand", "petition court to modify or set aside demand", [], [], "earlier of return date or 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 5⟩, [⟨.effect, "trade secret obtained under section", "confidential and exempt from public disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 6⟩, [], true⟩,
    ⟨⟨x26, "4/a", some 7⟩, [⟨.power, "Attorney General", "sue to impose civil penalty", [], [], "", "up to $1,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/b", some 8⟩, [⟨.power, "Attorney General", "sue to obtain injunction restraining violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 9⟩, [⟨.duty, "Attorney General", "deposit recovered civil penalties into revolving account", [], [], "", "", "Department of Justice account", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def all : List Coverage := [c_s646A_773, c_s646A_776, c_s646A_779, c_s646A_781, c_s646A_784, c_s646A_787, c_s646A_790, c_s646A_800, c_s646A_801, c_s646A_803, c_s646A_806, c_s646A_808, c_s646A_810, c_s646A_813, c_s646A_815, c_s646A_820, c_s646A_823, c_s646A_826, c_s646A_829, c_s646A_832, c_s646A_835, c_s646A_838, c_s646A_841, c_s646A_850, c_s646A_853, c_s646A_856, c_s646A_859]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s646A_773, c_s646A_776, c_s646A_779, c_s646A_781, c_s646A_784, c_s646A_787, c_s646A_790, c_s646A_800, c_s646A_801, c_s646A_803, c_s646A_806, c_s646A_808, c_s646A_810, c_s646A_813, c_s646A_815, c_s646A_820, c_s646A_823, c_s646A_826, c_s646A_829, c_s646A_832, c_s646A_835].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s646A_838, c_s646A_841, c_s646A_850, c_s646A_853, c_s646A_856, c_s646A_859].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T646A.N2
