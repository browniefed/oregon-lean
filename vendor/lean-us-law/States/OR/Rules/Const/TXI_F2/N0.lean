import UsLaw.Kernel.Norm
import States.OR.Const.TXI_F2.S0

namespace States.OR.Rules.Const.TXI_F2.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_F2.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_F2.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_F2.«s2»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_F2.«s3»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_F2.«s4»
noncomputable abbrev x5 : Sec := States.OR.Const.TXI_F2.«s5»
noncomputable abbrev x6 : Sec := States.OR.Const.TXI_F2.«s6»
noncomputable abbrev x7 : Sec := States.OR.Const.TXI_F2.«s7»
noncomputable abbrev x8 : Sec := States.OR.Const.TXI_F2.«s8»
noncomputable abbrev x9 : Sec := States.OR.Const.TXI_F2.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "State of Oregon", "lend credit for World War II fund", [], [], "", "up to 5 percent valuation", "", [], ""⟩,
        ⟨.power, "State of Oregon", "issue bonds for fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "issue refunding bonds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "exceed authorized total bonds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bonds", "direct obligations of state", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "ineligible person", "receive money from fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "legislature", "provide necessary additional legislation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "director", "furnish free application forms upon request", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "authorize clerks and organizations to receive applications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "furnish proper forms to authorized entities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "procure supplies and employ persons", ["approval of veterans' advisory committee"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "director", "pay administrative expenses from Compensation Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.definition, "Domestic service", "service within continental United States", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.definition, "Foreign Service", "service outside continental United States", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.definition, "Husband and wife", "unremarried husband and unremarried wife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.definition, "Child or Children", "issue, adopted child, or continuous stepchild", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.definition, "Parent or Parents", "natural, adoptive, or continuous in-loco parents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.definition, "Veterans", "honorable service members residing in Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.right, "veteran with 90 days service", "receive monthly bonus compensation", [], [], "", "$10 domestic; $15 foreign", "", [], ""⟩,
        ⟨.effect, "disabled veteran", "entitled to maximum bonus payment", ["rated at least 50% disabled"], [], "", "", "", [], ""⟩,
        ⟨.effect, "maximum bonus", "six hundred dollars", [], [], "", "$600 maximum", "", [], ""⟩,
        ⟨.prohibition, "veteran receiving other state bonus", "receive compensation under this act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.right, "survivor of service-connected deceased", "receive maximum compensation amount", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "veteran refusing discipline", "receive compensation under this act", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "veteran", "receive compensation for penal confinement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "veteran", "receive compensation for merchant marine", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "chaplain or medical corps service", "deemed unqualified service under full discipline", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.right, "survivors of deceased veteran", "receive veteran's compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "husband or wife", "receive whole amount of compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "children", "receive compensation equally", ["no surviving spouse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "parents", "receive compensation equally", ["no spouse or children"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "bonus compensation", "invalid to sell or assign", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "bonus compensation", "exempt from creditors and state taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "director of Veterans' Affairs", "administer provisions of act", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director of Veterans' Affairs", "make rules with advisory committee approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "applicant for certificate", "apply within two years on director forms", [], [], "within two years from effective date", "", "", [], ""⟩,
        ⟨.procedure, "claimant", "verify application before authorized officer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "set forth required service history details", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "require further information on eligibility", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "applicant", "file application and service evidence with director", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "impose reasonable requirements to prevent fraud", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_F2.N0
