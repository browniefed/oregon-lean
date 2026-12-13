import UsLaw.Kernel.Norm
import States.OR.Code.T262.S0

namespace States.OR.Rules.Code.T262.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T262.«s262.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T262.«s262.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T262.«s262.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T262.«s262.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T262.«s262.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T262.«s262.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T262.«s262.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T262.«s262.075»
noncomputable abbrev x8 : Sec := States.OR.Code.T262.«s262.085»
noncomputable abbrev x9 : Sec := States.OR.Code.T262.«s262.095»
noncomputable abbrev x10 : Sec := States.OR.Code.T262.«s262.105»
noncomputable abbrev x11 : Sec := States.OR.Code.T262.«s262.115»

noncomputable def c_s262_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "electric cooperative", "cooperative corporation operating electric distribution system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "joint operating agency", "agency organized by three or more cities/districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "privately owned electric utility company", "for-profit electric utility regulated by PUC or equivalent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "utility properties", "property used for development/distribution of electricity", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "utility properties", "does not include uranium refining/processing facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s262_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "three or more cities or PUDs", "form joint operating agency for utility purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "joint operating agency", "participate with other utilities or cooperatives", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "joint operating agency", "act alone or as managing participant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "joint operating agencies and utilities", "participate in joint ownership of common facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s262_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "legislative body", "adopt ordinance authorizing JOA formation and membership", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ordinance", "effective only upon elector approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "legislative body", "include purpose statement in ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "legislative body", "include necessity finding in ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "legislative body", "include projected energy loads statement in ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.duty, "legislative body", "include general description of means in ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.duty, "legislative body", "include financial contribution statement in ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 6⟩, [⟨.duty, "city and district", "file JOA formation application with director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 7⟩, [⟨.duty, "city and district", "state name, address, and purposes in application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 8⟩, [⟨.duty, "city and district", "include certified copy of approved ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 9⟩, [⟨.duty, "city and district", "state how agency proposes accomplishing purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 10⟩, [⟨.duty, "director", "publish application notice in bulletin forthwith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 11⟩, [⟨.duty, "director", "fairly summarize application contents in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 12⟩, [⟨.duty, "director", "fix written comment date", [], [], "20 to 30 days after publication", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 13⟩, [⟨.duty, "director", "fix order date", [], [], "30 to 60 days after publication", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 14⟩, [⟨.duty, "director", "fully consider submitted data, views and arguments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 15⟩, [⟨.duty, "director", "enter order establishing JOA if statutory criteria met", [], [], "on or before fixed date", "", "", [], ""⟩,
        ⟨.effect, "joint operating agency", "established as of date of order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 19⟩, [⟨.duty, "director", "enter order finding application nonconforming or needing data", [], [], "", "", "", [], ""⟩,
        ⟨.right, "applicants", "file revised application based on same ordinances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 20⟩, [⟨.effect, "application", "considered approved if no order within 60 days", [], [], "60 days after publication", "", "", [], ""⟩,
        ⟨.effect, "joint operating agency", "established as of 60th day", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 21⟩, [⟨.effect, "joint operating agency", "has powers and responsibilities under ORS 262.005-262.105", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 22⟩, [⟨.right, "applicant or objecting party", "seek judicial review under ORS 183.480", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s262_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "joint operating agency", "levy taxes or assess member financial contributions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "member city and district", "advance surplus utility funds to JOA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.exemption, "member", "not required to obligate revenues solely from membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "member", "contract with JOA to purchase capacity/services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s262_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "nonmember city or district", "apply for JOA membership by approved ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "joint operating agency", "accept membership application by majority vote", [], [], "", "", "", [], ""⟩,
        ⟨.power, "joint operating agency", "require parity contributions as condition of membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.prohibition, "member", "withdraw while unprovided revenue obligations are outstanding", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "joint operating agency", "dissolve while unprovided revenue obligations are outstanding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.power, "member", "withdraw from agency; forfeits all rights", [], ["unanimous consent", "if under 3 members"], "", "", "", [], ""⟩,
        ⟨.duty, "withdrawing member", "remain liable for incurred contractual obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.power, "joint operating agency", "dissolve by unanimous agreement of members", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "members", "hold remaining assets as tenants in common", [], [], "after all debts/obligations paid", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s262_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "board of directors", "manage and control joint operating agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "member utility board or body", "appoint representative to serve as director", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "member utility board or body", "appoint two representatives casting half-votes each", ["agency has less than four members"], [], "", "", "", [], ""⟩,
        ⟨.power, "member utility board or body", "appoint alternate directors", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "representative and alternate", "serve at pleasure of appointing body", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "director", "serve following withdrawal of appointing member", [], [], "", "", "", [], ""⟩,
        ⟨.power, "member", "appoint officers and employees as representatives/alternates", [], [], "", "", "", [], ""⟩,
        ⟨.power, "joint operating agency", "provide reasonable compensation to directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "director", "act as representative and follow member decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "board", "adopt meeting rules and official seal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "act by motion/resolution recorded in public minutes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of board", "constitutes quorum", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "motion or resolution", "requires majority of all member votes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.effect, "each member", "has one vote on board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "establish population- and usage-weighted voting procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.duty, "board", "elect president, vice president and secretary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "officers", "perform duties delegated by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.duty, "board", "appoint treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "appoint and compensate other officers, agents, employees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "appoint trustees, paying agents and depositories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.duty, "board", "hold meetings open to public", [], ["personnel and labor matters"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s262_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "treasurer", "custodian of joint operating agency funds", [], ["ORS 262.085"], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer", "pay funds out only by board order", [], ["ORS 262.085", "subsection (2) of section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "board", "delegate standing authority to pay routine expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "treasurer", "give bond or letter of credit", [], [], "before entering upon duties", "", "", [], ""⟩,
        ⟨.effect, "letter of credit", "issued by insured institution", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "increase or decrease bond amount by resolution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surety on bond", "be corporate surety authorized in state", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "joint operating agency", "pay bond premiums or credit letter fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "treasurer", "deposit agency moneys in designated depositories", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer", "establish general fund and special funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer", "credit agency funds as board directs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/a", some 5⟩, [⟨.duty, "board", "adopt FERC uniform system of accounts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "require accounting under uniform accounting system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/b", some 6⟩, [⟨.duty, "board", "file FERC annual report with Energy Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/c", some 7⟩, [⟨.procedure, "joint operating agency", "conduct annual audit under ORS 297.405-297.555", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "joint operating agency", "file audit copy with Secretary of State, Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/a", some 9⟩, [⟨.power, "board", "appoint manager by majority vote resolution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "fix manager term and salary by resolution", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "remove manager by majority vote resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/b", some 10⟩, [⟨.duty, "board", "designate acting manager", ["manager absent or temporarily disabled"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c", some 11⟩, [⟨.effect, "manager", "chief administrative officer of agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "manager", "control administrative functions and administer agency affairs", [], [], "", "", "", [], ""⟩,
        ⟨.right, "manager", "attend board meetings and join discussion", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "manager", "vote at board meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c/A", some 12⟩, [⟨.duty, "manager", "carry out board orders; enforce state laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c/B", some 13⟩, [⟨.duty, "manager", "keep board advised of financial condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c/C", some 14⟩, [⟨.duty, "manager", "prepare annual expense estimate and recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c/D", some 15⟩, [⟨.duty, "manager", "certify bills, allowances, payrolls and contractor claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c/E", some 16⟩, [⟨.duty, "manager", "recommend salaries and wage scales to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c/F", some 17⟩, [⟨.power, "manager", "hire and discharge clerks, laborers and employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c/G", some 18⟩, [⟨.duty, "manager", "perform other duties imposed by board", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s262_075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "joint operating agency", "political subdivision and municipal corporation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "joint operating agency", "sue and be sued in own name", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "joint operating agency", "has powers and rights of PUDs", [], ["otherwise provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "joint operating agency", "acquire, hold, sell, dispose of property", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "joint operating agency", "acquire or operate electric distribution facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "joint operating agency", "exercise eminent domain to acquire property", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "joint operating agency", "condemn active utility electric properties", [], ["noninterfering crossing right of way"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.power, "joint operating agency", "enter into contracts, leases, and undertakings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "joint operating agency", "purchase, deliver or receive power anywhere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.power, "joint operating agency", "borrow money, incur indebtedness, pledge revenues", [], [], "", "", "", [], ""⟩,
        ⟨.power, "joint operating agency", "borrow from banks or financial institutions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "joint operating agency", "issue and sell bond anticipation notes", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "joint operating agency", "revenue obligations governed by ORS 262.085", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.power, "joint operating agency", "apply for, receive and expend appropriations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s262_085 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "joint operating agency", "issue revenue obligations payable from revenues", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "joint operating agency", "revenue obligations governed by subsections 2-13", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "board of directors", "issue revenue obligations only by bond resolution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "specify purposes, costs, covenants, form, amount", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "include working capital, reserves, interest in costs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "treat subsequent properties as betterments or additions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "board of directors", "establish special funds under board or trustees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "obligate agency to deposit proceeds into funds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "issue revenue obligations payable only from funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "consider maintenance costs and prior pledged revenues", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board of directors", "pledge revenues exceeding available net revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.effect, "revenue obligations", "valid claim only against pledged special fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revenue obligations", "prior charge over all other claims", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "state payable from special fund on face", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.effect, "pledge of revenues", "valid and binding from minute book record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pledged revenues", "immediately subject to lien without physical delivery", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pledge lien", "binding against third parties regardless of notice", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "pledge instrument", "exempt from recording outside minute book and UCC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.duty, "board of directors", "declare terms, denominations, maturity in resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 6⟩, [⟨.power, "board of directors", "provide covenants protecting obligation and holders", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "define defaults and provide receiver appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 7⟩, [⟨.power, "board of directors", "sell revenue obligations on advantageous terms", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "contract for future sale of revenue obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 8⟩, [⟨.power, "board of directors", "issue funding and refunding revenue obligations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "sell or exchange refundings at par/otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "10", some 9⟩, [⟨.power, "board of directors", "contract for payment in outstanding revenue obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11", some 10⟩, [⟨.effect, "revenue obligations", "legal securities for public deposits and investments", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revenue obligations", "negotiable instruments under Oregon law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "12", some 11⟩, [⟨.exemption, "revenue obligations and income", "exempt from state and local taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "13", some 12⟩, [⟨.exemption, "board and signers", "immune from personal liability on obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s262_095 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "board of directors", "establish fair and nondiscriminatory rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "board of directors", "set rates sufficient for unprovided debt service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "board of directors", "set rates sufficient for special fund obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "board of directors", "set rates sufficient for taxes under ORS 262.105", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "board of directors", "set rates sufficient for operation, repairs, reserves", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s262_105 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "joint operating agency property", "assessed and taxed like private corporate property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "joint operating agency and officers", "subject to tax and assessment laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "joint operating agency", "pay levied taxes from revenues as expense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s262_115 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.purpose, "court of record", "liberally construe provisions to effect purposes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "invalidated portion", "severable; remaining provisions remain in effect", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s262_005, c_s262_015, c_s262_025, c_s262_035, c_s262_045, c_s262_055, c_s262_065, c_s262_075, c_s262_085, c_s262_095, c_s262_105, c_s262_115]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s262_005, c_s262_015, c_s262_025, c_s262_035, c_s262_045, c_s262_055, c_s262_065, c_s262_075, c_s262_085, c_s262_095, c_s262_105, c_s262_115].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T262.N0
