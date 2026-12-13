import UsLaw.Kernel.Norm
import States.OR.Code.T548.S0

namespace States.OR.Rules.Code.T548.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T548.«s548.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T548.«s548.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T548.«s548.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T548.«s548.050»
noncomputable abbrev x4 : Sec := States.OR.Code.T548.«s548.105»
noncomputable abbrev x5 : Sec := States.OR.Code.T548.«s548.110»
noncomputable abbrev x6 : Sec := States.OR.Code.T548.«s548.115»
noncomputable abbrev x7 : Sec := States.OR.Code.T548.«s548.120»
noncomputable abbrev x8 : Sec := States.OR.Code.T548.«s548.300»
noncomputable abbrev x9 : Sec := States.OR.Code.T548.«s548.305»
noncomputable abbrev x10 : Sec := States.OR.Code.T548.«s548.310»
noncomputable abbrev x11 : Sec := States.OR.Code.T548.«s548.315»
noncomputable abbrev x12 : Sec := States.OR.Code.T548.«s548.320»
noncomputable abbrev x13 : Sec := States.OR.Code.T548.«s548.325»
noncomputable abbrev x14 : Sec := States.OR.Code.T548.«s548.330»
noncomputable abbrev x15 : Sec := States.OR.Code.T548.«s548.335»
noncomputable abbrev x16 : Sec := States.OR.Code.T548.«s548.340»
noncomputable abbrev x17 : Sec := States.OR.Code.T548.«s548.345»
noncomputable abbrev x18 : Sec := States.OR.Code.T548.«s548.350»
noncomputable abbrev x19 : Sec := States.OR.Code.T548.«s548.355»
noncomputable abbrev x20 : Sec := States.OR.Code.T548.«s548.360»
noncomputable abbrev x21 : Sec := States.OR.Code.T548.«s548.365»
noncomputable abbrev x22 : Sec := States.OR.Code.T548.«s548.370»
noncomputable abbrev x23 : Sec := States.OR.Code.T548.«s548.400»
noncomputable abbrev x24 : Sec := States.OR.Code.T548.«s548.405»
noncomputable abbrev x25 : Sec := States.OR.Code.T548.«s548.410»
noncomputable abbrev x26 : Sec := States.OR.Code.T548.«s548.415»
noncomputable abbrev x27 : Sec := States.OR.Code.T548.«s548.505»
noncomputable abbrev x28 : Sec := States.OR.Code.T548.«s548.510»
noncomputable abbrev x29 : Sec := States.OR.Code.T548.«s548.515»
noncomputable abbrev x30 : Sec := States.OR.Code.T548.«s548.520»
noncomputable abbrev x31 : Sec := States.OR.Code.T548.«s548.705»
noncomputable abbrev x32 : Sec := States.OR.Code.T548.«s548.710»
noncomputable abbrev x33 : Sec := States.OR.Code.T548.«s548.715»
noncomputable abbrev x34 : Sec := States.OR.Code.T548.«s548.900»
noncomputable abbrev x35 : Sec := States.OR.Code.T548.«s548.905»
noncomputable abbrev x36 : Sec := States.OR.Code.T548.«s548.910»
noncomputable abbrev x37 : Sec := States.OR.Code.T548.«s548.915»
noncomputable abbrev x38 : Sec := States.OR.Code.T548.«s548.920»
noncomputable abbrev x39 : Sec := States.OR.Code.T548.«s548.925»
noncomputable abbrev x40 : Sec := States.OR.Code.T548.«s548.930»
noncomputable abbrev x41 : Sec := States.OR.Code.T548.«s548.935»
noncomputable abbrev x42 : Sec := States.OR.Code.T548.«s548.940»
noncomputable abbrev x43 : Sec := States.OR.Code.T548.«s548.945»
noncomputable abbrev x44 : Sec := States.OR.Code.T548.«s548.950»
noncomputable abbrev x45 : Sec := States.OR.Code.T548.«s548.955»

