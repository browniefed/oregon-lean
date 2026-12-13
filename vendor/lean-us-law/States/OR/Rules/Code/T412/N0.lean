import UsLaw.Kernel.Norm
import States.OR.Code.T412.S0

namespace States.OR.Rules.Code.T412.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T412.«s412.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T412.«s412.002»
noncomputable abbrev x2 : Sec := States.OR.Code.T412.«s412.006»
noncomputable abbrev x3 : Sec := States.OR.Code.T412.«s412.007»
noncomputable abbrev x4 : Sec := States.OR.Code.T412.«s412.009»
noncomputable abbrev x5 : Sec := States.OR.Code.T412.«s412.011»
noncomputable abbrev x6 : Sec := States.OR.Code.T412.«s412.014»
noncomputable abbrev x7 : Sec := States.OR.Code.T412.«s412.016»
noncomputable abbrev x8 : Sec := States.OR.Code.T412.«s412.024»
noncomputable abbrev x9 : Sec := States.OR.Code.T412.«s412.026»
noncomputable abbrev x10 : Sec := States.OR.Code.T412.«s412.028»
noncomputable abbrev x11 : Sec := States.OR.Code.T412.«s412.029»
noncomputable abbrev x12 : Sec := States.OR.Code.T412.«s412.034»
noncomputable abbrev x13 : Sec := States.OR.Code.T412.«s412.039»
noncomputable abbrev x14 : Sec := States.OR.Code.T412.«s412.044»
noncomputable abbrev x15 : Sec := States.OR.Code.T412.«s412.049»
noncomputable abbrev x16 : Sec := States.OR.Code.T412.«s412.054»
noncomputable abbrev x17 : Sec := States.OR.Code.T412.«s412.059»
noncomputable abbrev x18 : Sec := States.OR.Code.T412.«s412.064»
noncomputable abbrev x19 : Sec := States.OR.Code.T412.«s412.069»
noncomputable abbrev x20 : Sec := States.OR.Code.T412.«s412.072»
noncomputable abbrev x21 : Sec := States.OR.Code.T412.«s412.074»
noncomputable abbrev x22 : Sec := States.OR.Code.T412.«s412.079»
noncomputable abbrev x23 : Sec := States.OR.Code.T412.«s412.084»
noncomputable abbrev x24 : Sec := States.OR.Code.T412.«s412.089»
noncomputable abbrev x25 : Sec := States.OR.Code.T412.«s412.094»
noncomputable abbrev x26 : Sec := States.OR.Code.T412.«s412.109»
noncomputable abbrev x27 : Sec := States.OR.Code.T412.«s412.124»
noncomputable abbrev x28 : Sec := States.OR.Code.T412.«s412.139»
noncomputable abbrev x29 : Sec := States.OR.Code.T412.«s412.144»
noncomputable abbrev x30 : Sec := States.OR.Code.T412.«s412.151»
noncomputable abbrev x31 : Sec := States.OR.Code.T412.«s412.155»
noncomputable abbrev x32 : Sec := States.OR.Code.T412.«s412.161»
noncomputable abbrev x33 : Sec := States.OR.Code.T412.«s412.991»

