import UsLaw.Kernel.Norm
import States.OR.Code.T655.S0

namespace States.OR.Rules.Code.T655.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T655.«s655.505»
noncomputable abbrev x1 : Sec := States.OR.Code.T655.«s655.510»
noncomputable abbrev x2 : Sec := States.OR.Code.T655.«s655.515»
noncomputable abbrev x3 : Sec := States.OR.Code.T655.«s655.520»
noncomputable abbrev x4 : Sec := States.OR.Code.T655.«s655.525»
noncomputable abbrev x5 : Sec := States.OR.Code.T655.«s655.530»
noncomputable abbrev x6 : Sec := States.OR.Code.T655.«s655.535»
noncomputable abbrev x7 : Sec := States.OR.Code.T655.«s655.540»
noncomputable abbrev x8 : Sec := States.OR.Code.T655.«s655.545»
noncomputable abbrev x9 : Sec := States.OR.Code.T655.«s655.550»
noncomputable abbrev x10 : Sec := States.OR.Code.T655.«s655.555»
noncomputable abbrev x11 : Sec := States.OR.Code.T655.«s655.605»
noncomputable abbrev x12 : Sec := States.OR.Code.T655.«s655.615»

noncomputable def c_s655_505 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Adult in custody", "person committed to Department of Corrections custody", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Attending practitioner", "medical staff or licensed practitioner providing services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "Authorized work assignment", "assignment authorized by ORS 421.305 and 421.312", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "Authorized work assignment", "assignment authorized by ORS 421.450 to 421.480", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 5⟩, [⟨.definition, "Authorized work assignment", "assignment authorized by ORS 144.410 to 144.525", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d", some 6⟩, [⟨.definition, "Authorized work assignment", "assignment authorized by ORS 420.011", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e", some 7⟩, [⟨.definition, "Authorized work assignment", "assignment authorized by ORS 420.240 to 420.265", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/f", some 8⟩, [⟨.definition, "Authorized work assignment", "other Department of Corrections work activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 9⟩, [⟨.definition, "Department", "Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 10⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 11⟩, [⟨.definition, "Injury", "accidental injury during authorized work assignment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 12⟩, [⟨.definition, "Injury", "disease from non-ordinary workplace exposure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b/A", some 13⟩, [], false⟩,
    ⟨⟨x0, "5/b/B", some 14⟩, [], false⟩,
    ⟨⟨x0, "5/b/C", some 15⟩, [], false⟩,
    ⟨⟨x0, "5/b/D", some 16⟩, [], false⟩,
    ⟨⟨x0, "6", some 17⟩, [⟨.definition, "Medical services", "reasonable necessary services prescribed by attending practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 18⟩, [⟨.definition, "Medically stationary", "no further material improvement expected from treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 19⟩, [⟨.effect, "beneficiary, child, dependent", "have meanings given in ORS 656.005", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s655_510 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.right, "adult in custody", "receive benefits for work injury", ["proximately caused by authorized assignment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.right, "adult in custody", "receive benefits for work injury", ["injury not intentionally self-inflicted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.right, "adult in custody", "receive benefits for work injury", ["not resulting from willful violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.right, "adult in custody", "receive benefits for work injury", ["not active participant in assault"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 5⟩, [⟨.procedure, "claimant", "establish injury by verifiable medical evidence", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "objective findings", "reproducible, measurable, observable anatomical findings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "claimant statement to physician", "insufficient to substantiate injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 7⟩, [⟨.prohibition, "claimant", "establish injury from compulsory participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 8⟩, [⟨.prohibition, "claimant", "establish injury from disciplinary action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 9⟩, [⟨.prohibition, "claimant", "establish injury from safety/order actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 10⟩, [⟨.prohibition, "claimant", "establish injury from other inmates' actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 11⟩, [⟨.effect, "claim under ORS 655.505-655.555", "exclusive remedy against state or employers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "applies to all inmate work injuries", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s655_515 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "Oregon DAS", "deliver benefits similar to workers' compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "benefits", "accrue upon release from confinement", [], ["medical, training, or rehabilitation services"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "benefits", "discontinued during subsequent reconfinement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.appropriation, "Oregon DAS", "pay disabled inmate rehabilitation costs", [], [], "", "", "Insurance Fund under ORS 278.425", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.procedure, "Department of Corrections", "provide medical services during DOC confinement", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon Youth Authority", "provide medical services during OYA confinement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "post-release medical services", "payable only if necessary for recovery", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon DAS", "pay medical services after medically stationary", [], ["periodic repair of prosthetic appliances"], "", "", "", [], ""⟩,
        ⟨.power, "Oregon DAS", "require post-release services directly from state", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s655_520 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.procedure, "claimant", "file claim application with Oregon DAS", [], [], "within required periods after injury", "", "", [], ""⟩,
        ⟨.power, "Oregon DAS", "require further information before acting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Oregon DAS", "make initial estimate of award", ["claim is approved"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "adult in custody", "apply for award upon release", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon DAS", "reaffirm or modify initial award", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "right to benefits", "barred unless filed within 90 days", [], [], "within 90 days; within 180 days", "", "", [], ""⟩,
        ⟨.power, "Oregon DAS", "waive filing requirements for good cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s655_525 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.right, "adult in custody or beneficiary", "obtain review of claim action", [], ["otherwise provided by DAS rule"], "", "", "ORS 656.283 to 656.304", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s655_530 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "any person", "assign benefits prior to receipt", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "benefits payable under ORS 655.505-655.555", "exempt from passing by operation, execution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s655_535 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "Oregon DAS", "charge claims costs to DOC/OYA", [], [], "", "", "pursuant to ORS 278.435", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s655_540 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.appropriation, "Oregon DAS", "credit DOC/OYA assessments to Insurance Fund", [], [], "", "", "pursuant to ORS 278.425/278.435", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.appropriation, "Oregon DAS", "use injury component funds for insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s655_545 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "liability of DAS/Insurance Fund", "contingent on and limited by reserves", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "department expenses", "have precedence over other claims", ["reserves insufficient"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon DAS", "determine claimant priority by filing time", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s655_550 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Workers' Compensation Board", "assess DAS for reasonable service costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s655_555 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Oregon DAS", "adopt rules administering injury fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon DAS", "provide rules varying from workers' compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s655_605 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "Department", "Department of Human Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.definition, "Employer", "person providing on-the-job training cooperatively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.definition, "Employment", "nonremunerative on-the-job training work experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.definition, "Injury", "personal injury by accident, disease, infection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.definition, "State Accident Insurance Fund Corporation", "corporation created under ORS 656.752", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.definition, "Trainee or client", "occupationally limited person participating in program", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s655_615 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "clients in work programs", "considered workers subject to ORS 656", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Department of Human Services", "submit written work description to SAIF", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "State Accident Insurance Fund Corporation", "fix assumed wage rates for clients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.duty, "Department of Human Services", "maintain separate client enrollment list", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "furnish enrollment list upon request", [], [], "", "", "", [], ""⟩,
        ⟨.right, "clients covered under section", "entitled to ORS chapter 656 benefits", ["performing duties in written statement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.effect, "filing claim under section", "exclusive remedy against state or trainers", [], ["third-party suits under ORS 656.576-656.596"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s655_505, c_s655_510, c_s655_515, c_s655_520, c_s655_525, c_s655_530, c_s655_535, c_s655_540, c_s655_545, c_s655_550, c_s655_555, c_s655_605, c_s655_615]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s655_505, c_s655_510, c_s655_515, c_s655_520, c_s655_525, c_s655_530, c_s655_535, c_s655_540, c_s655_545, c_s655_550, c_s655_555, c_s655_605, c_s655_615].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T655.N0
