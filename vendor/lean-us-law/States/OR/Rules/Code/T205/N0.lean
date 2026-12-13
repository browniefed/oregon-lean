import UsLaw.Kernel.Norm
import States.OR.Code.T205.S0

namespace States.OR.Rules.Code.T205.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T205.«s205.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T205.«s205.110»
noncomputable abbrev x2 : Sec := States.OR.Code.T205.«s205.125»
noncomputable abbrev x3 : Sec := States.OR.Code.T205.«s205.126»
noncomputable abbrev x4 : Sec := States.OR.Code.T205.«s205.127»
noncomputable abbrev x5 : Sec := States.OR.Code.T205.«s205.130»
noncomputable abbrev x6 : Sec := States.OR.Code.T205.«s205.135»
noncomputable abbrev x7 : Sec := States.OR.Code.T205.«s205.140»
noncomputable abbrev x8 : Sec := States.OR.Code.T205.«s205.150»
noncomputable abbrev x9 : Sec := States.OR.Code.T205.«s205.160»
noncomputable abbrev x10 : Sec := States.OR.Code.T205.«s205.180»
noncomputable abbrev x11 : Sec := States.OR.Code.T205.«s205.190»
noncomputable abbrev x12 : Sec := States.OR.Code.T205.«s205.220»
noncomputable abbrev x13 : Sec := States.OR.Code.T205.«s205.225»
noncomputable abbrev x14 : Sec := States.OR.Code.T205.«s205.232»
noncomputable abbrev x15 : Sec := States.OR.Code.T205.«s205.234»
noncomputable abbrev x16 : Sec := States.OR.Code.T205.«s205.236»
noncomputable abbrev x17 : Sec := States.OR.Code.T205.«s205.238»
noncomputable abbrev x18 : Sec := States.OR.Code.T205.«s205.242»
noncomputable abbrev x19 : Sec := States.OR.Code.T205.«s205.244»
noncomputable abbrev x20 : Sec := States.OR.Code.T205.«s205.246»
noncomputable abbrev x21 : Sec := States.OR.Code.T205.«s205.255»
noncomputable abbrev x22 : Sec := States.OR.Code.T205.«s205.320»
noncomputable abbrev x23 : Sec := States.OR.Code.T205.«s205.323»
noncomputable abbrev x24 : Sec := States.OR.Code.T205.«s205.327»
noncomputable abbrev x25 : Sec := States.OR.Code.T205.«s205.350»
noncomputable abbrev x26 : Sec := States.OR.Code.T205.«s205.360»
noncomputable abbrev x27 : Sec := States.OR.Code.T205.«s205.365»
noncomputable abbrev x28 : Sec := States.OR.Code.T205.«s205.370»
noncomputable abbrev x29 : Sec := States.OR.Code.T205.«s205.395»
noncomputable abbrev x30 : Sec := States.OR.Code.T205.«s205.450»
noncomputable abbrev x31 : Sec := States.OR.Code.T205.«s205.455»
noncomputable abbrev x32 : Sec := States.OR.Code.T205.«s205.460»
noncomputable abbrev x33 : Sec := States.OR.Code.T205.«s205.465»
noncomputable abbrev x34 : Sec := States.OR.Code.T205.«s205.470»
noncomputable abbrev x35 : Sec := States.OR.Code.T205.«s205.510»
noncomputable abbrev x36 : Sec := States.OR.Code.T205.«s205.515»
noncomputable abbrev x37 : Sec := States.OR.Code.T205.«s205.525»
noncomputable abbrev x38 : Sec := States.OR.Code.T205.«s205.990»

