import UsLaw.Kernel.Norm
import States.OR.Code.T464.S0

namespace States.OR.Rules.Code.T464.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T464.«s464.250»
noncomputable abbrev x1 : Sec := States.OR.Code.T464.«s464.270»
noncomputable abbrev x2 : Sec := States.OR.Code.T464.«s464.280»
noncomputable abbrev x3 : Sec := States.OR.Code.T464.«s464.290»
noncomputable abbrev x4 : Sec := States.OR.Code.T464.«s464.300»
noncomputable abbrev x5 : Sec := States.OR.Code.T464.«s464.310»
noncomputable abbrev x6 : Sec := States.OR.Code.T464.«s464.340»
noncomputable abbrev x7 : Sec := States.OR.Code.T464.«s464.350»
noncomputable abbrev x8 : Sec := States.OR.Code.T464.«s464.360»
noncomputable abbrev x9 : Sec := States.OR.Code.T464.«s464.380»
noncomputable abbrev x10 : Sec := States.OR.Code.T464.«s464.385»
noncomputable abbrev x11 : Sec := States.OR.Code.T464.«s464.390»
noncomputable abbrev x12 : Sec := States.OR.Code.T464.«s464.420»
noncomputable abbrev x13 : Sec := States.OR.Code.T464.«s464.450»
noncomputable abbrev x14 : Sec := States.OR.Code.T464.«s464.470»
noncomputable abbrev x15 : Sec := States.OR.Code.T464.«s464.480»
noncomputable abbrev x16 : Sec := States.OR.Code.T464.«s464.490»
noncomputable abbrev x17 : Sec := States.OR.Code.T464.«s464.500»
noncomputable abbrev x18 : Sec := States.OR.Code.T464.«s464.510»
noncomputable abbrev x19 : Sec := States.OR.Code.T464.«s464.520»
noncomputable abbrev x20 : Sec := States.OR.Code.T464.«s464.530»
noncomputable abbrev x21 : Sec := States.OR.Code.T464.«s464.995»

