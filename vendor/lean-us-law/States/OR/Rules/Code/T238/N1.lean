import UsLaw.Kernel.Norm
import States.OR.Code.T238.S0

namespace States.OR.Rules.Code.T238.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T238.«s238.618»
noncomputable abbrev x1 : Sec := States.OR.Code.T238.«s238.622»
noncomputable abbrev x2 : Sec := States.OR.Code.T238.«s238.630»
noncomputable abbrev x3 : Sec := States.OR.Code.T238.«s238.635»
noncomputable abbrev x4 : Sec := States.OR.Code.T238.«s238.640»
noncomputable abbrev x5 : Sec := States.OR.Code.T238.«s238.645»
noncomputable abbrev x6 : Sec := States.OR.Code.T238.«s238.646»
noncomputable abbrev x7 : Sec := States.OR.Code.T238.«s238.650»
noncomputable abbrev x8 : Sec := States.OR.Code.T238.«s238.655»
noncomputable abbrev x9 : Sec := States.OR.Code.T238.«s238.657»
noncomputable abbrev x10 : Sec := States.OR.Code.T238.«s238.660»
noncomputable abbrev x11 : Sec := States.OR.Code.T238.«s238.661»
noncomputable abbrev x12 : Sec := States.OR.Code.T238.«s238.665»
noncomputable abbrev x13 : Sec := States.OR.Code.T238.«s238.670»
noncomputable abbrev x14 : Sec := States.OR.Code.T238.«s238.671»
noncomputable abbrev x15 : Sec := States.OR.Code.T238.«s238.672»
noncomputable abbrev x16 : Sec := States.OR.Code.T238.«s238.675»
noncomputable abbrev x17 : Sec := States.OR.Code.T238.«s238.680»
noncomputable abbrev x18 : Sec := States.OR.Code.T238.«s238.685»
noncomputable abbrev x19 : Sec := States.OR.Code.T238.«s238.690»
noncomputable abbrev x20 : Sec := States.OR.Code.T238.«s238.692»
noncomputable abbrev x21 : Sec := States.OR.Code.T238.«s238.694»
noncomputable abbrev x22 : Sec := States.OR.Code.T238.«s238.695»
noncomputable abbrev x23 : Sec := States.OR.Code.T238.«s238.696»
noncomputable abbrev x24 : Sec := States.OR.Code.T238.«s238.697»
noncomputable abbrev x25 : Sec := States.OR.Code.T238.«s238.698»
noncomputable abbrev x26 : Sec := States.OR.Code.T238.«s238.700»
noncomputable abbrev x27 : Sec := States.OR.Code.T238.«s238.705»
noncomputable abbrev x28 : Sec := States.OR.Code.T238.«s238.707»
noncomputable abbrev x29 : Sec := States.OR.Code.T238.«s238.710»
noncomputable abbrev x30 : Sec := States.OR.Code.T238.«s238.715»
noncomputable abbrev x31 : Sec := States.OR.Code.T238.«s238.720»
noncomputable abbrev x32 : Sec := States.OR.Code.T238.«s238.730»
noncomputable abbrev x33 : Sec := States.OR.Code.T238.«s238.750»