noncomputable def c_s412_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Aid", "money payments for dependent child", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "Aid", "includes payments for caretaker relative needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "Aid", "includes payments to representative payee or guardian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.definition, "Caretaker relative", "dependent child's parent or relative residing together", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x0, "3/a/A", some 6⟩, [⟨.definition, "Dependent child", "needy child whose relatives need public assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a/B", some 7⟩, [⟨.definition, "Dependent child", "needy child living with caretaker relative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a/C", some 8⟩, [⟨.definition, "Dependent child", "needy child meeting paragraph (b) requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b/A", some 10⟩, [⟨.definition, "Dependent child", "child under age 18", [], ["subparagraphs (B) and (C)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b/B", some 11⟩, [⟨.definition, "Dependent child", "student age 18 to 20", ["funds available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b/C", some 12⟩, [⟨.power, "Department of Human Services", "include students under age 21", [], [], "", "", "subparagraph (B)", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 13⟩, [⟨.definition, "Federally required participation rates", "participation rates required by Social Security Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 14⟩, [⟨.definition, "Representative payee", "individual designated to receive aid payments", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s412_002 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "TANF is primary safety net", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "outcomes improve with employment and education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.duty, "Department of Human Services", "work with agencies to provide services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s412_006 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "Department of Human Services", "provide aid to families with children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "Department of Human Services", "provide strengths-focused case management services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "Department of Human Services", "provide resources and referrals for education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.duty, "Department of Human Services", "provide work and work preparation services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.duty, "Department of Human Services", "provide economic stability resources and referrals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e/A", some 6⟩, [⟨.duty, "Department of Human Services", "provide mental health and addiction treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e/B", some 7⟩, [⟨.duty, "Department of Human Services", "provide housing resources and referrals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e/C", some 8⟩, [⟨.duty, "Department of Human Services", "provide child care resources and referrals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 9⟩, [⟨.power, "Department of Human Services", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s412_007 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "Department of Human Services", "determine aid taking into account income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "Department of Human Services", "determine aid taking into account stepparent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.effect, "subsection (1)(b)", "does not relieve parent legal obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 5⟩, [⟨.duty, "Department of Human Services", "disregard monthly child support income", [], [], "", "at least $50; up to $200", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 6⟩, [⟨.duty, "Department of Human Services", "disregard pension or retirement account resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 7⟩, [⟨.power, "Department of Human Services", "disregard earnings or resources by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 8⟩, [], true⟩,
    ⟨⟨x3, "4/a", some 9⟩, [⟨.definition, "pension and retirement account", "benefits received only at retirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 10⟩, [⟨.definition, "pension and retirement account", "plans exempt under IRC section 401", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/c", some 11⟩, [⟨.definition, "pension and retirement account", "qualified annuities exempt under IRC 403", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/d", some 12⟩, [⟨.definition, "pension and retirement account", "accounts exempt under IRC section 408", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/e", some 13⟩, [⟨.definition, "pension and retirement account", "Roth IRA plans under IRC 408A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/f", some 14⟩, [], true⟩,
    ⟨⟨x3, "4/f/A", some 15⟩, [⟨.definition, "pension and retirement account", "government or union plans under IRC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/f/B", some 16⟩, [⟨.definition, "pension and retirement account", "Thrift Savings Fund contributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/g", some 17⟩, [⟨.definition, "pension and retirement account", "defined contribution plan accounts under ORS", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s412_009 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "families with disqualifications face employment barriers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "loss of income adds family strain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.power, "Department of Human Services", "adopt methods encouraging JOBS engagement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 5⟩, [⟨.prohibition, "Department of Human Services", "reduce aid for nonengagement", [], ["conditions under subparagraphs (A) and (B) met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a/A", some 6⟩, [⟨.duty, "Department of Human Services", "determine lack of identified barriers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a/B", some 7⟩, [⟨.duty, "Department of Human Services", "determine refusal without good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x4, "3/b/A", some 9⟩, [⟨.prohibition, "Department of Human Services", "reduce aid payments under subsection", ["receiving aid under specified sections"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b/B", some 10⟩, [⟨.prohibition, "Department of Human Services", "reduce aid payments under subsection", ["caretaker satisfies required monthly hours"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b/C", some 11⟩, [⟨.prohibition, "Department of Human Services", "reduce aid payments under subsection", [], ["barriers screened and assessed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 12⟩, [⟨.duty, "Department of Human Services", "assess risk of harm before reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 13⟩, [⟨.power, "Department of Human Services", "reduce or terminate aid payment", ["individual refuses required suitable activities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 14⟩, [⟨.right, "caretaker relative", "request hearing contesting reduction or termination", [], [], "within 90 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s412_011 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Department of Human Services", "provide support service payments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_014 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.establishment, "Department of Human Services", "State Family Pre-SSI/SSDI program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "provide aid to eligible families", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Department of Human Services", "assist families qualifying for federal benefits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "maintain list of approved lawyers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "Department of Human Services", "adopt rules determining aid amount", [], [], "", "not less than 412.006(1)", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.effect, "participation", "shall be voluntary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "provide accessible employment information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.duty, "participants", "cooperate in establishing SSI eligibility", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "establish monitoring and engagement policies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "offer opportunity in JOBS program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s412_016 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.right, "parent", "enroll in educational institution work activity", ["meets criteria under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.duty, "parent", "be accepted or enrolled full-time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "parent", "demonstrate completion likely results in employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.duty, "parent", "make satisfactory academic progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [⟨.right, "parent enrolled under section", "receive temporary assistance and support services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 6⟩, [⟨.duty, "Department of Human Services", "inform parents of enrollment option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 7⟩, [⟨.power, "Department of Human Services", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 8⟩, [⟨.definition, "educational institution", "meaning given term in ORS 348.105", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s412_024 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "applicant or recipient of aid", "assign support rights to state", [], ["JOBS Plus Program recipients"], "", "", "", [], ""⟩,
        ⟨.effect, "child support rights", "deemed assigned by operation of law", ["aid paid and received"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "give notice of assignment to applicant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "mail notice of assignment to obligee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services and DOJ", "adopt rules for support rights assignment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "applicant or recipient receiving aid", "cooperate in establishing parentage and support", [], ["good cause or child's interest"], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "adopt rules defining cooperation exceptions", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "Department of Human Services", "aid reduction or total ineligibility", [], [], "", "minimum 25 percent grant reduction", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "inform applicant in writing of cooperation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "section", "applies to TANF recipients", ["funded under Title IV-A"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s412_026 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.permission, "Department of Human Services", "pay aid to representative payee", ["relative unable to manage funds"], [], "", "", "", [], ""⟩,
        ⟨.right, "relative", "review and hearing on determination", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "application for review", "shall not stay determination effect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Department of Human Services", "designate willing individual as representative payee", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "representative payees", "receive compensation for their services", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Human Services", "pay actual and necessary expenses incurred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.duty, "Department of Human Services", "develop relative's fund management ability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.duty, "Department of Human Services", "periodically review determination and terminate payee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s412_028 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "Department of Human Services", "petition for appointment of guardian", ["need for payee continues"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "pay aid to guardian or conservator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.appropriation, "Department of Human Services", "pay reasonably incurred appointment costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.appropriation, "Department of Human Services", "pay necessarily incurred administration costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.appropriation, "Department of Human Services", "compensate guardian according to fee schedules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s412_029 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "representative payee, guardian or conservator", "expend payments solely for beneficiary needs", [], [], "", "", "", [], ""⟩,
        ⟨.right, "beneficiaries", "receive portions permitted by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_034 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "Department of Human Services", "grant aid for dependent child", ["unemployed parent refuses bona fide employment"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_039 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "all workforce services be utilized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Department of Human Services and Director", "enter into cooperative employment arrangements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services and Director", "provide for registration of caretaker relative", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s412_044 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Department of Human Services and agencies", "enter cooperative arrangements for vocational training", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_049 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of Human Services", "supervise administration of TANF program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "Department of Human Services", "make rules and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Department of Human Services", "prescribe, print and supply forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.duty, "Department of Human Services", "cooperate with federal government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.power, "Department of Human Services", "accept and disburse federal funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s412_054 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "relative with whom child lives", "apply for aid to department", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "relative with whom child lives", "application in manner prescribed by department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_059 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "Department of Human Services", "promptly make record of circumstances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_064 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "Department of Human Services", "decide child eligibility for aid", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "determine date aid granted begins", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_069 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.right, "applicant or recipient", "petition department for review in county", ["application delayed, denied, or modified"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_072 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.duty, "Department of Human Services", "identify domestic violence victims among TANF recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.duty, "Department of Human Services", "ensure local victim advocates participate in case management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.duty, "Department of Human Services", "refer identified victims to counseling and support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.duty, "Department of Human Services", "waive or modify adverse TANF requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d/A", some 5⟩, [], true⟩,
    ⟨⟨x20, "1/d/B", some 6⟩, [], true⟩,
    ⟨⟨x20, "1/d/C", some 7⟩, [], true⟩,
    ⟨⟨x20, "1/d/D", some 8⟩, [], true⟩,
    ⟨⟨x20, "1/d/E", some 9⟩, [], true⟩,
    ⟨⟨x20, "1/d/F", some 10⟩, [], true⟩,
    ⟨⟨x20, "1/e", some 11⟩, [⟨.duty, "Department of Human Services", "maintain emergency assistance at January 1 1997 levels", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/f", some 12⟩, [⟨.duty, "Department of Human Services", "allow TANF eligibility for noncitizen domestic violence victims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 13⟩, [⟨.duty, "Department of Human Services", "keep identification information confidential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 14⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 15⟩, [⟨.definition, "domestic violence", "attempting or causing physical injury or abuse", [], [], "", "", "family intimate or household members", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 16⟩, [⟨.definition, "domestic violence", "placing another in fear of serious injury", [], [], "", "", "family intimate or household members", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 17⟩, [⟨.definition, "domestic violence", "committing sexual abuse under cited statutes", [], [], "", "", "family intimate or household members", [], ""⟩], true⟩,
    ⟨⟨x20, "3/d", some 18⟩, [⟨.definition, "domestic violence", "using coercive or controlling behavior", [], [], "", "", "family intimate or household members", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 19⟩, [⟨.exemption, "any person", "disclosure for mandatory abuse reporting allowed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s412_074 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.prohibition, "any person", "solicit disclose or use TANF recipient information", [], ["authorized administration", "assisting recipients", "department rules"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.exemption, "any person", "disclosure necessary for child support enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.exemption, "Department of Human Services", "disclose recipient address to law enforcement official", ["official furnishes name and makes required advisement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x21, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x21, "4", some 6⟩, [⟨.exemption, "any person", "disclosure for mandatory abuse reporting allowed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s412_079 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.prohibition, "needy caretaker relative", "receive aid if receiving TANF over 60 months", [], ["subsections 2 and 3"], "", "60 months", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.prohibition, "Department of Human Services", "count TANF receipt prior to July 1 2003", [], [], "prior to July 1 2003", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.prohibition, "Department of Human Services", "count month in Indian country with high unemployment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.prohibition, "Department of Human Services", "count month caretaker was non-head minor child", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 5⟩, [⟨.prohibition, "Department of Human Services", "count month caretaker receives specified state aid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 7⟩, [⟨.right, "needy caretaker relative", "receive aid over 60 months", ["enrolled at educational institution under ORS 412.016"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 8⟩, [⟨.right, "needy caretaker relative", "receive aid over 60 months", ["exempt under federal hardship rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 9⟩, [⟨.right, "needy caretaker relative", "receive aid over 60 months", ["unable to maintain employment due to specified hardships"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c/A", some 10⟩, [], true⟩,
    ⟨⟨x22, "3/c/B", some 11⟩, [], true⟩,
    ⟨⟨x22, "3/c/C", some 12⟩, [], true⟩,
    ⟨⟨x22, "3/c/D", some 13⟩, [], true⟩,
    ⟨⟨x22, "3/c/E", some 14⟩, [], true⟩,
    ⟨⟨x22, "3/c/F", some 15⟩, [], true⟩,
    ⟨⟨x22, "3/c/G", some 16⟩, [], true⟩,
    ⟨⟨x22, "3/c/H", some 17⟩, [], true⟩,
    ⟨⟨x22, "4/a", some 19⟩, [⟨.duty, "Department of Human Services", "monitor and record aid durations wages and returns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/b", some 20⟩, [⟨.duty, "Department of Human Services", "report monitoring results to Legislative Assembly", [], [], "by 15th day odd-year regular session", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20]⟩

noncomputable def c_s412_084 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "minor parent", "reside with parent or legal guardian", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "determine alternative supervised living arrangement", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "minor parent", "termination of TANF aid", ["failure to reside with parent or approved arrangement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.exemption, "minor parent applicant or recipient", "parental residency requirement does not apply", ["not in best interest of child by rule"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.right, "minor parent", "receive transition services including medical care", ["returns home", "rendered ineligible by parent income"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s412_089 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "Department of Human Services", "refer TANF client to mental health evaluation", ["department reasonably believes referral necessary"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "develop guidelines for mental health referrals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "Department of Human Services", "provide resources for necessary workplace-readiness treatment", ["evaluation determines treatment necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.effect, "noncompliant person", "subject to ORS 412.009 penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 6⟩, [⟨.duty, "Department of Human Services", "train staff in mental health assessment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 6]⟩

noncomputable def c_s412_094 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "public agencies officers employees", "cooperate and supply parent information upon request", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "applicant", "aid not delayed pending receipt of requested information", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "use parent information only for public assistance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Division of Child Support and DA", "use parent information only for child support", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "punishable as provided in ORS 314.991 (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "Department of Human Services", "cooperate with child support enforcement officials", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s412_109 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "declare state TANF absent parent policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.duty, "TANF program", "recognize frequent visits with absent parents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.prohibition, "TANF program", "interfere with absent parent relationship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 4⟩, [⟨.prohibition, "TANF program", "restrict parents from adopting child plans", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s412_124 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.definition, "aid", "cash payments to a family", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.definition, "aid", "support service payments through JOBS program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [⟨.power, "Department of Human Services", "provide aid up to 12 months", ["resident family ineligible due to employment", "employed caretaker"], [], "", "up to 12 months", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x27, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x27, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x27, "3", some 7⟩, [⟨.power, "Department of Human Services", "adopt standards for post-TANF aid by rule", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "disregard post-TANF aid for child care eligibility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s412_139 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "Department of Human Services", "provide services complying with federal law", [], [], "", "", "program described in ORS 412.124", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_144 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "Department of Human Services", "coordinate with Employment Department and agencies", [], [], "", "", "program described in ORS 412.124", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_151 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "Department of Human Services", "provide TANF and SNAP through EBT system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "display name on replacement EBT card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "Department of Human Services", "seek all necessary EBT approvals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.exemption, "Department of Human Services", "demonstration project SNAP and check SSI benefits exempt", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s412_155 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "Department of Human Services", "include elderly rental assistance in monthly payment", [], [], "", "subject to legislative appropriation", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s412_161 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.purpose, "Legislative Assembly", "declare findings on two-parent public assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "3", some 2⟩, [], true⟩,
    ⟨⟨x32, "4", some 3⟩, [], true⟩,
    ⟨⟨x32, "5", some 4⟩, [], true⟩,
    ⟨⟨x32, "6", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s412_991 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.penalty, "violator of ORS 412.074", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s412_001, c_s412_002, c_s412_006, c_s412_007, c_s412_009, c_s412_011, c_s412_014, c_s412_016, c_s412_024, c_s412_026, c_s412_028, c_s412_029, c_s412_034, c_s412_039, c_s412_044, c_s412_049, c_s412_054, c_s412_059, c_s412_064, c_s412_069, c_s412_072, c_s412_074, c_s412_079, c_s412_084, c_s412_089, c_s412_094, c_s412_109, c_s412_124, c_s412_139, c_s412_144, c_s412_151, c_s412_155, c_s412_161, c_s412_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s412_001, c_s412_002, c_s412_006, c_s412_007, c_s412_009, c_s412_011, c_s412_014, c_s412_016, c_s412_024, c_s412_026, c_s412_028, c_s412_029, c_s412_034, c_s412_039, c_s412_044, c_s412_049, c_s412_054, c_s412_059, c_s412_064, c_s412_069, c_s412_072, c_s412_074, c_s412_079, c_s412_084, c_s412_089, c_s412_094, c_s412_109, c_s412_124, c_s412_139, c_s412_144, c_s412_151, c_s412_155, c_s412_161, c_s412_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T412.N0