noncomputable def c_s464_250 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.power, "Department of Justice", "authorize and regulate games and events", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "adopt rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.power, "Department of Justice", "issue, renew, and set fees for licenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Justice", "set fees sufficient to cover costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Justice", "retain costs from withdrawn or denied application", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "charge additional fee for actual investigation costs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "refuse to proceed until costs paid", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Justice", "create at least two license classes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Justice", "adopt rules exempting minimal activity organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.power, "Department of Justice", "prescribe manner and method of payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.duty, "Department of Justice", "require names and addresses of interest holders", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "adopt applicant information requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d/A", some 5⟩, [⟨.duty, "license applicant", "certify under oath all interested persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d/B", some 6⟩, [⟨.power, "Department of Justice", "require fingerprints, photograph, sample, background checks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 7⟩, [⟨.power, "Department of Justice", "adopt record keeping and reporting requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 8⟩, [⟨.power, "Department of Justice", "regulate and establish maximum income limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f/A", some 9⟩, [⟨.duty, "Department of Justice", "take into account nature of licensee activities", [], [], "", "", "in establishing limits", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f/B", some 10⟩, [⟨.duty, "Department of Justice", "take into account sources of other income", [], [], "", "", "in establishing limits", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f/C", some 11⟩, [⟨.duty, "Department of Justice", "take into account charitable percentage of income", [], [], "", "", "in establishing limits", [], ""⟩], true⟩,
    ⟨⟨x0, "1/g", some 12⟩, [⟨.power, "Department of Justice", "regulate manner of operation and equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/h", some 13⟩, [⟨.duty, "Department of Justice", "cooperate with law enforcement agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/i", some 14⟩, [⟨.power, "Department of Justice", "establish maximum limits on employee compensation", [], [], "", "up to 200 or 300 percent minimum wage", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 15⟩, [⟨.prohibition, "Department of Justice", "require volunteer permit", ["volunteer receives no compensation or management"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "require periodic submission of volunteer information", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "adopt character standards for volunteers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 16⟩, [⟨.power, "Department of Justice", "establish prize limits and regulate promotional gifts", [], ["ORS 167.118"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 17⟩, [⟨.power, "Department of Justice", "establish maximum wager for Monte Carlo event", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s464_270 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.prohibition, "Department of Justice", "issue license", [], ["organization exempt from federal income taxes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.prohibition, "Department of Justice", "issue license", [], ["tax-exempt status held at least 1 year"], "at least 1 year preceding application", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.duty, "license applicant", "submit exemption certificate with application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.duty, "organization", "promptly notify department of exemption loss", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "license", "ceases to be valid upon exemption loss", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s464_280 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "licensees, permittees, and applicants", "establish qualifications by clear and convincing evidence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensees and license applicants", "establish premises qualifications by clear convincing evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.duty, "license applicant", "provide written consent to authorized inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.duty, "license applicant", "provide written waiver of liability claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.duty, "licensees, permittees, and interested persons", "report suspected violations to department", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensee", "discriminate against person reporting violations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "suspend or revoke license or permit", ["failure to produce requested information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.effect, "relevant statement in department proceeding", "absolutely privileged against civil liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s464_290 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "organization lacking independent control", "ineligible to obtain or retain license", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "chartered or affiliated organization", "ineligibility solely for affiliation", ["exercises independent control"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s464_300 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Department of Justice", "specially license temporary operations", [], [], "not exceeding 30 days", "", "", [], ""⟩,
        ⟨.duty, "Department of Justice", "grant license for unique occasional events", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s464_310 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/a/A", some 2⟩, [⟨.prohibition, "licensee or license applicant", "permit disqualified felon or divertee participate", [], ["approval of department"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/B", some 3⟩, [⟨.prohibition, "licensee or license applicant", "permit disqualified briber participate", [], ["approval of department"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/C", some 4⟩, [⟨.prohibition, "licensee or license applicant", "permit person convicted of gambling-crime participate", [], ["approval of department"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 5⟩, [⟨.prohibition, "licensee or license applicant", "permit violator of gambling laws participate", [], ["approval of department"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 6⟩, [⟨.prohibition, "unauthorized non-member or non-employee", "participate in management or operation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "authorized participant", "concurrently participate in another operation", ["approved by department"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s464_340 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "Department of Justice", "adopt rule capping weekly work hours", [], [], "", "40 hours per week", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s464_350 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1/a", some 1⟩, [⟨.power, "Department of Justice", "adopt rules limiting daily weekly hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.prohibition, "Department of Justice", "permit over 20 hours weekly", [], [], "", "20 hours; 4 days weekly", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 4⟩, [⟨.prohibition, "authorized Monte Carlo organization", "conduct over seven events annually", [], [], "", "7 events per 12 months", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 5⟩, [⟨.prohibition, "authorized Monte Carlo organization", "rent facility from equipment manufacturer supplier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 6⟩, [⟨.prohibition, "authorized Monte Carlo organization", "contract with equipment supplier over year", [], [], "", "exceeding 1 year", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 7⟩, [⟨.prohibition, "any person", "conduct Monte Carlo event exceeding hours", [], [], "", "12 hours", "", [], ""⟩,
        ⟨.effect, "12-hour event period", "runs continuously from official starting time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 8⟩, [⟨.prohibition, "any person", "conduct events at location over limits", [], [], "", "15 monthly; 40 yearly", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s464_360 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "organization", "limited to one operation in county", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.effect, "license", "authorizes operation in designated county location", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "organization", "vary designated location", [], ["authorization of Department"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "Department of Justice", "license bingo in three counties", [], [], "", "up to 3 counties", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.effect, "three-county bingo license", "requires location of regular charitable programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.effect, "three-county bingo license", "requires annual handle not exceeding $250,000", [], [], "", "maximum $250,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s464_380 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Department of Justice", "vary licensing requirements by rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.definition, "gross income", "total bet amount less prizes returned", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s464_385 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.exemption, "charitable, fraternal, or religious organizations", "licensing and reporting requirements for raffles", ["annual handle under $10,000"], [], "", "handle under $10,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s464_390 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Department of Justice", "grant exceptions to statutory restrictions", ["compelling community need shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Department of Justice", "review granted exceptions annually", [], ["material change of circumstances"], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Justice", "initiate immediate review of license", ["material change of circumstances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.prohibition, "Department of Justice", "continue exception upon material change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [], true⟩,
    ⟨⟨x11, "4/a", some 4⟩, [⟨.definition, "material change of circumstances", "failure to conduct game 18 months", [], [], "", "18 consecutive months", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 5⟩, [⟨.definition, "material change of circumstances", "operation in different county outside city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a", some 7⟩, [⟨.right, "bingo licensee", "continue operating under pre-1997 exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/b", some 8⟩, [⟨.right, "bingo licensee", "elect to operate without handle limitation", [], [], "upon written notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/c", some 9⟩, [⟨.duty, "electing licensee", "comply with ORS 464.350", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9]⟩

noncomputable def c_s464_420 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "county or city", "prohibit bingo, lotto, raffles, events", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "non-prohibited games", "regulated only under state law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s464_450 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.establishment, "General Fund", "Oregon Gaming Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Department of Justice", "pay gaming moneys into State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit moneys into Oregon Gaming Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Gaming Account", "continuously appropriated to department for expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s464_470 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["lost tax exemption", "lost independence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["violated chapter rules or premises control"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["aided or conspired in violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["obtained license by fraud or mistake"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 5⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["conviction of disqualifying crimes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/f", some 6⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["denies inspection access or records"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/g", some 7⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["fails to display license on premises"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/h", some 8⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["misrepresents or conceals material fact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/i", some 9⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["fails to prove qualifications clearly"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/j", some 10⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["pending charges or appealed conviction"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "defer decision during prosecution or appeal", ["applicant requests deferral"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/k", some 11⟩, [⟨.power, "Department of Justice", "deny, revoke, or suspend license", ["violates public policy for economic gain"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 12⟩, [⟨.power, "Department of Justice", "impose civil penalty", [], [], "", "maximum $10,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s464_480 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Department of Justice", "accord hearing under ORS chapter 183", [], [], "upon proposing adverse action", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s464_490 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Department of Justice", "vacate 30-day suspension upon penalty payment", [], [], "", "suspension of 30 days or less", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s464_500 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.power, "Department of Justice", "investigate violations of gambling laws rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.power, "Department of Justice", "inspect records of lenders and financiers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.power, "Department of Justice", "investigate operations, subpoena witnesses, compel evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.power, "Department of Justice", "hold contested case hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 5⟩, [⟨.power, "Department of Justice", "apply to circuit court to compel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 6⟩, [⟨.duty, "Office of Administrative Hearings", "assign administrative law judge for hearings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "administrative law judge", "administer oaths and conduct hearings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s464_510 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "Department of Justice", "prohibit operation with unreasonably high rent", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensee", "pay rent based on receipts profits", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Justice", "establish premises suitability standards by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "unreasonably high", "significantly above market value yielding small profit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.prohibition, "licensee", "pay rent to related taxpayer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.duty, "operating organization", "keep operation records required by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.duty, "operating organization", "make premises and records open to inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [], true⟩,
    ⟨⟨x18, "6/a", some 6⟩, [⟨.definition, "reasonable time", "premises open for business", [], [], "", "", "premises regularly open to public", [], ""⟩], true⟩,
    ⟨⟨x18, "6/b", some 7⟩, [⟨.definition, "reasonable time", "8 a.m. to 9 p.m. weekdays", [], [], "", "", "premises not open to public", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 8⟩, [⟨.duty, "operator of operation", "provide reports detailing receipts and disbursements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s464_520 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.power, "Department of Justice", "commence action to enjoin unlawful games", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.power, "district attorney", "commence action to enjoin unlawful games", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.power, "county governing body", "commence action to enjoin unlawful games", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.power, "city governing body", "commence action to enjoin unlawful games", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 5⟩, [⟨.power, "issuing authority", "void premises license or permit for violations", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "issuing authority", "issue or reissue voided license within 60 days", [], [], "", "at least 60 days", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 6⟩, [⟨.power, "Department of Justice", "investigate off-race course mutuel wagering", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s464_530 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "Circuit Court of Marion County", "exclusive jurisdiction over department proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.exemption, "Department of Justice and employees", "immune from personal liability for damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s464_995 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.penalty, "falsifier of gambling application or records", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.penalty, "licensee violating gambling laws or rules", "Class A misdemeanor; license suspension revocation", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s464_250, c_s464_270, c_s464_280, c_s464_290, c_s464_300, c_s464_310, c_s464_340, c_s464_350, c_s464_360, c_s464_380, c_s464_385, c_s464_390, c_s464_420, c_s464_450, c_s464_470, c_s464_480, c_s464_490, c_s464_500, c_s464_510, c_s464_520, c_s464_530, c_s464_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s464_250, c_s464_270, c_s464_280, c_s464_290, c_s464_300, c_s464_310, c_s464_340, c_s464_350, c_s464_360, c_s464_380, c_s464_385, c_s464_390, c_s464_420, c_s464_450, c_s464_470, c_s464_480, c_s464_490, c_s464_500, c_s464_510, c_s464_520, c_s464_530, c_s464_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T464.N0
