import UsLaw.Kernel.Norm
import States.OR.Code.T587.S0

namespace States.OR.Rules.Code.T587.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T587.«s587.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T587.«s587.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T587.«s587.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T587.«s587.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T587.«s587.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T587.«s587.090»
noncomputable abbrev x6 : Sec := States.OR.Code.T587.«s587.100»
noncomputable abbrev x7 : Sec := States.OR.Code.T587.«s587.110»
noncomputable abbrev x8 : Sec := States.OR.Code.T587.«s587.120»
noncomputable abbrev x9 : Sec := States.OR.Code.T587.«s587.130»
noncomputable abbrev x10 : Sec := States.OR.Code.T587.«s587.140»
noncomputable abbrev x11 : Sec := States.OR.Code.T587.«s587.150»
noncomputable abbrev x12 : Sec := States.OR.Code.T587.«s587.160»
noncomputable abbrev x13 : Sec := States.OR.Code.T587.«s587.190»
noncomputable abbrev x14 : Sec := States.OR.Code.T587.«s587.990»

noncomputable def c_s587_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "chapter", "provide farm grain warehousing for credit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "department", "manage, control, and make rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "department", "appoint inspectors of grain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "department", "make rules to carry out chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.procedure, "department", "set up procedures, purchase supplies, hire help", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "department", "require grain owner to maintain insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s587_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "department", "provide inspection and certify warehouse certificates", ["15 or more farmers petition"], [], "", "15 or more farmers", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_090 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "owner of grain desiring storage", "make sworn written application to department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "co-owners of grain", "sign application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner of mortgaged grain", "sign application for inspection", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "require interested persons to sign documents", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_100 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "department", "inspect grain", ["application made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "department", "obtain bag description or measure bin volume", ["grain and structure comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "department", "estimate storage and draw two samples", ["grain and structure comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.duty, "department", "number samples, seal bin, post penalty", ["grain and structure comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.duty, "department", "forward sample and obtain inspection certificates", ["grain and structure comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 5⟩, [⟨.duty, "department", "issue negotiable warehouse certificates in triplicate", [], [], "as soon as inspection certificates obtained", "", "", [], ""⟩,
        ⟨.effect, "approved certificate", "deemed issued by proper department authority", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "issue certificates in name of all owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 6⟩, [⟨.power, "department representative", "enter premises for inspection at any time", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "acceptance of warehouse certificate", "consent to entry and inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s587_110 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "department", "include consecutive number on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "department", "include date of issuance on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "department", "include structure and premises descriptions on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "department", "include grain description on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.duty, "department", "include owner names and conditions on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.duty, "department", "include encumbrance statement on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 6⟩, [⟨.duty, "department", "include delivery and sale statement on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 7⟩, [⟨.duty, "department", "include director and representative signatures on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 8⟩, [⟨.duty, "department", "include notation of inspection fee on certificate", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s587_120 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "department", "issue warehouse certificates in triplicate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "deliver original to owner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "retain one copy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "file one copy with county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "print \"Duplicate–No Value\" on copies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_130 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "department", "file warehouse certificate copy with clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "index certificate under chattel mortgages", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "pay filing fee from administration expenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filing certificate", "notice that grain is pledged", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_140 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "owner of stored grain", "exercise ordinary and prudent care", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner of stored grain", "deliver grain to marketplace without charge", ["demanded by holder", "department approves"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "holder", "demand delivery before maturity or impairment", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "owner of grain", "sell grain prior to maturity", ["department approves"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_150 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.exemption, "storage facility", "locking and sealing requirements waived", ["applicant filed approved warehouseman's bond"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "pass on and approve bond", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_160 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "computed amount of grain", "prima facie amount of the grain", ["computed by cubic measurements or bags"], [], "", "", "", [], ""⟩,
        ⟨.effect, "actual amount of grain", "determined by actual weight", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "grain owner", "deliver amount indicated by actual weight", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "grain owner", "pay value of grain shortage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_190 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "grain owners", "pay chapter administration expenses", [], [], "at inspecting and sealing", "", "", [], ""⟩,
        ⟨.duty, "department", "state paid amount in certificate", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "establish inspection fee per stored bushel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "charge for travel overtime or expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "payer", "pay fees to department", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "deposit fees in Agriculture Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "fees", "continuously appropriated to carry out chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s587_990 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.penalty, "misleading applicant", "guilty of a misdemeanor", ["knowingly states false material fact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.penalty, "seal breaker", "felony; imprisoned one to two years", ["breaks grain seal intending defraud"], [], "", "1 to 2 years", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s587_010, c_s587_020, c_s587_030, c_s587_040, c_s587_050, c_s587_090, c_s587_100, c_s587_110, c_s587_120, c_s587_130, c_s587_140, c_s587_150, c_s587_160, c_s587_190, c_s587_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s587_010, c_s587_020, c_s587_030, c_s587_040, c_s587_050, c_s587_090, c_s587_100, c_s587_110, c_s587_120, c_s587_130, c_s587_140, c_s587_150, c_s587_160, c_s587_190, c_s587_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T587.N0