noncomputable def c_s548_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "landowners", "organize irrigation, drainage, or flood district", ["lands subject to corporation assessment"], [], "", "", "", [], ""⟩,
        ⟨.power, "organized district", "assume valid obligations and issue bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "drainage or irrigation district", "sell or dispose of unnecessary lands", [], [], "", "", "", [], ""⟩,
        ⟨.power, "authorized district officers", "execute conveyances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "governing board", "declare unnecessary fund balance by resolution", ["necessity for maintaining fund ceased"], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board", "transfer balance to O&M or general", [], [], "forthwith", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "board of directors or supervisors", "contract for insurance covering officers, employees", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "officer or employee contributions", "shall only be voluntary", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to procure insurance", "not negligence or lack of diligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "district", "agree to pay insurance premiums", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "section", "part of applicable district laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.definition, "related services", "includes services of licensed chiropractor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s548_105 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "board of directors or supervisors", "commence special proceedings in circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.procedure, "circuit court", "examine legality of district organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.procedure, "circuit court", "examine legality of bond issuance, sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.procedure, "circuit court", "examine county court declaration or election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.procedure, "circuit court", "examine board order on boundaries, election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [⟨.procedure, "circuit court", "examine board order levying assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 6⟩, [⟨.procedure, "circuit court", "examine board order for bond issue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/g", some 7⟩, [⟨.procedure, "circuit court", "examine validity of United States contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 8⟩, [⟨.procedure, "circuit court", "examine proceedings jointly or separately", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s548_110 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "proceedings under ORS 548.105", "in nature of proceeding in rem", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "parties", "follow nonjury civil practice and procedure", [], ["otherwise provided in ORS 548.105-548.115"], "", "", "", [], ""⟩,
        ⟨.procedure, "circuit court", "obtain jurisdiction by published notice", [], [], "once a week for three weeks", "", "", [], ""⟩,
        ⟨.effect, "jurisdiction of court", "complete within 10 days after publication", [], [], "within 10 days after publication", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.right, "any interested person", "appear and contest validity", [], [], "before expiration of 10 days", "", "", [], ""⟩,
        ⟨.duty, "court", "speedily try proceeding and render judgment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "judge of court", "make order or judgment in vacation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "act of judge in vacation", "shall be the act of court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.right, "any party", "appeal to Court of Appeals", [], [], "within 30 days after judgment", "", "", [], ""⟩,
        ⟨.duty, "Court of Appeals", "hear and determine appeal", [], [], "within three months of appeal", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "court", "disregard nonprejudicial error, irregularity, or omission", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "approve or disapprove proceedings in part", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "allow and apportion court costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s548_115 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "qualified elector", "bring proceeding to determine validity", ["order or act under ORS 548.105"], [], "within 30 days of entry; within 30 days of act", "", "circuit court of district's county", [], ""⟩,
        ⟨.duty, "qualified elector", "name board of directors as defendants", [], [], "", "", "validity proceeding", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "plaintiff", "serve summons on directors personally", ["director within county"], [], "", "", "", [], ""⟩,
        ⟨.permission, "plaintiff", "serve directors by publication", [], ["director within county"], "", "", "", [], ""⟩,
        ⟨.effect, "service of summons", "deemed complete within 10 days", [], [], "within 10 days of personal service; within 10 days of publication", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.procedure, "circuit court", "try proceeding like district-brought proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.prohibition, "any person", "contest proceeding except under ORS 548.105-548.115", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s548_120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "adjudication judgments", "validated and effective for all purposes", ["proceedings under ORS 548.105", "notice under ORS 548.110 published"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_300 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.power, "district board", "contract with state agency for refunding indebtedness", ["for best interests of district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.power, "district board", "contract with state agency for refunding taxes", ["for best interests of district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.power, "district board", "contract with state agency for financing works", ["for best interests of district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.prohibition, "state governmental agency", "exceed total outstanding indebtedness refunded", [], ["loan for non-refunding purpose"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s548_305 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.power, "district board", "contract with federal agency for refunding indebtedness", ["for best interests of district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.power, "district board", "contract with federal agency for refunding taxes", ["for best interests of district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.power, "district board", "contract with federal agency for financing works", ["for best interests of district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.prohibition, "federal governmental agency", "exceed total outstanding indebtedness refunded", [], ["loan for non-refunding purpose"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s548_310 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "prior federal contracts and bonds", "declared valid", ["entered before November 15 1935", "comply with ORS 548.305"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_315 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "district board", "issue bonds to execute contract", ["approval of district electors"], [], "mature in not over 40 years", "", "", [], ""⟩,
        ⟨.effect, "district bonds", "general obligations paid by district revenues", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district real property owners", "liable for bond charges or assessments", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "district board", "release land or relieve assessments by contract", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_320 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.permission, "contract", "provide for lien docket furnished to clerk", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "charge on land", "lien with priority over non-tax liens", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district", "provide lien docket as prescribed by law", ["contract lacks lien docket"], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax sale of district lands", "does not extinguish future lien", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_325 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "district board", "impose annual charge up to 50 cents", ["provided in contract"], [], "", "up to 50 cents per acre", "", [], ""⟩,
        ⟨.duty, "district treasurer", "place charge moneys in emergency fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "use emergency fund to supplement bond fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district treasurer", "disburse emergency fund upon board order", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_330 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "district refunding bonds", "legal and binding obligations of district", ["authorized pursuant to ORS 548.305-548.325"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_335 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "district", "commence proceeding in rem for constructive consent", ["contract under ORS 548.305-548.325", "accepted by over 90 percent"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "file verified petition in county circuit court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_340 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "district", "recite plan, consenting percentage, and efforts", [], [], "", "not less than 90 percent", "petition to circuit court", [], ""⟩,
        ⟨.duty, "district", "state known holders and show diligent search", [], [], "", "", "petition to circuit court", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_345 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "court judge", "authorize publication of notice", ["diligent efforts shown"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "publish notice of proposed refunding plan", [], [], "at least four consecutive weeks", "", "in three designated newspapers", [], ""⟩,
        ⟨.duty, "district", "require written dissent in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "district", "serve notice personally on known resident holders", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "mail notice to known nonresident holders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "dissenting holder", "file written dissent in court", [], [], "within 90 days of first publication; within 90 days of service; within 90 days of mailing", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.effect, "holder failing to file objection", "deemed to have consented to refunding", [], [], "after expiration of 90 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s548_350 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "district", "file verified return of service and publication", [], [], "after expiration of 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "court", "enter judgment determining nonobjecting holders consented", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "court", "direct deposit of cash or bonds with treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "indebtedness held by nonobjecting holders", "deemed paid upon deposit with treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay holders and cancel surrendered indebtedness", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "holders of indebtedness", "deemed to have notice of proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s548_355 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "circuit court procedure", "action in rem not triable to jury", [], [], "", "", "ORS 548.340 to 548.350", [], ""⟩,
        ⟨.right, "affected holder or interested party", "appeal to Court of Appeals", [], [], "within 30 days after judgment", "", "", [], ""⟩,
        ⟨.duty, "court", "disregard nonprejudicial error, irregularity or omission", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "allow and apportion costs between parties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_360 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.permission, "county treasurer", "deposit moneys and securities with State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_365 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "State Treasurer", "act as depositary for district creditors", ["federal loan authorized for refinancing indebtedness"], [], "", "", "", [], ""⟩,
        ⟨.effect, "prior Reclamation Commission acts", "ratified and confirmed", [], [], "before March 4 1935", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_370 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "district board", "cancel or compromise special assessments", ["refunding indebtedness through federal agency"], [], "", "", "", [], ""⟩,
        ⟨.power, "district board", "make notation of cancellation upon records", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_400 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "headquartered county treasurer", "accept deposits of reorganizing district indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "headquartered county treasurer", "deposit received indebtedness with State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s548_405 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "county treasurer", "surrender securities or moneys to claimant", ["claimant satisfies treasurer of loss", "surety bond filed under ORS 548.415"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_410 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "county treasurer", "surrender securities or moneys to claimant", ["claimant proves entitlement", "certificate surrendered", "bond filed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_415 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "claimant", "file surety bond in required amount", [], [], "", "double value, or single value with licensed surety", "ORS 548.405 or 548.410", [], ""⟩,
        ⟨.effect, "surety bond", "indemnifies treasurer, employees, and rightful owners", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_505 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.power, "district", "relist, reassess and relevy uncollected assessment", ["erroneous proceeding or assessment adjudged void"], [], "", "", "under ORS 311.120", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_510 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "district", "reassess void similar assessments within five years", ["levy declared void by competent court"], [], "within five years of judgment", "", "", [], ""⟩,
        ⟨.duty, "district", "credit prior payments made on void assessments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_515 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.procedure, "district", "relevy assessments using currently authorized officers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_520 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "ORS 548.370 cancellation authority", "applies to lawful relevy or reassessment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_705 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "district board", "file bankruptcy petition in Federal District Court", ["subsequent to debt default"], [], "", "", "", [], ""⟩,
        ⟨.effect, "State of Oregon", "consents to, authorizes, and confirms proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_710 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "irrigation or drainage district", "deliver authorized bonds to creditors", ["district filed bankruptcy petition"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_715 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "irrigation or drainage district", "obtain constructive consent of creditors", ["contract entered with 80% holders"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_900 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.definition, "District", "irrigation or drainage district", [], [], "", "", "ORS 548.900 to 548.955", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.definition, "District board", "board of directors or supervisors", [], [], "", "", "ORS 548.900 to 548.955", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s548_905 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "majority electors and landowners", "petition dissolution or reorganization of district", [], [], "", "at least one-half assessed acres", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.duty, "petition", "state filed under ORS 548.900-548.955", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.duty, "petition", "state name of district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 4⟩, [⟨.duty, "petition", "state nature and terms of plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/d", some 5⟩, [⟨.duty, "petition", "state estimated cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/e", some 6⟩, [⟨.duty, "petition", "describe district assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/f", some 7⟩, [⟨.duty, "petition", "describe outstanding indebtedness and nonassenting provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 8⟩, [⟨.prohibition, "dissolution or reorganization", "impair rights of district creditor", [], [], "", "", "", [], ""⟩,
        ⟨.right, "district creditor", "enforce rights despite dissolution or reorganization", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s548_910 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.procedure, "signer of petition", "add signature date residence and acreage", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "signer", "= | state assessment roll county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "legal representative signer", "attach certified copy of authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.prohibition, "person", "withdraw name after petition filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.permission, "petitioners", "designate up to three chief petitioners", [], [], "", "at most 3 persons", "", [], ""⟩,
        ⟨.effect, "petition", "may consist of separate counterparts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s548_915 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.prohibition, "district secretary", "accept petition signed over six months", [], [], "within six months first signature", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "file petition with district secretary", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "file all certified counterparts together", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "county clerk and district secretary", "examine petition and determine qualified signers", [], [], "within 10 days after offer", "", "", [], ""⟩,
        ⟨.duty, "district secretary", "file petition", ["requisite signers have signed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district secretary", "notify chief petitioners", ["requisite signers have not signed"], [], "", "", "", [], ""⟩,
        ⟨.power, "district secretary", "return petition to petitioners", ["requisite signers have not signed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.prohibition, "district secretary", "file petition without attached certificate", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county clerk and district secretary", "certify comparison of signatures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s548_920 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "district secretary", "publish notice of filing in newspapers", ["petition accepted and filed", "t:within 30 days after filing"], [], "", "", "", [], ""⟩,
        ⟨.permission, "district secretary", "publish notice by radio and television", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.duty, "published notice", "state petition has been filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.duty, "published notice", "state petition copy available for fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 4⟩, [⟨.duty, "published notice", "state board will file court petition", [], ["election requested within 30 days", "a:not less than 10 percent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 5⟩, [⟨.duty, "election petition", "sign per ORS 548.915 (1)", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "election petition", "subject to ORS 548.915 (2)-(3) examination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s548_925 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "district board", "call special election", [], [], "within 10 days; 30-60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "district board", "publish notice of election for three weeks", [], [], "once a week, three weeks", "", "", [], ""⟩,
        ⟨.permission, "district board", "publish notice by radio and television", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.duty, "notice", "state election date and submission proposal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.procedure, "district board", "hold election under irrigation district laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district board", "use specified ballot form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s548_930 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "district board", "deny petition and cease action", ["majority electors representing half acres opposed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district board", "file petition in circuit court", ["majority voted for dissolution/reorganization", "t:within 60 days after election"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district board", "attach copy of electors' petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "district board", "file petition in circuit court", ["election petition not filed", "t:within 90 days of notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s548_935 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.procedure, "circuit court", "conduct proceeding in rem without jury", [], [], "", "", "", [], ""⟩,
        ⟨.right, "party", "appeal judgment in same manner as equity", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "appoint masters or referees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "approve, disapprove, or amend plan", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "order district to continue existence", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "provide for asset sale or transfer", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "require transferee to assume indebtedness", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "determine assessments, liabilities, water rights, sales", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "make provision for payment of indebtedness", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_940 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.procedure, "petitioner", "gain jurisdiction by published summons", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "mail summons and petition to electors, landowners, creditors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.duty, "petitioner", "serve Water Resources Commission with summons", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s548_945 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.prohibition, "circuit court", "enter judgment without Secretary's written assent", ["district contracted with United States"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_950 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.right, "interested party", "appear in proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "allow and divide or tax costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s548_955 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.duty, "judgment", "order clerk to file certified copies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s548_005, c_s548_010, c_s548_015, c_s548_050, c_s548_105, c_s548_110, c_s548_115, c_s548_120, c_s548_300, c_s548_305, c_s548_310, c_s548_315, c_s548_320, c_s548_325, c_s548_330, c_s548_335, c_s548_340, c_s548_345, c_s548_350, c_s548_355, c_s548_360, c_s548_365, c_s548_370, c_s548_400, c_s548_405, c_s548_410, c_s548_415, c_s548_505, c_s548_510, c_s548_515, c_s548_520, c_s548_705, c_s548_710, c_s548_715, c_s548_900, c_s548_905, c_s548_910, c_s548_915, c_s548_920, c_s548_925, c_s548_930, c_s548_935, c_s548_940, c_s548_945, c_s548_950, c_s548_955]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s548_005, c_s548_010, c_s548_015, c_s548_050, c_s548_105, c_s548_110, c_s548_115, c_s548_120, c_s548_300, c_s548_305, c_s548_310, c_s548_315, c_s548_320, c_s548_325, c_s548_330, c_s548_335, c_s548_340, c_s548_345, c_s548_350, c_s548_355, c_s548_360, c_s548_365, c_s548_370, c_s548_400, c_s548_405, c_s548_410, c_s548_415, c_s548_505, c_s548_510, c_s548_515, c_s548_520, c_s548_705, c_s548_710, c_s548_715, c_s548_900, c_s548_905, c_s548_910, c_s548_915, c_s548_920, c_s548_925, c_s548_930, c_s548_935, c_s548_940, c_s548_945, c_s548_950, c_s548_955].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T548.N0
