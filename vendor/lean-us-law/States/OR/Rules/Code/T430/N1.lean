import UsLaw.Kernel.Norm
import States.OR.Code.T430.S0

namespace States.OR.Rules.Code.T430.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T430.«s430.641»
noncomputable abbrev x1 : Sec := States.OR.Code.T430.«s430.643»
noncomputable abbrev x2 : Sec := States.OR.Code.T430.«s430.644»
noncomputable abbrev x3 : Sec := States.OR.Code.T430.«s430.646»
noncomputable abbrev x4 : Sec := States.OR.Code.T430.«s430.648»
noncomputable abbrev x5 : Sec := States.OR.Code.T430.«s430.651»
noncomputable abbrev x6 : Sec := States.OR.Code.T430.«s430.653»
noncomputable abbrev x7 : Sec := States.OR.Code.T430.«s430.662»
noncomputable abbrev x8 : Sec := States.OR.Code.T430.«s430.664»
noncomputable abbrev x9 : Sec := States.OR.Code.T430.«s430.670»
noncomputable abbrev x10 : Sec := States.OR.Code.T430.«s430.672»
noncomputable abbrev x11 : Sec := States.OR.Code.T430.«s430.673»
noncomputable abbrev x12 : Sec := States.OR.Code.T430.«s430.694»
noncomputable abbrev x13 : Sec := States.OR.Code.T430.«s430.695»
noncomputable abbrev x14 : Sec := States.OR.Code.T430.«s430.705»
noncomputable abbrev x15 : Sec := States.OR.Code.T430.«s430.708»
noncomputable abbrev x16 : Sec := States.OR.Code.T430.«s430.709»
noncomputable abbrev x17 : Sec := States.OR.Code.T430.«s430.715»
noncomputable abbrev x18 : Sec := States.OR.Code.T430.«s430.717»
noncomputable abbrev x19 : Sec := States.OR.Code.T430.«s430.725»
noncomputable abbrev x20 : Sec := States.OR.Code.T430.«s430.731»
noncomputable abbrev x21 : Sec := States.OR.Code.T430.«s430.735»
noncomputable abbrev x22 : Sec := States.OR.Code.T430.«s430.737»
noncomputable abbrev x23 : Sec := States.OR.Code.T430.«s430.738»
noncomputable abbrev x24 : Sec := States.OR.Code.T430.«s430.739»
noncomputable abbrev x25 : Sec := States.OR.Code.T430.«s430.743»
noncomputable abbrev x26 : Sec := States.OR.Code.T430.«s430.745»
noncomputable abbrev x27 : Sec := States.OR.Code.T430.«s430.746»
noncomputable abbrev x28 : Sec := States.OR.Code.T430.«s430.747»
noncomputable abbrev x29 : Sec := States.OR.Code.T430.«s430.753»
noncomputable abbrev x30 : Sec := States.OR.Code.T430.«s430.755»
noncomputable abbrev x31 : Sec := States.OR.Code.T430.«s430.756»
noncomputable abbrev x32 : Sec := States.OR.Code.T430.«s430.757»
noncomputable abbrev x33 : Sec := States.OR.Code.T430.«s430.763»
noncomputable abbrev x34 : Sec := States.OR.Code.T430.«s430.765»
noncomputable abbrev x35 : Sec := States.OR.Code.T430.«s430.768»
noncomputable abbrev x36 : Sec := States.OR.Code.T430.«s430.775»
noncomputable abbrev x37 : Sec := States.OR.Code.T430.«s430.779»
noncomputable abbrev x38 : Sec := States.OR.Code.T430.«s430.850»
noncomputable abbrev x39 : Sec := States.OR.Code.T430.«s430.860»
noncomputable abbrev x40 : Sec := States.OR.Code.T430.«s430.870»
noncomputable abbrev x41 : Sec := States.OR.Code.T430.«s430.880»
noncomputable abbrev x42 : Sec := States.OR.Code.T430.«s430.900»
noncomputable abbrev x43 : Sec := States.OR.Code.T430.«s430.905»
noncomputable abbrev x44 : Sec := States.OR.Code.T430.«s430.915»
noncomputable abbrev x45 : Sec := States.OR.Code.T430.«s430.920»
noncomputable abbrev x46 : Sec := States.OR.Code.T430.«s430.930»
noncomputable abbrev x47 : Sec := States.OR.Code.T430.«s430.955»

