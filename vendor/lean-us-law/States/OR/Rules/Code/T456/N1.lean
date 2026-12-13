import UsLaw.Kernel.Norm
import States.OR.Code.T456.S0

namespace States.OR.Rules.Code.T456.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T456.«s456.607»
noncomputable abbrev x1 : Sec := States.OR.Code.T456.«s456.608»
noncomputable abbrev x2 : Sec := States.OR.Code.T456.«s456.609»
noncomputable abbrev x3 : Sec := States.OR.Code.T456.«s456.612»
noncomputable abbrev x4 : Sec := States.OR.Code.T456.«s456.620»
noncomputable abbrev x5 : Sec := States.OR.Code.T456.«s456.623»
noncomputable abbrev x6 : Sec := States.OR.Code.T456.«s456.625»
noncomputable abbrev x7 : Sec := States.OR.Code.T456.«s456.627»
noncomputable abbrev x8 : Sec := States.OR.Code.T456.«s456.630»
noncomputable abbrev x9 : Sec := States.OR.Code.T456.«s456.635»
noncomputable abbrev x10 : Sec := States.OR.Code.T456.«s456.640»
noncomputable abbrev x11 : Sec := States.OR.Code.T456.«s456.645»
noncomputable abbrev x12 : Sec := States.OR.Code.T456.«s456.655»
noncomputable abbrev x13 : Sec := States.OR.Code.T456.«s456.661»
noncomputable abbrev x14 : Sec := States.OR.Code.T456.«s456.665»
noncomputable abbrev x15 : Sec := States.OR.Code.T456.«s456.670»
noncomputable abbrev x16 : Sec := States.OR.Code.T456.«s456.675»
noncomputable abbrev x17 : Sec := States.OR.Code.T456.«s456.680»
noncomputable abbrev x18 : Sec := States.OR.Code.T456.«s456.685»
noncomputable abbrev x19 : Sec := States.OR.Code.T456.«s456.690»
noncomputable abbrev x20 : Sec := States.OR.Code.T456.«s456.692»
noncomputable abbrev x21 : Sec := States.OR.Code.T456.«s456.695»
noncomputable abbrev x22 : Sec := States.OR.Code.T456.«s456.697»
noncomputable abbrev x23 : Sec := States.OR.Code.T456.«s456.700»
noncomputable abbrev x24 : Sec := States.OR.Code.T456.«s456.705»
noncomputable abbrev x25 : Sec := States.OR.Code.T456.«s456.710»
noncomputable abbrev x26 : Sec := States.OR.Code.T456.«s456.715»
noncomputable abbrev x27 : Sec := States.OR.Code.T456.«s456.717»
noncomputable abbrev x28 : Sec := States.OR.Code.T456.«s456.720»
noncomputable abbrev x29 : Sec := States.OR.Code.T456.«s456.722»
noncomputable abbrev x30 : Sec := States.OR.Code.T456.«s456.723»
noncomputable abbrev x31 : Sec := States.OR.Code.T456.«s456.724»
noncomputable abbrev x32 : Sec := States.OR.Code.T456.«s456.725»
noncomputable abbrev x33 : Sec := States.OR.Code.T456.«s456.766»
noncomputable abbrev x34 : Sec := States.OR.Code.T456.«s456.769»
noncomputable abbrev x35 : Sec := States.OR.Code.T456.«s456.776»
noncomputable abbrev x36 : Sec := States.OR.Code.T456.«s456.781»
noncomputable abbrev x37 : Sec := States.OR.Code.T456.«s456.788»
noncomputable abbrev x38 : Sec := States.OR.Code.T456.«s456.792»
noncomputable abbrev x39 : Sec := States.OR.Code.T456.«s456.797»
noncomputable abbrev x40 : Sec := States.OR.Code.T456.«s456.804»
noncomputable abbrev x41 : Sec := States.OR.Code.T456.«s456.809»
noncomputable abbrev x42 : Sec := States.OR.Code.T456.«s456.814»
noncomputable abbrev x43 : Sec := States.OR.Code.T456.«s456.819»
noncomputable abbrev x44 : Sec := States.OR.Code.T456.«s456.824»
noncomputable abbrev x45 : Sec := States.OR.Code.T456.«s456.828»

