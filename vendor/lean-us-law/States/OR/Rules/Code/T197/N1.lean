import UsLaw.Kernel.Norm
import States.OR.Code.T197.S0

namespace States.OR.Rules.Code.T197.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T197.«s197.713»
noncomputable abbrev x1 : Sec := States.OR.Code.T197.«s197.714»
noncomputable abbrev x2 : Sec := States.OR.Code.T197.«s197.716»
noncomputable abbrev x3 : Sec := States.OR.Code.T197.«s197.717»
noncomputable abbrev x4 : Sec := States.OR.Code.T197.«s197.719»
noncomputable abbrev x5 : Sec := States.OR.Code.T197.«s197.722»
noncomputable abbrev x6 : Sec := States.OR.Code.T197.«s197.723»
noncomputable abbrev x7 : Sec := States.OR.Code.T197.«s197.724»
noncomputable abbrev x8 : Sec := States.OR.Code.T197.«s197.728»
noncomputable abbrev x9 : Sec := States.OR.Code.T197.«s197.729»
noncomputable abbrev x10 : Sec := States.OR.Code.T197.«s197.732»
noncomputable abbrev x11 : Sec := States.OR.Code.T197.«s197.734»
noncomputable abbrev x12 : Sec := States.OR.Code.T197.«s197.736»
noncomputable abbrev x13 : Sec := States.OR.Code.T197.«s197.761»
noncomputable abbrev x14 : Sec := States.OR.Code.T197.«s197.768»
noncomputable abbrev x15 : Sec := States.OR.Code.T197.«s197.770»
noncomputable abbrev x16 : Sec := States.OR.Code.T197.«s197.772»
noncomputable abbrev x17 : Sec := States.OR.Code.T197.«s197.782»
noncomputable abbrev x18 : Sec := States.OR.Code.T197.«s197.783»
noncomputable abbrev x19 : Sec := States.OR.Code.T197.«s197.791»
noncomputable abbrev x20 : Sec := States.OR.Code.T197.«s197.794»
noncomputable abbrev x21 : Sec := States.OR.Code.T197.«s197.796»
noncomputable abbrev x22 : Sec := States.OR.Code.T197.«s197.797»
noncomputable abbrev x23 : Sec := States.OR.Code.T197.«s197.798»
noncomputable abbrev x24 : Sec := States.OR.Code.T197.«s197.805»
noncomputable abbrev x25 : Sec := States.OR.Code.T197.«s197.810»
noncomputable abbrev x26 : Sec := States.OR.Code.T197.«s197.815»
noncomputable abbrev x27 : Sec := States.OR.Code.T197.«s197.820»
noncomputable abbrev x28 : Sec := States.OR.Code.T197.«s197.825»
noncomputable abbrev x29 : Sec := States.OR.Code.T197.«s197.828»
noncomputable abbrev x30 : Sec := States.OR.Code.T197.«s197.829»
noncomputable abbrev x31 : Sec := States.OR.Code.T197.«s197.830»
noncomputable abbrev x32 : Sec := States.OR.Code.T197.«s197.831»
noncomputable abbrev x33 : Sec := States.OR.Code.T197.«s197.832»
noncomputable abbrev x34 : Sec := States.OR.Code.T197.«s197.835»
noncomputable abbrev x35 : Sec := States.OR.Code.T197.«s197.840»
noncomputable abbrev x36 : Sec := States.OR.Code.T197.«s197.843»
noncomputable abbrev x37 : Sec := States.OR.Code.T197.«s197.845»
noncomputable abbrev x38 : Sec := States.OR.Code.T197.«s197.850»
noncomputable abbrev x39 : Sec := States.OR.Code.T197.«s197.855»
noncomputable abbrev x40 : Sec := States.OR.Code.T197.«s197.860»

