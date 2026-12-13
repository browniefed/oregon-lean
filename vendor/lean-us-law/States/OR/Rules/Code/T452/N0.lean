import UsLaw.Kernel.Norm
import States.OR.Code.T452.S0

namespace States.OR.Rules.Code.T452.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T452.«s452.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T452.«s452.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T452.«s452.070»
noncomputable abbrev x3 : Sec := States.OR.Code.T452.«s452.080»
noncomputable abbrev x4 : Sec := States.OR.Code.T452.«s452.090»
noncomputable abbrev x5 : Sec := States.OR.Code.T452.«s452.100»
noncomputable abbrev x6 : Sec := States.OR.Code.T452.«s452.110»
noncomputable abbrev x7 : Sec := States.OR.Code.T452.«s452.120»
noncomputable abbrev x8 : Sec := States.OR.Code.T452.«s452.130»
noncomputable abbrev x9 : Sec := States.OR.Code.T452.«s452.140»
noncomputable abbrev x10 : Sec := States.OR.Code.T452.«s452.145»
noncomputable abbrev x11 : Sec := States.OR.Code.T452.«s452.151»
noncomputable abbrev x12 : Sec := States.OR.Code.T452.«s452.153»
noncomputable abbrev x13 : Sec := States.OR.Code.T452.«s452.157»
noncomputable abbrev x14 : Sec := States.OR.Code.T452.«s452.158»
noncomputable abbrev x15 : Sec := States.OR.Code.T452.«s452.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T452.«s452.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T452.«s452.210»
noncomputable abbrev x18 : Sec := States.OR.Code.T452.«s452.230»
noncomputable abbrev x19 : Sec := States.OR.Code.T452.«s452.240»
noncomputable abbrev x20 : Sec := States.OR.Code.T452.«s452.245»
noncomputable abbrev x21 : Sec := States.OR.Code.T452.«s452.250»
noncomputable abbrev x22 : Sec := States.OR.Code.T452.«s452.300»
noncomputable abbrev x23 : Sec := States.OR.Code.T452.«s452.990»

