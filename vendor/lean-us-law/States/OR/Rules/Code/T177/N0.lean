import UsLaw.Kernel.Norm
import States.OR.Code.T177.S0

namespace States.OR.Rules.Code.T177.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T177.«s177.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T177.«s177.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T177.«s177.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T177.«s177.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T177.«s177.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T177.«s177.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T177.«s177.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T177.«s177.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T177.«s177.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T177.«s177.080»
noncomputable abbrev x10 : Sec := States.OR.Code.T177.«s177.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T177.«s177.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T177.«s177.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T177.«s177.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T177.«s177.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T177.«s177.170»
noncomputable abbrev x16 : Sec := States.OR.Code.T177.«s177.180»
noncomputable abbrev x17 : Sec := States.OR.Code.T177.«s177.190»

noncomputable def c_s177_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Secretary of State", "take oath and give $10,000 bond", [], [], "before entering office", "$10,000", "", [], ""⟩,
        ⟨.duty, "Governor", "approve official bond of Secretary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "executive office", "preserve bond and oath", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "official bond", "not void after one recovery", [], [], "", "", "", [], ""⟩,
        ⟨.right, "State of Oregon", "prosecute bond breaches until penalty collected", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Secretary of State", "keep record of official DAS acts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Secretary of State", "affix state seal, countersign commissions, register", [], ["approbation of laws"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "Secretary of State", "keep enrolled laws; prevent unauthorized removal", [], [], "", "$100 penalty", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.duty, "Secretary of State", "keep office open during business hours", [], ["Sundays"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s177_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Secretary of State", "appoint one Deputy Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Secretary of State", "responsible for acts of Deputy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Deputy Secretary of State", "qualify by taking principal's oath", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Deputy Secretary of State", "perform any act of Secretary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Secretary of State", "employ and appoint necessary personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "personnel compensation", "paid from State Treasury within appropriation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.exemption, "office of Secretary of State", "ORS chapter 240 does not apply", [], ["subsection (4) of section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.effect, "ORS 240.165, 240.167, 240.240(3), 240.321", "apply to office of Secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "Secretary of State", "adopt merit personnel rules, policies, procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.duty, "clerks and assistants", "take oath supporting Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s177_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Secretary of State", "designate assistants to sign in secretary's name", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Secretary of State", "attest authenticity of specified official acts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.prohibition, "Secretary of State", "certify notary signature regarding allegiance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.prohibition, "Secretary of State", "certify notary signature renouncing citizenship or sovereignty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.prohibition, "Secretary of State", "certify notary signature claiming legal immunity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s177_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Secretary of State", "require corporate surety bonds for positions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "pay premiums for surety bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "Secretary of State", "require fingerprints for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "2", some 3⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x8, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x8, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x8, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x8, "2/e", some 8⟩, [], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s177_080 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "Secretary of State", "deposit congressional and state acts in library", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "Secretary of State", "provide for distribution or sale of guide", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "General Fund", "credited with proceeds from guide sales", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Secretary of State", "compile and issue Oregon Blue Book", [], [], "by February 15 odd years", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "cause Oregon Blue Book to be copyrighted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Secretary of State", "request official information for Blue Book", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state, district, county officials", "furnish requested information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "Secretary of State", "distribute Blue Book free of charge", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "recipients of free copy", "sell copies distributed under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.duty, "Secretary of State", "determine reasonable price and charge public", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "establish discount and resale prices for dealers", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "credit collected sums to Miscellaneous Receipts Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s177_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Secretary of State", "establish fee schedule for specified services", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "charge fee for specified official documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.exemption, "legislator or state officer", "exempt from fees for official certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.exemption, "commission issued by Governor", "exempt from section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s177_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.establishment, "General Fund", "establishes Secretary of State Administration Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Secretary of State Administration Division Account", "continuously appropriated for administrative support expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "Secretary of State", "keep record of Miscellaneous Receipts Account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s177_170 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Secretary of State", "establish toll-free Government Waste Hotline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "Secretary of State", "accept waste reports by any other method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "Secretary of State", "prepare and post hotline notices in offices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.duty, "Secretary of State", "publicize hotline through print and electronic media", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s177_180 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Secretary of State", "designate Division of Audits employee for reports", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "designated person", "log all waste reports received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "identity of reporting person", "confidential", [], ["subsection (3) or (5)", "waived"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "Secretary of State", "conduct initial investigation and determine further action", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "audit state agency for waste or abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.duty, "Secretary of State", "notify Oregon Government Ethics Commission of violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.duty, "Secretary of State", "notify law enforcement of potential criminal activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.effect, "investigation of report", "confidential", [], ["waste found", "decision not to investigate"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 6⟩, [⟨.power, "Secretary of State", "convey report contents to public body", [], ["reporting person objects"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 7⟩, [], true⟩,
    ⟨⟨x16, "6/a", some 8⟩, [⟨.duty, "Secretary of State", "determine in writing whether waste occurred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/b", some 9⟩, [⟨.duty, "Secretary of State", "provide copy of determination upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/c", some 10⟩, [⟨.duty, "Secretary of State", "notify involved public body and deliver findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 11⟩, [⟨.effect, "written determination and records", "disclosable public records under ORS 192", [], ["identity of reporting person"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 12⟩, [⟨.duty, "Secretary of State", "submit annual report to Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s177_190 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "Secretary of State", "purchase and furnish Oregon State Flag", ["upon written request"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "appropriated funds", "pay cost of furnishing flags", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s177_010, c_s177_020, c_s177_030, c_s177_040, c_s177_050, c_s177_060, c_s177_065, c_s177_070, c_s177_075, c_s177_080, c_s177_110, c_s177_120, c_s177_130, c_s177_140, c_s177_150, c_s177_170, c_s177_180, c_s177_190]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s177_010, c_s177_020, c_s177_030, c_s177_040, c_s177_050, c_s177_060, c_s177_065, c_s177_070, c_s177_075, c_s177_080, c_s177_110, c_s177_120, c_s177_130, c_s177_140, c_s177_150, c_s177_170, c_s177_180, c_s177_190].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T177.N0
