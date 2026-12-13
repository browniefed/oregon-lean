import UsLaw.Kernel.Norm
import States.OR.Code.T474.S0

namespace States.OR.Rules.Code.T474.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T474.«s474.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T474.«s474.007»
noncomputable abbrev x2 : Sec := States.OR.Code.T474.«s474.011»
noncomputable abbrev x3 : Sec := States.OR.Code.T474.«s474.015»
noncomputable abbrev x4 : Sec := States.OR.Code.T474.«s474.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T474.«s474.035»
noncomputable abbrev x6 : Sec := States.OR.Code.T474.«s474.045»
noncomputable abbrev x7 : Sec := States.OR.Code.T474.«s474.055»
noncomputable abbrev x8 : Sec := States.OR.Code.T474.«s474.065»
noncomputable abbrev x9 : Sec := States.OR.Code.T474.«s474.075»
noncomputable abbrev x10 : Sec := States.OR.Code.T474.«s474.085»
noncomputable abbrev x11 : Sec := States.OR.Code.T474.«s474.095»
noncomputable abbrev x12 : Sec := States.OR.Code.T474.«s474.105»
noncomputable abbrev x13 : Sec := States.OR.Code.T474.«s474.115»

noncomputable def c_s474_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Importer", "wholesale distributor importing malt beverages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Malt beverage manufacturer", "entity entering distribution agreement for malt beverages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Person", "natural person entity or controlling individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Supplier", "manufacturer importer or certificate holder in agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Wholesale distribution agreement", "commercial arrangement between supplier and wholesale distributor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Wholesale distributor", "person importing or purchasing malt beverages resale", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s474_007 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "supplier and wholesaler", "put wholesale distribution agreement in writing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s474_011 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "supplier", "terminate or fail to renew without cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.procedure, "supplier", "give written notice of failure within two years", [], [], "", "2 years", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.procedure, "supplier", "give written notice at least 90 days", [], [], "at least 90 days before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.procedure, "wholesaler", "have 30 days to plan and 60 days to cure", [], [], "", "30 days; 60 days", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.duty, "supplier", "act in good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.right, "wholesaler", "reasonable compensation for laid-in inventory costs", ["agreement terminated by supplier"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 7⟩, [⟨.right, "wholesaler", "fair market value of assets", ["terminated in bad faith or without cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 8⟩, [⟨.right, "wholesaler", "goodwill of business", ["terminated in bad faith or without cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 9⟩, [⟨.effect, "total compensation to wholesaler", "reduced by sale value or unrelated value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 10⟩, [⟨.definition, "fair market value", "highest dollar amount between willing parties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s474_015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.permission, "supplier", "terminate immediately", ["wholesaler license suspended over 31 days"], [], "", "31 days", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.permission, "supplier", "terminate immediately", ["wholesaler insolvent or in bankruptcy liquidation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.permission, "supplier", "terminate immediately", ["wholesaler or 10-percent owner convicted felony"], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.permission, "supplier", "terminate immediately", ["wholesaler committed fraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.permission, "supplier", "terminate immediately", ["wholesaler made knowing substantial misrepresentation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.permission, "supplier", "terminate immediately", ["unauthorized transfer unreversed within 30 days"], [], "", "30 days", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [⟨.permission, "supplier", "terminate immediately", ["assignment made despite timely notice of disapproval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 8⟩, [⟨.effect, "termination under this section", "effective upon wholesaler receipt of notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s474_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "successor to supplier or wholesaler", "bound by predecessor distribution agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s474_035 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.permission, "wholesaler", "transfer business to spouse parent siblings issue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.permission, "supplier", "require prior written approval of other successor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s474_045 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.prohibition, "supplier", "interfere with or delay business transfer", ["wholesaler gives notice and transferee qualified"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s474_055 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "supplier", "require assent to unreasonable or right-impairing terms", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "parties", "enter good faith dispute settlements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "contrary distribution agreement terms", "void", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s474_065 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.prohibition, "supplier", "prohibit manager change of wholesaler", [], ["manager fails uniform reasonable standards"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s474_075 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "supplier", "bears burden of proving good faith cause", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s474_085 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.right, "aggrieved party", "injunctive relief enjoining violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.right, "aggrieved party", "damages caused by violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.power, "court", "award reasonable attorney fees to prevailing party", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [⟨.prohibition, "court", "award attorney fees to prevailing class defendant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 5⟩, [⟨.effect, "damages for unlawful termination", "include decrease in business value less mitigation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s474_095 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.prohibition, "supplier", "coerce distributor into illegal act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.prohibition, "supplier", "prohibit wholesaler from selling other products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.prohibition, "supplier", "require acceptance of unordered products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.prohibition, "supplier", "refuse agreement with distributor handling products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.prohibition, "supplier", "act to circumvent ORS 474.005 to 474.095", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s474_105 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.purpose, "Legislative Assembly", "findings supporting ORS 474.115 necessity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s474_115 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "wholesaler", "sell malt beverage outside agreed designated territory", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "wholesaler", "service all customers without discrimination", [], [], "", "", "within designated territory", [], ""⟩,
        ⟨.duty, "parties", "execute written agreement specifying brands covered", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "manufacturer or importer", "apply agreement only to select brands", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "manufacturer or importer", "distribute brand to multiple distributors in territory", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "parties", "file agreements with OLCC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "licensed malt beverage wholesaler", "service sold malt beverages for quality control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.duty, "licensed malt beverage wholesaler", "provide services and comply with quality standards", ["standards reasonable and quality-related"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.duty, "licensed malt beverage wholesaler", "comply with quality standards", ["written notice received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 4⟩, [⟨.procedure, "manufacturer", "change exclusive territorial designation only by notice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "require verification of service level maintenance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "manufacturer", "give notice only after recognizing wholesaler rights", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "other licensed wholesaler", "sell specified brands in designated area", ["original wholesaler prevented", "permission and approvals granted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/a", some 6⟩, [⟨.prohibition, "wholesaler", "grant quantity discount to retailer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 7⟩, [⟨.prohibition, "manufacturer-importer agreement", "establish or maintain wholesaler resale price", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s474_005, c_s474_007, c_s474_011, c_s474_015, c_s474_025, c_s474_035, c_s474_045, c_s474_055, c_s474_065, c_s474_075, c_s474_085, c_s474_095, c_s474_105, c_s474_115]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s474_005, c_s474_007, c_s474_011, c_s474_015, c_s474_025, c_s474_035, c_s474_045, c_s474_055, c_s474_065, c_s474_075, c_s474_085, c_s474_095, c_s474_105, c_s474_115].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T474.N0