noncomputable def c_s456_607 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "landlord", "owner entering lease with tenant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "low income household", "household income at max 60% median", [], [], "", "max 60%", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "tenant", "individual or family entering lease agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s456_608 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Housing and Community Services Department", "develop and implement Rent Guarantee Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.effect, "tenant", "eligible if low income household", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x1, "2/b/A", some 4⟩, [⟨.effect, "tenant", "eligible with poor credit history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/B", some 5⟩, [⟨.effect, "tenant", "eligible with criminal history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/C", some 6⟩, [⟨.effect, "tenant", "eligible with ward history", [], [], "", "age 16 to 26", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/D", some 7⟩, [⟨.effect, "tenant", "eligible with housing eviction history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 8⟩, [⟨.effect, "tenant", "eligible upon completing training and certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 9⟩, [⟨.duty, "department", "provide tenant training and certification process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 10⟩, [], true⟩,
    ⟨⟨x1, "4/a", some 11⟩, [⟨.effect, "financial assistance", "limited to eligible tenant agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 12⟩, [⟨.effect, "financial assistance", "limited to first 12 months costs", [], [], "first 12 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/c", some 13⟩, [⟨.effect, "financial assistance", "maximum $5,000 per eligible request", [], [], "", "max $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/d", some 14⟩, [⟨.effect, "financial assistance", "contingent on complete request and cooperation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 15⟩, [], true⟩,
    ⟨⟨x1, "5/a", some 16⟩, [⟨.duty, "landlord", "report eligible tenant tenancy information", [], [], "before receiving payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/b", some 17⟩, [⟨.duty, "landlord", "report unreimbursed unpaid rent and costs", [], [], "before receiving payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a", some 19⟩, [⟨.power, "department", "contract with provider to administer program", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "department", "exempt from ORS chapter 279A, 279B", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "establish criteria and award provider contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a/A", some 20⟩, [⟨.duty, "provider", "have tenant readiness education experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a/B", some 21⟩, [⟨.duty, "provider", "have low income housing placement experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a/C", some 22⟩, [⟨.duty, "provider", "have landlord collaboration experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a/D", some 23⟩, [⟨.duty, "provider", "demonstrate capacity to administer program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b", some 24⟩, [], true⟩,
    ⟨⟨x1, "6/b/A", some 25⟩, [⟨.duty, "provider", "provide reports on program participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b/B", some 26⟩, [⟨.duty, "provider", "review requests and make assistance payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b/C", some 27⟩, [], true⟩,
    ⟨⟨x1, "6/b/C/i", some 28⟩, [⟨.duty, "provider", "collect data on housing stability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b/C/ii", some 29⟩, [⟨.duty, "provider", "collect data on landlord participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b/C/iii", some 30⟩, [⟨.duty, "provider", "collect data on tenant education completion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 31⟩, [⟨.right, "landlord", "participate in other voucher guarantee programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 32⟩, [⟨.prohibition, "department", "pay assistance from unauthorized fund sources", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "amounts due under program", "do not constitute state debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 33⟩, [⟨.duty, "department", "submit annual report to legislative committees", [], [], "by September 15 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 34⟩, [⟨.power, "department", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s456_609 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "State Treasury", "Rent Guarantee Program Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to Rent Guarantee Program Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.appropriation, "fund", "consists of donated amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.appropriation, "fund", "consists of appropriated amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.appropriation, "fund", "consists of state or federal amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/d", some 5⟩, [⟨.appropriation, "fund", "consists of fund investment income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/e", some 6⟩, [⟨.appropriation, "fund", "consists of other deposited amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 7⟩, [⟨.appropriation, "Housing and Community Services Department", "continuously appropriated Rent Guarantee Program Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 8⟩, [⟨.power, "Housing and Community Services Department", "use fund for program administrative costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s456_612 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.purpose, "department financing", "provide affordable housing for lower income", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s456_620 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Housing and Community Services Department", "adopt project planning and development standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Housing and Community Services Department", "adopt qualified housing sponsor criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "Housing and Community Services Department", "enter agreements regulating housing projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "Housing and Community Services Department", "establish maximum household income limits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "finance only units under 120% median", [], [], "", "max 120%", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "adopt cost allocation methodology by rule", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Housing Stability Council", "establish minimum ratio of units", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "require minimum percentage of low income", ["unit income exceeds 120% median"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "department", "does not restrict manufactured dwelling acquisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "department", "ensure financing for manufactured housing", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s456_623 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Housing and Community Services Department", "establish multifamily funding notification registry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.permission, "any person", "register with department for notifications", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "any person", "request statewide or area-limited notification", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "charge reasonable registration fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "department", "send written notice to registered persons", ["department proposes multifamily project funding"], [], "", "", "", [], ""⟩,
        ⟨.permission, "department", "send notice to interested unregistered persons", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "award funding prior to 30th day", [], [], "before 30 days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.procedure, "department", "limit notice content to specified details", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "include exempt information under ORS 192.355(24)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.right, "any interested person", "file comments regarding proposed project", [], [], "between proposal and funding award", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.power, "Housing and Community Services Director", "conduct market study or take actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.effect, "subsections (3), (5) and (6)", "apply only where market study lacking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 7⟩, [⟨.definition, "housing project", "meaning given in ORS 456.065", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s456_625 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Housing and Community Services Department", "carry out housing needs studies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "Housing and Community Services Department", "prepare proposals on administration and programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "Housing and Community Services Department", "assess fees, charges or interest", ["approved by Housing Stability Council"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.power, "Housing and Community Services Department", "encourage community organizations on housing projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.power, "Housing and Community Services Department", "encourage salvage of usable demolition housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.power, "Housing and Community Services Department", "encourage housing research and demonstration projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.power, "Housing and Community Services Department", "make, purchase, modify, foreclose residential loans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 7⟩, [⟨.duty, "Housing and Community Services Department", "deposit reserve and sinking funds", [], ["exempted by State Treasurer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "9", some 8⟩, [⟨.power, "Housing and Community Services Department", "advise, assist and approve housing entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "10", some 9⟩, [⟨.power, "Housing and Community Services Department", "cooperate and exchange with governmental agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "11", some 10⟩, [⟨.power, "Housing and Community Services Department", "contract for professional financial services", ["approved by State Treasurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "12", some 11⟩, [⟨.power, "Housing and Community Services Department", "contract for duties carrying out programs", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "affordable housing", "meaning given in ORS 456.055", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "13", some 12⟩, [⟨.power, "Housing and Community Services Department", "purchase, service and sell residential loans", [], [], "", "", "permitted by ORS 456.635, 456.640", [], ""⟩], true⟩,
    ⟨⟨x6, "14", some 13⟩, [⟨.power, "Housing and Community Services Department", "assist housing development where unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "15", some 14⟩, [⟨.power, "Housing and Community Services Department", "execute and record restrictive use instruments", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "executed instruments", "constitute restrictive covenants running with property", [], [], "when recorded", "", "", [], ""⟩,
        ⟨.duty, "county clerks", "accept instruments for recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "16", some 15⟩, [⟨.power, "Housing and Community Services Department", "make available funds by contract or loan", [], ["needed for operations or reserve"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17", some 16⟩, [⟨.power, "Housing and Community Services Department", "award homelessness grants and adopt rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/a", some 17⟩, [⟨.power, "Housing and Community Services Department", "grant tenant education services programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/b", some 18⟩, [⟨.power, "Housing and Community Services Department", "grant fair housing training and outreach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/c", some 19⟩, [⟨.power, "Housing and Community Services Department", "grant housing technology innovation programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/d", some 20⟩, [⟨.power, "Housing and Community Services Department", "grant shelter and transitional housing programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/e", some 21⟩, [⟨.power, "Housing and Community Services Department", "grant homelessness system improvement programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/f", some 22⟩, [⟨.power, "Housing and Community Services Department", "grant eviction and homelessness prevention services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/g", some 23⟩, [⟨.power, "Housing and Community Services Department", "grant individualized culturally responsive interventions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/h", some 24⟩, [⟨.power, "Housing and Community Services Department", "grant poverty reduction programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "17/i", some 25⟩, [⟨.power, "Housing and Community Services Department", "grant other low-income tenant education resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "18", some 26⟩, [⟨.power, "Housing and Community Services Department", "procure goods and services for duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "19", some 27⟩, [], true⟩,
    ⟨⟨x6, "19/a", some 28⟩, [⟨.power, "Housing and Community Services Department", "procure IT products and systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "19/b", some 29⟩, [⟨.power, "Housing and Community Services Department", "conduct sole-source and special procurements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s456_627 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "Housing and Community Services Department", "make direct single-family residential loans", [], ["down payments or closing costs", "Legislative or Emergency Board finding"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s456_630 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "Housing and Community Services Department", "provide advisory, training and educational services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "3", some 2⟩, [], true⟩,
    ⟨⟨x8, "4", some 3⟩, [], true⟩,
    ⟨⟨x8, "5", some 4⟩, [], true⟩,
    ⟨⟨x8, "6", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s456_635 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Housing and Community Services Department", "commit, purchase, insure, service, sell loans", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Housing and Community Services Department", "purchase loan-backed securities from lending institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Housing and Community Services Department", "condition commitment on proceeds use agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s456_640 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Housing and Community Services Department", "prescribe loan purchase application form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.permission, "lending institution", "request reservation of funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.power, "Housing and Community Services Department", "grant fund reservation with conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "Housing and Community Services Department", "issue binding letter of commitment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "letter of commitment", "binding on department as of execution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s456_645 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "State Treasurer", "issue and sell revenue bonds", [], [], "", "", "request of department", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "all bonds", "special revenue obligations payable from fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x11, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x11, "3", some 7⟩, [⟨.duty, "Housing and Community Services Department", "maintain accounting records and financial statements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s456_655 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "bonds", "may be secured by capital reserve", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Treasurer", "issue capital-reserve-secured bonds", [], ["deposit equals required debt service reserve"], "", "", "", [], ""⟩,
        ⟨.definition, "required debt service reserve", "maximum or average annual debt service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 3⟩, [], true⟩,
    ⟨⟨x12, "1/b", some 4⟩, [], true⟩,
    ⟨⟨x12, "1/c", some 5⟩, [], true⟩,
    ⟨⟨x12, "2", some 6⟩, [⟨.procedure, "Housing and Community Services Department", "calculate reserve assuming payment at maturity", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Housing and Community Services Department", "deposit amount meeting maximum reserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 7⟩, [⟨.prohibition, "State Treasurer", "issue bonds not described in declaration", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Housing and Community Services Director", "sign and file declaration instrument", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "housing finance bond declaration", "conclusive proof of bond authorization", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer and director", "exercise powers incidental to subsection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s456_661 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "outstanding bonds under ORS 456.645", "principal limited to $2.5 billion", [], ["refunded bonds", "limits in 456.515 to 456.828"], "", "$2.5 billion", "", [], ""⟩,
        ⟨.appropriation, "Housing and Community Services Department", "make available $30 million for cities", [], [], "", "$30,000,000", "cities with population 300,000 or more", [], ""⟩,
        ⟨.appropriation, "Housing and Community Services Department", "make available at most $10 million", [], [], "", "up to $10,000,000", "home improvement residential loans", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "ORS 286A.095", "applies to determine limitations under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 3⟩, [⟨.purpose, "Legislative Assembly", "finds department sole statewide housing coordinator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 4⟩, [⟨.purpose, "Legislative Assembly", "finds department alleviated serious housing shortage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 5⟩, [⟨.purpose, "Legislative Assembly", "finds owner-occupied financing continuation paramount concern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 6⟩, [⟨.duty, "Housing and Community Services Department", "designate chronic economic distress areas", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s456_665 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.exemption, "State Treasurer and department personnel", "personal liability on issued bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "obligations under ORS 456.548 to 456.828", "not general obligation or state debt", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "include nonliability statement on obligation face", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "all bonds issued", "fully negotiable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.exemption, "bond interest", "exempt from state personal income taxation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s456_670 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "State Treasurer bonds", "mature within 47 years of issue", [], [], "", "47 years", "", [], ""⟩,
        ⟨.power, "State Treasurer", "determine interest rates and discount", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Treasurer", "execute bonds under ORS chapter 286A", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s456_675 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.permission, "State Treasurer", "pledge department fees, charges, loan payments", [], ["existing agreements with bondholders"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.permission, "State Treasurer", "pledge acquired department assets securing loans", [], ["existing agreements with bondholders"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.permission, "State Treasurer", "pledge moneys, loans, or intergovernmental grants", [], [], "", "", "housing project financed by bond proceeds", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.permission, "State Treasurer", "provide for use of residential loan income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.permission, "State Treasurer", "limit use of bond proceeds; pledge proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 6⟩, [⟨.permission, "State Treasurer", "limit issuance and terms of additional bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/g", some 7⟩, [⟨.permission, "State Treasurer", "provide procedure to amend bondholder contract terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/h", some 8⟩, [⟨.permission, "State Treasurer", "vest trust property and powers in trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/i", some 9⟩, [⟨.permission, "State Treasurer", "provide for other bond security matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 10⟩, [⟨.effect, "bond pledge", "valid and binding when made", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pledged revenues, assets, and funds", "subject to lien without delivery or act", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien of pledge", "binding against third parties without notice", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "housing finance bond declaration", "need not be recorded or filed", [], ["ORS 456.548 to 456.828"], "", "", "", [], ""⟩,
        ⟨.exemption, "department", "exempt from Oregon Uniform Commercial Code", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s456_680 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "Housing and Community Services Department", "acquire outstanding bonds issued on its behalf", [], ["otherwise provided in operative documents"], "", "", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "pay price not exceeding redemption price", ["outstanding bonds redeemable at acquisition"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s456_685 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.right, "holders of 25 percent bonds", "instruct trustee to represent them", ["30-day payment default or agreement breach", "acknowledged instrument filed Marion County"], [], "", "25 percent", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.power, "trustee", "enforce bondholder rights by appropriate proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.power, "trustee", "bring suit upon bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 4⟩, [⟨.power, "trustee", "require department to account by proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/d", some 5⟩, [⟨.power, "trustee", "enjoin department violations by judicial proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/e", some 6⟩, [⟨.power, "trustee", "exercise necessary powers incidental to representation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s456_690 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "department", "make loans to lending institutions", ["Council finds financing supply inadequate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.power, "department", "make insured or guaranteed rehabilitation loans", ["funds supply inadequate", "housing can be improved"], ["existing agreements with bondholders"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x19, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x19, "2/b", some 5⟩, [⟨.permission, "department", "cooperate with qualified housing sponsors", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "make loans under subsection for single-family homes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 6⟩, [⟨.duty, "department", "adopt rules governing loans with council approval", [], [], "prior to making any loan", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 7⟩, [⟨.procedure, "department", "rules include procedures for loan requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 8⟩, [⟨.procedure, "department", "rules include allocation standards and loan terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/c", some 9⟩, [⟨.procedure, "department", "rules include limitations on eligible units", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/d", some 10⟩, [⟨.procedure, "department", "rules include restrictions on lender interest rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/e", some 11⟩, [⟨.procedure, "department", "rules include commitment requirements for mortgage financing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/f", some 12⟩, [⟨.procedure, "department", "rules include schedules of fees and charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 13⟩, [], true⟩,
    ⟨⟨x19, "4/a", some 14⟩, [⟨.duty, "department", "base loan eligibility on department income limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 15⟩, [⟨.effect, "loan", "assumed only by person of lower income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/c", some 16⟩, [⟨.duty, "borrower", "occupy single-family home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/d", some 17⟩, [⟨.effect, "loan principal amount", "maximum $15,000", [], [], "", "maximum $15,000", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/e", some 18⟩, [⟨.duty, "eligible borrower", "have only one outstanding program loan", [], [], "", "1 loan", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/f", some 19⟩, [⟨.procedure, "department", "define eligible improvement by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/g", some 20⟩, [⟨.duty, "department", "distribute loans between urban and rural areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/h", some 21⟩, [⟨.duty, "department", "work with qualified housing sponsors where appropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 22⟩, [⟨.purpose, "loans and rules", "expand funds, provide housing, promote lenders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 23⟩, [⟨.power, "department", "prescribe loan terms with council approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s456_692 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "eligible housing project", "housing development suitable for financing under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.power, "Housing and Community Services Department", "lend bond proceeds to qualified housing sponsor", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "bond proceeds and bonds", "exempt from Housing Finance Fund requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.power, "Housing and Community Services Department", "lease and sublease eligible housing projects", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "lessee", "pay project expenses, taxes, and assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.power, "Housing and Community Services Department", "pledge project revenues to bondholders or trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 5⟩, [⟨.power, "Housing and Community Services Department", "mortgage eligible housing projects to bondholders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/e", some 6⟩, [⟨.power, "Housing and Community Services Department", "contract and execute instruments for project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/f", some 7⟩, [⟨.power, "Housing and Community Services Department", "contract with housing sponsors for project facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/g", some 8⟩, [⟨.power, "Housing and Community Services Department", "accept federal loans or grants for project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/h", some 9⟩, [⟨.power, "Housing and Community Services Department", "execute letters of credit or credit enhancements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s456_695 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "recipient of department funds", "comply with land use plans and ordinances", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recipient of department funds", "comply with accepted land use planning standards", ["no comprehensive land use plan in effect"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s456_697 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Housing and Community Services Department", "limit nonresidential financing to 50 percent", [], [], "", "at most 50 percent", "", [], ""⟩,
        ⟨.duty, "recipient of financing", "apply incidental profits to loans due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "limited dividend housing sponsor", "comply with income distribution and rent regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "department", "limit nonhousing financing to 50 percent", [], [], "", "at most 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.duty, "department", "secure insured loan with first priority interest", [], ["loan to manufactured dwelling park cooperative"], "", "", "", [], ""⟩,
        ⟨.duty, "department", "secure cooperative loan with first/second priority", ["loan to manufactured dwelling park cooperative"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s456_700 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "pledge, commitment or reservation of funds", "valid and binding from date of execution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien of pledge", "valid and binding against all third parties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s456_705 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Housing and Community Services Department", "provide loan servicing by its own staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "Housing and Community Services Department", "contract with Director of Veterans' Affairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.power, "Housing and Community Services Department", "contract with lending institution for loan servicing", ["loans purchased under ORS 456.635"], [], "", "", "", [], ""⟩,
        ⟨.power, "Housing and Community Services Department", "provide for payment of lender servicing fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s456_710 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Housing and Community Services Department", "advance funds to qualified housing sponsors", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Housing and Community Services Department", "advance funds without anticipation of permanent loan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "qualified housing sponsor", "use advance proceeds only for development costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "qualified housing sponsor", "repay advance upon initial loan indorsement", [], ["department extends repayment period"], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "extend repayment past final loan indorsement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s456_715 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "Housing and Community Services Department", "insure or reinsure specified housing loans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "borrower", "use loan for lower income housing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "establish dedicated reserve accounts in fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.procedure, "applicant", "submit residential loan insurance application and fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "department", "notify applicant of insurance determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.power, "department", "insure loans for manufactured dwellings and parks", ["significant percentage lower income residents"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s456_717 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "Housing and Community Services Department", "participate with lender in interim construction financing", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "interim construction financing", "need not be insured or guaranteed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.definition, "multifamily housing", "projects providing four or more living units", [], [], "", "at least 4 units", "", [], ""⟩,
        ⟨.duty, "department", "limit financing for nonhousing facilities", [], [], "", "at most 50 percent of financing", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s456_720 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.establishment, "Housing Finance Fund", "established separate from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Housing Finance Fund", "consists of bond proceeds, fees, appropriations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "department", "expend fund moneys for authorized purposes", [], ["otherwise provided in section"], "", "", "", [], ""⟩,
        ⟨.power, "department", "establish accounts within fund", [], ["otherwise provided for capital reserve"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.power, "department", "establish capital reserve accounts within fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "capital reserve account", "consists of retained debt service reserves", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "use account solely for bond debt service", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "withdraw amounts below next year's debt service", [], ["paying bonds when other moneys unavailable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.power, "department", "retain account income or repay department fund", [], ["existing agreements with bondholders"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5/a", some 5⟩, [⟨.duty, "Director", "certify needed amount to Governor and Legislature", ["account less than required reserves"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly or Emergency Board", "appropriate or allocate certified amount to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5/b", some 6⟩, [⟨.duty, "department", "annually value account investments at amortized cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6", some 7⟩, [⟨.establishment, "Housing Development Account", "established within Housing Finance Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Housing Development Account", "continuously appropriated for ORS 456.515 to 456.828", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "7/a", some 9⟩, [], true⟩,
    ⟨⟨x28, "7/a/A", some 10⟩, [⟨.prohibition, "department", "use own resources for administrative expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "7/a/B", some 11⟩, [⟨.power, "department", "use other moneys for administration as provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "7/b", some 12⟩, [⟨.power, "department", "return deposited moneys to original source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "8", some 13⟩, [⟨.power, "department", "retain account income for account uses", [], ["otherwise stipulated by source"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "9", some 14⟩, [⟨.power, "department", "enter and comply with source agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s456_722 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1/a", some 1⟩, [⟨.duty, "department", "give preference to qualifying housing providers", [], [], "awarding public rental funds", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.definition, "public funds", "rental housing grants, loans or tax credits", [], ["bond sale funds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.procedure, "complainant", "enforce preference by complaint to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 4⟩, [⟨.power, "department", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s456_723 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "shortage of affordable housing exists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.purpose, "Legislative Assembly", "adequate housing reduces homelessness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.purpose, "Legislative Assembly", "adequate housing reduces dependence on state services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.purpose, "Legislative Assembly", "bonding authority increases housing funds effectively", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s456_724 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "department", "prioritize families with infants under 12 months", [], [], "", "", "housing stabilization rules or policies", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "department", "submit annual report on child unsheltered homelessness", [], [], "on or before September 15", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s456_725 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.prohibition, "housing sponsor", "receive state housing program benefits", ["sponsor discriminates against purchaser with children"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.prohibition, "housing sponsor", "receive tax exemption or limited assessment", ["sponsor discriminates against purchaser with children"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 3⟩, [⟨.exemption, "exclusive elderly housing", "exempt from nondiscrimination requirements", [], [], "", "", "heads 58 years or older", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 4⟩, [⟨.power, "department", "adopt rules establishing grievance procedure", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "enforce subsection 1 by other remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 5⟩, [⟨.duty, "city", "terminate tax exemption upon finding of violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 6⟩, [⟨.duty, "governing body", "terminate limited assessment upon finding of violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 7⟩, [⟨.power, "housing sponsor", "limit unit occupants based on rooms", [], [], "", "", "per rule or local ordinance", [], ""⟩], true⟩,
    ⟨⟨x32, "7", some 8⟩, [⟨.other, "housing sponsor", "not required or forbidden to provide facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s456_766 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.definition, "affordability restriction", "rent or use limit in contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.exemption, "ORS 456.792 requirements", "not affordability restrictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 3⟩, [⟨.definition, "contract", "written agreement subjecting property to affordability restriction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [⟨.definition, "local government", "city, county, public corporation or service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 5⟩, [⟨.definition, "participating property", "property subject to contract and publicly supported", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 6⟩, [⟨.definition, "property owner", "owner or long-term lessee of participating property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/a", some 8⟩, [], true⟩,
    ⟨⟨x33, "6/a/A", some 9⟩, [⟨.definition, "publicly supported housing", "multifamily development with rent assistance contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/a/B", some 10⟩, [⟨.definition, "publicly supported housing", "multifamily development with designated government assistance contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b", some 11⟩, [], true⟩,
    ⟨⟨x33, "6/b/A", some 12⟩, [⟨.exemption, "waiver or abatement recipient", "not publicly supported housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b/B", some 13⟩, [⟨.exemption, "inclusionary housing program development", "not publicly supported housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b/C", some 14⟩, [⟨.exemption, "Housing Choice Voucher recipient", "not publicly supported housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b/D", some 15⟩, [⟨.exemption, "project-based rental voucher recipient", "not publicly supported housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b/E", some 16⟩, [⟨.exemption, "USDA tenant voucher recipient", "not publicly supported housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7", some 17⟩, [⟨.definition, "qualified purchaser", "notified local government, department or designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "8", some 18⟩, [⟨.definition, "termination date", "date affordability restrictions expire and property withdrawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "9", some 19⟩, [⟨.definition, "third party", "non-qualified purchaser offering or buying participating property", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s456_769 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "affordable housing pool is statewide concern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "effective assessment process needed for expiring contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 3⟩, [⟨.purpose, "Legislative Assembly", "provide framework for withdrawal of participating property", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s456_776 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.exemption, "eminent domain acquirer", "exempt from ORS 456.766 to 456.828", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.exemption, "foreclosure sale purchaser", "exempt from ORS 456.766 to 456.828", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 3⟩, [⟨.exemption, "deed in lieu purchaser", "exempt from ORS 456.766 to 456.828", ["restrictions subordinate", "30 days notice provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 4⟩, [⟨.other, "ORS 456.766 to 456.828", "does not permit breach or limit rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 5⟩, [⟨.other, "ORS 456.766 to 456.828", "does not require government purchase or condemnation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 6⟩, [⟨.prohibition, "property owner", "materially interfere with maintenance as publicly supported", [], ["required by contract and statutes"], "before termination date", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 7⟩, [⟨.effect, "termination date", "cannot occur until eligible for withdrawal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "6", some 8⟩, [⟨.power, "department", "adopt rules implementing statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s456_781 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.duty, "owner", "deliver notice to local government and department", [], [], "30 to 36 months before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.duty, "owner", "deliver notice to local government and department", [], [], "30 to 36 months before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.duty, "property owner", "deliver second notice to local government, department", [], [], "24 to 30 months before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 4⟩, [], true⟩,
    ⟨⟨x36, "3/a", some 5⟩, [⟨.duty, "property owner", "extend termination date", ["notice not delivered timely"], [], "at least 24 or 30 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/b", some 8⟩, [⟨.duty, "property owner", "provide notice of extension", ["notice not delivered timely"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 9⟩, [], true⟩,
    ⟨⟨x36, "4/a", some 10⟩, [⟨.power, "local government", "impose fine or penalty for notice noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/b", some 13⟩, [⟨.power, "local government", "apply to include local subsidy program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 14⟩, [⟨.duty, "owner", "specify withdrawal, conversion or negotiations in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5/a", some 17⟩, [], false⟩,
    ⟨⟨x36, "5/b", some 18⟩, [], false⟩,
    ⟨⟨x36, "5/c", some 19⟩, [], false⟩,
    ⟨⟨x36, "6", some 20⟩, [⟨.power, "department", "waive notice requirements for governments or authorities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 8, some 9, some 10, some 13, some 14, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s456_788 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "owner", "provide notice to tenants before withdrawal", [], [], "", "", "state-contract publicly supported housing", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "owner", "notice must include required statements and information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x37, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x37, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x37, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x37, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x37, "3", some 7⟩, [], true⟩,
    ⟨⟨x37, "3/a", some 8⟩, [], true⟩,
    ⟨⟨x37, "3/a/A", some 9⟩, [⟨.duty, "owner", "mail notice to each tenant", [], [], "30 to 36 months before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/a/B", some 10⟩, [⟨.duty, "owner", "mail notice to department director", [], [], "30 to 36 months before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/b", some 11⟩, [⟨.duty, "owner", "post notice in common area", [], [], "30 to 36 months before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 12⟩, [⟨.duty, "owner", "give notice to prospective tenants", [], [], "30 months prior to termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 13⟩, [], true⟩,
    ⟨⟨x37, "5/a", some 14⟩, [⟨.duty, "owner", "extend termination date 30 months", ["failure to give required tenant notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5/b", some 15⟩, [⟨.duty, "owner", "provide notice of extension to department", ["failure to give required tenant notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s456_792 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], true⟩,
    ⟨⟨x38, "1/a", some 1⟩, [⟨.prohibition, "owner or landlord", "terminate tenancy under designated statutes", [], [], "three years from termination date", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b", some 2⟩, [⟨.prohibition, "owner or landlord", "provide rent increase notice multiple times annually", [], [], "three years from termination date", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/c", some 3⟩, [⟨.duty, "owner or landlord", "comply with ORS 90.323 and department requirements", [], [], "three years from termination date", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 4⟩, [⟨.effect, "subsection 1 protections", "apply only to qualifying existing residential tenancies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/a", some 5⟩, [], false⟩,
    ⟨⟨x38, "2/b", some 6⟩, [], false⟩,
    ⟨⟨x38, "3/a", some 8⟩, [⟨.penalty, "department", "assess civil penalty up to $5000", [], [], "", "up to $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 9⟩, [⟨.appropriation, "department", "deposit collected penalties into Housing Finance Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/c", some 10⟩, [⟨.power, "department", "record unpaid penalty order as county lien", [], [], "after 90 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10]⟩

noncomputable def c_s456_797 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.right, "injured person", "bring action for actual damages and relief", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court or jury", "award punitive damages and equitable relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.power, "court", "award attorney fees and costs to plaintiff", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s456_804 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.power, "department", "record notice of extension of affordability restrictions", ["owner fails to give timely notice"], [], "", "", "", [], ""⟩,
        ⟨.effect, "expiring affordability restriction", "remains in effect during extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 4⟩, [], true⟩,
    ⟨⟨x40, "2/a", some 5⟩, [⟨.procedure, "department", "record notice prior to termination date", [], [], "after 14 days written notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/b", some 6⟩, [⟨.power, "department", "record notice regardless of owner extension notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 7⟩, [⟨.duty, "department", "specify ending date for affordability extension", [], [], "", "up to 30 months", "", [], ""⟩], true⟩],
    [some 0, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s456_809 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.prohibition, "local government", "impose fine or sanction for withdrawing property", [], ["expressly authorized by statutes", "contract"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x41, "1/b/A", some 3⟩, [⟨.prohibition, "local government", "prevent or restrict disposing of participating property", [], ["constitutional or statutory condemnation powers"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b/B", some 4⟩, [⟨.prohibition, "local government", "require conveyance of participating property", [], ["constitutional or statutory condemnation powers"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b/C", some 5⟩, [⟨.prohibition, "local government", "penalize property owner for refusing purchase offer", [], ["constitutional or statutory condemnation powers"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 6⟩, [⟨.exemption, "certified local government", "ban does not prohibit certified agency actions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s456_814 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.power, "Housing and Community Services Department", "appoint designee as purchaser of property", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "designee appointment", "becomes effective upon notice to owner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "consult with local government before appointing designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.duty, "appointed designee", "agree to preserve property affordability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.duty, "appointed designee", "assume rights and responsibilities of department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 3⟩, [⟨.permission, "qualified purchaser", "deliver purchase offer with notice of refusal", [], [], "no later than 60 days before", "", "", [], ""⟩,
        ⟨.exemption, "property owner", "no obligation to accept purchase offer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 4⟩, [⟨.permission, "qualified purchaser", "record notice of right of first refusal", [], [], "between 14 days post-offer and termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/a", some 5⟩, [⟨.duty, "qualified purchaser", "include legal description of property in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/b", some 6⟩, [⟨.duty, "qualified purchaser", "attach notice copy and proof of mailing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/c", some 7⟩, [⟨.duty, "qualified purchaser", "declare party holding right of first refusal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/d", some 8⟩, [⟨.duty, "qualified purchaser", "declare right expires 36 months post-termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/e", some 9⟩, [⟨.duty, "qualified purchaser", "declare recorded notice must be delivered promptly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/f", some 10⟩, [⟨.duty, "qualified purchaser", "have notice executed and acknowledged like deed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 11⟩, [⟨.prohibition, "property owner", "withdraw property or terminate affordability restrictions", [], [], "until termination date", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/a", some 12⟩, [⟨.effect, "termination date", "not sooner than 30 months after notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/b", some 13⟩, [⟨.effect, "termination date", "not sooner than 24 months after notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/c", some 14⟩, [⟨.effect, "termination date", "not sooner than 30 months after notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/d", some 15⟩, [⟨.effect, "termination date", "not sooner than expiration of restriction periods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 16⟩, [⟨.duty, "property owner", "make relevant documents available upon request", [], [], "within 30 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6/a", some 18⟩, [⟨.effect, "provided documents", "confidential and exempt from public inspection", [], ["written owner consent", "court order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6/b", some 19⟩, [⟨.permission, "qualified purchaser", "disclose documents to funders, agencies, or consultants", ["subject to confidentiality agreements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7", some 20⟩, [⟨.power, "department", "record notice of right of first refusal", ["all conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7/a", some 21⟩, [⟨.procedure, "department", "no qualified purchaser recorded 60 days prior", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7/b", some 22⟩, [⟨.procedure, "department", "department gave written notice 14 days advance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7/c", some 23⟩, [⟨.procedure, "department", "notice recorded prior to termination date", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s456_819 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.duty, "property owner", "send notice of intent to accept offer", [], [], "before selling to third party", "", "", [], ""⟩,
        ⟨.duty, "property owner", "include copy or terms of third-party offer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.right, "qualified purchaser", "exercise right of first refusal", [], [], "within 45 days from notice mailing", "", "", [], ""⟩,
        ⟨.duty, "qualified purchaser", "contain commitment to preserve affordability", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "property owner", "accept first matching offer received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [], true⟩,
    ⟨⟨x43, "3/a", some 3⟩, [⟨.effect, "qualified purchaser offer", "matches despite specified earnest money deposit term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/b", some 4⟩, [⟨.effect, "qualified purchaser offer", "matches despite deposit refundability term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/c", some 5⟩, [⟨.effect, "qualified purchaser offer", "matches despite scheduled closing term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/d", some 6⟩, [⟨.effect, "qualified purchaser offer", "matches despite nonmaterial term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/e", some 7⟩, [⟨.effect, "qualified purchaser offer", "matches despite waived term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/f", some 8⟩, [⟨.effect, "qualified purchaser offer", "matches despite affordability commitment term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 9⟩, [], true⟩,
    ⟨⟨x43, "4/a", some 10⟩, [⟨.exemption, "property owner", "notice duty inapplicable", ["over 36 months elapsed since termination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4/b", some 11⟩, [⟨.exemption, "property owner", "notice duty inapplicable", ["third-party offer accepted before January 1, 2020"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4/c", some 12⟩, [⟨.exemption, "property owner", "notice duty inapplicable", ["third-party offeror agrees to affordability restrictions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4/d", some 13⟩, [⟨.exemption, "property owner", "notice duty inapplicable", ["additional situations determined by department rule"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s456_824 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.duty, "Housing and Community Services Department", "establish affordable housing preservation program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1", some 0⟩, [⟨.duty, "Housing and Community Services Department", "collect and maintain affordable housing data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.duty, "Housing and Community Services Department", "identify categories of affordable housing at risk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x44, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x44, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x44, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x44, "3", some 6⟩, [⟨.duty, "Housing and Community Services Department", "take actions promoting resident housing stability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x44, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x44, "4", some 9⟩, [⟨.duty, "Housing and Community Services Department", "establish and update evaluation criteria for investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5", some 10⟩, [⟨.duty, "Housing and Community Services Department", "aggregate funding sources for preservation investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 11⟩, [⟨.duty, "Housing and Community Services Department", "regularly analyze portfolio operating expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7", some 12⟩, [⟨.duty, "Housing and Community Services Department", "regularly update and publish strategy framework report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "8", some 15⟩, [⟨.duty, "Housing and Community Services Department", "execute department duties under specified statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 15]⟩

noncomputable def c_s456_828 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.duty, "Housing and Community Services Department", "maintain publicly supported housing information on website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1", some 0⟩, [], true⟩,
    ⟨⟨x45, "2", some 1⟩, [], true⟩,
    ⟨⟨x45, "3", some 2⟩, [], true⟩,
    ⟨⟨x45, "4", some 3⟩, [], true⟩,
    ⟨⟨x45, "5", some 4⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s456_607, c_s456_608, c_s456_609, c_s456_612, c_s456_620, c_s456_623, c_s456_625, c_s456_627, c_s456_630, c_s456_635, c_s456_640, c_s456_645, c_s456_655, c_s456_661, c_s456_665, c_s456_670, c_s456_675, c_s456_680, c_s456_685, c_s456_690, c_s456_692, c_s456_695, c_s456_697, c_s456_700, c_s456_705, c_s456_710, c_s456_715, c_s456_717, c_s456_720, c_s456_722, c_s456_723, c_s456_724, c_s456_725, c_s456_766, c_s456_769, c_s456_776, c_s456_781, c_s456_788, c_s456_792, c_s456_797, c_s456_804, c_s456_809, c_s456_814, c_s456_819, c_s456_824, c_s456_828]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s456_607, c_s456_608, c_s456_609, c_s456_612, c_s456_620, c_s456_623, c_s456_625, c_s456_627, c_s456_630, c_s456_635, c_s456_640, c_s456_645, c_s456_655, c_s456_661, c_s456_665, c_s456_670, c_s456_675, c_s456_680, c_s456_685, c_s456_690, c_s456_692, c_s456_695, c_s456_697, c_s456_700, c_s456_705, c_s456_710, c_s456_715, c_s456_717, c_s456_720, c_s456_722, c_s456_723, c_s456_724, c_s456_725, c_s456_766, c_s456_769, c_s456_776, c_s456_781, c_s456_788].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s456_792, c_s456_797, c_s456_804, c_s456_809, c_s456_814, c_s456_819, c_s456_824, c_s456_828].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T456.N1
