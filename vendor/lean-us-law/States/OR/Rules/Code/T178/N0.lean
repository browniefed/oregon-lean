import UsLaw.Kernel.Norm
import States.OR.Code.T178.S0

namespace States.OR.Rules.Code.T178.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T178.«s178.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T178.«s178.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T178.«s178.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T178.«s178.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T178.«s178.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T178.«s178.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T178.«s178.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T178.«s178.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T178.«s178.200»
noncomputable abbrev x9 : Sec := States.OR.Code.T178.«s178.205»
noncomputable abbrev x10 : Sec := States.OR.Code.T178.«s178.210»
noncomputable abbrev x11 : Sec := States.OR.Code.T178.«s178.215»
noncomputable abbrev x12 : Sec := States.OR.Code.T178.«s178.220»
noncomputable abbrev x13 : Sec := States.OR.Code.T178.«s178.225»
noncomputable abbrev x14 : Sec := States.OR.Code.T178.«s178.230»
noncomputable abbrev x15 : Sec := States.OR.Code.T178.«s178.235»
noncomputable abbrev x16 : Sec := States.OR.Code.T178.«s178.240»
noncomputable abbrev x17 : Sec := States.OR.Code.T178.«s178.245»
noncomputable abbrev x18 : Sec := States.OR.Code.T178.«s178.250»
noncomputable abbrev x19 : Sec := States.OR.Code.T178.«s178.255»
noncomputable abbrev x20 : Sec := States.OR.Code.T178.«s178.260»
noncomputable abbrev x21 : Sec := States.OR.Code.T178.«s178.300»
noncomputable abbrev x22 : Sec := States.OR.Code.T178.«s178.305»
noncomputable abbrev x23 : Sec := States.OR.Code.T178.«s178.310»
noncomputable abbrev x24 : Sec := States.OR.Code.T178.«s178.315»
noncomputable abbrev x25 : Sec := States.OR.Code.T178.«s178.320»
noncomputable abbrev x26 : Sec := States.OR.Code.T178.«s178.325»
noncomputable abbrev x27 : Sec := States.OR.Code.T178.«s178.330»
noncomputable abbrev x28 : Sec := States.OR.Code.T178.«s178.335»
noncomputable abbrev x29 : Sec := States.OR.Code.T178.«s178.340»
noncomputable abbrev x30 : Sec := States.OR.Code.T178.«s178.345»
noncomputable abbrev x31 : Sec := States.OR.Code.T178.«s178.350»
noncomputable abbrev x32 : Sec := States.OR.Code.T178.«s178.355»
noncomputable abbrev x33 : Sec := States.OR.Code.T178.«s178.360»
noncomputable abbrev x34 : Sec := States.OR.Code.T178.«s178.375»
noncomputable abbrev x35 : Sec := States.OR.Code.T178.«s178.380»
noncomputable abbrev x36 : Sec := States.OR.Code.T178.«s178.385»
noncomputable abbrev x37 : Sec := States.OR.Code.T178.«s178.990»