noncomputable def c_s197_713 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.power, "county or designee", "authorize industrial development in zoned area", [], [], "", "", "zoned industrial January 1, 2004", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.power, "county or designee", "authorize on-site sewer facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [⟨.permission, "county or designee", "consider land for industrial development", [], [], "", "> 3 miles; >= 20,000", "> 3 miles from city >= 20,000", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [⟨.permission, "county or designee", "consider land for industrial development", [], [], "", "< 20,000 pop", "outside UGB of city < 20,000", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 6⟩, [⟨.prohibition, "county or designee", "authorize industrial development under section", [], [], "", "", "within Willamette Valley", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.prohibition, "county or designee", "authorize retail, commercial, or residential development", [], [], "", "", "area zoned industrial", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s197_714 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "county or designee", "give notice to city", [], [], "at least 21 days prior", "10 miles", "within 10 miles of UGB", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "city and county", "negotiate conditions to mitigate concerns", ["city objects to authorization"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s197_716 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x2, "1/a/A", some 2⟩, [⟨.definition, "Economic opportunity analysis", "county analysis identifying major use categories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/B", some 3⟩, [⟨.definition, "Economic opportunity analysis", "county analysis identifying needed sites", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/C", some 4⟩, [⟨.definition, "Economic opportunity analysis", "county analysis estimating types and amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/C/i", some 5⟩, [], false⟩,
    ⟨⟨x2, "1/a/C/ii", some 6⟩, [], false⟩,
    ⟨⟨x2, "1/a/C/iii", some 7⟩, [], false⟩,
    ⟨⟨x2, "1/a/C/iv", some 8⟩, [], false⟩,
    ⟨⟨x2, "1/a/C/v", some 9⟩, [], false⟩,
    ⟨⟨x2, "1/a/C/vi", some 10⟩, [], false⟩,
    ⟨⟨x2, "1/a/C/vii", some 11⟩, [], false⟩,
    ⟨⟨x2, "1/a/C/viii", some 12⟩, [], false⟩,
    ⟨⟨x2, "1/a/D", some 13⟩, [⟨.definition, "Economic opportunity analysis", "county analysis assessing economic potential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/E", some 14⟩, [⟨.definition, "Economic opportunity analysis", "county analysis examining existing firms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/F", some 15⟩, [⟨.definition, "Economic opportunity analysis", "county analysis including vacant land inventory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/F/i", some 16⟩, [], false⟩,
    ⟨⟨x2, "1/a/F/ii", some 17⟩, [], false⟩,
    ⟨⟨x2, "1/a/G", some 18⟩, [⟨.definition, "Economic opportunity analysis", "county analysis identifying additional potential sites", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 19⟩, [⟨.definition, "Industrial use", "industrial employment activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 20⟩, [⟨.definition, "Listed county", "Baker, Gilliam, Grant, Harney, Lake, Malheur, Sherman, Union, Wallowa or Wheeler County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 21⟩, [⟨.definition, "Other employment use", "all nonindustrial employment activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 22⟩, [⟨.definition, "Reasonably be expected to expand or locate in the county", "county possesses appropriate locational factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f/A", some 24⟩, [⟨.definition, "Small scale commercial use", "low-impact retail or office land use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f/B", some 25⟩, [⟨.definition, "Small scale commercial use", "excludes factories, warehouses, terminals, distribution centers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 26⟩, [⟨.power, "listed county", "amend plan and regulations for sites", [], [], "", "<= 10 sites; <= 50 acres", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 27⟩, [], true⟩,
    ⟨⟨x2, "2/b", some 28⟩, [], true⟩,
    ⟨⟨x2, "2/c", some 29⟩, [], true⟩,
    ⟨⟨x2, "3", some 30⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 31⟩, [⟨.prohibition, "county", "designate site on high-value farmland", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 32⟩, [⟨.prohibition, "county", "designate site without complying with 197.714", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 33⟩, [], true⟩,
    ⟨⟨x2, "3/c/A", some 34⟩, [⟨.duty, "county", "notify State Forester in writing", ["site on forest use lands"], [], ">= 21 days before designating", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c/B", some 35⟩, [⟨.duty, "county", "cooperate with State Forester on fire protection", ["site on forest use lands"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c/B/i", some 36⟩, [], false⟩,
    ⟨⟨x2, "3/c/B/ii", some 37⟩, [], false⟩,
    ⟨⟨x2, "3/c/B/iii", some 38⟩, [], false⟩,
    ⟨⟨x2, "4", some 39⟩, [⟨.prohibition, "county", "amend plan or regulations conflicting with rule", [], [], "", "", "Oregon Sage-Grouse Action Plan", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39]⟩

noncomputable def c_s197_717 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "state agencies", "provide technical assistance in planning land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "state agencies", "provide technical assistance in public facility plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "state agencies", "provide technical assistance in streamlining permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.duty, "Oregon Business Development Department", "provide local government trend information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.power, "Land Conservation and Development Commission", "develop model ordinances for permit streamlining", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 6⟩, [⟨.duty, "DLCD and OBDD", "establish joint program assisting rural communities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DLCD and OBDD", "give priority to high unemployment communities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s197_719 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "abandoned or diminished mill site", "wood products manufacturing facility meeting criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.power, "governing body of county", "amend plan to zone mill industrial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.power, "governing body of county", "amend plan for any industrial level", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 6⟩, [], true⟩,
    ⟨⟨x4, "4/a", some 7⟩, [⟨.power, "governing body or designee", "approve sewer extension to industrial land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 8⟩, [⟨.power, "governing body or designee", "approve sewer extension to rezoned mill", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/c", some 9⟩, [⟨.power, "governing body or designee", "approve on-site sewer facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 11⟩, [⟨.prohibition, "local government", "authorize intermediate sewer facility connection", [], ["as provided under goal or 197.732"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/b", some 12⟩, [⟨.duty, "county or designee", "limit approved sewer facilities to needs", [], ["as provided under goal or 197.732"], "", "", "", [], ""⟩,
        ⟨.prohibition, "county or designee", "use sewer to justify goal exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a", some 14⟩, [⟨.duty, "county or designee", "determine boundary of mill site", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rezoned mill site boundary", "includes only improved wood processing areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 15⟩, [⟨.power, "governing body or designee", "approve permit only for industrial development", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "governing body or designee", "approve permit for retail, commercial, or residential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 16⟩, [⟨.prohibition, "governing body or designee", "rezone land for nonresource use", [], ["as provided under goal or 197.732"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 14, some 15, some 16]⟩

noncomputable def c_s197_722 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "Industrial use", "goods or services income-generating employment activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.definition, "Regionally significant industrial area", "planned and zoned industrial area meeting criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x5, "2/d", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s197_723 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Economic Recovery Review Council", "designate 5 to 15 industrial areas", [], [], "within three years after June 28, 2011", "5 to 15 areas", "", [], ""⟩,
        ⟨.duty, "Economic Recovery Review Council", "base designation on criteria and job creation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "local government", "nominate industrial area for council designation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "area with certified ready sites", "eligible for designation by council", ["is regionally significant industrial area"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 4⟩, [⟨.prohibition, "local government", "prevent industrial uses within area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 5⟩, [⟨.prohibition, "local government", "allow conflicting new nonindustrial uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 6⟩, [⟨.prohibition, "local government", "decrease land planned or zoned industrial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d", some 7⟩, [⟨.power, "local government", "restrict industrial uses", ["mitigates effect under A and B"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d/A", some 8⟩, [⟨.procedure, "local government", "maintain or increase industrial employment potential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d/B", some 9⟩, [⟨.procedure, "local government", "maintain important site characteristics and functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 10⟩, [⟨.exemption, "local comprehensive plan or regulation", "subsection 4 does not apply", ["necessary under 5/a or 5/b"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/a", some 11⟩, [], true⟩,
    ⟨⟨x6, "5/b", some 12⟩, [], true⟩,
    ⟨⟨x6, "6", some 13⟩, [⟨.duty, "council", "remove designation", ["under 50 percent developed in 10 years"], ["majority of landowners request continuation"], "", "50 percent; 10 years", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 14⟩, [⟨.effect, "industrial use in area", "eligible for expedited land use permit", ["no change to plan or regulations required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 15⟩, [⟨.power, "OITA and OTC", "consider designation in prioritizing infrastructure funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "9", some 16⟩, [⟨.exemption, "land in Willamette River Greenway boundary", "ORS 197.722 to 197.728 do not apply", [], [], "", "", "between river mile 1 and 11", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s197_724 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "applicant for industrial use", "request expedited industrial land use review", ["criteria in 1/a to 1/c met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x7, "2", some 4⟩, [⟨.duty, "local government", "review applications applying expedited division procedures", ["applicant request complies with subsection 1"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s197_728 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "LCDC", "administer regionally significant industrial areas", [], [], "", "", "", [], ""⟩,
        ⟨.power, "LCDC", "adopt rules to implement ORS 197.722-197.728", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s197_729 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "community microgrid", "microgrid in local designated microgrid zone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "consumer-owned utility", "meaning given in ORS 757.600", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "electric company", "meaning given in ORS 757.600", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "governing body", "meaning given in ORS 757.600", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.definition, "microgrid", "group of interconnected loads and distributed resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 5⟩, [⟨.power, "local government", "adopt regulations corresponding to microgrid zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 6⟩, [⟨.power, "local government", "designate area as microgrid zone", ["approved under A or B"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b/A", some 7⟩, [⟨.procedure, "Public Utility Commission", "approve designation in electric company territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b/B", some 8⟩, [⟨.procedure, "governing body of consumer-owned utility", "approve designation in consumer-owned utility territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 9⟩, [⟨.power, "local government", "enter IGA designating microgrid zone", ["approved under A or B"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c/A", some 10⟩, [⟨.procedure, "Public Utility Commission", "approve designation in electric company territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c/B", some 11⟩, [⟨.procedure, "governing body of consumer-owned utility", "approve designation in consumer-owned utility territory", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s197_732 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.definition, "compatible", "not meaning no interference or adverse impacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.definition, "exception", "plan provision complying with A, B, C", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x10, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x10, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x10, "2", some 6⟩, [⟨.power, "local government", "adopt exception to a goal", ["condition 2/a, 2/b, or 2/c met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 7⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 8⟩, [], true⟩,
    ⟨⟨x10, "2/c", some 9⟩, [], true⟩,
    ⟨⟨x10, "2/c/A", some 10⟩, [⟨.procedure, "local government", "demonstrate reasons justifying why goal inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c/B", some 11⟩, [⟨.procedure, "local government", "demonstrate non-exception areas cannot accommodate use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c/C", some 12⟩, [⟨.procedure, "local government", "demonstrate consequences not significantly more adverse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c/D", some 13⟩, [⟨.procedure, "local government", "demonstrate proposed uses compatible with adjacent uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 14⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 15⟩, [⟨.power, "commission", "adopt rules allowing exception for authorized use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 16⟩, [⟨.power, "commission", "adopt rules on reasons justifying exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 17⟩, [⟨.power, "commission", "adopt rules on which uses impracticable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 18⟩, [⟨.duty, "local government", "set forth findings of fact and reasons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 19⟩, [⟨.duty, "local government", "note exception and summarize issues in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 20⟩, [], true⟩,
    ⟨⟨x10, "6/a", some 21⟩, [⟨.duty, "LUBA or commission", "be bound by findings supported by evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6/b", some 22⟩, [⟨.power, "LUBA or commission", "determine whether findings and reasons meet standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6/c", some 23⟩, [⟨.duty, "LUBA or commission", "adopt clear statement of reasons for determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 24⟩, [⟨.power, "commission", "establish standards for needed housing exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 25⟩, [⟨.effect, "exception acknowledged on or before August 9, 1983", "continues valid and not subject to section", [], [], "on or before August 9, 1983", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s197_734 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "LCDC", "adopt or amend rules on goal criteria", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "LCDC", "allow rezoning developed land without new exception", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "LCDC", "allow rezoning for 5-year operating industrial use", [], [], "", "5 years", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "LCDC", "provide rules require conditions in 2/a-2/d", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x11, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x11, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x11, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x11, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x11, "2/d", some 7⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s197_736 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "LCDC", "amend goals and adopt rules and guidelines", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s197_761 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "local government", "allow at least one dwelling per lot", [], ["determinations in 1, 2, 3, or 4 apply"], "", "1 dwelling unit", "cities over 25,000 population", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "3", some 2⟩, [], true⟩,
    ⟨⟨x13, "4", some 3⟩, [], true⟩,
    ⟨⟨x13, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x13, "4/b", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s197_768 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "special district", "meaning given in ORS 197.505", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.power, "local government or special district", "adopt public facilities strategy", ["acknowledged or approved", "meets requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a/A/i", some 4⟩, [], true⟩,
    ⟨⟨x14, "2/a/A/ii", some 5⟩, [], true⟩,
    ⟨⟨x14, "2/a/B", some 6⟩, [], true⟩,
    ⟨⟨x14, "2/b", some 7⟩, [⟨.effect, "special district", "considered local government under specified statutes", ["seeks to implement public facilities strategy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 8⟩, [⟨.power, "local government or special district", "adopt public facilities strategy", ["conditions 3/a, 3/b, and 3/c met"], [], "notice 45 days before hearing", "45 days", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 9⟩, [], true⟩,
    ⟨⟨x14, "3/b", some 10⟩, [], true⟩,
    ⟨⟨x14, "3/c", some 11⟩, [], true⟩,
    ⟨⟨x14, "4", some 12⟩, [⟨.duty, "local government or special district", "make findings demonstrating 4/a, 4/b, and 4/c", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 13⟩, [], true⟩,
    ⟨⟨x14, "4/b", some 14⟩, [], true⟩,
    ⟨⟨x14, "4/c", some 15⟩, [], true⟩,
    ⟨⟨x14, "5", some 16⟩, [⟨.duty, "local government or special district", "include detailed description of control actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 17⟩, [⟨.effect, "public facilities strategy", "effective for maximum 24 months", [], ["extended under subsection 7"], "", "24 months", "", [], ""⟩,
        ⟨.power, "local government or special district", "extend strategy upon hearing and findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/a", some 18⟩, [], true⟩,
    ⟨⟨x14, "6/b", some 19⟩, [], true⟩,
    ⟨⟨x14, "6/c", some 20⟩, [], true⟩,
    ⟨⟨x14, "7/a", some 22⟩, [⟨.duty, "local government or special district", "give department 14 days notice before hearing", [], [], "at least 14 days before hearing", "14 days", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b", some 23⟩, [⟨.prohibition, "local government or special district", "extend strategy over 1 year or 3 times", [], [], "", "1 year max; 3 times max", "", [], ""⟩], true⟩],
    [some 0, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 22, some 23]⟩

noncomputable def c_s197_770 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "firearms training facility", "continue operating until no longer so used", ["in existence on September 9, 1995"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.definition, "firearms training facility", "facility providing training courses and certifications", ["qualifies under 2/a, 2/b, or 2/c"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s197_772 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "local government", "allow owner refuse historic property designation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "owner refusal", "removes property from historic designation consideration", [], ["nomination to National Register"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.prohibition, "local government", "issue demolition or modification permit", [], [], "during 120 days following owner refusal", "120 days", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "local government", "allow owner remove imposed historic designation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.prohibition, "local government", "restrict portable cooling device in residential tenancy", [], ["restriction qualifies under 4/a or 4/b"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x16, "4/b", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s197_782 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.definition, "emergency shelter", "building providing temporary shelter for unhoused", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], false⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.permission, "emergency shelter building", "resume use after interruption of two years", [], [], "", "2 years or less", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.prohibition, "emergency shelter building", "be used for non-shelter purpose", [], ["permit under current land use laws"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.effect, "emergency shelter approval", "void unless shelter operates within two years", [], [], "", "2 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s197_783 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "local government", "approve application for emergency shelter", ["qualifies under 1/a through 1/f"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x18, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x18, "2", some 7⟩, [⟨.duty, "emergency shelter operator", "be entity listed under 2/a, 2/b, or 2/c", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x18, "2/b", some 9⟩, [], true⟩,
    ⟨⟨x18, "2/b/A", some 10⟩, [], true⟩,
    ⟨⟨x18, "2/b/B", some 11⟩, [], true⟩,
    ⟨⟨x18, "2/b/C", some 12⟩, [], true⟩,
    ⟨⟨x18, "2/c", some 13⟩, [], true⟩,
    ⟨⟨x18, "3", some 14⟩, [], false⟩,
    ⟨⟨x18, "3/a", some 15⟩, [⟨.power, "emergency shelter", "provide on-site services at no cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a/A", some 16⟩, [], true⟩,
    ⟨⟨x18, "3/a/B", some 17⟩, [], true⟩,
    ⟨⟨x18, "3/a/C", some 18⟩, [], true⟩,
    ⟨⟨x18, "3/a/D", some 19⟩, [], true⟩,
    ⟨⟨x18, "3/a/E", some 20⟩, [], true⟩,
    ⟨⟨x18, "3/a/F", some 21⟩, [], true⟩,
    ⟨⟨x18, "3/a/G", some 22⟩, [], true⟩,
    ⟨⟨x18, "3/b", some 23⟩, [⟨.permission, "emergency shelter", "include youth, warming, day, or violence shelters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 24⟩, [⟨.power, "emergency shelter", "provide transition services; charge max $300 fee", [], [], "", "up to $300 per month", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/a", some 26⟩, [⟨.power, "local government", "approve or deny emergency shelter without hearing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "approval or denial", "not land use decision; review under ORS 34", [], [], "", "", "ORS 34.010 to 34.100", [], ""⟩], true⟩,
    ⟨⟨x18, "5/b", some 27⟩, [], true⟩,
    ⟨⟨x18, "5/b/A", some 28⟩, [⟨.duty, "reviewing court", "award attorney fees to prevailing local government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/b/B", some 29⟩, [⟨.duty, "reviewing court", "award attorney fees to prevailing applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 30⟩, [⟨.exemption, "emergency shelter application", "not subject to approval under this section", ["homeless population under 0.18 percent"], [], "", "0.18 percent", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s197_791 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.definition, "Local government", "city or county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.definition, "Surplus real property", "unneeded government real property held by deed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.duty, "Department", "develop and implement electronic inventory system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 4⟩, [⟨.effect, "electronic system", "allows entities to upload inventories by template", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 5⟩, [⟨.effect, "electronic system", "allows general public to search and view", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 7⟩, [⟨.duty, "each local government", "submit surplus real property inventory to department", [], [], "by January 1 even-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a/A", some 8⟩, [], true⟩,
    ⟨⟨x19, "3/a/B", some 9⟩, [], true⟩,
    ⟨⟨x19, "3/b", some 10⟩, [⟨.permission, "mass transit or transportation district", "submit surplus real property inventory to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 11⟩, [⟨.exemption, "department", "no duty to verify accuracy before publishing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 12⟩, [⟨.duty, "department", "report inventory information to legislative housing committees", [], [], "by February 1 even-numbered years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s197_794 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "railroad company", "meaning given in ORS 824.200", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "applicant", "indicate railroad crossing provides only land access", ["crossing provides only access"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "decision maker", "notify Department of Transportation and railroad company", ["receiving information under subsection (2)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s197_796 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.permission, "applicant", "accept condition and file challenge", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "applicant's acceptance of condition", "does not waive right to challenge", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "acceptance of condition", "includes paying fee, performing, or ensuring compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.procedure, "action for damages", "filed in county circuit court", [], [], "within 180 days of decision", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [⟨.prohibition, "court or board", "dismiss challenge for lack of variance request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "comply with ORS 197.797(1) and exhaust remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [⟨.duty, "local government", "state to applicant failure to specify precludes damages", [], [], "commencement of initial public hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 5⟩, [⟨.exemption, "applicant", "need not raise issue unless condition specified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 6⟩, [⟨.duty, "local government", "demonstrate compliance with takings clause requirements", ["condition subject to Fifth Amendment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 7⟩, [⟨.duty, "circuit court", "award costs and attorney fees to prevailing", [], [], "", "", "proceeding under this section", [], ""⟩,
        ⟨.duty, "Land Use Board of Appeals", "award costs and attorney fees to prevailing", [], [], "", "", "proceeding under this section", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 8⟩, [⟨.effect, "this section", "applies to appeals and damages claims", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s197_797 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "local entities", "govern hearings by procedures and incorporate them", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "party", "raise appeal issue by close of record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party", "accompany issue with sufficient statements or evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x22, "2/a/A", some 3⟩, [⟨.duty, "local government", "provide hearing notice to owners within 100 feet", ["property wholly or partly within UGB"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/B", some 4⟩, [⟨.duty, "local government", "provide notice to owners within 250 feet", ["outside UGB, not farm or forest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/C", some 5⟩, [⟨.duty, "local government", "provide notice to owners within 500 feet", ["property within farm or forest zone"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 6⟩, [⟨.duty, "local government", "provide notice to recognized neighborhood organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 7⟩, [⟨.duty, "local government", "provide notice to DLCD at applicant's discretion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 8⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 9⟩, [⟨.duty, "jurisdiction", "explain application nature and proposed uses in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 10⟩, [⟨.duty, "jurisdiction", "list applicable criteria in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 11⟩, [⟨.duty, "jurisdiction", "set forth address or geographical reference in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/d", some 12⟩, [⟨.duty, "jurisdiction", "state hearing date, time, and location in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/e", some 13⟩, [⟨.duty, "jurisdiction", "state in notice that failure precludes appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/f", some 14⟩, [], true⟩,
    ⟨⟨x22, "3/f/A", some 15⟩, [⟨.duty, "jurisdiction", "mail notice at least 20 days prior", [], [], "before evidentiary hearing", "20 days", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/f/B", some 16⟩, [⟨.duty, "jurisdiction", "mail notice at least 10 days prior", [], [], "before first evidentiary hearing", "10 days", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/g", some 17⟩, [⟨.duty, "jurisdiction", "include contact representative name and phone in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/h", some 18⟩, [⟨.duty, "jurisdiction", "state application and documents available for inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/i", some 19⟩, [⟨.duty, "jurisdiction", "state staff report available seven days prior", [], [], "at least seven days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/j", some 20⟩, [⟨.duty, "jurisdiction", "include explanation of testimony and hearing procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/a", some 22⟩, [⟨.duty, "applicant", "submit relied documents to local government", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local government", "make applicant's documents available to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/b", some 23⟩, [⟨.duty, "local government", "make staff report available seven days prior", [], [], "at least seven days prior", "", "", [], ""⟩,
        ⟨.power, "local government", "allow continuance or leave record open", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "applicant's continuance request", "extends time limitations of applicable statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 24⟩, [], true⟩,
    ⟨⟨x22, "5/a", some 25⟩, [⟨.duty, "local government", "list substantive criteria at hearing commencement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/b", some 26⟩, [⟨.duty, "local government", "state testimony must direct toward applicable criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/c", some 27⟩, [⟨.duty, "local government", "state failure to raise issue precludes appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/a", some 29⟩, [⟨.permission, "hearing participant", "request opportunity to present additional evidence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local hearings authority", "grant participant request by continuance or open record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/b", some 30⟩, [⟨.procedure, "hearings authority", "continue hearing to certain date at least seven days", [], [], "", "7 days", "", [], ""⟩,
        ⟨.right, "persons", "present and rebut new evidence at continued hearing", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "any person", "request record stay open seven days for response", ["new written evidence submitted"], [], "", "7 days", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/c", some 31⟩, [⟨.procedure, "hearings authority", "leave record open for at least seven days", [], [], "", "7 days", "", [], ""⟩,
        ⟨.permission, "participant", "file written request to respond to new evidence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "hearings authority", "reopen record upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/d", some 32⟩, [⟨.effect, "continuance or extension", "subject to statutory time limits", [], ["requested or agreed by applicant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/e", some 33⟩, [⟨.duty, "local government", "allow applicant seven days for final written arguments", [], ["waived by applicant"], "after record closed to others", "7 days", "", [], ""⟩,
        ⟨.effect, "applicant final submittal", "part of record, no new evidence, exempt limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 34⟩, [⟨.right, "any person", "raise new issues relating to admitted new evidence", ["record reopened to admit new evidence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "8", some 35⟩, [⟨.effect, "failure to receive notice", "does not invalidate proceedings if affidavit proves notice", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "local government", "give notice by additional means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "9", some 36⟩, [], false⟩,
    ⟨⟨x22, "9/a", some 37⟩, [⟨.definition, "Argument", "assertions and analysis on legal standards or policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "9/b", some 38⟩, [⟨.definition, "Evidence", "facts, data, or information demonstrating compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 27, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38]⟩

noncomputable def c_s197_798 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "transportation facility", "physical facility moving or assisting people or goods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "Land Conservation and Development Commission", "adopt rules allowing city or county transportation proposals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.permission, "city or county", "use highway mobility targets for proposing improvements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s197_805 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.purpose, "Legislative Assembly", "reach timely final land use decisions soundly", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s197_810 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "creates Land Use Board of Appeals", [], [], "", "up to 3 positions", "", [], ""⟩,
        ⟨.power, "Governor", "appoint board members subject to Senate confirmation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board members", "choose board chairperson", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "board members", "serve terms of four years; eligible for reappointment", [], [], "", "4 years", "", [], ""⟩,
        ⟨.power, "Governor", "fix board members' salaries", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.prohibition, "Governor", "reduce board member salary during service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "Governor", "remove board member for cause", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "provide member charges copy and hearing", [], [], "not less than 10 days", "", "", [], ""⟩,
        ⟨.procedure, "Governor", "conduct removal hearing as contested case", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "removal decision", "subject to judicial review under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "board members", "be licensees in good standing of State Bar", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s197_815 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.effect, "principal office of LUBA", "located in state capital", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Land Use Board of Appeals", "hold hearings in any county or city", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county or city governing body", "provide board suitable rooms for hearings", ["requested by board"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.permission, "Land Use Board of Appeals", "hold hearings by telephone", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s197_820 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Land Use Board of Appeals", "conduct review proceedings upon filed petitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.permission, "members of board", "sit together or separately per chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "board chairperson", "apportion board business among members", [], [], "", "", "", [], ""⟩,
        ⟨.power, "each board member", "hear and issue orders on petitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [], true⟩,
    ⟨⟨x27, "4/a", some 4⟩, [⟨.duty, "Land Use Board of Appeals", "adopt rules governing review proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 5⟩, [⟨.duty, "Land Use Board of Appeals", "adopt rules governing matter transfers from Director", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s197_825 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "Land Use Board of Appeals", "exclusive jurisdiction over land use decision reviews", [], ["ORS 197.320 and subsections (2) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.effect, "board jurisdiction", "limited to cases where petitioner exhausted remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.effect, "board jurisdiction", "subject to ORS 197.850 Court of Appeals review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x28, "2/c/A", some 5⟩, [⟨.effect, "board jurisdiction", "excludes local decisions submitted for department acknowledgment", [], ["Director transfers matter to board"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c/B", some 6⟩, [⟨.effect, "board jurisdiction", "excludes local decisions subject to department review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/d", some 7⟩, [⟨.effect, "board jurisdiction", "excludes state agency decisions reviewed by Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/e", some 8⟩, [⟨.effect, "board jurisdiction", "excludes rules, programs, and activities under ORS 527", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/f", some 9⟩, [⟨.effect, "board jurisdiction", "subject to ORS 196.115 for Gorge Commission review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 10⟩, [], true⟩,
    ⟨⟨x28, "3/a", some 11⟩, [⟨.effect, "circuit courts", "retain jurisdiction for declaratory, injunctive, or mandatory relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/b", some 12⟩, [⟨.effect, "circuit courts", "retain jurisdiction to enforce board orders", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s197_828 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "Land Use Board of Appeals", "reverse, remand, or affirm limited land use decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.duty, "Land Use Board of Appeals", "reverse or remand decision lacking substantial evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.duty, "Land Use Board of Appeals", "reverse or remand decision violating land use regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x29, "2/c/A", some 5⟩, [⟨.duty, "Land Use Board of Appeals", "reverse or remand decision outside decision maker's authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c/B", some 6⟩, [⟨.duty, "Land Use Board of Appeals", "reverse or remand decision that is unconstitutional", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/d", some 7⟩, [⟨.duty, "Land Use Board of Appeals", "reverse or remand decision with prejudicial procedural error", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s197_829 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "Land Use Board of Appeals", "affirm local government interpretation of plan or regulations", [], ["interpretation meets disqualifying criteria"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.effect, "local government interpretation", "not affirmed if inconsistent with express language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.effect, "local government interpretation", "not affirmed if inconsistent with purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.effect, "local government interpretation", "not affirmed if inconsistent with underlying policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [⟨.effect, "local government interpretation", "not affirmed if contrary to state statute, goal, rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 5⟩, [⟨.power, "Land Use Board of Appeals", "determine correctness if local interpretation absent or inadequate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s197_830 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.procedure, "petitioner", "file notice of intent to appeal", [], [], "", "", "Land Use Board of Appeals", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.right, "person", "petition board for review of decision", [], ["ORS 197.620"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.right, "person", "petition board for review of decision", [], ["ORS 197.620"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 5⟩, [⟨.right, "adversely affected person", "appeal decision to board", [], [], "within 21 days of actual notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 6⟩, [⟨.right, "adversely affected person", "appeal decision to board", [], [], "within 21 days of constructive knowledge", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 7⟩, [], true⟩,
    ⟨⟨x31, "4/a", some 8⟩, [⟨.right, "person not provided notice", "appeal decision to board", [], [], "within 21 days of actual notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/b", some 9⟩, [⟨.right, "adversely affected person not entitled notice", "appeal decision to board", [], [], "within 21 days after appeal period", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/c", some 10⟩, [⟨.right, "person receiving deficient notice", "appeal decision to board", [], [], "within 21 days of actual notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/d", some 11⟩, [⟨.prohibition, "person receiving notice", "appeal decision to board", [], ["paragraph (c) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 12⟩, [], true⟩,
    ⟨⟨x31, "5/a", some 13⟩, [⟨.right, "adversely affected person", "appeal decision to board", [], [], "within 21 days of actual notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5/b", some 14⟩, [⟨.right, "adversely affected person", "appeal decision to board", [], [], "within 21 days of constructive knowledge", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6", some 15⟩, [], true⟩,
    ⟨⟨x31, "6/a", some 16⟩, [⟨.procedure, "appeal periods", "not exceed three years after decision", [], ["paragraph (b) of this subsection"], "", "3 years", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6/b", some 17⟩, [⟨.procedure, "appeal periods", "not exceed 10 years after decision", ["hearing or administrative notice omitted"], [], "", "10 years", "", [], ""⟩], true⟩,
    ⟨⟨x31, "7/a", some 19⟩, [⟨.right, "qualifying person", "intervene by filing motion and fee", [], [], "within 21 days after appeal notice", "$200", "", [], ""⟩], true⟩,
    ⟨⟨x31, "7/b", some 20⟩, [], true⟩,
    ⟨⟨x31, "7/b/A", some 21⟩, [⟨.definition, "intervenor", "applicant initiating action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "7/b/B", some 22⟩, [⟨.definition, "intervenor", "person appearing before local entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "7/c", some 23⟩, [⟨.effect, "untimeliness or nonpayment of fee", "results in denial of intervention motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "8", some 24⟩, [⟨.power, "non-party state agency", "file brief as if party", [], [], "due on respondent's brief deadline", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x31, "9", some 25⟩, [⟨.procedure, "petitioner", "file notice of intent to appeal", [], [], "within 21 days after finality", "$350", "", [], ""⟩,
        ⟨.procedure, "petitioner", "file notice of plan amendment appeal", [], [], "within 21 days after notice mailed", "", "", [], ""⟩,
        ⟨.effect, "omitted statement of notice details", "does not render notice defective", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "serve notice on entity and applicant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "serve and file notice per rules", [], [], "", "$350", "", [], ""⟩], true⟩,
    ⟨⟨x31, "10/a", some 27⟩, [⟨.duty, "local entity or state agency", "transmit record to board", [], [], "within 21 days after notice service", "", "", [], ""⟩,
        ⟨.power, "parties", "shorten record by stipulation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "require or permit corrections to record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "order on record objection motion", [], [], "within 60 days of motion", "", "", [], ""⟩,
        ⟨.power, "board", "establish new deadline for petition", ["petitioner's objection to record denied"], [], "at least 14 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "10/b", some 28⟩, [⟨.duty, "board", "notify petitioner and respondent of mediation", [], [], "within 10 days of notice service", "", "", [], ""⟩,
        ⟨.duty, "board", "notify intervenor of mediation option", [], [], "within 7 days of motion", "", "", [], ""⟩,
        ⟨.duty, "board", "accompany notice with statement on mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "11", some 29⟩, [⟨.duty, "petitioner", "file petition and brief with board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "12", some 30⟩, [⟨.duty, "petitioner", "include copy of decision in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "12/a", some 31⟩, [⟨.duty, "petitioner", "state facts establishing standing in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "12/b", some 32⟩, [⟨.duty, "petitioner", "state date of decision in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "12/c", some 33⟩, [⟨.duty, "petitioner", "state issues for review in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "13/a", some 35⟩, [⟨.power, "board", "adopt rules establishing deadlines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "13/b", some 36⟩, [⟨.power, "local government or state agency", "withdraw decision for reconsideration", [], [], "after notice; prior to record", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "13/b/A", some 37⟩, [], true⟩,
    ⟨⟨x31, "13/b/B", some 38⟩, [], true⟩,
    ⟨⟨x31, "13/b/B/i", some 39⟩, [], false⟩,
    ⟨⟨x31, "13/b/B/ii", some 40⟩, [⟨.power, "local government or state agency", "withdraw decision for reconsideration", [], [], "prior to respondent's brief filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "13/c", some 41⟩, [⟨.duty, "withdrawing entity", "affirm, modify or reverse decision", [], [], "within time allowed by board", "", "", [], ""⟩,
        ⟨.right, "petitioner", "refile notice of intent", ["dissatisfied with reconsidered action"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "petitioner", "amended notice of intent not required", ["order affirmed or minor changes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "14", some 42⟩, [⟨.duty, "board", "issue final order", [], [], "within 77 days of record transmittal", "77 days", "", [], ""⟩,
        ⟨.right, "applicant", "apply for writ of mandamus", ["final order not issued in 77 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "15", some 43⟩, [], true⟩,
    ⟨⟨x31, "15/a", some 44⟩, [⟨.power, "board", "award costs to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "15/b", some 45⟩, [⟨.duty, "board", "award attorney fees and expenses", ["position or motion lacked probable cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "15/c", some 46⟩, [⟨.duty, "board", "award costs and attorney fees", [], [], "", "", "ORS 197.843", [], ""⟩], true⟩,
    ⟨⟨x31, "16", some 47⟩, [⟨.effect, "orders under this section", "enforceable in judicial proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "17/a", some 49⟩, [⟨.duty, "board", "provide for publication of orders", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "publications of board", "constitute official reports of board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "17/b", some 50⟩, [⟨.appropriation, "board", "pay sales moneys to Publications Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "18", some 51⟩, [⟨.duty, "board", "pay collected fees to State Treasurer", [], ["sums collected for board opinions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "19", some 52⟩, [], true⟩,
    ⟨⟨x31, "19/a", some 53⟩, [⟨.duty, "board", "track and report review stats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "19/b", some 56⟩, [⟨.duty, "board", "track and report petitioner stats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "19/c", some 57⟩, [⟨.duty, "board", "track and report respondent stats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "19/d", some 58⟩, [⟨.duty, "board", "track and report discretionary attorney fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 49, some 50, some 51, some 52, some 53, some 56, some 57, some 58]⟩

noncomputable def c_s197_831 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "local government", "demonstrate standards capable only clear objective", [], [], "", "", "housing ordinance proceeding", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s197_832 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.establishment, "General Fund", "Board Publications Account established", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "General Fund", "moneys continuously appropriated to board", [], [], "", "", "Board Publications Account", [], ""⟩,
        ⟨.duty, "member of board", "approve disbursements from account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s197_835 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1/a", some 1⟩, [⟨.duty, "Land Use Board of Appeals", "review decision and prepare final order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.power, "board", "affirm decision in part", ["severability clause demonstrated"], [], "", "", "", [], ""⟩,
        ⟨.definition, "reasonably severable", "remaining parts complete and capable execution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "affirmed parts of severed decision", "continue in effect and considered acknowledged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/c", some 3⟩, [⟨.power, "board", "adopt rules defining reversal versus remand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a", some 5⟩, [⟨.procedure, "board", "confine review of decision to record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 6⟩, [⟨.power, "board", "take evidence on unrecorded irregularities", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "board", "bound by entity findings with evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 7⟩, [⟨.power, "board", "review only issues raised below", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 8⟩, [], true⟩,
    ⟨⟨x34, "4/a", some 9⟩, [⟨.right, "petitioner", "raise new issues on omitted criteria", [], ["issue could have been raised"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/b", some 10⟩, [⟨.right, "petitioner", "raise new issues on divergent decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 11⟩, [⟨.duty, "board", "reverse or remand unacknowledged decision", ["decision does not comply with goals"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "reverse or remand acknowledged decision", ["noncompliant with goals under LCDC order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 12⟩, [⟨.duty, "board", "reverse or remand plan amendment", ["amendment noncompliant with goals"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "7", some 13⟩, [], true⟩,
    ⟨⟨x34, "7/a", some 14⟩, [⟨.duty, "board", "reverse or remand land use regulation", ["regulation noncompliant with plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "7/b", some 15⟩, [⟨.duty, "board", "reverse or remand land use regulation", ["no basis and noncompliant with goals"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "8", some 16⟩, [⟨.duty, "board", "reverse or remand decision", ["noncompliant with plan or regulations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9", some 17⟩, [], true⟩,
    ⟨⟨x34, "9/a", some 18⟩, [], true⟩,
    ⟨⟨x34, "9/a/A", some 19⟩, [⟨.duty, "board", "reverse or remand land use decision", ["entity exceeded jurisdiction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9/a/B", some 20⟩, [⟨.duty, "board", "reverse or remand land use decision", ["procedural failure prejudiced substantial rights"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9/a/C", some 21⟩, [⟨.duty, "board", "reverse or remand land use decision", ["decision not supported by substantial evidence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9/a/D", some 22⟩, [⟨.duty, "board", "reverse or remand land use decision", ["entity improperly construed applicable law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9/a/E", some 23⟩, [⟨.duty, "board", "reverse or remand land use decision", ["entity made unconstitutional decision"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9/b", some 24⟩, [⟨.duty, "board", "reverse or remand land use decision", ["state agency decision violated goals"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "10/a", some 26⟩, [], true⟩,
    ⟨⟨x34, "10/a/A", some 27⟩, [⟨.duty, "board", "reverse denial and order approval", ["decision outside allowed discretion range"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "10/a/B", some 28⟩, [⟨.duty, "board", "reverse denial and order approval", ["action purpose to avoid statutory requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "10/b", some 29⟩, [⟨.duty, "board", "award attorney fees to applicant", ["decision reversed under subsection (10)(a)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "11/a", some 31⟩, [⟨.duty, "board", "decide all issues presented", ["record sufficient", "consistent with time requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "11/b", some 32⟩, [⟨.duty, "board", "affirm supported part and remand remainder", ["findings defective but record supports decision"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "12", some 33⟩, [⟨.power, "board", "reverse or remand for ex parte", ["decision-maker failed to comply with statutes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "13", some 34⟩, [⟨.exemption, "hearings officer", "subsection (12) does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "14", some 35⟩, [⟨.duty, "board", "reverse or remand decision", ["decision violates commission order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "15", some 36⟩, [⟨.effect, "requirements of (12) and (13)", "apply to quasi-judicial limited land use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "16", some 37⟩, [⟨.power, "board", "decide cases by memorandum decisions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "prepare full opinions only when proper", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 31, some 32, some 33, some 34, some 35, some 36, some 37]⟩

noncomputable def c_s197_840 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.procedure, "board", "exclude delay from 77-day period", ["consideration deferred pending acknowledgment"], [], "", "up to 120 days", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x35, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x35, "1/b", some 4⟩, [⟨.procedure, "board", "exclude delay from 77-day period", ["delay resulting from procedural motion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 5⟩, [⟨.procedure, "board", "exclude delay from 77-day period", ["delay resulting from stay request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/d", some 6⟩, [⟨.procedure, "board", "exclude delay from 77-day period", ["continuance serves ends of justice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 7⟩, [⟨.procedure, "board", "exclude continuance delay from 77-day period", ["reasons set forth in record"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/a", some 8⟩, [⟨.duty, "board", "consider if denial causes injustice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 9⟩, [⟨.duty, "board", "consider case complexity and novelty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 10⟩, [⟨.prohibition, "board", "grant continuance for calendar or diligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 11⟩, [⟨.power, "board", "defer consideration of land use decision", [], [], "until commission disposes of acknowledgment", "", "", [], ""⟩,
        ⟨.power, "board", "grant stay under ORS 197.845", ["consideration deferred under this subsection"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s197_843 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.duty, "Land Use Board of Appeals", "award attorney fees to applicant", ["application solely affordable housing", "reversed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.duty, "Land Use Board of Appeals", "award attorney fees to applicant", ["application solely housing", "approved and affirmed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.duty, "Land Use Board of Appeals", "award attorney fees to local government", ["approved housing decision affirmed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 4⟩, [⟨.effect, "attorney fees under (1)(b) and (c)", "apply only within urban growth boundaries", [], ["affordable housing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 5⟩, [⟨.duty, "awarded party", "repay fees and interest", ["property developed for other use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 6⟩, [], true⟩,
    ⟨⟨x36, "4/a", some 7⟩, [⟨.definition, "affordable housing", "housing under 197A.445 or 456.766", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/b", some 8⟩, [⟨.definition, "attorney fees", "prelitigation legal expenses and application processing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s197_845 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.power, "board", "grant stay of land use decision", ["petitioner applies", "criteria met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.procedure, "petitioner", "demonstrate colorable claim of error", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.procedure, "petitioner", "demonstrate irreparable injury without stay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 3⟩, [⟨.duty, "board", "require $5,000 undertaking plus filing fee", ["stay of development approval granted"], [], "", "$5,000", "", [], ""⟩,
        ⟨.power, "board", "impose other reasonable conditions on stay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 4⟩, [⟨.duty, "board", "award reasonable attorney fees and actual damages", ["affirms stayed quasi-judicial decision", "stay granted"], [], "", "up to undertaking amount", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 7⟩, [⟨.duty, "board", "limit stay effect to geographic area/provisions", ["stay of legislative land use decision"], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "impose reasonable conditions on legislative stay", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7]⟩

noncomputable def c_s197_850 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.right, "party to LUBA proceeding", "seek judicial review of final order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.effect, "judicial review of LUBA orders", "solely as provided in this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/a", some 3⟩, [⟨.power, "Court of Appeals", "exercise jurisdiction over LUBA proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party seeking review", "file petition in Court of Appeals", [], [], "within 21 days of order", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 4⟩, [⟨.effect, "filing and service of petition", "jurisdictional and non-waivable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 5⟩, [⟨.procedure, "petitioner", "state nature of order desired reviewed", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "serve petition copies by specified mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 6⟩, [⟨.duty, "board", "transmit record to court", [], [], "within 7 days after service", "", "", [], ""⟩,
        ⟨.permission, "parties", "stipulate to shorten record", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "tax additional costs for refusing stipulation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "require or permit record corrections or additions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "tax record costs to petitioner or intervenor", [], ["specifically provided in subsection"], "", "", "", [], ""⟩,
        ⟨.power, "court", "tax record and transcription costs for frivolous petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "6", some 7⟩, [⟨.procedure, "parties", "file petitions and briefs under court rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "7/a", some 9⟩, [⟨.duty, "court", "hear oral argument", [], [], "within 49 days of record transmittal", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "7/b", some 10⟩, [⟨.power, "court", "hear oral argument after 49 days", ["ends of justice outweigh interests"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "delay oral argument for congestion or lack of diligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "7/c", some 11⟩, [⟨.duty, "court", "issue written determination and provide copy to parties", ["hearing set after 49 days"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "schedule oral argument as soon as practicable", ["determination made under paragraph (b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "7/d", some 12⟩, [], true⟩,
    ⟨⟨x38, "7/d/A", some 13⟩, [⟨.procedure, "court", "consider complexity and briefing adequacy", ["evaluating oral argument delay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "7/d/B", some 14⟩, [⟨.procedure, "court", "consider likelihood of miscarriage of justice", ["evaluating oral argument delay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "8", some 15⟩, [⟨.effect, "judicial review of LUBA order", "must be confined to record", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "substitute judgment on issues of fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "9", some 16⟩, [⟨.power, "court", "affirm, reverse or remand board order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "9/a", some 17⟩, [⟨.duty, "court", "reverse or remand order", ["order unlawful in substance or prejudicial procedure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "9/b", some 18⟩, [⟨.duty, "court", "reverse or remand order", ["order unconstitutional"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "9/c", some 19⟩, [⟨.duty, "court", "reverse or remand order", ["findings not supported by substantial evidence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "10", some 20⟩, [⟨.duty, "Court of Appeals", "issue final order with greatest possible expediency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "11", some 21⟩, [⟨.duty, "board", "respond to appellate judgment on remand", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "12", some 22⟩, [⟨.duty, "appealing party", "file undertaking with sureties insuring costs/fees", ["appealed and LUBA awarded attorney fees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "12/a", some 23⟩, [], true⟩,
    ⟨⟨x38, "12/b", some 24⟩, [], true⟩,
    ⟨⟨x38, "13", some 25⟩, [], true⟩,
    ⟨⟨x38, "13/a", some 26⟩, [⟨.duty, "court", "award attorney fees and expenses", ["party prevails on constitutional condition claim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "13/b", some 27⟩, [⟨.duty, "court", "award attorney fees and expenses", ["party entitled under ORS 197.843"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "14", some 28⟩, [⟨.duty, "appealing party", "file and serve undertaking", [], [], "within 10 days after petition filed", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s197_855 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Court of Appeals", "issue final order on review petition", [], [], "within 91 days after oral argument", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.effect, "period of delay from motion", "excluded from 91-day period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [⟨.effect, "delay from ends-of-justice continuance", "excluded from 91-day period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 4⟩, [⟨.effect, "delay from court continuance", "not excludable without written/oral record reasons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3/a", some 5⟩, [⟨.procedure, "court", "consider impossibility or miscarriage of justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3/b", some 6⟩, [⟨.procedure, "court", "consider unusual or complex nature of case", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 7⟩, [⟨.prohibition, "court", "grant continuance for congestion or lack of diligence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s197_860 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.power, "all parties", "stipulate to stay appeal for mediation", [], [], "prior to final court decision", "", "", [], ""⟩,
        ⟨.power, "board or court", "dismiss appeal or remand per stipulation", ["parties request following mediation"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board or court", "proceed with appeal and reasonable deadline extensions", ["parties fail to reach mediation stipulation"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s197_713, c_s197_714, c_s197_716, c_s197_717, c_s197_719, c_s197_722, c_s197_723, c_s197_724, c_s197_728, c_s197_729, c_s197_732, c_s197_734, c_s197_736, c_s197_761, c_s197_768, c_s197_770, c_s197_772, c_s197_782, c_s197_783, c_s197_791, c_s197_794, c_s197_796, c_s197_797, c_s197_798, c_s197_805, c_s197_810, c_s197_815, c_s197_820, c_s197_825, c_s197_828, c_s197_829, c_s197_830, c_s197_831, c_s197_832, c_s197_835, c_s197_840, c_s197_843, c_s197_845, c_s197_850, c_s197_855, c_s197_860]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s197_713, c_s197_714, c_s197_716, c_s197_717, c_s197_719, c_s197_722, c_s197_723, c_s197_724, c_s197_728, c_s197_729, c_s197_732, c_s197_734, c_s197_736, c_s197_761, c_s197_768, c_s197_770, c_s197_772, c_s197_782, c_s197_783, c_s197_791, c_s197_794, c_s197_796, c_s197_797, c_s197_798, c_s197_805, c_s197_810, c_s197_815, c_s197_820, c_s197_825].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s197_828, c_s197_829, c_s197_830, c_s197_831, c_s197_832, c_s197_835, c_s197_840, c_s197_843, c_s197_845, c_s197_850, c_s197_855, c_s197_860].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T197.N1