noncomputable def c_s238_618 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "board", "deny or terminate employer participation or membership", ["necessary to maintain tax qualification"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_622 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "board", "submit report on proposed actuarial changes", [], [], "at least 30 days before adoption", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_630 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "Governor", "appoint five-member Public Employees Retirement Board", [], [], "", "5 members", "", [], ""⟩,
        ⟨.procedure, "Governor", "appoint board members subject to Senate confirmation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "each board member term", "three years", [], ["ORS 238.640"], "", "3 years", "", [], ""⟩,
        ⟨.power, "Governor", "designate board member as chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.power, "board", "exercise powers and privileges of a corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.duty, "board", "manage the system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 5⟩, [⟨.duty, "board", "arrange for actuarial service for system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 6⟩, [⟨.duty, "board", "employ a director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 7⟩, [⟨.power, "board", "create positions necessary to administer system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "fill created positions by appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/d", some 8⟩, [⟨.duty, "board", "fix salaries with DAS Director approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/e", some 9⟩, [⟨.duty, "board", "publish and distribute annual report", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/f", some 10⟩, [⟨.duty, "board", "determine actuarial equivalency and adopt tables", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/g", some 11⟩, [⟨.power, "board", "adopt rules to maintain plan qualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 12⟩, [⟨.effect, "board", "succeeds to prior board prerogatives", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "perform duties required by ORS 237.950-237.980", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 13⟩, [⟨.duty, "board", "identify by rule employer-maintained records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "participating public employer", "maintain required employee records and provide", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s238_635 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "Public Employees Retirement Board", "include accounting and reporting study", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_640 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "board members", "be 21, US citizens, state residents", [], [], "", "at least 21 years old; 2 years resident", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.duty, "one board member", "be state management employee", [], [], "throughout term", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.duty, "one board member", "be elective officer of participating employer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 5⟩, [⟨.duty, "one board member", "be retired member from bargaining unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 6⟩, [⟨.duty, "one board member", "be public employee in bargaining unit", [], [], "throughout term", "", "", [], ""⟩,
        ⟨.effect, "one board member", "membership does not affect employee status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.duty, "three board members", "have business, pension, or investing experience", [], [], "", "3 members", "", [], ""⟩,
        ⟨.prohibition, "business-experienced board member", "be member, beneficiary, or have interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 8⟩, [⟨.duty, "all board members", "exercise same fiduciary duties and judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 9⟩, [⟨.procedure, "Governor", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board members", "be reappointed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 10⟩, [⟨.right, "board members", "compensation and expenses under ORS 292.495", [], ["subsection (8)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 11⟩, [⟨.duty, "participating public employer", "release active member for board business", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "participating public employer", "reduce member wages during released duty", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "reimburse employer for released member wages", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "wage-receiving member", "receive compensation under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.right, "wage-receiving member", "receive travel and other expenses", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "lucrative office holder", "subsection (8) release provisions do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s238_645 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.procedure, "director and staff", "administer system subject to law and budget", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "director", "serve at board discretion; staff at director's", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "director", "remove staff member contrary to civil service", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "furnish bond required by board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_646 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Director of PERS", "require fingerprints for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "2", some 3⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x6, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x6, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x6, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x6, "2/e", some 8⟩, [], true⟩,
    ⟨⟨x6, "2/f", some 9⟩, [], true⟩,
    ⟨⟨x6, "2/g", some 10⟩, [], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s238_650 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Public Employees Retirement Board", "establish rules for transacting business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "board rules", "become part of written plan document", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s238_655 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "board", "conduct hearings, subpoena witnesses, require records", [], [], "", "", "", [], ""⟩,
        ⟨.power, "chairperson or acting member", "administer oaths", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "hearing procedure shall be informal", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public officer or employee witness", "receive witness fees", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public employer", "deduct witness compensation for hearing absence", [], [], "", "", "", [], ""⟩,
        ⟨.right, "other witnesses", "receive fees and mileage under ORS 44.415(2)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "noncompliant public employer", "pay hearing fees, mileage, disbursements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_657 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "Attorney General", "consult with Governor on separate counsel", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_660 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "declare fund a separate trust fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "board", "trustee of the fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "give equal consideration to employer and member", [], ["inconsistent with fiduciary duties"], "", "", "", [], ""⟩,
        ⟨.duty, "board", "consider employer interests only unrelated to fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.prohibition, "board", "divert fund assets from exclusive benefit", [], ["return of health contributions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "public employers", "have no proprietary interest in fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "public employers", "disclaim and waive right of reclamation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "alter or refund contributions for error", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "offset contributions under ORS 238.229(5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.power, "board", "accept gifts of money or property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "pay gift money into fund and use", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unprescribed gift", "considered income or managed as investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.duty, "State Treasurer", "deposit fund moneys, act as custodian, pay", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Treasurer", "pay warrant until approved and audited", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "calculate benefits, deduct withholdings, pay monthly", [], [], "monthly", "", "", [], ""⟩,
        ⟨.procedure, "board", "make deduction summary and transmit checks", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "transmit voucher to DAS for checking reimbursement", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon Department of Administrative Services", "draw warrant on Treasurer payable to PERS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.power, "board", "reissue canceled warrant or check without bond", ["outstanding over two years", "payee located"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 6⟩, [⟨.effect, "references to checks or warrants", "subject to ORS 291.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 7⟩, [⟨.duty, "board", "provide annual audit and annual report", [], [], "annually", "", "", [], ""⟩,
        ⟨.duty, "board", "prepare financial statements under GAAP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "9", some 8⟩, [⟨.power, "board", "review legislative proposals and make recommendations", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "board", "act as policy advisor, not fiduciary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "seek to maintain balance between benefits, costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "10", some 9⟩, [⟨.duty, "board", "appoint balanced labor-management advisory committee", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board", "charge proposal review costs to fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "participating public employer", "release active member for committee business", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "participating public employer", "reduce released member wages or salary", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s238_661 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.appropriation, "Legislative Assembly", "continuously appropriate fund moneys to board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_665 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "board", "include contributions and interest in departmental budget", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_670 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "board", "set aside up to 7.5% income", ["earnings equal or exceed assumed rate"], [], "", "at most 7.5%", "", [], ""⟩,
        ⟨.prohibition, "board", "credit amounts if reserve exceeds $50M", [], [], "", "exceed $50 million", "", [], ""⟩,
        ⟨.purpose, "board", "use reserve account to prevent payment deficits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.power, "board", "use reserve to prevent employer insolvency deficit", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "board", "fund insolvency reserve only from employer earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.power, "board", "use reserve to pay non-ordinary legal expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [⟨.duty, "board", "set aside sufficient amounts to credit reserves", [], [], "close of each calendar year", "", "", [], ""⟩,
        ⟨.right, "pensions and annuities reserves", "participate in excess income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 4⟩, [⟨.power, "board", "set aside income into investment gain/loss reserve", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "board", "use reserve to offset invested capital gains/losses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "transfer unneeded funds to capital gains/losses reserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 5⟩, [⟨.power, "board", "amortize capital gains and losses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s238_671 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "Public Employees Retirement Board", "submit preliminary proposal to legislative review agency", [], [], "at least 30 days before", "", "", [], ""⟩,
        ⟨.duty, "Public Employees Retirement Board", "identify gross earnings, investment and administrative expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_672 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Public Employees Retirement Board", "credit earnings to employer upon member death/retirement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Public Employees Retirement Board", "earnings rate matches member account crediting rate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_675 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1/a", some 1⟩, [⟨.power, "Public Employees Retirement Board", "transfer small death benefit to another account", ["under $250", "10 years passed", "unclaimed"], [], "", "less than $250; 10 years", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x16, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x16, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x16, "1/b", some 5⟩, [⟨.power, "Public Employees Retirement Board", "credit transferred amounts to designated accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 6⟩, [⟨.duty, "Public Employees Retirement Board", "establish delayed claim procedures for beneficiaries", [], [], "", "", "", [], ""⟩,
        ⟨.right, "beneficiary", "file delayed claim after 10-year period", [], [], "after 10-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 8⟩, [⟨.power, "board", "transfer small former member account to reserve", ["under $250", "membership terminated", "10 years"], [], "", "less than $250; 10 years", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a/A", some 9⟩, [], true⟩,
    ⟨⟨x16, "2/a/B", some 10⟩, [], true⟩,
    ⟨⟨x16, "2/a/C", some 11⟩, [], true⟩,
    ⟨⟨x16, "2/b", some 12⟩, [⟨.power, "board", "credit transferred amounts to designated reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 13⟩, [⟨.duty, "board", "establish delayed claim procedures for former member", [], [], "", "", "", [], ""⟩,
        ⟨.right, "former member", "file delayed claim after 10-year period", [], [], "after 10-year period", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s238_680 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "excluded employees", "apply to board to integrate retirement systems", [], [], "", "", "in writing", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.power, "Public Employees Retirement Board", "cause financial and actuarial investigation of integration", ["two-thirds employees and employer apply"], [], "", "", "", [], ""⟩,
        ⟨.duty, "previously established system", "bear cost of investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.power, "Public Employees Retirement Board", "integrate previously established system into PERS", ["two-thirds employees and employer apply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.prohibition, "Public Employees Retirement Board", "reduce or impair benefits of integrated employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.power, "association", "integrate retirement plan into PERS", ["organized under ORS 239 before 1953"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 5⟩, [⟨.procedure, "board of trustees of association", "adopt proposed integration contract by majority vote", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board of directors of district", "approve proposed integration contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 6⟩, [⟨.duty, "association", "submit proposed contract to active members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 7⟩, [⟨.procedure, "active members of association", "adopt contract by two-thirds vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/d", some 8⟩, [⟨.procedure, "association", "submit adopted contract to board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Public Employees Retirement Board", "accept or reject proposed contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/e", some 9⟩, [⟨.prohibition, "contract of integration", "alter or impair vested retirement rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/f", some 10⟩, [⟨.duty, "contract of integration", "provide additional benefits based on reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/g", some 11⟩, [⟨.duty, "contract of integration", "permit active members to elect refund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "member electing refund", "receives refund and forfeits additional benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 12⟩, [⟨.procedure, "employer and two-thirds employees", "apply for integration under subsection (1)", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "employer and bargaining representative", "approve application under collective bargaining agreement", ["covered by collective bargaining agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 13⟩, [⟨.power, "board", "allow waiver of all other benefits", ["previously established system continues", "conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/a", some 14⟩, [⟨.procedure, "employee or alternate payee", "elect refund of contributions with interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 15⟩, [⟨.procedure, "employer", "certify waiver required for other benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 16⟩, [⟨.procedure, "employee or alternate payee", "make waiver before retirement or payments", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "waiver", "is irrevocable and applies to future payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/a", some 17⟩, [⟨.effect, "subsection (5) provisions", "apply only to transitioning employee participants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 18⟩, [⟨.effect, "subsection (5) provisions", "apply only to alternate payees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s238_685 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.permission, "school district", "pay unfunded obligation over 40 years", [], [], "", "up to 40 years", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "school district", "issue general obligation bonds for obligation", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.power, "school district", "issue notes, contracts or indebtedness for obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.power, "school district", "contract with insurer to assume pensions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 5⟩, [⟨.power, "school district", "issue or enter indebtedness without election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 6⟩, [⟨.duty, "school district", "divide operating taxes into two portions", ["paid from operating taxes"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "school district", "use debt portion for other purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 7⟩, [⟨.exemption, "school district", "divide operating tax levy", ["paid from non-operating tax revenues"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 8⟩, [⟨.power, "school district", "issue indebtedness before or after contract", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "indebtedness validity", "unaffected by contract terms or tax apportionment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s238_690 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "mass transit district", "integrate plan or participate in PERS", ["metropolitan statistical area over 400,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.effect, "proposed contract", "mandatory subject of bargaining under statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.duty, "labor organization", "submit proposed contract to members and board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 4⟩, [⟨.procedure, "affected employees or members", "adopt contract by two-thirds vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d", some 5⟩, [⟨.duty, "mass transit district", "submit proposed contract to board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Public Employees Retirement Board", "negotiate and enter contract with district", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Public Employees Retirement Board", "enter contract adjusting district employee benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/e", some 6⟩, [⟨.prohibition, "prospective participation contract", "alter or impair vested retirement rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/f", some 7⟩, [⟨.duty, "public employer", "agree to eventually extend coverage to all", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 8⟩, [⟨.definition, "metropolitan statistical area", "meaning given in ORS 267.010", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s238_692 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.definition, "pension liability", "monetary PERS obligations or pension liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.definition, "pension liability", "integration contract monetary obligations to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.definition, "public body", "meaning given in ORS 287A.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.definition, "state agency", "officer, board, commission, department in administration", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s238_694 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "revenue bonds may reduce pension costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "governing body of public body", "authorize and issue revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.power, "governing body of public body", "pledge full faith, credit and taxing power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.power, "county", "issue bonds up to five percent value", [], ["county charter provides lower limit"], "", "5 percent real market value", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.exemption, "revenue bonds under section", "comply with procedure in ORS 287A.150", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 5⟩, [⟨.power, "public body", "issue revenue bonds to refund bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 6⟩, [⟨.power, "public body", "enter indentures or agreements with trustees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s238_695 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "public bodies", "enter intergovernmental agreements for bonds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "intergovernmental entity", "issue bonds described in ORS 238.694", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "public bodies", "consolidate and pledge bond proceeds and assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.power, "public bodies", "enter indentures with trustees or escrow agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.power, "State Treasurer", "cooperate, assist and make bond recommendations", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "public body", "pay State Treasurer expenses from bond proceeds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s238_696 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "public body or group", "establish debt service trust fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee of debt service fund", "hold moneys solely for bonds and administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "debt service trust fund moneys", "subject to investment limitations under statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.prohibition, "public body or group", "divert or pledge moneys for other purposes", [], [], "until bonds and premium paid", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s238_697 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.procedure, "public body or intergovernmental entity", "obtain statistical assessment from consulting firm", [], [], "before authorizing bonds", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x24, "1/b/A", some 3⟩, [⟨.procedure, "public body or intergovernmental entity", "make public report describing assessment results", [], [], "before authorizing bonds", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b/B", some 4⟩, [⟨.procedure, "public body or intergovernmental entity", "make public report disclosing SEC advisor retention", [], [], "before authorizing bonds", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 5⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 6⟩, [⟨.procedure, "public body or intergovernmental entity", "transmit assessment 30 days before issuance", [], [], "earlier of 30 days or sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 7⟩, [⟨.procedure, "public body or intergovernmental entity", "transmit assessment two days before sale", [], [], "earlier of 30 days or sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 8⟩, [⟨.duty, "State Treasurer", "provide annual report on bonds to commission", [], [], "", "", "State Debt Policy Advisory Commission", [], ""⟩], true⟩,
    ⟨⟨x24, "3/a", some 9⟩, [⟨.procedure, "State Treasurer", "report actual interest rate owed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/b", some 10⟩, [⟨.procedure, "State Treasurer", "report projected rate of return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/c", some 11⟩, [⟨.procedure, "State Treasurer", "report actual and cumulative rate of return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 12⟩, [⟨.definition, "independent SEC-registered advisor", "meaning of independent registered municipal advisor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s238_698 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "public body or group", "enter funds diversion agreement with agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.duty, "funds diversion agreement", "provide moneys paid directly to trust fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.duty, "funds diversion agreement", "require agency pay trust fund before others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.duty, "funds diversion agreement", "provide that agreement is irrevocable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d", some 4⟩, [⟨.duty, "funds diversion agreement", "remain effective until bonds mature or redeemed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 5⟩, [⟨.prohibition, "school district or charter school", "divert more than State School Fund amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 6⟩, [⟨.duty, "state agency", "give notice within 30 days of nonpayment", ["unable to pay trust fund"], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 7⟩, [], true⟩,
    ⟨⟨x25, "4/a", some 8⟩, [⟨.effect, "section or diversion agreement", "does not obligate state to unentitled payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/b", some 9⟩, [⟨.effect, "section or diversion agreement", "does not obligate state for bond debt", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s238_700 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "ORS 238.655, 238.705, 238.710, 238.715", "apply to enforce chapters 238 and 238A", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_705 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "public employers in system", "remit required contributions and furnish reports", [], [], "", "", "promptly and regularly", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "delinquent public employer", "pay one percent interest per month", [], [], "", "1% per month", "", [], ""⟩,
        ⟨.appropriation, "board", "deposit interest into fund for administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.power, "board", "certify delinquent state agency to department", [], [], "within 30 days of request", "", "", [], ""⟩,
        ⟨.duty, "board", "furnish copy of certification to agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "approve payment and draw warrant", [], [], "within 10 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.power, "board", "certify delinquent non-state employer to department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "withhold allocated state funds from employer", ["board certifies delinquency", "until remedied"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "send certification copy to public employer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.penalty, "delinquent employer", "lesser of $2,000 or one percent", [], [], "", "min($2,000, 1% annual contributions)", "", [], ""⟩,
        ⟨.power, "board", "send auditor to examine employer records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "delinquent employer", "pay entire cost of audit", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "board", "use penalties and charges for administration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s238_707 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "participating public employer", "submit timely and accurate member data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "board", "prevent employer data alteration and member challenge", ["opportunity to review and correct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.prohibition, "employer", "modify locked member data", [], ["circumstances in 3/a or 3/b"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/a", some 3⟩, [⟨.exemption, "employer", "modify data complying with legal agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/b", some 4⟩, [⟨.exemption, "employer", "modify data complying with specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 5⟩, [⟨.duty, "board", "adopt rules locking member data", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s238_710 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "board", "petition circuit court for mandamus", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "direct employer to make required contributions", ["mandamus issued"], [], "", "", "", [], ""⟩,
        ⟨.right, "aggrieved parties", "appeal judgment to Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s238_715 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.permission, "board", "reduce monthly payment for necessary months", ["overpayment determined"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.permission, "board", "reduce monthly payment by actuarial amount", ["overpayment determined"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 4⟩, [⟨.effect, "unentitled payee", "holds improperly made payment in trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 5⟩, [⟨.power, "board", "recover improper payment from future monthly payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 6⟩, [⟨.power, "board", "recover improper payment by reducing lump sum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 7⟩, [⟨.prohibition, "board", "reduce monthly payment over 10 percent", [], ["recipient authorizes greater reduction"], "", "10% of monthly payment", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 8⟩, [⟨.duty, "board", "give notice of overpayment before recovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 9⟩, [⟨.power, "board", "assess 1% monthly interest and costs", [], ["system or employer caused overpayment"], "", "1% per month", "", [], ""⟩,
        ⟨.power, "board", "waive interest and costs for good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 12⟩, [⟨.power, "board", "waive recovery of payments under $200", [], [], "", "less than $200", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7", some 13⟩, [⟨.prohibition, "board", "recover payment after six years", [], [], "within 6 years of payment", "", "", [], ""⟩,
        ⟨.effect, "board", "proceedings commence upon mailing notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8", some 14⟩, [⟨.effect, "authorized remedies", "supplemental to other available remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "9", some 15⟩, [⟨.duty, "board", "adopt overpayment recovery rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s238_720 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "board", "accept pretax rollover contributions from retiree", [], [], "", "", "solely to pay overpayments", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.appropriation, "board", "credit accepted rollover against improper payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.duty, "board", "adopt rules ensuring qualified trust status", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s238_730 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.establishment, "board", "establish Unfunded Actuarial Liability Resolution Program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "provide technical expertise under program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "participating public employer", "participate in program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.appropriation, "board", "use Employer Incentive Fund for costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s238_750 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.effect, "ORS chapters 238 and 238A", "short title Public Employes' Retirement Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s238_618, c_s238_622, c_s238_630, c_s238_635, c_s238_640, c_s238_645, c_s238_646, c_s238_650, c_s238_655, c_s238_657, c_s238_660, c_s238_661, c_s238_665, c_s238_670, c_s238_671, c_s238_672, c_s238_675, c_s238_680, c_s238_685, c_s238_690, c_s238_692, c_s238_694, c_s238_695, c_s238_696, c_s238_697, c_s238_698, c_s238_700, c_s238_705, c_s238_707, c_s238_710, c_s238_715, c_s238_720, c_s238_730, c_s238_750]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s238_618, c_s238_622, c_s238_630, c_s238_635, c_s238_640, c_s238_645, c_s238_646, c_s238_650, c_s238_655, c_s238_657, c_s238_660, c_s238_661, c_s238_665, c_s238_670, c_s238_671, c_s238_672, c_s238_675, c_s238_680, c_s238_685, c_s238_690, c_s238_692, c_s238_694, c_s238_695, c_s238_696, c_s238_697, c_s238_698, c_s238_700, c_s238_705, c_s238_707, c_s238_710, c_s238_715, c_s238_720, c_s238_730, c_s238_750].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T238.N1