noncomputable def c_s178_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "State Treasurer", "take and subscribe constitutional oath", [], [], "before entering upon duties", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "give fidelity bond from licensed surety", [], [], "before entering upon duties", "at least $200,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.duty, "State Treasurer", "faithfully discharge duties of office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.duty, "office employees", "faithfully perform duties and trusts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.duty, "State Treasurer", "transfer effects to successor or designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 5⟩, [⟨.effect, "fidelity bond", "extends until successor elected and qualified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 6⟩, [⟨.duty, "Governor", "approve fidelity bond", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "executive office", "preserve bond and oath of office", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s178_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Governor", "require treasurer to give additional bond", ["bond deemed insufficient in amount"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "give additional like bond", ["required by Governor"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "state", "pay premium for State Treasurer bond", ["surety authorized", "bond approved"], [], "", "up to 1/3 of 1% per annum", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "state", "pay premium for employee bond", ["required, authorized, and approved"], [], "", "up to 1/3 of 1% per annum", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s178_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "official bond recovery", "does not render bond void", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "state", "prosecute bond upon breach", [], [], "until whole penalty collected", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "State Treasurer", "keep office at seat of government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "State Treasurer", "charge of moneys paid into State Treasury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "State Treasurer", "pay out moneys as directed by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "State Treasurer", "manage unclaimed and escheated property and funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "State Treasurer", "administer estates under ORS 113.235", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.duty, "State Treasurer", "permit inspection of books and transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 6⟩, [⟨.duty, "State Treasurer", "deliver effects to successor in office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 7⟩, [⟨.duty, "State Treasurer", "perform all other statutory duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s178_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "State Treasurer", "employ Deputy State Treasurer and personnel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "fix compensation of deputy and personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.appropriation, "State Treasury", "pay deputy and other personnel", [], [], "", "not exceeding legislative appropriation", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.exemption, "office of State Treasurer", "ORS chapter 240 does not apply", [], ["subsection (4) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.effect, "specified ORS chapter 240 sections", "apply to office of State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.power, "State Treasurer", "adopt personnel rules based on merit principles", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "include leave transfer provisions in system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "provide discipline, dismissal and appeal standards", [], ["pleasure employees", "collective bargaining"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.duty, "deputy and personnel", "perform duties directed by State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "deputy and personnel", "take oath to support Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [], true⟩,
    ⟨⟨x5, "7/a", some 7⟩, [⟨.power, "Deputy State Treasurer", "exercise statutory duties of State Treasurer", ["vacancy in office", "until filled"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/b", some 8⟩, [⟨.power, "Deputy State Treasurer", "retain previously assigned duties", ["vacancy", "until modified by successor"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s178_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "State Treasurer", "require fingerprints for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s178_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "State Treasurer", "specify form of receipt for funds or securities", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "form of receipt", "not required to be uniform", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "form of receipt", "considered proper evidence for all purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_200 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.establishment, "Oregon Retirement Savings Board", "established in office of State Treasurer", [], [], "", "seven members", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.effect, "State Treasurer or designee", "member of board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "1/b/A", some 3⟩, [⟨.establishment, "Governor", "appoint employer representative to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/B", some 4⟩, [⟨.establishment, "Governor", "appoint investment field representative to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/C", some 5⟩, [⟨.establishment, "Governor", "appoint employee association representative to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/D", some 6⟩, [⟨.establishment, "Governor", "appoint retired public member to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 7⟩, [⟨.establishment, "President of Senate", "appoint Senator as nonvoting advisory member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 8⟩, [⟨.establishment, "Speaker of House", "appoint Representative as nonvoting advisory member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 9⟩, [⟨.procedure, "Senate", "confirm Governor's board appointees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 10⟩, [⟨.effect, "Governor-appointed board members", "term is four years; serve at pleasure", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Governor-appointed board members", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint replacement for unexpired term", ["vacancy for any cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 11⟩, [⟨.effect, "legislative board members", "serve at pleasure of appointing authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 12⟩, [⟨.effect, "State Treasurer or designee", "chairperson of board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 13⟩, [⟨.effect, "majority of voting members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 14⟩, [⟨.right, "Governor-appointed board members", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.right, "legislative board members", "compensation and expenses under ORS 171.072", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 15⟩, [⟨.duty, "office of State Treasurer", "provide staff support to board", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s178_205 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Oregon Retirement Savings Board", "develop defined contribution retirement plan", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Retirement Savings Board", "conduct market and legal analysis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.power, "Oregon Retirement Savings Board", "establish, implement and maintain developed plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules for plan administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.power, "Oregon Retirement Savings Board", "direct investment of plan funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Retirement Savings Board", "exercise prudent person judgment and care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.power, "Oregon Retirement Savings Board", "collect fees to defray administration costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [⟨.power, "Oregon Retirement Savings Board", "enter contracts for services, research, or assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e/A", some 7⟩, [], true⟩,
    ⟨⟨x9, "2/e/B", some 8⟩, [], true⟩,
    ⟨⟨x9, "2/e/C", some 9⟩, [], true⟩,
    ⟨⟨x9, "2/f", some 10⟩, [⟨.power, "Oregon Retirement Savings Board", "evaluate need for and procure pooled insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/g", some 11⟩, [⟨.power, "Oregon Retirement Savings Board", "develop and implement outreach plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/h", some 12⟩, [⟨.power, "Oregon Retirement Savings Board", "request BOLI Commissioner investigate employer", ["employer noncompliant after three attempts"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/i", some 13⟩, [⟨.power, "Oregon Retirement Savings Board", "enter agreements with other states for services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s178_210 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "Oregon Retirement Savings Board", "allow payroll deduction contributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "Oregon Retirement Savings Board", "require employers offer payroll deduction opportunity", [], ["employer offers qualified retirement plan"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.duty, "Oregon Retirement Savings Board", "provide automatic enrollment with opt-out right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.duty, "Oregon Retirement Savings Board", "set default contribution rate by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [⟨.duty, "Oregon Retirement Savings Board", "offer default escalation within IRC limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [⟨.duty, "Oregon Retirement Savings Board", "provide direct deposit with investment administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/g", some 7⟩, [⟨.duty, "Oregon Retirement Savings Board", "use existing infrastructure whenever possible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/h", some 8⟩, [⟨.duty, "Oregon Retirement Savings Board", "require no employer contributions to accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/i", some 9⟩, [⟨.duty, "Oregon Retirement Savings Board", "require separate records and accounting per account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/j", some 10⟩, [⟨.duty, "Oregon Retirement Savings Board", "provide annual account status reports to participants", [], [], "at least annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/k", some 11⟩, [⟨.duty, "Oregon Retirement Savings Board", "allow account maintenance across employment and rollovers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/L", some 12⟩, [⟨.duty, "Oregon Retirement Savings Board", "pool plan accounts for investment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/m", some 13⟩, [⟨.duty, "Oregon Retirement Savings Board", "ensure plan is professionally managed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/n", some 14⟩, [⟨.duty, "Oregon Retirement Savings Board", "provide state and employers lack proprietary interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/o", some 15⟩, [⟨.duty, "Oregon Retirement Savings Board", "make investment administrator trustee of contributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/p", some 16⟩, [⟨.prohibition, "Oregon Retirement Savings Board", "impose ERISA duties on employers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/q", some 17⟩, [⟨.duty, "Oregon Retirement Savings Board", "keep plan administration fees low", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/r", some 18⟩, [⟨.duty, "Oregon Retirement Savings Board", "allow private sector partnerships under board guidance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/s", some 19⟩, [⟨.duty, "Oregon Retirement Savings Board", "allow employers establish alternative retirement plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 20⟩, [⟨.prohibition, "plan, board and Oregon", "guarantee rate of return or interest rate", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "plan, board and Oregon", "liable for participant losses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s178_215 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules establishing voluntary enrollment process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules for default and adjusted contributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules for employer wage withholding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules for employee opt-out process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules for nonpayroll contributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules setting contribution limits and defaults", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules establishing withdrawal process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 7⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules for employer qualified-plan exemption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 8⟩, [⟨.power, "Oregon Retirement Savings Board", "adopt rules mandating participant disclosures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/a", some 9⟩, [], true⟩,
    ⟨⟨x11, "9/b", some 10⟩, [], true⟩,
    ⟨⟨x11, "9/c", some 11⟩, [], true⟩,
    ⟨⟨x11, "9/d", some 12⟩, [], true⟩,
    ⟨⟨x11, "9/e", some 13⟩, [], true⟩,
    ⟨⟨x11, "9/f", some 14⟩, [], true⟩,
    ⟨⟨x11, "9/g", some 15⟩, [], true⟩,
    ⟨⟨x11, "9/h", some 16⟩, [], true⟩,
    ⟨⟨x11, "9/i", some 17⟩, [], true⟩,
    ⟨⟨x11, "9/j", some 18⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s178_220 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "individual account information", "is confidential", [], ["necessary for administration", "written consent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s178_225 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.establishment, "Oregon Retirement Savings Plan Administrative Fund", "established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "fund moneys", "continuously appropriated to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.effect, "legislative appropriations", "belong to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.effect, "intergovernmental transfers", "belong to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.effect, "fees and other moneys due", "belong to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 5⟩, [⟨.effect, "gifts and donations", "belong to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e", some 6⟩, [⟨.effect, "fund earnings", "belong to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/f", some 7⟩, [⟨.effect, "civil penalties recovered under ORS 178.990", "belong to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 8⟩, [⟨.power, "Oregon Retirement Savings Board", "use fund moneys for administrative costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s178_230 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x14, "1/a/A", some 2⟩, [⟨.duty, "Oregon Retirement Savings Board", "determine feasibility of plan", [], [], "before establishing plan", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a/B", some 3⟩, [⟨.duty, "Oregon Retirement Savings Board", "determine existence of similar private plans", [], [], "before establishing plan", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 4⟩, [⟨.duty, "Oregon Retirement Savings Board", "obtain legal advice regarding ERISA and IRC", [], [], "before establishing plan", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 5⟩, [⟨.duty, "Oregon Retirement Savings Board", "investigate voluntary employer participation", [], [], "before establishing plan", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 6⟩, [⟨.duty, "Oregon Retirement Savings Board", "investigate non-automatic enrollment opt-in methods", [], [], "before establishing plan", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 7⟩, [⟨.duty, "Oregon Retirement Savings Board", "coordinate with other states on legal guidance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s178_235 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Oregon Retirement Savings Board", "report activities to Governor and legislature", [], [], "each calendar year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_240 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.prohibition, "local government", "establish retirement plan for non-public employees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_245 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "specified state agencies", "collaborate to provide services to board", ["intergovernmental agreement entered"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_250 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "employer failure to comply with plan", "unlawful practice under ORS chapter 659A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.right, "employee", "file unlawful practice complaint with BOLI commissioner", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "employee", "file complaint within two years of registration", [], [], "earlier than two years", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s178_255 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Commissioner of BOLI", "investigate employer noncompliance under ORS 659A.835", ["employee complaint or board request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "Commissioner of BOLI", "impose civil penalties under ORS 178.990", ["final order finds unlawful practice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s178_260 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "Commissioner of BOLI", "inform board of final orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "Oregon Retirement Savings Board", "include final order determinations in annual report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s178_300 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "account", "individual account established under ORS 178.300-178.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "account owner", "person having right to withdraw funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.definition, "board", "Oregon 529 Savings Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.definition, "designated beneficiary", "individual designated to receive qualified withdrawals", [], ["ORS 178.350"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.definition, "financial institution", "bank, thrift, credit union, insurer, or investment firm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 5⟩, [⟨.definition, "higher education institution", "eligible education institution under IRC 529(e)(5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 6⟩, [⟨.definition, "Internal Revenue Code", "federal IRC in effect December 31, 2023", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 7⟩, [⟨.definition, "member of the family", "same meaning as IRC section 529(e)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "9", some 8⟩, [⟨.definition, "network", "Oregon 529 Savings Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "10", some 9⟩, [⟨.definition, "nonqualified withdrawal", "withdrawal from account not a qualified withdrawal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "11", some 10⟩, [⟨.definition, "qualified higher education expenses", "expenses defined in IRC section 529", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "12", some 11⟩, [⟨.definition, "qualified withdrawal", "prescribed withdrawal for education, death, disability, rollover", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "12/a", some 12⟩, [], true⟩,
    ⟨⟨x21, "12/b", some 13⟩, [], true⟩,
    ⟨⟨x21, "12/c", some 14⟩, [], true⟩,
    ⟨⟨x21, "12/d", some 15⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s178_305 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "create Oregon 529 Savings Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x22, "2/a/A", some 3⟩, [⟨.purpose, "Oregon 529 Savings Network", "increase ability to save for higher education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/B", some 4⟩, [⟨.exemption, "earnings on contributions", "exempt from state income taxation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/C", some 5⟩, [⟨.duty, "Oregon 529 Savings Board", "guide private sector administration and investment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/D", some 6⟩, [⟨.duty, "network", "hold contributions and earnings in trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 7⟩, [⟨.establishment, "qualified ABLE program", "allows ABLE accounts for disability expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s178_310 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.establishment, "Oregon 529 Savings Board", "administer specified savings statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.establishment, "State Treasurer or designee", "board member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.establishment, "disabilities representative", "board member appointed by State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 4⟩, [⟨.establishment, "private colleges representative", "board member appointed by State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/d", some 5⟩, [⟨.establishment, "two public members", "board members appointed by State Treasurer", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 6⟩, [⟨.power, "State Treasurer", "designate board chairperson from board members", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "chairperson", "serves at State Treasurer pleasure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 7⟩, [⟨.effect, "appointed board members", "serve three-year terms at Treasurer pleasure", [], [], "", "3 years", "", [], ""⟩,
        ⟨.permission, "State Treasurer", "reappoint board members to subsequent terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 8⟩, [⟨.duty, "State Treasurer", "provide staff and assistance to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 9⟩, [⟨.right, "board member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 10⟩, [⟨.effect, "majority of board members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s178_315 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Oregon 529 Savings Board", "establish, develop and maintain network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "Oregon 529 Savings Board", "adopt rules for network administration and compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "Oregon 529 Savings Board", "maintain, invest and reinvest contributed funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.power, "Oregon 529 Savings Board", "enter contracts and retain professional services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [⟨.power, "Oregon 529 Savings Board", "accept donations and receive funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 5⟩, [⟨.power, "Oregon 529 Savings Board", "encourage participation via scholarships, grants, incentives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 6⟩, [⟨.duty, "Oregon 529 Savings Board", "coordinate with Department of Revenue on accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "8", some 7⟩, [⟨.power, "Oregon 529 Savings Board", "adopt rules to establish qualified ABLE program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "9", some 8⟩, [⟨.power, "Oregon 529 Savings Board", "agree with other states providing ABLE services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s178_320 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.establishment, "Oregon 529 Savings Network Fund", "fund in State Treasury outside General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "subaccount interest", "credited to each subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.appropriation, "College Savings Plan Subaccount moneys", "continuously appropriated to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.appropriation, "ABLE Subaccount moneys", "continuously appropriated to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 4⟩, [], true⟩,
    ⟨⟨x25, "3/a", some 5⟩, [⟨.appropriation, "legislative appropriations", "credited to each subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 6⟩, [⟨.appropriation, "intergovernmental transfers", "credited to each subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/c", some 7⟩, [⟨.appropriation, "fees and other moneys due", "credited to each subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/d", some 8⟩, [⟨.appropriation, "gifts and donations to state", "credited to each subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/e", some 9⟩, [⟨.appropriation, "earnings on moneys", "credited to each subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/a", some 11⟩, [⟨.power, "board", "use College Savings Subaccount for administrative costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/b", some 12⟩, [⟨.power, "board", "use ABLE Subaccount for administrative costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12]⟩

noncomputable def c_s178_325 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "State of Oregon", "has no proprietary interest in network", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon 529 Savings Board", "act as trustee of contributions and earnings", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_330 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "Oregon 529 Savings Board", "publish annual report to Governor and Assembly", [], [], "on or before March 15", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_335 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.right, "account owner", "establish account by initial contribution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contribution", "becomes part of network and subject to statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.permission, "any person", "make contribution to opened account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.procedure, "contributor", "make contributions only in cash", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.prohibition, "contributions", "exceed reasonable qualified higher education expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon 529 Savings Board", "establish maximum contribution limits and require information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 4⟩, [⟨.duty, "Oregon 529 Savings Board", "maintain separate records and report annually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6", some 5⟩, [⟨.power, "Oregon 529 Savings Board", "collect application, account or administrative fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "7", some 6⟩, [⟨.effect, "ORS 178.335", "applies only to higher education accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s178_340 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1/a", some 1⟩, [⟨.prohibition, "unauthorized person", "direct investment of network trust amounts", [], ["permitted in IRC 529"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.right, "designated beneficiary", "select between offered investment options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [⟨.prohibition, "network, board, and State", "insure accounts or guarantee return rates", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "network, board, and State", "not liable for network participation loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 4⟩, [⟨.power, "board", "remove and reinvest funds at other institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 5⟩, [⟨.effect, "ORS 178.340", "applies only to higher education accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s178_345 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.prohibition, "any person", "assign, pledge or use account as security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.exemption, "designated beneficiary right and account assets", "exempt from garnishment, attachment, execution, bankruptcy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.prohibition, "higher education institution", "pay refund of educational expense to beneficiary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "higher education institution", "refund overpayment to network for beneficiary account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.procedure, "network", "pay qualified withdrawal per IRC 529 rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 4⟩, [⟨.effect, "ORS 178.345", "applies only to higher education accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s178_350 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.right, "account owner", "change beneficiary to beneficiary's family member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.right, "account owner", "transfer account to another family member beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.power, "Oregon 529 Savings Board", "deny beneficiary change or transfer by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 5⟩, [⟨.duty, "Oregon 529 Savings Board", "maintain individual account information as confidential", [], ["necessary for administration", "written disclosure agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/a", some 6⟩, [], true⟩,
    ⟨⟨x31, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x31, "5", some 8⟩, [⟨.effect, "ORS 178.350", "applies only to higher education accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s178_355 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.permission, "account owner", "make withdrawal pursuant to board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "financial institution", "report account withdrawal to owner and IRS", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.effect, "ORS 178.355", "applies only to higher education accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s178_360 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.effect, "higher education account assets", "disregarded for state public assistance eligibility", [], ["means-tested higher education financial aid"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s178_375 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.definition, "ABLE account", "account established and owned by eligible individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.definition, "ABLE Act", "federal Stephen Beck, Jr., ABLE Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.definition, "designated beneficiary", "meaning under IRC section 529A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.definition, "eligible individual", "meaning under IRC section 529A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 4⟩, [⟨.definition, "Internal Revenue Code", "federal Internal Revenue Code as of 2023-12-31", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 5⟩, [⟨.definition, "qualified disability expense", "meaning under IRC section 529A", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s178_380 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "Oregon 529 Savings Board", "establish by rule and maintain ABLE program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.procedure, "rules", "allow contributions for qualified disability expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.procedure, "rules", "limit designated beneficiary to one ABLE account", [], [], "", "1 account", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 4⟩, [⟨.procedure, "rules", "require cash-only contributions to ABLE accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/d", some 5⟩, [⟨.procedure, "rules", "provide separate accounting for each beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/e", some 6⟩, [⟨.procedure, "rules", "limit investment directions to twice per year", [], [], "", "at most 2 times", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/f", some 7⟩, [⟨.procedure, "rules", "prohibit using account interest as loan security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/g", some 8⟩, [⟨.procedure, "rules", "establish limitations on aggregate contributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/h", some 9⟩, [⟨.procedure, "rules", "satisfy requirements of IRC 529A and rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 10⟩, [⟨.effect, "ABLE account assets", "disregarded for state public assistance eligibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4/a", some 12⟩, [⟨.permission, "designated beneficiary or estate", "transfer ABLE account upon beneficiary death", [], ["provided by federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4/b", some 13⟩, [⟨.prohibition, "DHS and OHA", "seek payment from ABLE account amounts", [], ["required by federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 14⟩, [⟨.power, "board", "collect fees to defray ABLE program costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "6", some 15⟩, [⟨.duty, "board", "provide impact information regarding workplace retirement accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s178_385 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1/a", some 1⟩, [⟨.prohibition, "unauthorized person", "direct investment of network trust amounts", [], ["permitted in IRC 529A"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.right, "designated beneficiary", "select between offered investment options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a", some 4⟩, [⟨.prohibition, "network, board, and State", "insure accounts or guarantee return rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 5⟩, [⟨.exemption, "network, board, and State", "not liable for network participation loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 6⟩, [⟨.power, "board", "remove and reinvest funds at other institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 7⟩, [⟨.effect, "ORS 178.385", "applies only to ABLE accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s178_990 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1/a", some 1⟩, [⟨.penalty, "employer engaging in unlawful practice", "civil penalty up to $100 per employee", [], [], "", "up to $100; max $5,000/year", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.power, "BOLI Commissioner", "adjust civil penalty for mitigating or aggravating factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 3⟩, [⟨.procedure, "BOLI Commissioner", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 4⟩, [⟨.appropriation, "recovered civil penalties", "reimburse inquiry costs then deposit in Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s178_010, c_s178_020, c_s178_030, c_s178_040, c_s178_050, c_s178_060, c_s178_065, c_s178_090, c_s178_200, c_s178_205, c_s178_210, c_s178_215, c_s178_220, c_s178_225, c_s178_230, c_s178_235, c_s178_240, c_s178_245, c_s178_250, c_s178_255, c_s178_260, c_s178_300, c_s178_305, c_s178_310, c_s178_315, c_s178_320, c_s178_325, c_s178_330, c_s178_335, c_s178_340, c_s178_345, c_s178_350, c_s178_355, c_s178_360, c_s178_375, c_s178_380, c_s178_385, c_s178_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s178_010, c_s178_020, c_s178_030, c_s178_040, c_s178_050, c_s178_060, c_s178_065, c_s178_090, c_s178_200, c_s178_205, c_s178_210, c_s178_215, c_s178_220, c_s178_225, c_s178_230, c_s178_235, c_s178_240, c_s178_245, c_s178_250, c_s178_255, c_s178_260, c_s178_300, c_s178_305, c_s178_310, c_s178_315, c_s178_320, c_s178_325, c_s178_330, c_s178_335, c_s178_340, c_s178_345, c_s178_350, c_s178_355, c_s178_360, c_s178_375, c_s178_380, c_s178_385, c_s178_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T178.N0