noncomputable def c_s452_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "County court", "includes board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "District", "vector control district established under this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Integrated pest management methods", "processes described in ORS 634.650 (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Local public health administrator", "meaning given in ORS 431.003", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Pesticide use plan", "annual plan describing anticipated pesticide use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Predatory animals", "meaning given in ORS 610.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Public health vectors", "arthropods, vertebrates, and Chironomidae Diptera insects", [], ["domesticated animal"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "Vector habitat", "area where public health vectors are found", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s452_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.permission, "county", "form one or more districts", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "county", "include entire county or any portion", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "county", "include all or part of incorporated cities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_070 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "defect in petition notice proceedings", "does not vitiate validity of proceedings", ["sufficient signatures", "certainty of territory", "notice valid"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_080 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "county court", "appoint governing board of five trustees", [], [], "", "5 trustees", "", [], ""⟩,
        ⟨.duty, "trustee", "be resident and elector of district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.effect, "term of office of trustee", "four years until successor appointed", [], ["paragraph (b)"], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x3, "2/b/A", some 4⟩, [⟨.duty, "county court", "appoint one trustee for one-year term", [], [], "", "1 trustee, 1-year term", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b/B", some 5⟩, [⟨.duty, "county court", "appoint one trustee for two-year term", [], [], "", "1 trustee, 2-year term", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b/C", some 6⟩, [⟨.duty, "county court", "appoint one trustee for three-year term", [], [], "", "1 trustee, 3-year term", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b/D", some 7⟩, [⟨.duty, "county court", "appoint two trustees for four-year term", [], [], "", "2 trustees, 4-year term", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [⟨.duty, "each trustee", "take and file oath with county clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 9⟩, [⟨.duty, "board of trustees", "elect president, secretary, treasurer annually", [], [], "first meeting of calendar year", "", "", [], ""⟩,
        ⟨.effect, "officers", "serve for one calendar year", [], [], "", "1 calendar year", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 10⟩, [⟨.duty, "board of trustees", "seat local administrators as nonvoting members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of trustees", "offer opportunity to assist in district plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 11⟩, [⟨.power, "board of trustees", "compensate trustee for conference attendance", [], [], "", "not exceeding $100 per year", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 12⟩, [⟨.power, "board of trustees", "adopt resolution to change district name", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of trustees", "file resolution copy with Secretary of State", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/a", some 13⟩, [⟨.duty, "board of trustees", "include specified words in district name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b", some 14⟩, [⟨.duty, "board of trustees", "include specified words in district name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/c", some 15⟩, [⟨.duty, "board of trustees", "include specified words in district name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/d", some 16⟩, [⟨.duty, "board of trustees", "include specified words in district name", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s452_090 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "county court", "fill trustee vacancy by appointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointee", "serve balance of unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "county court", "remove any district trustee for cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s452_100 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "board of trustees", "provide time, place, and manner of meetings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of trustees", "establish rules for proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "board of trustees", "hold all sessions within the district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "majority of appointed members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "decision of majority voting", "valid as corporate act", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s452_110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "board of trustees", "take measures to control vectors and predators", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of trustees", "consider available technical information prior to measures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "board of trustees", "enter land to inspect or control vectors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "board of trustees", "purchase needed equipment, supplies and materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.power, "board of trustees", "employ labor and service for statutory objects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.power, "board of trustees", "employ labor, fix compensation, prescribe duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.power, "board of trustees", "acquire, hold, manage and dispose of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.power, "board of trustees", "cooperate with public agencies regarding ditch work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 7⟩, [⟨.power, "board of trustees", "contract with entities for vector abatement practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "9", some 8⟩, [⟨.power, "board of trustees", "do things necessary or incident to powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s452_120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "county court", "call special meetings of trustees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "call at least one meeting annually", [], [], "", "at least 1 meeting annually", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "county court", "hold hearings of complaints of interested persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "county court", "require board furnish proposed annual work program", [], [], "by February 1 of each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "county court", "approve annual work program before contracts entered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.duty, "county court", "require board furnish annual report of expenditures", [], [], "by February 1 of each year", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s452_130 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "control district", "pay for all work under ORS 452.110", [], ["contract provides otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_140 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "board of trustees", "apply pesticides without Fish Wildlife Commission approval", [], ["annual approval obtained"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "board of trustees", "apply pesticides without Fish Wildlife Commission approval", [], ["approval first obtained"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s452_145 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.prohibition, "vector control district", "exercise predatory animal control authority", [], ["electors approve proposition"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "vector control district", "conduct predatory animal control under ORS 610", ["authorized by electors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.prohibition, "officers and employees", "enter private land for predatory animals", [], ["owner first grants permission"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s452_151 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "board", "request technical advice from OSU and OHA", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_153 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "board of trustees", "levy annual tax on property in district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "taxes levied", "not to exceed 0.002 real market value", [], [], "", "<= 0.002 real market value", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "county assessor", "transmit statement of total district property value", [], [], "immediately after records made", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "board of trustees", "prepare budget and fix tax amount", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of trustees", "transmit statement of taxes to county assessor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officers", "assess and collect district taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s452_157 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "county officers", "collect taxes same as county taxes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officers", "pay collected taxes to county treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "deposit funds with treasurer or designated banks", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "withdraw bank funds on signed, countersigned order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "taxes levied", "constitute lien on property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county officers", "enforce lien by county tax lien means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "county treasurer", "deposit district funds in separate fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "disburse moneys upon signed and countersigned warrant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.power, "board", "designate treasurer or president pro tempore", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s452_158 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "district", "file boundary change with assessor and department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1/a", some 1⟩, [⟨.power, "board of trustees", "furnish estimate and statement of needed funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.power, "county court", "include estimate in annual county budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.effect, "budgeted amount", "not to exceed approved estimate", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "budgeted amount", "combined with 452.153 taxes <= 0.002 value", [], [], "", "<= 0.002 real market value", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 4⟩, [⟨.power, "county court", "levy tax sufficient to raise estimate amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 5⟩, [⟨.duty, "county officers", "compute, enter, collect taxes on assessment rolls", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officers", "pay collected taxes into county treasury", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "withdraw funds only upon issued warrants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s452_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "county officers", "pay collected ORS 452.160 taxes to treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "keep moneys in separate fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "disburse moneys upon signed and countersigned warrant", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_210 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "county court", "contract regarding vector eradication, control, and supervision", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_230 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.right, "contracting entities' agents", "same right of entry, inspection and treatment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_240 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "county court", "take steps for vector eradication and control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "county court", "abate all vector habitats as nuisances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.power, "county court", "purchase supplies and employ labor for vector work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.power, "county court", "fix compensation and prescribe duties of employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.power, "county court", "enter all places within county and adjacent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.power, "county court", "cut or remove shrubbery or undergrowth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 6⟩, [⟨.power, "county court", "treat places where vectors found or likely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 7⟩, [⟨.power, "county court", "do things necessary or incident to powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s452_245 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "county court", "order pesticide application without Wildlife Commission approval", [], ["annual approval obtained"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "county court", "order pesticide application without Wildlife Commission approval", [], ["approval first obtained"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s452_250 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "person", "knowingly or willfully hinder exercise of powers", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "destroy or impair vector control device efficiency", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s452_300 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "Oregon Health Authority", "monitor and investigate vectors and vector diseases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "Oregon Health Authority", "provide technical assistance and information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "Oregon Health Authority", "maintain training programs for personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.duty, "Oregon Health Authority", "coordinate and assist in research projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e", some 5⟩, [⟨.duty, "Oregon Health Authority", "review vector control pesticide use plans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agencies", "obtain authority approval of pesticide plan", [], [], "prior to pesticide applications", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 6⟩, [⟨.appropriation, "Oregon Health Authority", "provide matching funds to district for surveillance", [], [], "", "not to exceed $5,000 per year", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s452_990 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.penalty, "violator of ORS 452.250", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s452_010, c_s452_020, c_s452_070, c_s452_080, c_s452_090, c_s452_100, c_s452_110, c_s452_120, c_s452_130, c_s452_140, c_s452_145, c_s452_151, c_s452_153, c_s452_157, c_s452_158, c_s452_160, c_s452_170, c_s452_210, c_s452_230, c_s452_240, c_s452_245, c_s452_250, c_s452_300, c_s452_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s452_010, c_s452_020, c_s452_070, c_s452_080, c_s452_090, c_s452_100, c_s452_110, c_s452_120, c_s452_130, c_s452_140, c_s452_145, c_s452_151, c_s452_153, c_s452_157, c_s452_158, c_s452_160, c_s452_170, c_s452_210, c_s452_230, c_s452_240, c_s452_245, c_s452_250, c_s452_300, c_s452_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T452.N0