noncomputable def c_s430_641 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "Behavioral Health Housing Incentive Fund", [], [], "", "", "State Treasury", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "interest credited to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.appropriation, "Oregon Health Authority", "continuously appropriated moneys to carry out 430.643", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s430_643 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "Oregon Health Authority", "disburse fund moneys for community-based housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "Oregon Health Authority", "disburse fund moneys for housing-related services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 4⟩, [⟨.duty, "Oregon Health Authority", "fund land purchase and housing construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 5⟩, [⟨.duty, "Oregon Health Authority", "fund up to 50 percent start-up", [], [], "", "up to 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a", some 7⟩, [⟨.power, "Oregon Health Authority", "prescribe financing mechanisms up to 35 percent", [], [], "", "up to 35 percent", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 8⟩, [⟨.power, "Oregon Health Authority", "waive 35 percent development cost limit", ["low-cost project or rural critical need"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 9⟩, [⟨.duty, "Oregon Health Authority", "convene advisory group to make recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 10⟩, [], true⟩,
    ⟨⟨x1, "4/b", some 11⟩, [], true⟩,
    ⟨⟨x1, "4/c", some 12⟩, [], true⟩,
    ⟨⟨x1, "4/d", some 13⟩, [], true⟩,
    ⟨⟨x1, "4/e", some 14⟩, [], true⟩,
    ⟨⟨x1, "5", some 15⟩, [⟨.duty, "Oregon Health Authority", "include specified members on advisory group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/a", some 16⟩, [], true⟩,
    ⟨⟨x1, "5/b", some 17⟩, [], true⟩,
    ⟨⟨x1, "5/c", some 18⟩, [], true⟩,
    ⟨⟨x1, "5/d", some 19⟩, [], true⟩,
    ⟨⟨x1, "5/e", some 20⟩, [], true⟩,
    ⟨⟨x1, "5/f", some 21⟩, [], true⟩,
    ⟨⟨x1, "5/g", some 22⟩, [], true⟩,
    ⟨⟨x1, "5/h", some 23⟩, [], true⟩,
    ⟨⟨x1, "5/i", some 24⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s430_644 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "community mental health programs", "provide services to high-risk individuals first", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "community mental health programs", "provide services next to least-capable individuals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "community mental health programs", "provide services next to non-hospitalization individuals", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s430_646 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "prioritize statewide geographic program coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "prioritize survival of compliant priority services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "Oregon Health Authority", "prioritize developing capacity for priority services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "Oregon Health Authority", "prioritize model projects and innovative methods", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s430_648 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.effect, "services in 430.630 1 and 2", "funded up to 100 percent state", [], [], "", "up to 100 percent", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 4⟩, [⟨.duty, "Oregon Health Authority", "pay available state funds under ORS 430.646", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 5⟩, [⟨.effect, "joint county programs", "state funds and county contributions prorated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.exemption, "operating counties or entities", "not required to match granted funds", [], ["required for federal funds and agreed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 9⟩, [⟨.permission, "programs and subcontractors", "expend reasonable portion on administrative expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 4, some 5, some 6, some 9]⟩

noncomputable def c_s430_651 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "calculate allocation formula annually using current data", ["formula uses population factor"], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "use Portland State University population center", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s430_653 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "study funding required for behavioral health services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x6, "2", some 4⟩, [⟨.duty, "Oregon Health Authority", "include in study specified statutory costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x6, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x6, "2/c", some 7⟩, [], true⟩,
    ⟨⟨x6, "2/d", some 8⟩, [], true⟩,
    ⟨⟨x6, "3", some 9⟩, [⟨.duty, "Oregon Health Authority", "compile and publish cost reports online", [], [], "every five years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s430_662 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "Department of Human Services", "use case management entities for required supports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x7, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 4⟩, [⟨.duty, "Department of Human Services", "regulate and assist counties with programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 5⟩, [⟨.duty, "Department of Human Services", "contract with support service brokerages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 6⟩, [⟨.duty, "Department of Human Services", "contract with programs and brokerages for services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d/A", some 7⟩, [], true⟩,
    ⟨⟨x7, "1/d/B", some 8⟩, [], true⟩,
    ⟨⟨x7, "1/d/C", some 9⟩, [], true⟩,
    ⟨⟨x7, "1/d/D", some 10⟩, [], true⟩,
    ⟨⟨x7, "1/d/E", some 11⟩, [], true⟩,
    ⟨⟨x7, "1/d/F", some 12⟩, [], true⟩,
    ⟨⟨x7, "1/e", some 13⟩, [⟨.duty, "Department of Human Services", "contract with programs for eligibility, investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e/A", some 14⟩, [], true⟩,
    ⟨⟨x7, "1/e/B", some 15⟩, [], true⟩,
    ⟨⟨x7, "1/f", some 16⟩, [⟨.duty, "Department of Human Services", "contract with entity if county declines", ["county declines to operate program"], [], "", "", "", [], ""⟩,
        ⟨.right, "county", "opportunity to review and comment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/g", some 17⟩, [⟨.duty, "Department of Human Services", "operate program when none in county", ["no program operating in county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/h", some 18⟩, [⟨.duty, "Department of Human Services", "contract with tribal council on request", ["requested by federally recognized tribe"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i", some 19⟩, [⟨.duty, "Department of Human Services", "contract for developmental disability services", ["necessary to carry out policy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/j", some 20⟩, [⟨.power, "Department of Human Services", "make rules regulating developmental disability services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 21⟩, [⟨.effect, "subsection 1", "not exclusive or limitation on powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s430_664 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "each program and brokerage", "have a developmental disability advisory committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.right, "served person and family members", "formal, continuing role in advising brokerage", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s430_670 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "community developmental disabilities program", "provide services by contract", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "elements of contracted service", "part of developmental disabilities program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "parties to contract", "comply with rules of department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "community mental health program", "provide services by contract", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "elements of contracted service", "part of community mental health program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "parties to contract", "comply with rules of authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "contracting private corporation", "provide opportunity for competition among providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.power, "operating entity", "purchase services without competition", ["provider selected by individual or family"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s430_672 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "county", "impose only substantially similar program standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "county", "include only substantially similar model contract terms", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county", "add nonessential contractual requirements", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "county", "add necessary siting and maintenance requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "subsections 1 and 2", "apply only when state funds provided", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s430_673 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.permission, "county or DD program", "request mediation under department rules", ["contract or rule dispute exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.permission, "county or MH program", "request mediation under authority rules", ["contract or rule dispute exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 3⟩, [⟨.prohibition, "county", "retaliate against program for requesting mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 6⟩, [⟨.prohibition, "county", "retaliate for requesting dispute resolution/appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 7⟩, [⟨.prohibition, "county", "retaliate for initiating contested case proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [], true⟩,
    ⟨⟨x11, "4/a", some 11⟩, [⟨.definition, "retaliate", "materially alter or terminate program contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 12⟩, [⟨.definition, "retaliate", "fail to renew program contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 13⟩, [⟨.right, "retaliated-against program", "bring action for actual damages or $1,000", [], [], "", "greater of actual damages or $1,000", "", [], ""⟩,
        ⟨.duty, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "action under subsection", "considered tort claim under ORS 30.260-30.300", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 30.260 to 30.300", "apply to action", [], ["as provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 14⟩, [⟨.power, "department or authority", "adopt rules carrying out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s430_694 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "federal laws and regulations", "govern over contrary provisions in 430.610-430.695", ["federal granted funds involved"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_695 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "program receipts", "not offset to costs nor reducing eligibility", ["funds expended for approved services"], ["certain client resources or third-party payments"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "authority and department", "contract for specialized statewide and regional services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "program", "retain fees, reimbursements, interest and expend", [], [], "", "", "standards of ORS 430.630 or 430.662", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s430_705 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Oregon Health Authority", "establish facilities and provide children mental health", [], ["ORS 430.640"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.permission, "Oregon Health Authority", "include prevention of mental illness and dependency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.permission, "Oregon Health Authority", "include treatment of mental illness and dependency", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s430_708 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "children's mental health programs", "address preventive services under ORS 430.630(3)(L)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authority budget", "give high priority to preventive services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_709 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "fund regional adolescent substance abuse centers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "Oregon Health Authority", "define minimum beds and outpatient slots by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.effect, "treatment facility service areas", "determined by most need", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.effect, "treatment facility service areas", "determined by lack or inadequacy of program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 5⟩, [⟨.effect, "treatment facility service areas", "determined by strong community support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 6⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 7⟩, [⟨.effect, "area need", "determined using current youth admissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 8⟩, [⟨.effect, "area need", "determined using per capita alcohol consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 9⟩, [⟨.effect, "area need", "determined using youth population percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 10⟩, [⟨.effect, "area need", "determined using effective outpatient services presence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e", some 11⟩, [⟨.effect, "area need", "determined using high unemployment and depression", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/f", some 12⟩, [⟨.effect, "area need", "determined using other evidence of need", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 13⟩, [⟨.definition, "regional center", "community residential facility for adolescent dependency care", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s430_715 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "Oregon Health Authority", "contract for general hospital and child services", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "purchase or contract for individual treatment supplies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_717 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.definition, "children and adolescents", "individuals 20 years old and younger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.definition, "coordinated care organization", "meaning given in ORS 414.025", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.definition, "insurer", "insurer with health insurance certificate under 731.106", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.definition, "intensive behavioral health treatment provider", "licensed intensive provider for children and adolescents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 5⟩, [⟨.duty, "providers, CCOs and insurers", "collect and provide demand and capacity data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 6⟩, [⟨.duty, "intensive providers", "submit data on bed capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 7⟩, [⟨.duty, "intensive providers", "submit data on referrals received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 8⟩, [⟨.duty, "intensive providers", "submit other information prescribed by authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 9⟩, [⟨.power, "authority", "provide funding to providers for data collection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 10⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 11⟩, [⟨.duty, "authority", "use data to monitor and track capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 12⟩, [⟨.duty, "authority", "use data to identify gaps and plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/c", some 13⟩, [⟨.duty, "authority", "use data to develop benchmarks and measures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/d", some 14⟩, [⟨.duty, "authority", "use data to conduct research and evaluation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 15⟩, [⟨.duty, "authority", "share data with DHS for Dashboard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 16⟩, [], true⟩,
    ⟨⟨x18, "6/a", some 17⟩, [⟨.power, "authority", "adopt rules for data collection parameters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6/b", some 18⟩, [⟨.power, "authority", "adopt rules for submitting provider directory data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6/c", some 19⟩, [⟨.power, "authority", "adopt rules for data submission frequency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6/d", some 20⟩, [⟨.power, "authority", "adopt rules for CCO and insurer reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6/e", some 21⟩, [⟨.power, "authority", "adopt rules for monitoring high acuity need", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6/f", some 22⟩, [⟨.power, "authority", "adopt rules for reporting data back", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 23⟩, [⟨.duty, "authority", "contract with nonprofit to operate call center", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 24⟩, [], true⟩,
    ⟨⟨x18, "8/a", some 25⟩, [⟨.duty, "call center", "implement processes for providers submitting capacity data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8/b", some 26⟩, [⟨.duty, "call center", "record time from contact to placement location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8/c", some 27⟩, [⟨.duty, "call center", "document need for high acuity behavioral services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s430_725 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "Oregon Health Authority", "contract for receipt of child mental health grants", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_731 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "Department of Human Services", "conduct investigations and make required findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "Department of Human Services", "prescribe investigation rules for developmental disability abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.duty, "Department of Human Services", "limit investigator duties solely to abuse investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.duty, "Department of Human Services", "establish caseloads on investigator-to-complaint ratios", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.duty, "Department of Human Services", "establish minimum qualifications and required training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 5⟩, [⟨.duty, "Department of Human Services", "establish screening, investigation and reporting standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 6⟩, [⟨.prohibition, "case management personnel", "serve as lead abuse investigator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 7⟩, [⟨.duty, "department", "monitor investigations conducted by designee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s430_735 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "abuse", "abandonment or desertion of adult", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.definition, "abuse", "nonaccidental or unexplained physical injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.definition, "abuse", "willful infliction of physical pain or injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.definition, "abuse", "sexual abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 5⟩, [⟨.definition, "abuse", "neglect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/f", some 6⟩, [⟨.definition, "abuse", "verbal abuse of adult", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/g", some 7⟩, [⟨.definition, "abuse", "financial exploitation of adult", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/h", some 8⟩, [⟨.definition, "abuse", "involuntary seclusion for convenience or discipline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/i", some 9⟩, [⟨.definition, "abuse", "wrongful restraint use", [], ["prescribed medical restraint or treatment plan"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/j", some 10⟩, [⟨.definition, "abuse", "act constituting specified crimes under ORS 163", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/k", some 11⟩, [⟨.definition, "abuse", "nonaccidental or unnatural death of adult", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/L", some 12⟩, [⟨.definition, "abuse", "unlawful restraint or seclusion under ORS 339", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/m", some 13⟩, [⟨.definition, "abuse", "unlawful corporal punishment under ORS 339.250(9)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 14⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 15⟩, [⟨.definition, "adult", "person 18+ with developmental disability receiving services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 16⟩, [⟨.definition, "adult", "person 18+ with persistent mental illness treated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 17⟩, [⟨.definition, "adult", "person 18+ receiving services in facility/hospital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 18⟩, [⟨.definition, "adult protective services", "actions taken to protect adult and property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "any actor", "undertake protection least intrusively maximizing independence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 19⟩, [⟨.definition, "caregiver", "person or facility assuming care responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 20⟩, [], true⟩,
    ⟨⟨x21, "5/a", some 21⟩, [⟨.definition, "community program", "community mental health or developmental disabilities program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/b", some 22⟩, [⟨.definition, "community program", "provider paid by authority for mental health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 23⟩, [⟨.definition, "facility", "specified residential, training, foster, or respite facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 24⟩, [], true⟩,
    ⟨⟨x21, "7/a", some 25⟩, [⟨.definition, "financial exploitation", "wrongfully taking adult's assets, funds or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7/b", some 26⟩, [⟨.definition, "financial exploitation", "alarming adult with credible wrongful taking threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7/c", some 27⟩, [⟨.definition, "financial exploitation", "unauthorized misappropriation or transfer of account money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7/d", some 28⟩, [⟨.definition, "financial exploitation", "failing to use adult's assets effectively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 29⟩, [⟨.definition, "intimidation", "compelling or deterring conduct by threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "9", some 30⟩, [⟨.definition, "law enforcement agency", "specified police department, sheriff, OSP, or DA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "9/a", some 31⟩, [], false⟩,
    ⟨⟨x21, "9/b", some 32⟩, [], false⟩,
    ⟨⟨x21, "9/c", some 33⟩, [], false⟩,
    ⟨⟨x21, "9/d", some 34⟩, [], false⟩,
    ⟨⟨x21, "9/e", some 35⟩, [], false⟩,
    ⟨⟨x21, "10", some 36⟩, [], true⟩,
    ⟨⟨x21, "10/a", some 37⟩, [⟨.definition, "neglect", "failure to provide care causing likely harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "10/b", some 38⟩, [⟨.definition, "neglect", "caregiver failure to make reasonable protection effort", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "10/c", some 39⟩, [⟨.definition, "neglect", "withholding services necessary to health causing harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "11", some 40⟩, [⟨.definition, "public or private official", "specified health, legal, public, or care personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "11/a", some 41⟩, [], false⟩,
    ⟨⟨x21, "11/b", some 42⟩, [], false⟩,
    ⟨⟨x21, "11/c", some 43⟩, [], false⟩,
    ⟨⟨x21, "11/d", some 44⟩, [], false⟩,
    ⟨⟨x21, "11/e", some 45⟩, [], false⟩,
    ⟨⟨x21, "11/f", some 46⟩, [], false⟩,
    ⟨⟨x21, "11/g", some 47⟩, [], false⟩,
    ⟨⟨x21, "11/h", some 48⟩, [], false⟩,
    ⟨⟨x21, "11/i", some 49⟩, [], false⟩,
    ⟨⟨x21, "11/j", some 50⟩, [], false⟩,
    ⟨⟨x21, "11/k", some 51⟩, [], false⟩,
    ⟨⟨x21, "11/L", some 52⟩, [], false⟩,
    ⟨⟨x21, "11/m", some 53⟩, [], false⟩,
    ⟨⟨x21, "11/n", some 54⟩, [], false⟩,
    ⟨⟨x21, "11/o", some 55⟩, [], false⟩,
    ⟨⟨x21, "11/p", some 56⟩, [], false⟩,
    ⟨⟨x21, "12", some 57⟩, [⟨.definition, "services", "essential life, health, housing, or personal services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/a", some 59⟩, [], true⟩,
    ⟨⟨x21, "13/a/A", some 60⟩, [⟨.definition, "sexual abuse", "sexual contact with nonconsenting or incapable adult", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/a/B", some 61⟩, [⟨.definition, "sexual abuse", "sexual harassment, exploitation, or inappropriate exposure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/a/C", some 62⟩, [⟨.definition, "sexual abuse", "sexual contact between caregiver/facility employee and adult", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/a/D", some 63⟩, [⟨.definition, "sexual abuse", "sexual contact between adult and non-spouse relative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/a/E", some 64⟩, [⟨.definition, "sexual abuse", "sexual contact achieved by force or coercion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/a/F", some 65⟩, [⟨.definition, "sexual abuse", "sexual contact between treatment provider and recipient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/b", some 66⟩, [⟨.exemption, "consensual spousal contact", "not sexual abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "14", some 67⟩, [⟨.definition, "sexual contact", "meaning given in ORS 163.305", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "15", some 68⟩, [], true⟩,
    ⟨⟨x21, "15/a", some 69⟩, [⟨.definition, "verbal abuse", "threat of harm via insults or names", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "15/b", some 70⟩, [⟨.definition, "verbal abuse", "threat of harm via harassment or intimidation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70]⟩

noncomputable def c_s430_737 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.purpose, "Legislative Assembly", "require mandatory reports and thorough abuse investigations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_738 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.exemption, "evidence regarding adult abuse", "privileges not ground for excluding evidence", [], [], "", "", "proceedings resulting from abuse report", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "either spouse", "competent and compellable witness against other", [], [], "", "", "proceedings resulting from abuse report", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.definition, "abuse", "meaning given in ORS 430.735", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "adult", "meaning given in ORS 430.735", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s430_739 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "district attorney", "develop county multidisciplinary teams", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "delegate team development to qualified designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "county multidisciplinary teams", "develop written protocol for investigation and notification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.duty, "county multidisciplinary teams", "develop written agreements specifying agency roles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.duty, "county multidisciplinary teams", "develop written agreements specifying risk assessment procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 4⟩, [⟨.duty, "county multidisciplinary teams", "develop written agreements specifying communication guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/d", some 5⟩, [⟨.duty, "county multidisciplinary teams", "develop written agreements specifying responsibility completion guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 6⟩, [⟨.right, "each team member", "access to abuse and investigation training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 7⟩, [⟨.duty, "department, authority, law enforcement", "carry out investigations consistent with protocols", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 8⟩, [⟨.effect, "information obtained by team", "confidential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 9⟩, [⟨.duty, "each team", "develop and implement compliance procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 10⟩, [], true⟩,
    ⟨⟨x24, "7/a", some 11⟩, [⟨.duty, "each team", "report number of substantiated allegations", [], [], "annually by July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7/b", some 12⟩, [⟨.duty, "each team", "report number of substantiated allegations referred", [], [], "annually by July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7/c", some 13⟩, [⟨.duty, "each team", "report number of allegations not investigated", [], [], "annually by July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7/d", some 14⟩, [⟨.duty, "each team", "report number of allegations leading to charges", [], [], "annually by July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7/e", some 15⟩, [⟨.duty, "each team", "report number of allegations leading to prosecution", [], [], "annually by July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7/f", some 16⟩, [⟨.duty, "each team", "report number of allegations leading to conviction", [], [], "annually by July 1", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s430_743 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "reporting person", "make oral abuse report immediately", [], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.duty, "reporting person", "include name, age, location of adult", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.duty, "reporting person", "include names and addresses of caregivers", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.duty, "reporting person", "include nature, extent, previous evidence of abuse", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d", some 4⟩, [⟨.duty, "reporting person", "include suspecting basis and perpetrator identity info", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/e", some 5⟩, [⟨.duty, "reporting person", "include date of incident", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 6⟩, [⟨.duty, "department's designee", "determine immediately whether abuse occurred, serious injury", [], [], "immediately", "", "", [], ""⟩,
        ⟨.duty, "department's designee", "notify department immediately", ["abuse occurred or serious injury", "t:immediately"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department's designee", "notify county law enforcement agency immediately", ["reason to believe crime committed", "t:immediately"], [], "", "", "", [], ""⟩,
        ⟨.permission, "department's designee", "contact law enforcement agency for assistance", ["unable to gain adult access"], [], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agency", "provide assistance to designee", ["contacted for assistance"], [], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agency", "notify law enforcement agency having jurisdiction", [], [], "immediately; u:receiving agency has jurisdiction", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agency", "notify department in serious injury or death", [], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 7⟩, [], true⟩,
    ⟨⟨x25, "3/a", some 8⟩, [⟨.duty, "department or designee", "notify agency providing primary case management services", [], [], "upon receipt of abuse report", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 9⟩, [⟨.duty, "department or designee", "notify adult's guardian or case manager", [], ["notification would undermine investigation integrity"], "upon receipt of abuse report", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s430_745 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "Department of Human Services", "investigate adult abuse or unnatural death promptly", [], [], "promptly", "", "", [], ""⟩,
        ⟨.exemption, "Department of Human Services", "not conduct own investigation", ["law enforcement investigating same incident"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "Department of Human Services", "enter facility and inspect and copy records", ["necessary for investigation completion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "investigating agency", "report to appropriate medical examiner", ["cause to believe death from abuse"], [], "", "", "", [], ""⟩,
        ⟨.duty, "medical examiner", "complete investigation and report findings", [], [], "", "", "ORS chapter 146", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.duty, "law enforcement agency", "provide department findings report and supporting evidence", [], [], "upon completing investigation", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.duty, "Department of Human Services", "notify licensing agency and provide findings copy", ["cause to believe abuse at facility"], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 5⟩, [⟨.duty, "Department of Human Services", "prepare written findings with recommended actions", [], [], "upon completion of investigation", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "provide appropriate protective services as necessary", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Human Services", "provide protective services least intrusively possible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 6⟩, [⟨.duty, "Department of Human Services", "report findings to appropriate law enforcement agency", ["reason to believe crime occurred"], [], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agency", "confirm receipt of report to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7/a", some 7⟩, [⟨.duty, "law enforcement agency", "notify department of no investigation and why", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7/b", some 8⟩, [⟨.duty, "law enforcement agency", "notify department findings given to DA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7/c", some 9⟩, [⟨.duty, "law enforcement agency", "notify department of criminal investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8", some 10⟩, [⟨.duty, "district attorney", "notify department of receipt and review purpose", ["findings given for review"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "determine whether to file charges", [], [], "within six months of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9", some 11⟩, [⟨.duty, "district attorney", "notify department of non-prosecution and basis", ["charges filed but not proceeding"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s430_746 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "DHS designee", "receive necessary training and consultation", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Human Services", "address cultural and social diversity in training", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_747 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "law enforcement or designee", "photograph victim to preserve condition evidence", [], ["victim knowingly refuses"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.effect, "victim photographs", "considered case records", [], [], "", "", "for ORS 430.763", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s430_753 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.right, "good-faith abuse reporter", "immunity from criminal or civil liability", [], [], "", "", "", [], ""⟩,
        ⟨.right, "good-faith abuse reporter", "immunity regarding participation in judicial proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "Department of Human Services", "treat reporter identity as confidential information", [], ["consent, court order, or ORS 430.763"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s430_755 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.prohibition, "facility, program, or person", "retaliate against good-faith reporter or adult", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.penalty, "retaliating entity", "liable for actual damages plus up $1,000", [], [], "", "up to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/a", some 3⟩, [⟨.effect, "adverse action within 90 days", "evidence of retaliation", [], [], "within 90 days of report", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b", some 4⟩, [⟨.definition, "adverse action", "action taken against reporter or adult", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b/A", some 5⟩, [⟨.definition, "adverse action", "discharge or transfer from facility", [], ["clinical reasons"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b/B", some 6⟩, [⟨.definition, "adverse action", "discharge or termination of employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b/C", some 7⟩, [⟨.definition, "adverse action", "demotion or reduction in remuneration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b/D", some 8⟩, [⟨.definition, "adverse action", "restriction or prohibition of facility access", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s430_756 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.right, "employer", "civil immunity for disclosing employee abuse facts", ["personal knowledge of abuse finding"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_757 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "Department of Human Services", "maintain proper record of abuse reports", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_763 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.effect, "identities of reporters, victims, witnesses", "confidential and exempt from public inspection", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "make abuse records available to specified agencies", ["appropriate"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "make records available to private protective agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "private protective agency", "maintain confidentiality of disclosed records", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_765 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "public or private official", "report suspected adult abuse", [], [], "", "", "manner required in ORS 430.743", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.exemption, "clergy, attorney, mental health professional", "reporting adult abuse from privileged communication", [], [], "", "", "ORS 40.225 to 40.295", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.exemption, "adult under spiritual treatment", "not considered subjected to abuse solely thereby", [], [], "", "", "ORS 430.735 to 430.765", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s430_768 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "Department of Human Services", "address self-defense in written report findings", [], [], "", "", "state-operated home or hospital", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "Department of Human Services", "find allegation of abuse unsubstantiated", ["self-defense", "necessary force", "least restrictive"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.duty, "Department of Human Services", "find person acted in self-defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.duty, "Department of Human Services", "find force reasonably necessary against violence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 4⟩, [⟨.duty, "Department of Human Services", "find least restrictive procedures used per plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 5⟩, [⟨.duty, "Department of Human Services", "disclose findings to alleged perpetrator", ["allegation of abuse is substantiated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 6⟩, [⟨.power, "alleged perpetrator", "request Director of Human Services review finding", ["substantiated abuse finding", "claimed self-defense"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Human Services", "appoint review team to make recommendation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 7⟩, [⟨.definition, "self-defense", "use of physical force in self-defense", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s430_775 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.definition, "behavioral health employer", "residential treatment facility under ORS 443.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.definition, "behavioral health employer", "residential treatment home under ORS 443.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.definition, "behavioral health employer", "secure residential treatment facility", [], ["located on State Hospital or state-operated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/d", some 4⟩, [⟨.definition, "behavioral health employer", "secure residential treatment home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/e", some 5⟩, [⟨.definition, "behavioral health employer", "sobering facility under ORS 430.306", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/f", some 6⟩, [⟨.definition, "behavioral health employer", "detoxification center under ORS 430.306", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/g", some 7⟩, [⟨.definition, "behavioral health employer", "halfway house under ORS 430.306", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/h", some 8⟩, [⟨.definition, "behavioral health employer", "mobile crisis intervention team under 430.626", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/i", some 9⟩, [⟨.definition, "behavioral health employer", "emergency shelter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 10⟩, [], true⟩,
    ⟨⟨x36, "2/a", some 11⟩, [], true⟩,
    ⟨⟨x36, "2/a/A", some 12⟩, [⟨.duty, "behavioral health employer", "provide worker safety training on potential risks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a/B", some 13⟩, [⟨.duty, "behavioral health employer", "provide training on safety equipment and protocols", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 14⟩, [⟨.duty, "behavioral health employer", "provide de-escalation techniques training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/c", some 15⟩, [⟨.duty, "behavioral health employer", "provide training on reporting safety violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 16⟩, [⟨.duty, "behavioral health employer", "incorporate simulated scenarios and role-playing in training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 17⟩, [⟨.duty, "behavioral health employer", "provide training to new workers within 90 days", [], [], "within 90 days of hiring", "", "", [], ""⟩,
        ⟨.duty, "behavioral health employer", "provide periodic training at least every three years", [], [], "at least once every 3 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 18⟩, [⟨.duty, "behavioral health employer", "retain records documenting completed worker training", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "behavioral health employer", "make training records available to division upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s430_779 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "OSU Extension Service", "oversee project promoting behavioral health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "OSU Extension Service", "convene local committees to develop promotion plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "OSU Extension Service", "facilitate community conversations on behavioral health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.duty, "OSU Extension Service", "contribute to participating county follow-up actions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s430_850 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "establish and administer court treatment program", ["funds available", "judge consents"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon Health Authority", "ensure program meets ORS 430.357 standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a/A", some 3⟩, [⟨.effect, "person convicted of DUII", "eligible for treatment program", [], ["conviction appealed and not sustained"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/a/B", some 4⟩, [⟨.effect, "person convicted of crime while intoxicated", "eligible for treatment program", ["judge finds probable cause of alcoholism"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b/A", some 6⟩, [⟨.effect, "referred offender", "eligible for treatment program", ["referred by participating court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b/B", some 7⟩, [⟨.effect, "evaluated offender", "eligible for treatment program", ["medically evaluated and accepted before sentencing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b/C", some 8⟩, [⟨.effect, "consenting offender", "eligible for treatment program", ["consented to participate as probation condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b/D", some 9⟩, [⟨.effect, "probationer", "eligible for treatment program", ["sentenced to probation conditioning participation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s430_860 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [], false⟩,
    ⟨⟨x39, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "accept referred persons for medical evaluation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "report medical evaluation results to referring court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.power, "Oregon Health Authority", "accept eligible persons as program participants", [], [], "", "", "within limitation of available funds", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.duty, "Oregon Health Authority", "report participant progress and violations to court", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s430_870 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.power, "Oregon Health Authority", "adopt rules administering treatment program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "adopt rules regulating participant conduct and dosages", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_880 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "accept gifts, grants, or services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.procedure, "State Treasury", "deposit received moneys into special account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Health Authority", "continuously appropriated moneys for treatment program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s430_900 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.definition, "substance", "controlled substance under ORS 475.005, alcohol, others", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_905 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [], true⟩,
    ⟨⟨x43, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "state policy to minimize substance-related costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "focus on preventive programs for women", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [], true⟩,
    ⟨⟨x43, "3/a", some 3⟩, [⟨.purpose, "Legislative Assembly", "cover biological-physical needs including detoxification and dietary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/b", some 4⟩, [⟨.purpose, "Legislative Assembly", "cover psychological needs including therapy and support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/c", some 5⟩, [⟨.purpose, "Legislative Assembly", "cover instrumental needs including childcare and housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/d", some 6⟩, [⟨.purpose, "Legislative Assembly", "cover informational and educational needs", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s430_915 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.purpose, "State of Oregon", "health provider encourage counseling and therapy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_920 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "attending health care provider", "perform pregnancy drug risk assessment", [], [], "first trimester or as early possible", "", "", [], ""⟩,
        ⟨.duty, "attending health care provider", "inform patient of risks and recommend counseling", ["assessment shows substance use or abuse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "attending health care provider", "supply demographic data to commission and administrator", [], ["revealing identity of patients"], "", "", "", [], ""⟩,
        ⟨.duty, "local public health administrator", "send prescribed forms and compilations to authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.power, "health care provider", "administer or prescribe controlled substances for withdrawal", ["otherwise authorized", "acceptable practices"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s430_930 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.duty, "OHSU", "provide integrated medical curriculum on substance disorders", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s430_955 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.duty, "OHA and OHSU", "develop standardized pregnancy substance screening instrument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.duty, "OHA and OHSU", "request provider boards conduct maternity training sessions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s430_641, c_s430_643, c_s430_644, c_s430_646, c_s430_648, c_s430_651, c_s430_653, c_s430_662, c_s430_664, c_s430_670, c_s430_672, c_s430_673, c_s430_694, c_s430_695, c_s430_705, c_s430_708, c_s430_709, c_s430_715, c_s430_717, c_s430_725, c_s430_731, c_s430_735, c_s430_737, c_s430_738, c_s430_739, c_s430_743, c_s430_745, c_s430_746, c_s430_747, c_s430_753, c_s430_755, c_s430_756, c_s430_757, c_s430_763, c_s430_765, c_s430_768, c_s430_775, c_s430_779, c_s430_850, c_s430_860, c_s430_870, c_s430_880, c_s430_900, c_s430_905, c_s430_915, c_s430_920, c_s430_930, c_s430_955]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s430_641, c_s430_643, c_s430_644, c_s430_646, c_s430_648, c_s430_651, c_s430_653, c_s430_662, c_s430_664, c_s430_670, c_s430_672, c_s430_673, c_s430_694, c_s430_695, c_s430_705, c_s430_708, c_s430_709, c_s430_715, c_s430_717, c_s430_725, c_s430_731, c_s430_735, c_s430_737, c_s430_738, c_s430_739, c_s430_743, c_s430_745, c_s430_746, c_s430_747, c_s430_753, c_s430_755, c_s430_756, c_s430_757, c_s430_763, c_s430_765, c_s430_768, c_s430_775].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s430_779, c_s430_850, c_s430_860, c_s430_870, c_s430_880, c_s430_900, c_s430_905, c_s430_915, c_s430_920, c_s430_930, c_s430_955].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T430.N1
