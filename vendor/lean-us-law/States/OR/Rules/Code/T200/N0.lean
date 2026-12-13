import UsLaw.Kernel.Norm
import States.OR.Code.T200.S0

namespace States.OR.Rules.Code.T200.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T200.«s200.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T200.«s200.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T200.«s200.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T200.«s200.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T200.«s200.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T200.«s200.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T200.«s200.057»
noncomputable abbrev x7 : Sec := States.OR.Code.T200.«s200.065»
noncomputable abbrev x8 : Sec := States.OR.Code.T200.«s200.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T200.«s200.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T200.«s200.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T200.«s200.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T200.«s200.160»
noncomputable abbrev x13 : Sec := States.OR.Code.T200.«s200.170»
noncomputable abbrev x14 : Sec := States.OR.Code.T200.«s200.180»
noncomputable abbrev x15 : Sec := States.OR.Code.T200.«s200.190»
noncomputable abbrev x16 : Sec := States.OR.Code.T200.«s200.200»

noncomputable def c_s200_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Contracting agency", "meaning given in ORS 279A.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Contractor", "person performing services or supplying materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "Disadvantaged business enterprise", "socially and economically disadvantaged owned concern", [], [], "", "at least 51%", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "Disadvantaged business enterprise", "economically disadvantaged owned and controlled corporation", [], [], "", "at least 51%", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 5⟩, [⟨.definition, "Economically disadvantaged individual", "socially disadvantaged individual with impaired opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 6⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 7⟩, [⟨.definition, "Emerging small business", "independent concern with principal place in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 8⟩, [⟨.definition, "Emerging small business", "independent concern qualifying as tier firm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/c", some 9⟩, [⟨.definition, "Emerging small business", "properly licensed and registered independent concern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/d", some 10⟩, [⟨.definition, "Emerging small business", "qualifying concern not disqualifying subsidiary/parent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 11⟩, [], true⟩,
    ⟨⟨x0, "6/a", some 12⟩, [⟨.definition, "Minority individual", "African American US citizen or permanent resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 13⟩, [⟨.definition, "Minority individual", "Hispanic US citizen or permanent resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/c", some 14⟩, [⟨.definition, "Minority individual", "Asian American citizen or permanent resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/d", some 15⟩, [⟨.definition, "Minority individual", "Portuguese US citizen or permanent resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/e", some 16⟩, [⟨.definition, "Minority individual", "American Indian/Alaska Native citizen/resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/f", some 17⟩, [⟨.definition, "Minority individual", "individual determined disadvantaged by COBID", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 18⟩, [], true⟩,
    ⟨⟨x0, "7/a", some 19⟩, [⟨.definition, "Minority-owned, woman-owned or veteran-owned business", "small business owned/controlled by specified groups", [], [], "", "at least 51%", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/b", some 20⟩, [⟨.definition, "Minority-owned, woman-owned or veteran-owned business", "corporation owned/managed by specified groups", [], [], "", "at least 51%", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 21⟩, [⟨.definition, "Responsible bidder or proposer", "bidder actively pursuing certified business participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 22⟩, [⟨.definition, "Small business concern", "small business defined under 13 CFR 121", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 23⟩, [⟨.definition, "Socially disadvantaged individual", "individual subjected to prejudice or cultural bias", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 24⟩, [⟨.definition, "State contracting agency", "meaning given in ORS 279A.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 25⟩, [⟨.definition, "Subcontractor", "contractor lacking direct contracting agency relationship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 26⟩, [⟨.definition, "Tier one firm", "business meeting receipts cap and employees limit", [], [], "", "<=19 FTE employees", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 27⟩, [⟨.definition, "Tier two firm", "business meeting receipts cap and employees limit", [], [], "", "<=29 FTE employees", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a", some 29⟩, [], true⟩,
    ⟨⟨x0, "15/a/A", some 30⟩, [], true⟩,
    ⟨⟨x0, "15/a/A/i", some 31⟩, [⟨.definition, "Veteran", "served active duty >90 days pre-1955", [], [], "", ">90 days", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/A/ii", some 32⟩, [⟨.definition, "Veteran", "served active duty >178 days post-1955", [], [], "", ">178 days", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/A/iii", some 33⟩, [⟨.definition, "Veteran", "served <=178 days released for disability", [], [], "", "<=178 days", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/A/iv", some 34⟩, [⟨.definition, "Veteran", "served <=178 days with disability rating", [], [], "", "<=178 days", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/A/v", some 35⟩, [⟨.definition, "Veteran", "served active duty in combat zone", [], [], "", ">=1 day", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/B", some 36⟩, [⟨.definition, "Veteran", "received combat/campaign ribbon or expeditionary medal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/C", some 37⟩, [⟨.definition, "Veteran", "recipient of VA nonservice-connected pension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/D", some 38⟩, [⟨.definition, "Veteran", "disabled veteran defined in ORS 408.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/E", some 39⟩, [⟨.definition, "Veteran", "reserve officer/Guard member for 5+ years", [], [], "", ">=5 years", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b", some 40⟩, [⟨.definition, "active duty", "active service excluding specified schools/routine training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 41⟩, [⟨.definition, "Woman", "female US citizen or permanent resident", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s200_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "support minority, women, emerging small businesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.purpose, "Legislative Assembly", "affirm full participation opportunity is essential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.purpose, "Legislative Assembly", "affirm greater economic opportunity is essential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.purpose, "Legislative Assembly", "state review of public programs needed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.purpose, "Legislative Assembly", "state policies eliminating exclusion need review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 6⟩, [⟨.purpose, "Legislative Assembly", "recommend program of review be established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 7⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 8⟩, [⟨.effect, "women and minorities", "rebuttably presumed economically disadvantaged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 9⟩, [⟨.effect, "women and minorities", "rebuttably presumed socially disadvantaged", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s200_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Governor", "appoint Policy Advisor for Equity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.establishment, "Oregon Business Development Department", "creates Certification Office for Inclusion and Diversity", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of OBDD", "appoint COBID employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.duty, "Policy Advisor", "advise Governor and director on integration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.duty, "Policy Advisor", "prepare annual report on certified businesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/A", some 5⟩, [], true⟩,
    ⟨⟨x2, "3/b/B", some 6⟩, [], true⟩,
    ⟨⟨x2, "3/b/C", some 7⟩, [], true⟩,
    ⟨⟨x2, "3/c", some 8⟩, [⟨.duty, "Policy Advisor", "carry out other duties assigned by Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 9⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 10⟩, [⟨.duty, "COBID", "provide information to certified businesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 11⟩, [⟨.duty, "COBID", "assist in state economic participation strategy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 12⟩, [⟨.power, "COBID", "recommend plan to involve businesses statewide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/d", some 13⟩, [⟨.duty, "COBID", "maintain Oregon Opportunity Register and Clearinghouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/e", some 14⟩, [⟨.duty, "COBID", "monitor certification and compliance program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/e/A", some 15⟩, [], true⟩,
    ⟨⟨x2, "4/e/B", some 16⟩, [], true⟩,
    ⟨⟨x2, "4/e/C", some 17⟩, [], true⟩,
    ⟨⟨x2, "4/f", some 18⟩, [⟨.power, "COBID", "investigate complaints and certification abuses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/g", some 19⟩, [⟨.duty, "COBID", "assist promoting and coordinating state plans", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s200_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "state contracting agency", "notify Policy Advisor of solicitations and awards", ["contract price >= $10,000"], [], "", ">=$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "state contracting agency", "establish process and timeline with advisor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s200_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.definition, "required participant", "disadvantaged business enterprise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.definition, "required participant", "minority-owned, woman-owned or veteran-owned business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.definition, "required participant", "emerging small business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.power, "contracting agency", "award contract requiring participant to nonparticipant", ["bidder responsible", "made good faith efforts"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x4, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x4, "3", some 7⟩, [⟨.effect, "bidder or proposer", "rebuttably presumed responsible and good-faith", ["bidder takes all subsection (3) actions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 8⟩, [], true⟩,
    ⟨⟨x4, "3/b", some 9⟩, [], true⟩,
    ⟨⟨x4, "3/c", some 10⟩, [], true⟩,
    ⟨⟨x4, "3/d", some 13⟩, [], true⟩,
    ⟨⟨x4, "3/e", some 16⟩, [], true⟩,
    ⟨⟨x4, "3/f", some 19⟩, [], true⟩,
    ⟨⟨x4, "3/g", some 20⟩, [], true⟩,
    ⟨⟨x4, "3/h", some 21⟩, [], true⟩,
    ⟨⟨x4, "3/i", some 22⟩, [], true⟩,
    ⟨⟨x4, "3/j", some 23⟩, [], true⟩,
    ⟨⟨x4, "4", some 24⟩, [⟨.effect, "bidder or proposer", "rebuttably presumed not responsible and not good-faith", [], ["bidder takes all subsection (3) actions"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 13, some 16, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s200_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1/a", some 1⟩, [⟨.permission, "enterprise or business", "apply to COBID for certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x5, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x5, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x5, "1/a/D", some 5⟩, [], true⟩,
    ⟨⟨x5, "1/a/E", some 6⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 7⟩, [⟨.duty, "enterprise or business", "submit separate application for each category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 8⟩, [⟨.duty, "COBID", "certify qualifying enterprise or business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 9⟩, [⟨.duty, "contracting agency", "recognize certified enterprise or business", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "contractor", "recognize certified subcontractor for public subcontract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 10⟩, [⟨.power, "Oregon Business Development Department", "adopt uniform application rules and procedures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Business Development Department", "compile and publish list of certified businesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 11⟩, [⟨.right, "business enterprise", "appeal denial or decertification to USDOT", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 12⟩, [⟨.right, "business", "request contested case hearing on certification denial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 13⟩, [⟨.power, "OBDD through COBID", "sole agency to certify businesses for contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 14⟩, [⟨.power, "OBDD", "establish list fee up to $100", [], [], "", "<=$100", "", [], ""⟩,
        ⟨.power, "OBDD", "assess contracting agencies for services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 15⟩, [⟨.power, "Department of Transportation", "collect prequalification fee up to $200", [], [], "", "<=$200", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "transfer collected fees to special account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 16⟩, [⟨.establishment, "Oregon Business Development Department", "establish special account for fees and assessments", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Business Development Department", "continuously appropriates special account to department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s200_057 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "Oregon Business Development Department", "certify emerging small business up to 12 years", [], [], "", "up to 12 years", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.permission, "Oregon Business Development Department", "designate tier one firm up to six years", [], ["no longer qualifies"], "", "up to 6 years", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.permission, "Oregon Business Development Department", "designate tier two firm up to six years", [], ["no longer qualifies"], "", "up to 6 years", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.duty, "Oregon Business Development Department", "adjust average annual gross receipts threshold annually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "Oregon Business Development Department", "extend tier one designation for one year", ["firm lacked bidding opportunity"], [], "", "1 year extension; once only", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s200_065 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "person", "fraudulently obtain, retain, or aid certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "person", "falsely claim qualification or certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "affected contracting agency", "withhold payment, suspend contract, impose penalty", [], [], "", "<= 10% of price or $5,000", "", [], ""⟩,
        ⟨.duty, "person", "pay penalty to contracting agency", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Business Development Department", "independently impose civil penalty", ["agency does not impose penalty"], [], "", "<= $5,000", "", [], ""⟩,
        ⟨.duty, "person", "pay department penalty to COBID", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [⟨.duty, "department or contracting agency", "investigate violations of subsection 1 or 2", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department or contracting agency", "require info, administer oaths, issue subpoenas", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department or contracting agency", "follow ORS 183.440 to compel compliance", ["person fails to comply with subpoena"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 8⟩, [⟨.power, "department or contracting agency", "disqualify person from bidding or contract award", [], [], "", "up to 3 years", "", [], ""⟩,
        ⟨.power, "contracting agency", "disqualify person from public contract", ["has notice of finding"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 8]⟩

noncomputable def c_s200_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "affected contracting agency", "suspend right to bid or contract", ["person knowingly commits listed acts"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "affected contracting agency", "suspend right after notice and hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "affected contracting agency", "specify suspension duration", [], [], "", "up to 1, 3, 5 years", "", [], ""⟩,
        ⟨.duty, "affected contracting agency", "keep violation on record five years", [], [], "", "5 years", "", [], ""⟩,
        ⟨.prohibition, "affected contracting agency", "consider violation after five years", [], [], "after 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.prohibition, "bidder, contractor, subcontractor", "falsely agree certified business will perform", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.prohibition, "bidder, contractor, subcontractor", "control internal operations of certified business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.prohibition, "bidder, contractor, subcontractor", "use certified business not performing commercially useful function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.prohibition, "bidder, contractor, subcontractor", "fail to perform commercially useful function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 5⟩, [⟨.duty, "COBID", "revoke certification under ORS 200.055", ["business allows or commits listed acts"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 6⟩, [⟨.prohibition, "certified business", "use name without intending or performing work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 7⟩, [⟨.prohibition, "certified business", "use uncertified personnel to operate or manage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 8⟩, [⟨.prohibition, "certified business", "exhibit pattern of failing useful function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 10⟩, [⟨.duty, "affected contracting agency", "notify department of investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 11⟩, [⟨.power, "Oregon Business Development Department", "conduct independent investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 12⟩, [], true⟩,
    ⟨⟨x8, "4/a", some 13⟩, [], true⟩,
    ⟨⟨x8, "4/a/A", some 14⟩, [⟨.definition, "commercially useful function", "function or service business actually performs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a/B", some 15⟩, [⟨.definition, "commercially useful function", "function with marketplace demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a/C", some 16⟩, [⟨.definition, "commercially useful function", "function with proportionate or standard payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 17⟩, [⟨.definition, "commercially useful function", "does not include acting as broker", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s200_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "contracting agencies", "pursue opportunity policy; cooperate with advisor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s200_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "Oregon Business Development Department", "recognize mentor relationship", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Oregon Business Development Department", "mentor fosters enterprise capacity and training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.duty, "business in mentor relationship", "meet certification requirements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "COBID", "approve certification with mentor arrangement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.duty, "business in mentor relationship", "remain independent and maintain qualifying ownership", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "qualifying owner", "have other nonconflicting employment and interests", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "contractor", "provide facilities under separate lease agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.duty, "business in mentor relationship", "comply with 49 CFR 26 for part-ownership", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "business in mentor relationship", "report property, services, investments from uncertified party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [⟨.permission, "mentor relationship", "include independent third-party agent", [], [], "", "", "", [], ""⟩,
        ⟨.power, "independent third-party agent", "receive joint progress payments; make payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 6⟩, [], true⟩,
    ⟨⟨x10, "4/a", some 7⟩, [⟨.permission, "contractor", "provide financial assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b", some 8⟩, [⟨.permission, "contractor", "provide technical and management assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/c", some 9⟩, [⟨.permission, "contractor", "provide equipment rental and personnel use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/d", some 10⟩, [⟨.permission, "contractor", "provide bonding assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s200_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Oregon Business Development Department", "approve written mentor development plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "development plan", "set forth objectives and roles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "development plan", "be for specified length of time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "development plan", "determine measurable goals for certified business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.duty, "development plan", "require certified business compensate mentor resources", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Business Development Department", "closely monitor development plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 5⟩, [⟨.permission, "development plan", "provide for mentor to train business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x11, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x11, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x11, "2/d", some 9⟩, [], true⟩,
    ⟨⟨x11, "2/e", some 10⟩, [], true⟩,
    ⟨⟨x11, "2/f", some 11⟩, [], true⟩,
    ⟨⟨x11, "2/g", some 12⟩, [], true⟩,
    ⟨⟨x11, "2/h", some 13⟩, [], true⟩,
    ⟨⟨x11, "3", some 14⟩, [⟨.power, "department and OAME", "review development plan annually", [], [], "", "annually", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 15⟩, [⟨.duty, "development plan", "provide termination grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 16⟩, [⟨.effect, "mentor development plan", "terminable if business loses certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 17⟩, [⟨.effect, "mentor development plan", "terminable if party fails obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/c", some 18⟩, [⟨.effect, "mentor development plan", "terminable if business unlikely to progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/d", some 19⟩, [⟨.effect, "mentor development plan", "terminable if business reaches self-sufficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/e", some 20⟩, [⟨.effect, "mentor development plan", "terminable if contrary to law or policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 21⟩, [⟨.duty, "parties, department, and OAME", "retain copies of plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 22⟩, [⟨.permission, "development plan", "permit either party to dissolve plan", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s200_160 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "Oregon Transportation Commission", "appoint committee to recommend assistance plans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointed committee", "report biennially to commission and legislature", [], [], "biennially", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s200_170 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "applicant", "be certified as emerging small business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "applicant", "show business and work located in state", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.duty, "applicant", "show compliance with licensing and registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [⟨.power, "Department of Transportation", "limit eligibility to distressed areas or zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.duty, "participating applicant", "perform at least 51% labor with own workforce", [], [], "", "at least 51%", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s200_180 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.establishment, "State Highway Fund", "Emerging Small Business Account", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Emerging Small Business Account", "is investment fund under ORS 293.701 to 293.857", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Transportation", "continuously appropriated for emerging small businesses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earnings", "credited to Emerging Small Business Account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s200_190 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Department of Transportation", "deposit up to one percent with State Treasurer", [], [], "within 30 days of contract award", "<= 1% of award", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "credit reserved deposit to account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s200_200 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.permission, "emerging small business", "provide corporate surety bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.permission, "emerging small business", "provide undertaking with individual sureties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.permission, "emerging small business", "provide other specified form of security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.duty, "individual sureties", "be residents of this state", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "individual sureties", "have net worth twice specified sum", [], [], "", "at least 2x sum", "", [], ""⟩,
        ⟨.duty, "public agency", "determine if individual sureties qualify", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s200_005, c_s200_015, c_s200_025, c_s200_035, c_s200_045, c_s200_055, c_s200_057, c_s200_065, c_s200_075, c_s200_090, c_s200_110, c_s200_120, c_s200_160, c_s200_170, c_s200_180, c_s200_190, c_s200_200]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s200_005, c_s200_015, c_s200_025, c_s200_035, c_s200_045, c_s200_055, c_s200_057, c_s200_065, c_s200_075, c_s200_090, c_s200_110, c_s200_120, c_s200_160, c_s200_170, c_s200_180, c_s200_190, c_s200_200].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T200.N0
