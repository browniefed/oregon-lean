import UsLaw.Kernel.Norm
import States.OR.Code.T725.S0

namespace States.OR.Rules.Code.T725.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T725.«s725.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T725.«s725.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T725.«s725.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T725.«s725.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T725.«s725.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T725.«s725.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T725.«s725.110»
noncomputable abbrev x7 : Sec := States.OR.Code.T725.«s725.120»
noncomputable abbrev x8 : Sec := States.OR.Code.T725.«s725.140»
noncomputable abbrev x9 : Sec := States.OR.Code.T725.«s725.145»
noncomputable abbrev x10 : Sec := States.OR.Code.T725.«s725.150»
noncomputable abbrev x11 : Sec := States.OR.Code.T725.«s725.160»
noncomputable abbrev x12 : Sec := States.OR.Code.T725.«s725.185»
noncomputable abbrev x13 : Sec := States.OR.Code.T725.«s725.190»
noncomputable abbrev x14 : Sec := States.OR.Code.T725.«s725.210»
noncomputable abbrev x15 : Sec := States.OR.Code.T725.«s725.220»
noncomputable abbrev x16 : Sec := States.OR.Code.T725.«s725.230»
noncomputable abbrev x17 : Sec := States.OR.Code.T725.«s725.235»
noncomputable abbrev x18 : Sec := States.OR.Code.T725.«s725.250»
noncomputable abbrev x19 : Sec := States.OR.Code.T725.«s725.260»
noncomputable abbrev x20 : Sec := States.OR.Code.T725.«s725.270»
noncomputable abbrev x21 : Sec := States.OR.Code.T725.«s725.310»
noncomputable abbrev x22 : Sec := States.OR.Code.T725.«s725.312»
noncomputable abbrev x23 : Sec := States.OR.Code.T725.«s725.315»
noncomputable abbrev x24 : Sec := States.OR.Code.T725.«s725.317»
noncomputable abbrev x25 : Sec := States.OR.Code.T725.«s725.319»
noncomputable abbrev x26 : Sec := States.OR.Code.T725.«s725.320»
noncomputable abbrev x27 : Sec := States.OR.Code.T725.«s725.330»
noncomputable abbrev x28 : Sec := States.OR.Code.T725.«s725.340»
noncomputable abbrev x29 : Sec := States.OR.Code.T725.«s725.345»
noncomputable abbrev x30 : Sec := States.OR.Code.T725.«s725.347»
noncomputable abbrev x31 : Sec := States.OR.Code.T725.«s725.349»
noncomputable abbrev x32 : Sec := States.OR.Code.T725.«s725.355»
noncomputable abbrev x33 : Sec := States.OR.Code.T725.«s725.360»
noncomputable abbrev x34 : Sec := States.OR.Code.T725.«s725.370»
noncomputable abbrev x35 : Sec := States.OR.Code.T725.«s725.385»
noncomputable abbrev x36 : Sec := States.OR.Code.T725.«s725.395»
noncomputable abbrev x37 : Sec := States.OR.Code.T725.«s725.400»
noncomputable abbrev x38 : Sec := States.OR.Code.T725.«s725.410»
noncomputable abbrev x39 : Sec := States.OR.Code.T725.«s725.505»
noncomputable abbrev x40 : Sec := States.OR.Code.T725.«s725.510»
noncomputable abbrev x41 : Sec := States.OR.Code.T725.«s725.910»