noncomputable def c_s205_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "record, recorded, recording", "record or file, recorded or filed, recording or filing", [], [], "", "", "chattel mortgage statutes", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.definition, "Person", "individual or legal or commercial entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.definition, "Text", "body words and transaction names in instrument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.definition, "Transaction", "action required or permitted to be recorded", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s205_110 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "county clerk", "keep records of county governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.duty, "county clerk", "keep and affix seal of county court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.duty, "county clerk", "record county court proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.duty, "county clerk", "keep county court records, books, and papers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.duty, "county clerk", "file delivered papers in county court actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 6⟩, [⟨.duty, "county clerk", "attend terms, administer oaths, receive verdicts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/f", some 7⟩, [⟨.duty, "county clerk", "enter county court orders and judgments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/g", some 8⟩, [⟨.duty, "county clerk", "authenticate court records, files, or proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/h", some 9⟩, [⟨.duty, "county clerk", "exercise statutory powers and perform statutory duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/i", some 10⟩, [⟨.duty, "county clerk", "conform to direction of county court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 11⟩, [⟨.power, "county clerk", "take and certify proof and acknowledgments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s205_125 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "county clerk", "record name of person subject", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "county clerk", "record issuing agency or claimant name", [], [], "", "", "County Clerk Lien Record", [], ""⟩,
        ⟨.duty, "issuing agency or board", "clearly print name on order or warrant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "county clerk", "record monetary obligation and persons obligated", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.duty, "county clerk", "record date received and recorded", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.duty, "county clerk", "record full or partial lien satisfactions", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 6⟩, [⟨.duty, "submitting officer or agency", "use official letterhead and include seals", [], [], "", "", "ORS 205.130 (3)(c)(A) instruments", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g", some 7⟩, [⟨.power, "county clerk", "record other information considered necessary", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 8⟩, [⟨.effect, "recorded order or warrant", "has effect of circuit court judgment", [], [], "from recording date", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 9⟩, [⟨.effect, "monetary order or warrant", "becomes lien on person's property", [], [], "from recording date", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 10⟩, [⟨.permission, "enforcing party", "enforce recorded order under ORS 205.126", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s205_126 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.procedure, "complainant claimant or attorney", "file certified copy and verifying affidavit", [], [], "", "", "circuit court; t:after recording order", [], ""⟩,
        ⟨.procedure, "agency complainant or claimant", "commence enforcement proceedings as court judgments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.procedure, "agency complainant or claimant", "execute writ of execution", [], [], "", "", "ORS 18.252 to 18.993", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.procedure, "agency complainant or claimant", "execute proceedings in support of execution", [], [], "", "", "ORS 18.265, 18.268 and 18.270", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.procedure, "agency complainant or claimant", "execute garnishment proceedings", [], [], "", "", "ORS 18.600 to 18.850", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.procedure, "agency complainant or claimant", "renew order by recording notice", [], [], "within 10 years of recording", "", "", [], ""⟩,
        ⟨.effect, "timely notice of renewal", "extends judgment remedies under ORS 18.182", [], [], "from recording date", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 5⟩, [⟨.procedure, "renewing party", "state issuing agency or claimant name", [], [], "", "", "notice of renewal", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 6⟩, [⟨.procedure, "renewing party", "state obligated persons' names", [], [], "", "", "notice of renewal", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 7⟩, [⟨.procedure, "renewing party", "state recording date and recording reference", [], [], "", "", "notice of renewal", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 9⟩, [⟨.definition, "Agency", "state body authorized to record lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 10⟩, [⟨.definition, "Complainant or claimant", "person favored by recorded board order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s205_127 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.procedure, "recording party", "record CERCLA lien in county record", [], [], "", "", "county where real property located", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_130 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "county clerk", "safely keep and preserve title records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.duty, "county clerk", "record deeds mortgages powers and contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.duty, "county clerk", "record certificates of sale and assignments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.duty, "county clerk", "record certified copies of death records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified copy of death record", "is public record exempt from 432.350", [], [], "", "", "county deed records", [], ""⟩], true⟩,
    ⟨⟨x5, "2/d", some 5⟩, [⟨.duty, "county clerk", "record governmental real property instruments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/e", some 6⟩, [⟨.duty, "county clerk", "record acknowledged instruments affecting real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 7⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 8⟩, [⟨.duty, "county clerk", "keep deed and mortgage records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 9⟩, [⟨.duty, "county clerk", "keep statutory lien records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 10⟩, [], true⟩,
    ⟨⟨x5, "3/c/A", some 11⟩, [⟨.duty, "county clerk", "record officers' and agencies' warrants orders", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c/B", some 12⟩, [⟨.duty, "county clerk", "record real property instruments not elsewhere", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x5, "3/d", some 13⟩, [⟨.duty, "county clerk", "keep releases satisfactions assignments and amendments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/e", some 14⟩, [⟨.duty, "county clerk", "keep other recorded non-property instruments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 15⟩, [⟨.duty, "county clerk", "perform recording and indexing duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 16⟩, [⟨.exemption, "county clerk", "no liability for noncomplying instrument recording", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s205_135 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "county clerk", "require legible substitute or true copy", ["document not sufficiently legible photographically"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_140 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.permission, "interested party", "record certified transcript or use evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_150 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "county court", "provide suitable seal for county clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_160 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "county clerk", "keep direct and indirect general indexes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.duty, "county clerk", "include reception date and time", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.duty, "county clerk", "include grantors' names", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.duty, "county clerk", "include grantees' names", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.duty, "county clerk", "include nature or type of instrument", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [⟨.duty, "county clerk", "include volume page or instrument number", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f", some 7⟩, [⟨.duty, "county clerk", "include remarks", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "2/g", some 8⟩, [⟨.duty, "county clerk", "include brief description of tract", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "2/h", some 9⟩, [⟨.duty, "county clerk", "include to whom delivered", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "2/i", some 10⟩, [⟨.duty, "county clerk", "include fees received", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 11⟩, [⟨.duty, "county clerk", "enter recorded instruments alphabetically by grantors", [], [], "", "", "direct general index", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 12⟩, [], true⟩,
    ⟨⟨x9, "4/a", some 13⟩, [⟨.duty, "county clerk", "include reception date and time", [], [], "", "", "indirect general index", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 14⟩, [⟨.duty, "county clerk", "include grantees' names", [], [], "", "", "indirect general index", [], ""⟩], true⟩,
    ⟨⟨x9, "4/c", some 15⟩, [⟨.duty, "county clerk", "include grantors' names", [], [], "", "", "indirect general index", [], ""⟩], true⟩,
    ⟨⟨x9, "4/d", some 16⟩, [⟨.duty, "county clerk", "include nature or type of instrument", [], [], "", "", "indirect general index", [], ""⟩], true⟩,
    ⟨⟨x9, "4/e", some 17⟩, [⟨.duty, "county clerk", "include volume page or instrument number", [], [], "", "", "indirect general index", [], ""⟩], true⟩,
    ⟨⟨x9, "4/f", some 18⟩, [⟨.duty, "county clerk", "include remarks", [], [], "", "", "indirect general index", [], ""⟩], true⟩,
    ⟨⟨x9, "4/g", some 19⟩, [⟨.duty, "county clerk", "include brief description of tract", [], [], "", "", "indirect general index", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 20⟩, [⟨.duty, "county clerk", "enter instruments alphabetically by grantors", [], [], "", "", "indirect general index", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 21⟩, [⟨.duty, "county clerk", "note satisfaction under remarks immediately", ["instrument released or discharged"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 22⟩, [⟨.power, "county clerk", "use computer combined index in lieu", [], ["both direct and indirect indexes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7/a", some 23⟩, [⟨.duty, "county clerk", "include reception date and time", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/b", some 24⟩, [⟨.duty, "county clerk", "include grantees' names", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/c", some 25⟩, [⟨.duty, "county clerk", "include grantors' names", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/d", some 26⟩, [⟨.duty, "county clerk", "include nature or type of instrument", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/e", some 27⟩, [⟨.duty, "county clerk", "include recording number", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/f", some 28⟩, [⟨.duty, "county clerk", "include brief description of tract", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/g", some 29⟩, [⟨.duty, "county clerk", "include to whom delivered", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/h", some 30⟩, [⟨.duty, "county clerk", "include fees received", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/i", some 31⟩, [⟨.duty, "county clerk", "reference released instrument when available", [], [], "", "", "combined index", [], ""⟩], true⟩,
    ⟨⟨x9, "7/j", some 32⟩, [⟨.power, "county clerk", "require other information in combined index", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 33⟩, [⟨.duty, "county clerk", "provide public access to combined index", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s205_180 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "county clerk", "make correct entries of every instrument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "county clerk", "place certificate of reception upon instrument", [], [], "immediately upon receipt", "", "", [], ""⟩,
        ⟨.effect, "date of record", "is date of recordation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "county clerk", "enter recording fee paid in record", [], [], "immediately when recorded", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "county clerk", "return instrument writing recipient's name", [], [], "after recorded", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s205_190 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "county clerk", "maintain record and index of maps", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "create and store maps per standards", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county clerk", "no duty to record without fee", [], ["re-recording maps misrecorded pre-1919"], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "rerecord pre-1919 misrecorded maps free", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "safely keep original and recorded maps", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county clerk", "refuse recording due to land registration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_220 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "officer in charge", "receive and record certified estate records", ["fees paid"], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified copy of estate record", "prima facie evidence of original record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_225 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "association", "specified association or real estate assessment entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "association board or agent", "record statement of association information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.duty, "statement submitter", "state recorded and current association name", [], [], "", "", "information statement", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.duty, "statement submitter", "state agent or treasurer contact info", [], [], "", "", "information statement", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b/A", some 4⟩, [], false⟩,
    ⟨⟨x13, "2/b/B", some 5⟩, [], false⟩,
    ⟨⟨x13, "2/c", some 6⟩, [⟨.duty, "statement submitter", "list assessable properties per ORS 93.600", [], [], "", "", "information statement", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 7⟩, [⟨.duty, "statement submitter", "identify recorded governing instruments", [], [], "", "", "information statement", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e", some 8⟩, [⟨.duty, "statement submitter", "identify prior statements if amending", [], [], "", "", "information statement", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 9⟩, [⟨.prohibition, "statement submitter", "include unrelated information in statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 10⟩, [⟨.power, "county clerk", "charge recording fee under ORS 205.320", [], [], "", "ORS 205.320 (1)(d) fee", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s205_232 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "county clerk", "accept noncomplying instrument for recording", [], ["ORS 205.327", "out-of-state notarials", "public records"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_234 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "submitting person", "include transaction names on first page", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "submitting person", "include described persons' names on first page", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "submitting person", "include delivery recipient and address", [], [], "", "", "first page", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.duty, "submitting person", "include true consideration paid", ["fee title conveyance", "s:first page"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/e", some 5⟩, [⟨.duty, "submitting person", "include tax statement information", ["fee title conveyance", "s:first page"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/f", some 6⟩, [⟨.duty, "submitting person", "include lien record information", ["County Clerk Lien Record", "s:first page"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/g", some 7⟩, [⟨.duty, "submitting person", "include assignee mortgagee name and address", ["mortgage or deed assignment", "s:first page"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 8⟩, [⟨.permission, "submitting person", "prepare and attach cover sheet", ["first page lacks required info"], [], "", "", "", [], ""⟩,
        ⟨.effect, "errors in cover sheet", "do not affect underlying transactions", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "cover sheet", "need not be separately acknowledged", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s205_236 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "submitting person", "clearly label instrument to be recorded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.permission, "county clerk", "record instrument describing multiple transactions", ["labeled and meets listed conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.effect, "transactions on same properties", "eligible for multi-transaction recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.effect, "assignments releases satisfactions", "eligible for multi-transaction recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.effect, "ORS 311.675 liens", "eligible for multi-transaction recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 5⟩, [⟨.effect, "ORS 93.643 municipal liens", "eligible for multi-transaction recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/e", some 6⟩, [⟨.effect, "ORS 371.650 instrument", "eligible for multi-transaction recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/f", some 7⟩, [⟨.effect, "ORS 62.360 cooperative contract", "eligible for multi-transaction recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 8⟩, [⟨.duty, "county clerk", "enter multi-transaction instrument into records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 9⟩, [⟨.duty, "county clerk", "charge fee for each additional transaction", [], [], "", "fee under ORS 205.320", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 10⟩, [⟨.other, "statute", "does not abolish ORS 205.323 fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 11⟩, [⟨.effect, "unclear labeling", "does not affect validity of recordation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 12⟩, [⟨.exemption, "county clerk", "no liability for recording insufficiently labeled", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s205_238 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "county clerk", "return recorded instrument to authorized person", [], [], "within 10 business days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_242 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "office of county clerk", "establish regular recording business hours", [], [], "", "4 hours/day, 30 hours/week", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.power, "county clerk", "reduce hours below minimums", ["holiday, emergency, or safety risk"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a/A", some 3⟩, [], false⟩,
    ⟨⟨x18, "2/a/B", some 4⟩, [], false⟩,
    ⟨⟨x18, "2/a/C", some 5⟩, [], false⟩,
    ⟨⟨x18, "2/b", some 6⟩, [⟨.power, "county clerk", "reduce weekly hours for training", [], [], "", "maximum 2 closure days/year", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 8⟩, [⟨.power, "county governing body", "modify regular hours by resolution", ["fiscal emergency exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 9⟩, [⟨.power, "county governing body", "renew amend or repeal hours resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c", some 10⟩, [⟨.prohibition, "county governing body", "reduce hours beyond other nonemergency services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10]⟩

noncomputable def c_s205_244 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.permission, "interested person", "rerecord previously recorded instrument to correct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "county clerk", "record instrument presented for rerecording", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "corrected instrument", "need not be acknowledged again", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person presenting instrument", "cause rerecording certificate to be affixed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.prohibition, "person presenting instrument", "alter certified copy to correct original", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person presenting instrument", "attach unaltered certified copy to coversheet", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person presenting instrument", "include necessary attachments identified on coversheet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 5⟩, [⟨.exemption, "county clerk", "no liability for recording corrected instrument", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 4, some 5]⟩

noncomputable def c_s205_246 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.duty, "county clerk", "record financing statements under ORS 79A.5010(1)(a)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.duty, "county clerk", "record hospital and physician liens under ORS 87.565", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.duty, "county clerk", "record federal tax liens and notices under ORS 87.806", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.duty, "county clerk", "record cooperative contracts under ORS 62.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/e", some 5⟩, [⟨.duty, "county clerk", "record special district assessments attaching to real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/f", some 6⟩, [⟨.duty, "county clerk", "record lien foreclosure statements under ORS 87.202", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/g", some 7⟩, [⟨.duty, "county clerk", "record judgment copy, abstract, or liens affecting title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/h", some 8⟩, [⟨.duty, "county clerk", "record building code exemptions under ORS 455.320, 455.345", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/i", some 9⟩, [⟨.duty, "county clerk", "record construction liens under ORS 87.050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/j", some 10⟩, [⟨.duty, "county clerk", "record liens upon chattels under ORS 87.246", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/k", some 11⟩, [⟨.duty, "county clerk", "record liens on real property under ORS 87.372", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/L", some 12⟩, [⟨.duty, "county clerk", "record employee benefit plan liens under ORS 87.860", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/m", some 13⟩, [⟨.duty, "county clerk", "record attorney liens under ORS 87.455, 87.460", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/n", some 14⟩, [⟨.duty, "county clerk", "record long term care liens under ORS 87.517", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/o", some 15⟩, [⟨.duty, "county clerk", "record ambulance services liens under ORS 87.623", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/p", some 16⟩, [⟨.duty, "county clerk", "record community property records under ORS 108.530", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/q", some 17⟩, [⟨.duty, "county clerk", "record sheriff transfer of records under ORS 206.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/r", some 18⟩, [⟨.duty, "county clerk", "record corrected instruments required under ORS 205.244", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/s", some 19⟩, [⟨.duty, "county clerk", "record mineral and mining records required by statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/t", some 20⟩, [⟨.duty, "county clerk", "record copies of records certified by clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/u", some 21⟩, [⟨.duty, "county clerk", "record subdivision and partition plats under ORS 92.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/v", some 22⟩, [⟨.duty, "county clerk", "record condominiums under ORS chapter 100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/w", some 23⟩, [⟨.duty, "county clerk", "record requests for transfer or encumbrance notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/x", some 24⟩, [⟨.duty, "county clerk", "record bankruptcy documents presented under ORS 93.770", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/y", some 25⟩, [⟨.duty, "county clerk", "record written warranty agreement under ORS 701.605", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/z", some 26⟩, [⟨.duty, "county clerk", "record instrument correcting trust deed errors under ORS 86.722", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/aa", some 27⟩, [⟨.duty, "county clerk", "record final order or decision under listed statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/bb", some 28⟩, [⟨.duty, "county clerk", "record notice of substantial damage under ORS 105.780", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/cc", some 29⟩, [⟨.duty, "county clerk", "record notice of remedy under ORS 105.780", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/dd", some 30⟩, [⟨.duty, "county clerk", "record facility owner compliance affidavit under ORS 90.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 31⟩, [⟨.duty, "county clerk", "charge and collect recording fees", [], [], "", "", "ORS 205.320, 205.327, 205.350", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 32⟩, [⟨.permission, "county clerk", "maintain indexes for recorded instruments", [], [], "", "", "ORS 205.160", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s205_255 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "statutory filing requirement", "considered requirement that instruments be recorded", ["ORS 205.246 instrument", "in county clerk office"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_320 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "county clerk", "charge $5 per page for filing", [], [], "", "$5 per page", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "county clerk", "charge $5 per page for assignment/satisfaction", [], [], "", "$5 per page", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "county clerk", "charge $3.75 for each official certificate", [], [], "", "$3.75", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d/A", some 5⟩, [⟨.duty, "county clerk", "charge $5 per page for recording", [], [], "", "minimum $5; $5 per page", "", [], ""⟩,
        ⟨.definition, "page", "one side of sheet up to 14x8.5in", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d/B", some 6⟩, [⟨.duty, "page", "charge copy fees to private parties", [], [], "", "up to $3.75 search; $0.25/page", "", [], ""⟩,
        ⟨.definition, "page", "one side of sheet up to 14x8.5in", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d/C", some 7⟩, [⟨.duty, "page", "charge $3.75 for each official certificate", [], [], "", "$3.75", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e", some 8⟩, [⟨.duty, "page", "charge $25 for marriage/domestic partnership services", [], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/f", some 9⟩, [⟨.duty, "page", "charge $117 for solemnizing marriage", [], [], "", "$117", "", [], ""⟩,
        ⟨.exemption, "county clerk or deputy", "need not charge fee after hours or holidays", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "county clerk or deputy", "charge and accept personal payment if authorized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/g", some 10⟩, [⟨.duty, "county clerk or deputy", "charge fee scheduled by Secretary of State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/h", some 11⟩, [⟨.duty, "county clerk or deputy", "charge $5 for other license issued", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/i", some 12⟩, [⟨.power, "county governing body", "establish fees for other services by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/j", some 13⟩, [⟨.duty, "county clerk", "record instrument as required by ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/k", some 14⟩, [⟨.duty, "county clerk", "charge additional $5 per municipal assessment lien", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/L", some 15⟩, [⟨.duty, "county clerk", "charge additional $5 per assignment, release, satisfaction", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/m", some 16⟩, [⟨.duty, "county clerk", "charge additional $5 per additional transaction", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/n", some 17⟩, [⟨.duty, "county clerk", "charge additional $5 per additional lien", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/o", some 18⟩, [⟨.duty, "county clerk", "charge $20 or county-set fee for certificate", [], [], "", "$20 or county fee", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/p", some 19⟩, [⟨.duty, "county clerk", "charge additional $5 per additional mining claim", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/q", some 20⟩, [⟨.duty, "county clerk", "charge additional $5 per additional name/termination", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 21⟩, [⟨.duty, "county clerk", "deduct five percent of fee or tax", [], ["collected for clerk benefit"], "", "5 percent", "", [], ""⟩,
        ⟨.purpose, "deducted moneys", "expended for systems, expenses, record maintenance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "deposit deducted moneys in county records fund", [], [], "", "", "", [], ""⟩,
        ⟨.establishment, "county governing body", "establish county clerk records fund", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "deducted moneys", "no deduction from specified fees and taxes", [], ["paragraphs (a) through (e)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 22⟩, [], true⟩,
    ⟨⟨x22, "2/b", some 23⟩, [], true⟩,
    ⟨⟨x22, "2/c", some 24⟩, [], true⟩,
    ⟨⟨x22, "2/d", some 25⟩, [], true⟩,
    ⟨⟨x22, "2/e", some 26⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s205_323 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "county clerk", "charge $1 fee for recording/filing instrument", [], [], "", "$1", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "county clerk", "charge $10 fee for recording/filing instrument", [], [], "", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.duty, "county clerk", "charge $60 fee for recording/filing instrument", [], [], "", "$60", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 4⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 5⟩, [⟨.exemption, "fee-exempt instruments", "exempt from subsection (1) fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 6⟩, [⟨.exemption, "satisfaction of judgment", "exempt from subsection (1) fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 7⟩, [⟨.exemption, "internal county government instruments", "exempt from subsection (1) fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 8⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 9⟩, [⟨.exemption, "mining claim maintenance instruments", "exempt from subsection (1)(c) fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 10⟩, [⟨.exemption, "Employment Department warrants", "exempt from subsection (1)(c) fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 11⟩, [⟨.exemption, "judgment copy, abstract, or satisfaction", "exempt from subsection (1)(c) fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 12⟩, [], true⟩,
    ⟨⟨x23, "4/a", some 13⟩, [⟨.duty, "county clerk", "deposit subsection (1)(a) fee in OLISF", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 14⟩, [], true⟩,
    ⟨⟨x23, "4/b/A", some 15⟩, [⟨.duty, "county clerk", "credit five percent of fee to county", [], [], "", "5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b/B", some 16⟩, [⟨.duty, "county clerk", "credit five percent to county clerk", [], [], "", "5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b/C", some 17⟩, [⟨.duty, "county clerk", "deposit 90 percent in County Assessment Fund", [], [], "", "90 percent", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/c", some 18⟩, [⟨.duty, "county clerk", "deposit subsection (1)(c) fee in Assessment Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 19⟩, [⟨.exemption, "Revenue Department and tax collectors", "exempt from paying subsection (1)(c) fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s205_327 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "county clerk", "record nonstandard instrument and collect $20 penalty", ["instrument violates ORS 205.232 or 205.234"], [], "in advance", "$20 penalty", "", [], ""⟩,
        ⟨.effect, "$20 penalty", "is in addition to recording fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_350 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "county governing body", "set plat approval and recording fees", [], [], "", "", "by ordinance", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_360 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "clerk of county court", "receive and receipt for probate fees", [], [], "", "", "specifying amount, payer, and proceeding", [], ""⟩,
        ⟨.penalty, "clerk of county court", "withhold clerk salary until matter rectified", ["fees unaccounted, uncollected, or duty neglected"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_365 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "county clerk", "pay Lien Record fees to county treasurer", [], [], "within first 10 days of month", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "deposit Lien Record fees in separate account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "county clerk", "used exclusively for maintaining County Lien Record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_370 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "payer", "pay county court trial fees to clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "keep fee book account of trial fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "pay trial fees to county treasurer", [], [], "as often as once monthly", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "take duplicate receipts, filing one in office", [], [], "", "", "", [], ""⟩,
        ⟨.right, "clerk of court", "retain one duplicate receipt as private property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "exhibit sworn annual trial fee statement", [], [], "at annual accounting", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_395 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.exemption, "state officer or agency", "not required to pay fees in advance", [], [], "", "", "entry in County Clerk Lien Record", [], ""⟩,
        ⟨.duty, "county clerk", "provide monthly itemized recording statement to agency", [], ["ORS 137.270"], "on 10th day of month", "", "", [], ""⟩,
        ⟨.duty, "state officer or agency", "promptly pay amount due county", [], [], "upon receipt of itemized statement", "", "", [], ""⟩,
        ⟨.power, "county clerk", "charge prescribed recording fees for lien record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_450 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.definition, "Encumbrance", "claim, lien, charge or binding liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.definition, "Encumbrance claimant", "person purportedly benefiting from encumbrance filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.definition, "Federal official or employee", "employee of government under 28 USC 2671", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.definition, "Filing", "filing or recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 4⟩, [⟨.definition, "Invalid claim of encumbrance", "claim of encumbrance not valid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 5⟩, [⟨.definition, "Property", "real and personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7", some 6⟩, [⟨.definition, "State or local official or employee", "official, employee or agent of listed entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7/a", some 7⟩, [], true⟩,
    ⟨⟨x30, "7/b", some 8⟩, [], true⟩,
    ⟨⟨x30, "7/c", some 9⟩, [], true⟩,
    ⟨⟨x30, "7/d", some 10⟩, [], true⟩,
    ⟨⟨x30, "7/e", some 11⟩, [], true⟩,
    ⟨⟨x30, "8", some 12⟩, [⟨.definition, "Valid claim of encumbrance", "statutory, consensual, or court-imposed encumbrance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8/a", some 13⟩, [], true⟩,
    ⟨⟨x30, "8/b", some 14⟩, [], true⟩,
    ⟨⟨x30, "8/c", some 15⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s205_455 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.prohibition, "person or county", "accept invalid claim of encumbrance for filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.prohibition, "person or county", "accept encumbrance against official without court order", [], ["accompanied by court order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.effect, "unauthorized encumbrance against official", "invalid claim of encumbrance with no effect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.duty, "filing officer", "accept notice of invalid encumbrance", ["invalid encumbrance against official was accepted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x31, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x31, "4/c", some 6⟩, [], true⟩,
    ⟨⟨x31, "5", some 7⟩, [⟨.procedure, "attorney", "use statutory form for invalid encumbrance notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6", some 8⟩, [⟨.duty, "attorney", "post notice at courthouse; mail to claimant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "7", some 9⟩, [⟨.exemption, "person or county", "immune from liability for accepting encumbrance filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "8", some 10⟩, [⟨.effect, "filing notice of invalid encumbrance", "clears title to all affected property", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s205_460 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "person with encumbered property", "petition circuit court for show-cause order", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "circuit court", "schedule hearing at least seven days later", [], [], ">=7 days after order", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "petitioner", "state grounds in petition supported by affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.procedure, "petitioner", "petition and affidavit in statutory form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/v", some 3⟩, [], true⟩,
    ⟨⟨x32, "3/_1", some 5⟩, [], true⟩,
    ⟨⟨x32, "3/_1/1", some 6⟩, [], true⟩,
    ⟨⟨x32, "3/_1/2", some 7⟩, [], true⟩,
    ⟨⟨x32, "3/_1/3", some 8⟩, [], true⟩,
    ⟨⟨x32, "3/_1/4", some 9⟩, [], true⟩,
    ⟨⟨x32, "4", some 10⟩, [], true⟩,
    ⟨⟨x32, "4/a", some 11⟩, [⟨.procedure, "petitioner", "serve petition and order under ORCP 7", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/b", some 12⟩, [⟨.procedure, "petitioner", "mail copy to claimant's last address", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "mailed notice", "effective upon postal deposit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 13⟩, [⟨.procedure, "circuit court", "order to show cause in statutory form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/v", some 14⟩, [], true⟩,
    ⟨⟨x32, "5/_1", some 15⟩, [], true⟩,
    ⟨⟨x32, "6", some 16⟩, [⟨.duty, "circuit court", "strike and release invalid claim of encumbrance", ["court determines encumbrance invalid"], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "award costs and fees to petitioner", ["court determines encumbrance invalid"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "issue order stating encumbrance is valid", ["court determines encumbrance valid"], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "award costs and fees to claimant", ["court determines encumbrance valid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7", some 17⟩, [], true⟩,
    ⟨⟨x32, "7/a", some 18⟩, [⟨.exemption, "banking institution or subsidiary", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/b", some 19⟩, [⟨.exemption, "bank or thrift holding company", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/c", some 20⟩, [⟨.exemption, "credit union", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/d", some 21⟩, [⟨.exemption, "consumer finance company", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/e", some 22⟩, [⟨.exemption, "mortgage banker, broker or servicer", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/f", some 23⟩, [⟨.exemption, "insurer", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8", some 24⟩, [], true⟩,
    ⟨⟨x32, "8/a", some 25⟩, [⟨.exemption, "federal officer or agency", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8/b", some 26⟩, [⟨.exemption, "state officer or agency", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8/c", some 27⟩, [⟨.exemption, "local government officer or agency", "procedure in this section unavailable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s205_465 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.effect, "claim of encumbrance against official", "invalid without court order authorizing filing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_470 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.penalty, "person knowingly filing invalid encumbrance", "liable for >=$5,000 or actual damages", [], [], "", ">=$5,000", "", [], ""⟩,
        ⟨.penalty, "person willfully refusing to release encumbrance", "liable for damages, costs and fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s205_510 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "county clerk", "act or have partner act as attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.prohibition, "Multnomah County clerk or deputy", "practice law or have partner practice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s205_515 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "clerk of circuit court", "docket satisfaction in same judgment docket", ["order docketed before October 3 1989"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.power, "officer or agency", "transfer docketed order to lien record", ["order docketed before October 3 1989"], [], "", "", "", [], ""⟩,
        ⟨.effect, "transferred order or warrant", "continues lien created by original docketing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.duty, "clerk of circuit court", "supply certified copy of docketed order", ["requested by officer or agency"], [], "", "", "", [], ""⟩,
        ⟨.permission, "officer or agency", "record certified copy in lien record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "officer or agency", "return recorded original copy to clerk", [], [], "as soon as possible", "", "", [], ""⟩,
        ⟨.duty, "clerk of circuit court", "enter notation of lien record recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.effect, "section", "does not affect or mandate transfers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s205_525 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.effect, "interest on penalty imposed by order", "runs from final order at judgment rate", [], ["paid within time allowed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.effect, "order or warrant", "satisfied by payment of amount due", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "issuing agency or officer", "record full satisfaction in each county", ["order or warrant fully satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.power, "issuing agency or officer", "release lien of order or warrant", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "issuing agency or officer", "record release in county lien record", [], [], "", "", "", [], ""⟩,
        ⟨.power, "issuing agency or officer", "recover recording or indexing cost in advance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s205_990 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.penalty, "violating officer", "guilty of official misconduct under 162.415", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s205_010, c_s205_110, c_s205_125, c_s205_126, c_s205_127, c_s205_130, c_s205_135, c_s205_140, c_s205_150, c_s205_160, c_s205_180, c_s205_190, c_s205_220, c_s205_225, c_s205_232, c_s205_234, c_s205_236, c_s205_238, c_s205_242, c_s205_244, c_s205_246, c_s205_255, c_s205_320, c_s205_323, c_s205_327, c_s205_350, c_s205_360, c_s205_365, c_s205_370, c_s205_395, c_s205_450, c_s205_455, c_s205_460, c_s205_465, c_s205_470, c_s205_510, c_s205_515, c_s205_525, c_s205_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s205_010, c_s205_110, c_s205_125, c_s205_126, c_s205_127, c_s205_130, c_s205_135, c_s205_140, c_s205_150, c_s205_160, c_s205_180, c_s205_190, c_s205_220, c_s205_225, c_s205_232, c_s205_234, c_s205_236, c_s205_238, c_s205_242, c_s205_244, c_s205_246, c_s205_255, c_s205_320, c_s205_323, c_s205_327, c_s205_350, c_s205_360, c_s205_365, c_s205_370, c_s205_395, c_s205_450, c_s205_455, c_s205_460, c_s205_465, c_s205_470, c_s205_510, c_s205_515, c_s205_525].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s205_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T205.N0
