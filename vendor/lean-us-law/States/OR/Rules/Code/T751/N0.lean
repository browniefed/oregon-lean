import UsLaw.Kernel.Norm
import States.OR.Code.T751.S0

namespace States.OR.Rules.Code.T751.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T751.«s751.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T751.«s751.002»
noncomputable abbrev x2 : Sec := States.OR.Code.T751.«s751.101»

noncomputable def c_s751_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.establishment, "Universal Health Plan Governance Board", "established in DCBS with nine Governor-appointed members", [], [], "", "9 members", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "board members", "support board objective in ORS 751.002 (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "board members", "support values in ORS 751.002 (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.duty, "board members", "represent diverse health professionals and community perspectives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/A", some 4⟩, [⟨.other, "board members", "include enrollees in medical assistance or Medicare", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/B", some 5⟩, [⟨.other, "board members", "include individuals experienced without health insurance coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 6⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 7⟩, [⟨.duty, "board members", "five members have health or public expertise", [], [], "", "5 members", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 8⟩, [⟨.duty, "board members", "four members focused on public engagement", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 9⟩, [⟨.effect, "member term of office", "four years serving at Governor's pleasure", [], [], "4 years", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor starting January 2 next following", [], [], "", "", "", [], ""⟩,
        ⟨.right, "board member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint member for unexpired vacancy term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 10⟩, [⟨.effect, "board appointments", "subject to confirmation by Senate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 11⟩, [⟨.right, "board member", "compensation and expense reimbursement under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 12⟩, [⟨.duty, "board", "select chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 13⟩, [⟨.effect, "majority of board members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 14⟩, [⟨.duty, "board", "meet at time and place determined", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "meet at call of chair or majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 15⟩, [⟨.power, "board", "adopt rules for administered laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10/a", some 17⟩, [⟨.power, "board", "establish advisory or technical committees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "determine committee representation, terms, and appoint members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10/b", some 18⟩, [⟨.exemption, "committee members", "not entitled to compensation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "reimburse committee members' travel and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/a", some 20⟩, [⟨.duty, "board", "appoint executive director and fix compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/b", some 21⟩, [⟨.duty, "executive director", "appoint policy analysis and administrative staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/c", some 22⟩, [⟨.duty, "executive director", "contract with experts and consultants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 20, some 21, some 22]⟩

noncomputable def c_s751_002 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "single payer health care financing system", "universal state-paid system for health services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.other, "institutional providers", "paid directly by state or non-risk administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.other, "institutional providers", "paid with separated capital and operational budgets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.other, "group practices", "paid directly by state, administrator, employer, provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.other, "individual health care providers", "paid by state, employers, administrator, or provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 5⟩, [⟨.duty, "Universal Health Plan Governance Board", "create comprehensive plan for Universal Health Plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 6⟩, [⟨.purpose, "Universal Health Plan Governance Board", "improve health status of individuals and communities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 7⟩, [⟨.purpose, "Universal Health Plan Governance Board", "defend against threats to resident health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 8⟩, [⟨.purpose, "Universal Health Plan Governance Board", "protect individuals from financial consequences of illness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 9⟩, [⟨.purpose, "Universal Health Plan Governance Board", "provide equitable access to person-centered care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 10⟩, [⟨.purpose, "Universal Health Plan Governance Board", "remove cost as barrier to care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/f", some 11⟩, [⟨.purpose, "Universal Health Plan Governance Board", "remove financial incentive favoring care for certain patients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/g", some 12⟩, [⟨.purpose, "Universal Health Plan Governance Board", "enable individual participation in health decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/h", some 13⟩, [⟨.purpose, "Universal Health Plan Governance Board", "establish measurable health care goals and guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/i", some 14⟩, [⟨.purpose, "Universal Health Plan Governance Board", "promote quality improvement and interorganizational collaboration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/j", some 15⟩, [⟨.purpose, "Universal Health Plan Governance Board", "focus on coverage of evidence-based care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 16⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 17⟩, [⟨.duty, "board", "consider specified core health care values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/A", some 18⟩, [⟨.purpose, "board", "secure equitable health care through public means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/B", some 19⟩, [⟨.prohibition, "Universal Health Plan", "create barriers or disparities based on characteristics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/C", some 20⟩, [⟨.duty, "board", "ensure plan accountability and full public transparency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/D", some 21⟩, [⟨.effect, "plan funding", "is public trust returning savings or excess", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 22⟩, [⟨.duty, "board", "consider specified health care principles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/A", some 23⟩, [⟨.right, "plan participant", "choose any licensed individual provider or group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/B", some 24⟩, [⟨.prohibition, "plan", "discriminate against licensed in-scope health care provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/C", some 25⟩, [⟨.power, "participant and provider", "determine medical necessity within plan parameters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/D", some 26⟩, [⟨.duty, "plan", "cover services and goods from birth to death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 27⟩, [⟨.duty, "board", "assess readiness and collaborate with state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 28⟩, [⟨.duty, "board", "consider Joint Task Force recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/e", some 29⟩, [⟨.duty, "board", "identify needed statutory authorities and IT infrastructure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/f", some 30⟩, [⟨.duty, "board", "evaluate working with nine Oregon Indian tribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/g", some 31⟩, [⟨.duty, "board", "work collaboratively with health system partners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/h", some 32⟩, [⟨.duty, "board", "engage regional organizations on workforce challenges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/i", some 33⟩, [⟨.duty, "board", "study and address impacts on specific employers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/j", some 34⟩, [⟨.duty, "board", "design administrative and financing structure for plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/k", some 35⟩, [⟨.duty, "board", "engage Governor, OHA, and federal authorities on waivers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/L", some 36⟩, [⟨.duty, "board", "include plan creating Universal Health Plan Trust Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/m", some 37⟩, [⟨.duty, "board", "include plan creating independent public corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/m/A", some 38⟩, [⟨.power, "public corporation", "exercise powers expressly conferred upon board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/m/B", some 39⟩, [⟨.power, "public corporation", "exercise powers incident to conferred powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/m/C", some 40⟩, [⟨.power, "public corporation", "exercise powers implied by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/n", some 41⟩, [⟨.duty, "board", "ensure proposed plan includes all Oregon residents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 42⟩, [⟨.duty, "board", "present comprehensive plan to legislative committees, Governor", [], [], "no later than September 15, 2026", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42]⟩

noncomputable def c_s751_101 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Universal Health Plan Governance Board", "provide annual status report to legislative committees", [], [], "no later than December 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "status report", "need not comply with ORS 192.245", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s751_001, c_s751_002, c_s751_101]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s751_001, c_s751_002, c_s751_101].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T751.N0