noncomputable def c_s725_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "broker or facilitator", "person conducting specified consumer loan facilitation business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 5⟩, [⟨.definition, "broker or facilitator", "excludes mortgage broker originator or licensee employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 6⟩, [⟨.definition, "consumer finance loan", "periodic-payment loan or credit over 60 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 7⟩, [⟨.definition, "licensee", "person licensed under this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 8⟩, [⟨.definition, "Nationwide Multistate Licensing System", "multistate nondepository licensing and registration system", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s725_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "chapter", "does not limit rights under credit laws", ["person complies with applicable law"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.purpose, "chapter", "known as Oregon Consumer Finance Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1/a", some 1⟩, [⟨.prohibition, "person", "make or broker loans without license", [], ["ORS 82.010, 82.020, 82.025"], "", "$50,000 or less", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.effect, "consumer finance loan", "void if lender unlicensed", [], [], "", "$50,000 or less", "", [], ""⟩,
        ⟨.prohibition, "unlicensed lender or successor", "deposit checks or collect moneys on loan", [], [], "", "$50,000 or less", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.exemption, "qualifying intermediary", "section does not apply", ["no fee collected", "meets specified conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x3, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x3, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x3, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x3, "3", some 8⟩, [⟨.right, "person", "collect loan amounts if license lapsed inadvertently", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s725_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "licensee", "take power of attorney from borrower", [], ["motor vehicle transfer on vehicle loan"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.prohibition, "licensee", "take inaccurate note or incomplete instrument", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s725_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "licensee or other person", "publish false misleading or deceptive loan representations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.prohibition, "licensing authority", "grant license unless applicant qualified in state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.procedure, "applicant", "apply for license in writing with details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "applicant", "pay license fee for calendar year", [], [], "at application", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "refund license fee less administrative costs", ["denied for cause or withdrawn"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s725_140 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Director of DCBS", "disapprove or issue license within 90 days", [], [], "within 90 days of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.procedure, "Director of DCBS", "investigate fitness before issuing license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.procedure, "Director of DCBS", "verify absence of grounds for disapproval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.procedure, "Director of DCBS", "verify corporate surety bond obtained", ["employing mortgage loan originator"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.effect, "license", "continues in effect until surrendered or revoked", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.power, "Director of DCBS", "issue license through Nationwide Multistate Licensing System", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s725_145 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Director of DCBS", "disapprove license application on statutory grounds", ["person named meets statutory grounds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], true⟩,
    ⟨⟨x9, "4", some 3⟩, [], true⟩,
    ⟨⟨x9, "5", some 4⟩, [], true⟩,
    ⟨⟨x9, "6", some 5⟩, [], true⟩,
    ⟨⟨x9, "7", some 6⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s725_150 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Director of DCBS", "notify applicant immediately of disapproval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_160 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "Director of DCBS", "prescribe license form stating address and name", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "keep license conspicuously posted in place of business", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensee", "transfer or assign license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_185 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "licensee", "pay annual license fee set by rule", [], [], "by rule-established date", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "fee for extra service", "actual cost of extra service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "Director of DCBS", "set fee schedule considering statutory factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x12, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x12, "3/c", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s725_190 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "licensee", "file annual report with director", [], [], "on or before February 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.penalty, "licensee failing to file report", "civil penalty of $10 per day", [], [], "", "$10 per day", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s725_210 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "licensee", "transact business under unauthorized name or place", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "issue additional license to same licensee", ["complies with original issuance provisions"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "issue additional license for separate business place", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_220 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "licensee", "submit written notice with license to Director", ["wishes to change business location"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "amend license to reflect new location and return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.permission, "Director", "allow location change outside named city", ["serves substantially same community"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "Director", "immediately notify licensee of disapproval; return license", ["Director disapproves proposed location"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s725_230 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "Director", "revoke license under chapter", ["findings in paragraphs (a) to (h)"], [], "upon 10 days notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.other, "licensee", "failed to pay fee or obey Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.other, "licensee", "violated chapter provision or Director rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x16, "1/c/A", some 4⟩, [⟨.other, "licensee", "failed to file or maintain surety bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c/B", some 5⟩, [⟨.other, "licensee", "failed to certify independent verification of originators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 6⟩, [], true⟩,
    ⟨⟨x16, "1/d/A", some 7⟩, [⟨.other, "licensee", "failed to maintain corporate surety bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d/B", some 8⟩, [], true⟩,
    ⟨⟨x16, "1/d/B/i", some 9⟩, [⟨.other, "licensee", "failed to comply with Truth in Lending Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d/B/ii", some 10⟩, [⟨.other, "licensee", "failed to comply with RESPA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d/B/iii", some 11⟩, [⟨.other, "licensee", "failed to comply with ECOA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d/B/iv", some 12⟩, [⟨.other, "licensee", "failed to comply with 12 USC 5101", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 13⟩, [⟨.other, "licensee", "defrauded or engaged in fraudulent course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 14⟩, [⟨.other, "licensee", "knowingly made untrue statement of material fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/g", some 15⟩, [⟨.other, "licensee", "knowingly made or filed false statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/h", some 16⟩, [⟨.other, "licensee", "fact or condition warrants license refusal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 17⟩, [⟨.power, "Director", "suspend license for up to 30 days", [], [], "", "up to 30 days", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 18⟩, [⟨.power, "Director", "revoke or suspend particular or all licenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s725_235 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Director", "accord hearing opportunity per ORS chapter 183", ["denies or proposes revoking license"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.procedure, "Director and parties", "conduct hearings, orders, reviews per ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s725_250 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.permission, "licensee", "surrender license by written notice to Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.duty, "licensee", "surrender license without material loan activity", [], [], "12 consecutive months", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.definition, "material loan activity", "new loans, refinancing, or extensions over 30 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.effect, "surrender of license", "does not affect prior liabilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s725_260 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "revocation, suspension, or surrender", "does not impair preexisting lawful contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_270 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "Director", "reinstate revoked license upon licensee compliance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "pay reinstatement fee of $25", [], [], "", "$25", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_310 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "Director", "investigate loans, business, and records", [], [], "", "", "every licensed or required person", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.duty, "person licensed or required", "give Director free access to premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x21, "2/b/A", some 4⟩, [⟨.power, "Director", "investigate without prior notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b/B", some 5⟩, [⟨.power, "Director", "compel attendance and examine witnesses under oath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b/C", some 6⟩, [⟨.power, "Director", "require production of documents or records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 7⟩, [⟨.duty, "person examined", "pay actual cost of investigation to Director", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "maintain action for recovery of costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s725_312 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "each licensee", "subject to inspection by Director", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "examine each licensee for chapter compliance", [], [], "at most 24 months apart", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "Director", "conduct examinations at other times", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 3⟩, [⟨.right, "Director", "free access to licensee place of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 4⟩, [⟨.power, "Director", "conduct examination without prior notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 5⟩, [⟨.power, "Director", "examine persons under oath", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s725_315 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.power, "Director", "order removal or suspension of officer", ["officer dishonest, reckless, or noncompliant"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_317 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Director", "order licensee to remove officer or director", ["reasons stated in ORS 725.145"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_319 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "person", "knowingly give false material document or statement", [], [], "", "", "investigation or examination under chapter", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_320 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Director", "make rulings, demands, and findings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_330 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.power, "Director", "prescribe form of books and records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "preserve records available at least two years", [], [], "at least 2 years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_340 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.permission, "licensee", "charge, contract for, and receive finance charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a/A", some 2⟩, [⟨.effect, "finance charge maximum", "does not exceed 36 percent APR", [], [], "", "36%", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a/B", some 3⟩, [⟨.effect, "finance charge maximum", "30 percentage points over discount rate", [], [], "", "30% points", "", [], ""⟩,
        ⟨.duty, "Director", "determine discount rate annually by order", [], [], "second Friday of December", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 4⟩, [⟨.permission, "licensee", "contract for and receive reasonable bona fide fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b/A", some 5⟩, [⟨.effect, "fees, expenses or damages", "includes Truth in Lending exempt items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b/B", some 6⟩, [⟨.effect, "fees, expenses or damages", "includes prepayment and late fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b/C", some 7⟩, [⟨.effect, "fees, expenses or damages", "includes fees and damages under ORS 30.701", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b/D", some 8⟩, [⟨.effect, "fees, expenses or damages", "includes actual reasonable collection expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b/E", some 9⟩, [⟨.effect, "fees, expenses or damages", "includes statutory or court-awarded collection amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/c", some 10⟩, [⟨.definition, "finance charge and APR", "meanings under federal Truth in Lending Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 11⟩, [⟨.permission, "licensee", "precompute interest on certain installment contracts", ["scheduled for 62 months or less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 12⟩, [⟨.permission, "licensee", "charge default charge on late installment", ["default over 10 days"], [], "", "up to lesser of 5% or $5", "", [], ""⟩,
        ⟨.prohibition, "licensee", "collect default charge more than once per installment", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensee", "assess default charge on installment paid within 10 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 13⟩, [⟨.permission, "licensee", "charge deferral charge on deferred installments", ["contract so provides", "deferred full months"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensee", "charge deferral charge if default charge collected", [], ["default charge deducted from deferral charge"], "", "", "", [], ""⟩,
        ⟨.right, "borrower", "rebate of unexpired deferral charge on prepayment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 14⟩, [⟨.duty, "licensee", "rebate unearned interest upon prepayment in full", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c/A", some 15⟩, [⟨.effect, "minimum rebate floor", "interest to maturity less min(10%, $75)", [], [], "", "10% or $75", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c/B", some 16⟩, [⟨.effect, "minimum rebate floor", "interest to maturity less earned simple interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 17⟩, [⟨.permission, "licensee", "perform collateral preservation duties and charge borrower", ["borrower fails agreed duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 18⟩, [⟨.permission, "loan contract", "provide borrower pays reasonable attorney fees", ["after default and referral"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s725_345 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.definition, "open-end loan plan", "plan expressly stating made under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.other, "licensee", "may permit or make advances from time to time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.other, "licensee", "debits principal and interest to an account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.other, "licensee", "calculates interest on unpaid principal balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/d", some 4⟩, [⟨.other, "borrower", "has privilege of paying balance in full or installments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 5⟩, [⟨.permission, "licensee", "make loans and receive interest under plan", [], [], "", "", "only as provided in ORS 725.340", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 6⟩, [⟨.permission, "licensee", "take security interest in property to secure plan", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "promptly release security interest", ["no balance for 12 months or paid in full"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 7⟩, [⟨.exemption, "open-end loan plan", "ORS 725.050(2), 725.340(2), 725.360(1),(2),(4) inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 8⟩, [⟨.duty, "open-end loan plan agreement", "contain names, addresses, and specified disclosures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 9⟩, [⟨.duty, "licensee", "deliver billing cycle statement to borrower", ["unpaid balance over $1 or interest imposed"], ["uncollectible or collection instituted"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s725_347 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.definition, "open-end credit card plan", "open-end loan plan with card, check, device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.other, "licensee", "issues cards, checks, or devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.other, "borrower", "may obtain advances using card or device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 3⟩, [⟨.permission, "licensee", "transact business and extend credit under plan", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "licensee", "offer plan in conjunction with noncredit features", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "noncredit features or services", "not subject to regulation under this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.duty, "licensee", "conform agreement to ORS 725.345(5)", [], ["signed application excuses name, address, date"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s725_349 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.effect, "ORS 725.210", "applies to ORS 725.345 loans and advances", [], [], "on and after September 20, 1985", "", "", [], ""⟩,
        ⟨.permission, "qualifying out-of-state licensee", "receive and hold licenses and transact business", ["license received before September 20, 1985"], [], "", "", "", [], ""⟩,
        ⟨.effect, "loans and advances", "considered business transacted where approved", [], [], "", "", "out-of-state licensees only", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_355 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.definition, "earnings", "salary, wages or other compensation for service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.prohibition, "licensee", "take assignment of earnings for loan payment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assignment of earnings", "unenforceable by assignee and revocable by assignor", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "employee", "authorize revocable deductions from earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.effect, "sale of unpaid earnings", "considered loan secured by earnings assignment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s725_360 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "licensee", "deliver English statement to borrower", [], [], "at time loan is made", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "licensee", "include borrower and licensee names and addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "licensee", "include loan amount, date, maturity or terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.duty, "licensee", "include agreed interest rate or consideration charged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [⟨.duty, "licensee", "include nature of security for loan", ["lien taken on personal property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 5⟩, [⟨.duty, "licensee", "make available plain complete payment receipt", [], [], "upon request", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 6⟩, [⟨.duty, "licensee", "permit advance payment in any amount", [], [], "at any time", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 7⟩, [⟨.duty, "licensee", "mark obligation paid or renewed indelibly", [], [], "upon full repayment or renewal", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/a", some 8⟩, [⟨.duty, "licensee", "release mortgage or security agreement, restore security", [], [], "upon repayment in full", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/b", some 9⟩, [⟨.duty, "licensee", "release UCC filing under ORS 79A.5130", [], [], "upon repayment in full", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/c", some 10⟩, [⟨.duty, "licensee", "return assignment given by borrower", [], [], "upon repayment in full", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/d", some 11⟩, [⟨.duty, "licensee", "return note or written acknowledgment of repayment", [], [], "upon repayment in full", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s725_370 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.exemption, "loans made or payable elsewhere", "chapter does not affect", ["lawful where made or payable"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_385 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "director or officer of licensee", "give defalcation information to law enforcement", ["reason to believe defalcation occurred"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "licensee", "notify director of defalcation", [], [], "within 5 days after discovery", "", "", [], ""⟩,
        ⟨.duty, "licensee", "cause audit of licensed office", ["directed by director"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s725_395 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "Director of DCBS", "give defalcation information to law enforcement", ["reason to believe defalcation occurred"], ["licensee reported under ORS 725.385"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_400 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.power, "Director of DCBS", "issue cease and desist order", ["reasonable cause of violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x37, "2", some 4⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 5⟩, [⟨.duty, "Director of DCBS", "include statement of violation facts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 6⟩, [⟨.duty, "Director of DCBS", "include provision to cease and desist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/c", some 7⟩, [⟨.duty, "Director of DCBS", "include effective date of order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/d", some 8⟩, [⟨.duty, "Director of DCBS", "include notice of contested case hearing right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 9⟩, [⟨.effect, "cease and desist order", "effective 30 days after date", [], ["hearing requested"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 10⟩, [⟨.effect, "cease and desist order", "remains in effect until withdrawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 11⟩, [⟨.power, "Director of DCBS", "remove or suspend noncomplying individual", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Director of DCBS", "removal or suspension additional to penalty", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s725_410 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.power, "Director of DCBS", "institute enforcement action or proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_505 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.power, "Director of DCBS", "adopt rules protecting borrowers and enforcing chapter", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Director of DCBS", "establish loan forms, terms, charges and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "Director of DCBS", "submit rule copy to each licensee", [], [], "before adopting rule", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s725_510 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.exemption, "person acting in good faith", "not personally liable for rule compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725_910 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.power, "Director of DCBS", "assess civil penalty up to $2,500", [], [], "", "up to $2,500", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "revoke license of violating licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.procedure, "Director of DCBS", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.duty, "Director of DCBS", "pay collected moneys to State Treasurer", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.power, "Director of DCBS", "assess penalty equal to excess interest", ["lending money without required license"], [], "", "interest exceeding 9%", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "pay moneys to Department of State Lands", [], [], "", "", "for Common School Fund", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s725_010, c_s725_015, c_s725_020, c_s725_045, c_s725_050, c_s725_060, c_s725_110, c_s725_120, c_s725_140, c_s725_145, c_s725_150, c_s725_160, c_s725_185, c_s725_190, c_s725_210, c_s725_220, c_s725_230, c_s725_235, c_s725_250, c_s725_260, c_s725_270, c_s725_310, c_s725_312, c_s725_315, c_s725_317, c_s725_319, c_s725_320, c_s725_330, c_s725_340, c_s725_345, c_s725_347, c_s725_349, c_s725_355, c_s725_360, c_s725_370, c_s725_385, c_s725_395, c_s725_400, c_s725_410, c_s725_505, c_s725_510, c_s725_910]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s725_010, c_s725_015, c_s725_020, c_s725_045, c_s725_050, c_s725_060, c_s725_110, c_s725_120, c_s725_140, c_s725_145, c_s725_150, c_s725_160, c_s725_185, c_s725_190, c_s725_210, c_s725_220, c_s725_230, c_s725_235, c_s725_250, c_s725_260, c_s725_270, c_s725_310, c_s725_312, c_s725_315, c_s725_317, c_s725_319, c_s725_320, c_s725_330, c_s725_340, c_s725_345, c_s725_347, c_s725_349, c_s725_355, c_s725_360, c_s725_370, c_s725_385, c_s725_395, c_s725_400, c_s725_410, c_s725_505, c_s725_510, c_s725_910].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T725.N0
