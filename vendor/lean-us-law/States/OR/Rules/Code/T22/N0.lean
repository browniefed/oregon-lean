import UsLaw.Kernel.Norm
import States.OR.Code.T22.S0

namespace States.OR.Rules.Code.T22.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T22.«s22.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T22.«s22.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T22.«s22.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T22.«s22.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T22.«s22.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T22.«s22.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T22.«s22.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T22.«s22.090»

noncomputable def c_s22_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.exemption, "state, county, or city", "furnish bond or undertaking in any action", [], [], "", "", "court in this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s22_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.permission, "party", "deposit money, credit letter, checks, or securities", [], [], "", "equal to required bond", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "party", "furnish irrevocable letter of credit to court", [], [], "", "", "criminal, protective, ORS 105.395, 125.715 matters", [], ""⟩,
        ⟨.permission, "party", "furnish irrevocable letter of credit", ["parties approve terms", "prescribed form and amount"], [], "", "", "other civil actions", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s22_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "party", "make deposit with county, city, or state treasurer", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer", "accept deposit and deliver duplicate receipt", [], [], "upon tender", "", "", [], ""⟩,
        ⟨.permission, "party", "deposit with clerk, sheriff, or jail deputy", ["required after treasurer office hours"], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk, sheriff, or jail deputy", "accept deposit, give receipts, deliver within 48h", [], [], "within 48 hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "party", "make deposit with court or clerk", [], [], "", "", "criminal case or court proceeding", [], ""⟩,
        ⟨.exemption, "party or clerk", "deliver money or securities to treasurer", [], [], "", "", "criminal case or court proceeding", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s22_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "filing duplicate receipt with court", "has same effect as furnishing bond", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court, board, commission, or clerk", "accept duplicate receipt in lieu of bond", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s22_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "court, board, or commission", "enter discharge order stating return amount", ["bond or security deposit discharged"], [], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer", "pay specified amount or return securities", ["certified discharge order presented"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court, board, or commission", "enter order of forfeiture upon records", ["bond or security deposit forfeited"], [], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer", "dispose of money or securities per order", ["certified forfeiture order presented"], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court, board, commission", "dispose of funds as treasurer would", ["money or securities in clerk's hands"], [], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer or clerk", "indorse deposited certified check to proper party", ["order requires or contemplates"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "deposited money or securities", "not subject to garnishment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s22_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "treasurer", "deposit received funds in special fund", [], [], "", "", "subject to order of proper body", [], ""⟩,
        ⟨.duty, "treasurer", "pay accumulated interest into general fund", [], ["interest coupons remain with securities"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s22_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.permission, "party", "redeem deposited funds by submitting bond", [], [], "before forfeiture", "", "", [], ""⟩,
        ⟨.permission, "party", "exchange securities for others of equal value", ["satisfactory to deposit officer", "before forfeiture"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s22_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "statutory surety references", "considered references to ORCP 82 D-G", [], ["context requires otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s22_010, c_s22_020, c_s22_030, c_s22_040, c_s22_050, c_s22_060, c_s22_070, c_s22_090]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s22_010, c_s22_020, c_s22_030, c_s22_040, c_s22_050, c_s22_060, c_s22_070, c_s22_090].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T22.N0
