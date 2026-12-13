import UsLaw.Kernel.Norm
import States.OR.Code.T715.S0

namespace States.OR.Rules.Code.T715.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T715.«s715.012»
noncomputable abbrev x1 : Sec := States.OR.Code.T715.«s715.017»
noncomputable abbrev x2 : Sec := States.OR.Code.T715.«s715.019»
noncomputable abbrev x3 : Sec := States.OR.Code.T715.«s715.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T715.«s715.055»
noncomputable abbrev x5 : Sec := States.OR.Code.T715.«s715.075»
noncomputable abbrev x6 : Sec := States.OR.Code.T715.«s715.090»

noncomputable def c_s715_012 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "proposing company", "submit copies of Federal Reserve application materials", [], [], "when filing with Federal Reserve Board", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "Director of DCBS", "submit comments and recommendations to Federal Reserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.duty, "proposing company", "submit copies of Federal Reserve communications", [], [], "within 10 days of send or receive", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s715_017 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.permission, "out-of-state holding company", "become holding company of Oregon stock bank", ["bank engaged in banking for three years"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.permission, "out-of-state holding company", "become holding company of acquired stock bank", ["predecessor engaged in banking three years"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s715_019 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "Oregon nonstock bank", "reorganize into stock bank controlled by holding company", [], [], "", "", "pursuant to director rules", [], ""⟩,
        ⟨.definition, "mutual financial or bank holding company", "holding company that does not issue stock", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "mutual financial holding company", "mutually owned by depositors and other shareholders", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "mutual bank holding company", "mutually owned by reorganizing bank depositors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "mutual bank holding company", "acquire or invest in stock savings banks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "mutual bank holding company", "merge with or acquire another mutual holding company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "mutual bank holding company", "subject to provisions of ORS chapter 715", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.power, "Director of DCBS", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s715_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Director of DCBS", "examine books and records of holding company", ["necessary to evaluate subsidiary bank condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "examined holding company", "pay actual cost of examination to director", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s715_055 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "holding company of Oregon stock bank", "submit copies of Federal Reserve reports", [], [], "within federal filing periods", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Director of DCBS", "call for additional information", ["necessary to obtain bank condition knowledge"], [], "", "", "", [], ""⟩,
        ⟨.duty, "holding company of Oregon stock bank", "submit additional information within prescribed period", [], [], "within prescribed period", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.penalty, "delinquent holding company", "penalty up to $1,000 per day", ["failure to submit report or information"], [], "", "up to $1,000 per day", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "maintain action to recover penalty", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s715_075 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "financial or bank holding company", "acquire stock of licensed insurance producer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Director of DCBS", "base consideration on financial condition and management", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "acquisition and holding of stock", "subject to approval of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Director of DCBS", "revoke or restrict authority to hold stock", ["condition deteriorates or activities adversely affect bank"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "financial or bank holding company", "file annual insurance activities report with director", [], [], "no later than March 31", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "establish contents of report by rule", [], [], "", "", "", [], ""⟩,
        ⟨.right, "public", "inspect annual reports in office of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.prohibition, "licensed insurance corporation", "use customer information without consent", [], ["other insurance producer consents"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.effect, "licensed insurance corporation", "subject to depository institution limitations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s715_090 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "financial or bank holding company", "share customer information with controlled company", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "controlled company", "share customer information with parent or affiliates", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section", "does not otherwise permit or limit disclosures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.definition, "customers", "depositors, borrowers, lessees, purchasers and credit applicants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s715_012, c_s715_017, c_s715_019, c_s715_045, c_s715_055, c_s715_075, c_s715_090]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s715_012, c_s715_017, c_s715_019, c_s715_045, c_s715_055, c_s715_075, c_s715_090].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T715.N0
