import UsLaw.Kernel.Norm
import States.OR.Code.T428.S0

namespace States.OR.Rules.Code.T428.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T428.«s428.205»
noncomputable abbrev x1 : Sec := States.OR.Code.T428.«s428.210»
noncomputable abbrev x2 : Sec := States.OR.Code.T428.«s428.220»
noncomputable abbrev x3 : Sec := States.OR.Code.T428.«s428.230»
noncomputable abbrev x4 : Sec := States.OR.Code.T428.«s428.240»
noncomputable abbrev x5 : Sec := States.OR.Code.T428.«s428.250»
noncomputable abbrev x6 : Sec := States.OR.Code.T428.«s428.260»
noncomputable abbrev x7 : Sec := States.OR.Code.T428.«s428.270»
noncomputable abbrev x8 : Sec := States.OR.Code.T428.«s428.310»
noncomputable abbrev x9 : Sec := States.OR.Code.T428.«s428.320»
noncomputable abbrev x10 : Sec := States.OR.Code.T428.«s428.330»

noncomputable def c_s428_205 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "Legislative Assembly", "declare care eligibility policy for nonresidents", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s428_210 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Authority", "Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Department", "Department of Human Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Facility", "has meaning given in ORS 427.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "Foreign hospital", "institution in another state corresponding thereto", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "Nonresident", "person not a resident of state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.definition, "Other state", "states, territories, possessions, commonwealths, DC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.definition, "Patient", "person committed to facility or hospital", [], ["ORS 161.341 or 161.370"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.definition, "Resident of this state", "person residing in state without other residence", [], [], "", "", "", [], ""⟩,
        ⟨.right, "military child", "considered resident of this state", ["parent domiciled in Oregon upon entry"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.definition, "State hospital", "any institution listed in ORS 426.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s428_220 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.effect, "time spent in hospital or facility", "not counted in determining residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.effect, "residence at commitment", "remains residence for commitment duration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 4⟩, [⟨.power, "DHS", "authorize facility admission", ["residence cannot be established"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 5⟩, [⟨.power, "DHS", "authorize facility admission", ["circumstances warrant residence requirement suspension"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 7⟩, [⟨.power, "OHA", "authorize state hospital admission", ["residence cannot be established"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 8⟩, [⟨.power, "OHA", "authorize state hospital admission", ["circumstances warrant residence requirement suspension"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s428_230 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "DHS and OHA", "return nonresident patients to other state", [], ["ORS 428.205, 428.220, 428.330"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "DHS", "authorize return of resident to facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "facility", "admit and care for authorized resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "OHA", "authorize return of resident to hospital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.duty, "superintendent of state hospital", "admit and care for authorized person", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s428_240 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "DHS", "enter reciprocal agreements for patient exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "OHA", "enter reciprocal agreements for patient exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.power, "DHS or OHA", "vary required residence period in agreements", [], [], "", "", "for mutual exchange only", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.power, "DHS or OHA", "provide for arbitration of exchange disputes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s428_250 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "this state", "pay expenses of returning nonresident patients", [], ["ORS 428.270"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "other state", "bears expenses of returning Oregon residents", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s428_260 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "DHS or OHA", "employ help to transport nonresident patients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.appropriation, "DHS, OHA or superintendent", "approve vouchers paying assistance and transportation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s428_270 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.penalty, "person bringing unauthorized patient", "liable for care and transportation expenses", [], ["common carrier acting in duty"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "non-state hospitals", "return non-recovered out-of-state mental health patients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.penalty, "hospital operator", "liable for care and return expenses", ["failure to comply with subsection 2"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s428_310 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "DHS or OHA", "execute and terminate interstate compact on Oregon's behalf", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "party states", "cooperative action for mental care and treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "a", some 0⟩, [⟨.definition, "Sending state", "party state transporting patient under compact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "b", some 1⟩, [⟨.definition, "Receiving state", "party state to which patient is transported", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "c", some 2⟩, [⟨.definition, "Institution", "hospital or facility for mental conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "d", some 3⟩, [⟨.definition, "Patient", "person eligible for institutionalization or care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "e", some 4⟩, [⟨.definition, "After-care", "care, treatment and services on conditional release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "f", some 5⟩, [⟨.definition, "Mental illness", "mental disease requiring care and treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "g", some 6⟩, [⟨.definition, "Intellectual disability", "clinically defined disability rendering person incapable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "h", some 7⟩, [⟨.definition, "State", "state, territory, possession, DC, or Puerto Rico", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1", some 8⟩, [], true⟩,
    ⟨⟨x8, "_1/a", some 9⟩, [⟨.right, "person needing institutionalization", "eligible for care in party state institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/b", some 10⟩, [⟨.permission, "sending state", "transfer patient to institution in another state", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party states", "consider patient record, family location, illness character", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/c", some 11⟩, [⟨.exemption, "state", "not obliged to receive transferred patient", [], ["advance notice", "records", "exam", "state agrees"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/d", some 12⟩, [⟨.right, "interstate patient", "receive same admission priority as local patient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/e", some 13⟩, [⟨.procedure, "party states", "review suitable place of institutionalization; transfer patient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2", some 14⟩, [], true⟩,
    ⟨⟨x8, "_2/a", some 15⟩, [⟨.permission, "receiving state", "provide after-care or supervision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sending state authorities", "request investigation of after-care desirability", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "receiving state authorities", "investigate desirability of after-care with speed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/b", some 16⟩, [⟨.permission, "patient", "receive after-care in receiving state", ["best interest served", "public safety preserved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/c", some 17⟩, [⟨.duty, "receiving state", "employ same standards as for local patients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_3", some 18⟩, [⟨.duty, "party state", "promptly notify authorities of escaping dangerous patient", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state where found", "detain apprehended dangerous patient pending disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_4", some 19⟩, [⟨.right, "duly accredited officers", "transport patient through party states without interference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_5", some 20⟩, [], true⟩,
    ⟨⟨x8, "_5/a", some 21⟩, [⟨.prohibition, "any person", "be deemed patient of multiple institutions simultaneously", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "completion of transfer", "makes person patient of receiving institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_5/b", some 22⟩, [⟨.duty, "sending state", "pay transportation costs of patient", [], [], "", "", "", [], ""⟩,
        ⟨.power, "party states", "allocate costs differently by specific agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_5/c", some 23⟩, [⟨.effect, "compact provisions", "do not alter internal state cost relationships", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_5/d", some 24⟩, [⟨.right, "party state or subdivision", "assert rights against entity regarding costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_5/e", some 25⟩, [⟨.effect, "compact provisions", "do not invalidate reciprocal nonparty agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_6", some 26⟩, [], true⟩,
    ⟨⟨x8, "_6/a", some 27⟩, [⟨.effect, "compact provisions", "do not impair rights of patient's guardian", [], ["appointment of supplemental or substitute guardian"], "", "", "", [], ""⟩,
        ⟨.power, "receiving state court", "appoint supplemental or substitute guardian", [], [], "", "", "", [], ""⟩,
        ⟨.power, "sending state court", "sole discretion to relieve or continue guardian", ["patient settled in sending state"], [], "", "", "", [], ""⟩,
        ⟨.power, "receiving state court", "confirm or reappoint previous guardian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_6/b", some 28⟩, [⟨.definition, "guardian", "fiduciary charged by law with patient's property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_7", some 29⟩, [], true⟩,
    ⟨⟨x8, "_7/a", some 30⟩, [⟨.exemption, "penally incarcerated or charged person", "compact inapplicable", [], ["Article V"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_7/b", some 31⟩, [⟨.purpose, "party states", "prevent detention of patients in penal facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_8", some 32⟩, [], true⟩,
    ⟨⟨x8, "_8/a", some 33⟩, [⟨.duty, "each party state", "appoint compact administrator as coordinator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_8/b", some 34⟩, [⟨.power, "compact administrators", "promulgate reasonable rules and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_9", some 35⟩, [⟨.power, "administrative authorities of states", "enter supplementary agreements for services or facilities", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "supplementary agreement", "relieve party state of compact obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_10", some 36⟩, [⟨.effect, "compact", "enters into force when entered into lawfully", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_11", some 37⟩, [], true⟩,
    ⟨⟨x8, "_11/a", some 38⟩, [⟨.power, "party state", "withdraw from compact by law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "compact withdrawal", "takes effect one year after official notice", [], [], "after 1 year", "", "", [], ""⟩,
        ⟨.effect, "withdrawal of state", "does not change patient status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_11/b", some 39⟩, [⟨.procedure, "withdrawing state", "withdraw from cost or supplementary agreements per terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12", some 40⟩, [⟨.effect, "compact provisions", "liberally construed; severable if partially invalid", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s428_320 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Department of Human Services", "carry out compact administrator duties", ["transported to or from facility"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "adopt rules to carry out compact; enter agreements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "terminate compact under ORS 428.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "carry out compact administrator duties", ["transported to or from State Hospital"], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "adopt rules to carry out compact; enter agreements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "terminate compact under ORS 428.310", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s428_330 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.permission, "DHS or OHA", "comply with compact when dealing with nonparty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.definition, "party state", "includes nonparty states", [], [], "", "", "when DHS or OHA acts under (1)", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s428_205, c_s428_210, c_s428_220, c_s428_230, c_s428_240, c_s428_250, c_s428_260, c_s428_270, c_s428_310, c_s428_320, c_s428_330]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s428_205, c_s428_210, c_s428_220, c_s428_230, c_s428_240, c_s428_250, c_s428_260, c_s428_270, c_s428_310, c_s428_320, c_s428_330].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T428.N0
