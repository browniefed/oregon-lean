import UsLaw.Kernel.Norm
import States.OR.Code.T370.S0

namespace States.OR.Rules.Code.T370.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T370.«s370.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T370.«s370.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T370.«s370.031»
noncomputable abbrev x3 : Sec := States.OR.Code.T370.«s370.120»
noncomputable abbrev x4 : Sec := States.OR.Code.T370.«s370.130»
noncomputable abbrev x5 : Sec := States.OR.Code.T370.«s370.140»
noncomputable abbrev x6 : Sec := States.OR.Code.T370.«s370.150»
noncomputable abbrev x7 : Sec := States.OR.Code.T370.«s370.160»
noncomputable abbrev x8 : Sec := States.OR.Code.T370.«s370.170»
noncomputable abbrev x9 : Sec := States.OR.Code.T370.«s370.180»
noncomputable abbrev x10 : Sec := States.OR.Code.T370.«s370.200»
noncomputable abbrev x11 : Sec := States.OR.Code.T370.«s370.240»

noncomputable def c_s370_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "county", "issue bonds for permanent county roads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "county", "use bond moneys for permanent public roads", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "construct permanent roads under exclusive jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s370_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "county court", "prepare plans and specifications of roads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "county court", "invite bids conforming to plans and specifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "county court", "receive and consider bids conforming to plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.power, "county court", "reject any and all bids", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s370_031 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "procedure under section", "determines whether county issues bonds by election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.power, "county court", "order bond election on its own resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "county court", "order bond election when petition is filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.procedure, "petitioners", "prepare, circulate and file petition under ORS 250", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.procedure, "petitioners", "comply with county charter initiative petition requirements", ["ORS 250.155 applies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 6⟩, [⟨.duty, "order calling election", "specify bond amount, term and maximum interest rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 7⟩, [⟨.permission, "order calling election", "specify roads, minimum expenditures, beginnings and termini", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 8⟩, [⟨.duty, "county court", "publish election notice in designated newspaper", [], [], "4 to 15 days before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 9⟩, [⟨.prohibition, "county court", "hold more than one election per 12-month period", [], [], "", "max 1 per 12 months", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s370_120 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "county court", "use bond money on undesignated road", ["order designates particular roads"], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "expend bond money on proper permanent roads", ["order does not designate particular roads"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s370_130 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "county court", "enter order in journal declaring election results", ["majority favors issuing bonds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "journal order", "conclusive as to regularity of proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "county court", "designate total assessed valuation in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "county court", "designate unpaid road debts and liabilities in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.effect, "journal order", "prima facie evidence of valuation and indebtedness", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s370_140 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "county court", "cause bonds to be issued under ORS 287A", [], [], "after entering journal order", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s370_150 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "county court", "issue serial bonds redeemable each year", ["bond issuance authorized by election"], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "use redemption fund each year to redeem bonds", ["bonds issued with serial redemption reservation"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s370_160 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "county court", "issue redeemable term or serial bonds", [], [], "", "", "interest-paying dates specified in bonds", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s370_170 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "county court", "set aside special fund for bond payment", [], [], "annually starting fourth year until maturity", "", "", [], ""⟩,
        ⟨.duty, "county court", "provide separate redemption fund for each series", ["bonds issued in different series"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s370_180 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "county", "add bond redemption and interest to general levy", [], [], "", "", "all taxable property within county", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s370_200 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "county treasurer", "loan bond redemption funds", ["sufficient funds", "county court approves", "first mortgage"], [], "", "6 percent interest per year", "", [], ""⟩,
        ⟨.procedure, "loan applicant", "apply in writing stating amount and security", [], [], "", "", "to county treasurer", [], ""⟩,
        ⟨.procedure, "county court", "number and pass upon applications consecutively", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "require title abstract and DA written opinion", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "authorize or reject any loan", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county treasurer", "loan over 50 percent of assessed valuation", [], [], "", "max 50 percent assessed valuation", "", [], ""⟩,
        ⟨.prohibition, "county", "incur expense in loaning redemption funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s370_240 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "county court", "issue warrants in lieu of authorized bonds", ["bond issuance authorized by election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "warrants", "denominations of $50 or multiples to $1,000", [], [], "", "$50 to $1,000; bond interest rate", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "warrants", "not due at specified time; redeemable anytime", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s370_010, c_s370_020, c_s370_031, c_s370_120, c_s370_130, c_s370_140, c_s370_150, c_s370_160, c_s370_170, c_s370_180, c_s370_200, c_s370_240]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s370_010, c_s370_020, c_s370_031, c_s370_120, c_s370_130, c_s370_140, c_s370_150, c_s370_160, c_s370_170, c_s370_180, c_s370_200, c_s370_240].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T370.N0
