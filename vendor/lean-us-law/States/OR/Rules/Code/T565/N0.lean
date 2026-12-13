import UsLaw.Kernel.Norm
import States.OR.Code.T565.S0

namespace States.OR.Rules.Code.T565.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T565.«s565.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T565.«s565.190»
noncomputable abbrev x2 : Sec := States.OR.Code.T565.«s565.210»
noncomputable abbrev x3 : Sec := States.OR.Code.T565.«s565.220»
noncomputable abbrev x4 : Sec := States.OR.Code.T565.«s565.225»
noncomputable abbrev x5 : Sec := States.OR.Code.T565.«s565.230»
noncomputable abbrev x6 : Sec := States.OR.Code.T565.«s565.240»
noncomputable abbrev x7 : Sec := States.OR.Code.T565.«s565.260»
noncomputable abbrev x8 : Sec := States.OR.Code.T565.«s565.265»
noncomputable abbrev x9 : Sec := States.OR.Code.T565.«s565.268»
noncomputable abbrev x10 : Sec := States.OR.Code.T565.«s565.271»
noncomputable abbrev x11 : Sec := States.OR.Code.T565.«s565.275»
noncomputable abbrev x12 : Sec := States.OR.Code.T565.«s565.310»
noncomputable abbrev x13 : Sec := States.OR.Code.T565.«s565.315»
noncomputable abbrev x14 : Sec := States.OR.Code.T565.«s565.325»
noncomputable abbrev x15 : Sec := States.OR.Code.T565.«s565.445»
noncomputable abbrev x16 : Sec := States.OR.Code.T565.«s565.446»
noncomputable abbrev x17 : Sec := States.OR.Code.T565.«s565.447»
noncomputable abbrev x18 : Sec := States.OR.Code.T565.«s565.451»
noncomputable abbrev x19 : Sec := States.OR.Code.T565.«s565.456»
noncomputable abbrev x20 : Sec := States.OR.Code.T565.«s565.460»
noncomputable abbrev x21 : Sec := States.OR.Code.T565.«s565.470»
noncomputable abbrev x22 : Sec := States.OR.Code.T565.«s565.480»
noncomputable abbrev x23 : Sec := States.OR.Code.T565.«s565.495»
noncomputable abbrev x24 : Sec := States.OR.Code.T565.«s565.515»
noncomputable abbrev x25 : Sec := States.OR.Code.T565.«s565.521»
noncomputable abbrev x26 : Sec := States.OR.Code.T565.«s565.539»
noncomputable abbrev x27 : Sec := States.OR.Code.T565.«s565.545»
noncomputable abbrev x28 : Sec := States.OR.Code.T565.«s565.555»
noncomputable abbrev x29 : Sec := States.OR.Code.T565.«s565.565»
noncomputable abbrev x30 : Sec := States.OR.Code.T565.«s565.575»
noncomputable abbrev x31 : Sec := States.OR.Code.T565.«s565.580»
noncomputable abbrev x32 : Sec := States.OR.Code.T565.«s565.610»
noncomputable abbrev x33 : Sec := States.OR.Code.T565.«s565.620»
noncomputable abbrev x34 : Sec := States.OR.Code.T565.«s565.630»
noncomputable abbrev x35 : Sec := States.OR.Code.T565.«s565.640»
noncomputable abbrev x36 : Sec := States.OR.Code.T565.«s565.650»
noncomputable abbrev x37 : Sec := States.OR.Code.T565.«s565.875»
noncomputable abbrev x38 : Sec := States.OR.Code.T565.«s565.990»

noncomputable def c_s565_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Board", "county fair board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "County court", "includes board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "County fair", "exhibition encouraging agricultural and other pursuits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "County fairgrounds", "property devoted to county fair use", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s565_190 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "county court", "appropriate general fund money for state fair", [], [], "", "", "county exhibit at state fair", [], ""⟩,
        ⟨.effect, "this section", "does not limit home rule charter authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_210 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "county", "hold county and industrial fairs", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county", "hold more than one county fair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "county court", "appoint county fair board", [], ["provided in ORS 565.265"], "", "3 to 7 members", "", [], ""⟩,
        ⟨.duty, "board members", "be county residents", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "appoint one member from adjoining county", [], [], "", "at most 1 member", "", [], ""⟩,
        ⟨.procedure, "county court", "stagger initial board member terms", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "appoint up to four additional members", [], [], "", "at most 4 additional", "", [], ""⟩,
        ⟨.procedure, "county court", "appoint successor for three-year term", [], [], "annually at first January meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "county court", "require member bond or letter of credit", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bond or letter of credit", "equal $10,000 or 20 percent revenues", [], [], "", "lesser of $10,000 or 20%", "", [], ""⟩,
        ⟨.duty, "county fair board", "file approved bond with county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county fair board", "pay bond premium or fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.prohibition, "county court member", "serve as fair board member", [], [], "", "no more than 1", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.permission, "county court", "remove fair board member for cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s565_220 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "county fair board members", "meet and organize", [], [], "as soon as bonds filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "majority of board members", "constitutes quorum for all business", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "another board member", "perform president duties in president's absence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.exemption, "secretary", "need not be member of board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "secretary", "execute bond or letter of credit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s565_225 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "county court", "remove fair board member for cause", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county court", "remove member before statement and hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "give statement at least 10 days prior", [], [], "at least 10 days prior", "", "", [], ""⟩,
        ⟨.right, "fair board member", "opportunity to be heard at hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "file removal record with county clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_230 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "county fair board", "exclusive management of fairgrounds and business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "county fair board", "provide park facilities; issue licenses and permits", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "licensed businesses", "pay no license to other locality", [], [], "during progress of county fair", "", "", [], ""⟩,
        ⟨.duty, "county fair board", "fix permit and license fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county fair board", "deposit fee moneys in fair fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.procedure, "donor", "make real property donation by recordable instrument", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "record instrument of donation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county fair board", "use donated property per instrument intentions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.permission, "county court", "determine agreement needed to limit liability", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county fair board and court", "enter into liability agreement", ["county court requests negotiations", "u:agreement unnecessary or sufficient"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s565_240 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "fair board", "make and enforce conduct rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "fair board", "appoint marshals or police to keep order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointed officers", "have deputy sheriff authority on grounds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_260 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "pre-1913 fair board or society", "considered county fair board under statutes", ["only one fair per county"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_265 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "county court", "abolish county fair board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "county court", "create six-member county fair advisory committee", [], [], "", "6 members", "", [], ""⟩,
        ⟨.duty, "county court and fair board", "appoint three advisory committee members each", [], [], "", "3 members each", "", [], ""⟩,
        ⟨.duty, "advisory committee", "consider issues and make recommendations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "advisory committee", "recommend abolition of fair board", ["majority agrees abolition best interest"], [], "", "", "", [], ""⟩,
        ⟨.permission, "county court and board", "meet to consult and negotiate", ["abolition recommended"], [], "", "", "", [], ""⟩,
        ⟨.permission, "county court", "adopt resolution intending to abolish board", ["court and board agree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "county fair board", "adopt and file accompanying resolution", ["court adopts resolution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "county court", "conduct public hearing on abolition", [], [], "after adoption of resolutions", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "county court", "publish hearing notice twice in newspapers", [], [], "", "2 newspapers; 2 notices", "", [], ""⟩,
        ⟨.procedure, "county court", "publish first notice between 90th-60th days", [], [], "90 to 60 days before", "", "", [], ""⟩,
        ⟨.procedure, "county court", "publish second notice between 30th-20th days", [], [], "30 to 20 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.duty, "county court", "consider testimony and evidence received", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "issue order abolishing board and authorizing successor", ["court determines best interests"], [], "", "", "", [], ""⟩,
        ⟨.effect, "abolition of board", "effective on date specified in order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s565_268 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.definition, "fair association", "corporation authorized to exercise fair board powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "county court", "enter into agreement with fair association", ["authorized by court order", "t:before abolition of fair board"], [], "", "", "", [], ""⟩,
        ⟨.power, "fair association", "exercise county fair board powers", [], ["otherwise provided in agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.prohibition, "county court and association", "transfer public property except as allowed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s565_271 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "county court", "initiate fair district formation by order", ["authorized by abolishment order", "t:before board abolition"], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "create fair district per statutory procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_275 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.power, "fair district", "have and use common seal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.power, "fair district", "sue and be sued in its name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.power, "fair district", "make contracts, deeds, leases and documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.power, "fair district", "assess, levy and collect taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.power, "fair district", "employ necessary agents and assistants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/f", some 6⟩, [⟨.power, "fair district", "call elections after district formation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/g", some 7⟩, [⟨.power, "fair district", "do acts necessary to complete powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 8⟩, [⟨.effect, "officers of district", "board of five elected members", [], [], "", "5 members", "", [], ""⟩,
        ⟨.power, "district board", "govern district and exercise all powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 9⟩, [⟨.procedure, "electors", "elect five board members at formation election", [], [], "", "5 members", "", [], ""⟩,
        ⟨.procedure, "electors", "elect board members with staggered terms", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "electors", "elect board members at large by position", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "district board member", "holds office until successor qualifies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [⟨.effect, "ORS chapter 255", "governs district nominations and elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 11⟩, [⟨.duty, "district board", "determine and fix tax levy annually", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 12⟩, [⟨.permission, "county", "transfer public property to fair district", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s565_310 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.permission, "county court", "expend funds for premiums at other fairs", ["board decides not to hold fair"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "hold unused funds in reserve fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_315 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "county fair board", "draw warrants on treasury for prompt payments", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county fair board", "draw warrants signed by president and secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "county fair board", "place drawn moneys in insured institution", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county fair board", "withdraw moneys by signed checks", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unexpended checking account moneys", "available for use in subsequent years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "county fair board", "keep and make available warrant/check list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.duty, "county fair board", "file complete annual financial statement", [], [], "once each year; s:with county clerk", "", "", [], ""⟩,
        ⟨.permission, "county fair board", "include suggestions and recommendations in report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s565_325 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "county holding fair", "establish and maintain fair fund", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "fair fund", "expended only for fair and fairgrounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "county", "deposit all fair and wagering receipts", [], [], "", "", "into county fair fund", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s565_445 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.establishment, "County Fair Account", "established separate from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in account", "continuously appropriated to DAS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "account", "consists of moneys allocated under 565.447", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "DAS", "disburse account moneys to boards equally", [], [], "first business day of year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s565_446 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.purpose, "Legislative Assembly", "finds lottery funding of fairs appropriate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_447 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.appropriation, "Administrative Services Economic Development Fund", "allocated to County Fair Account", [], [], "", "1% net lottery, max $1.53M", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "lottery fund allocation", "subject to constitutional reserves and priority obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s565_451 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "Fairground properties and facilities", "grounds and facilities for State Fair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "Oregon State Fair", "exhibition described in ORS 565.456 (3)", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s565_456 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.establishment, "State Fair Council", "established as independent public corporation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fair Council", "exercise express, implied, and incident powers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "State Fair Council", "is governmental entity exercising governmental powers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "State Fair Council", "not local government or state agency", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.exemption, "State Fair Council", "exempt from specified chapters and statutes", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [⟨.purpose, "State Fair Council", "conduct annual Oregon State Fair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [⟨.purpose, "State Fair Council", "promote Oregon tourism and related industries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 5⟩, [⟨.duty, "State Fair Council", "encourage statewide participation in state fair", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Fair Council", "take actions ensuring fairgrounds adequate, repaired", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "operate fairgrounds as exposition center", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "make expenditures for fairgrounds needs", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Fair Council", "take actions ensuring financial viability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s565_460 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.establishment, "State Fair Council", "consists of 9 to 13 members", [], [], "", "9 to 13 members", "", [], ""⟩,
        ⟨.power, "Governor", "appoint State Fair Council members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "council member", "four-year term at pleasure of Governor", [], [], "", "4 years", "", [], ""⟩,
        ⟨.effect, "city or county member", "term ceases if qualifying office ceases", [], [], "", "", "", [], ""⟩,
        ⟨.right, "council member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "serve over three consecutive terms", [], [], "", "3 consecutive terms", "", [], ""⟩,
        ⟨.duty, "Governor", "reappoint member or appoint successor", [], [], "prior to term expiration", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor to fill vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.establishment, "State Fair Council", "seven to eleven industry-experienced members", [], [], "", "7 to 11 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a/A", some 4⟩, [], true⟩,
    ⟨⟨x20, "3/a/B", some 5⟩, [], true⟩,
    ⟨⟨x20, "3/a/C", some 6⟩, [], true⟩,
    ⟨⟨x20, "3/a/D", some 7⟩, [], true⟩,
    ⟨⟨x20, "3/a/E", some 8⟩, [], true⟩,
    ⟨⟨x20, "3/b", some 9⟩, [⟨.establishment, "State Fair Council", "one city elected official member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 10⟩, [⟨.establishment, "State Fair Council", "one county elected official member", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 11⟩, [⟨.duty, "Senate President", "select senator as nonvoting observer, advisor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 12⟩, [⟨.duty, "House Speaker", "select representative as nonvoting observer, advisor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 13⟩, [⟨.prohibition, "selected legislative members", "exercise powers of council member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 14⟩, [⟨.permission, "Salem city manager", "act as nonvoting observer, advisor", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Salem city manager", "exercise powers of council member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8", some 15⟩, [⟨.procedure, "State Fair Council", "majority required to conduct business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "9", some 16⟩, [⟨.duty, "State Fair Council", "elect chairperson and vice chairperson", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "meet at call of chair or majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10", some 17⟩, [⟨.prohibition, "council member", "receive compensation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "council member", "receive expense reimbursement per council policy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s565_470 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "State Fair Council", "employ state fair director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "state fair director", "employ subordinate council employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "State Fair Council", "determine policies and provide oversight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.effect, "council members, director, employees", "are not state employees", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "council members, director, employees", "participate in state employee benefit plans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "determine compensation and benefit packages", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "council members, director, employees", "deemed officers, employees of public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.power, "council and state agency", "enter support services agreements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agency", "provide support services at standard rate", [], ["State Parks and Recreation Department"], "", "", "", [], ""⟩,
        ⟨.power, "State Parks and Recreation Department", "provide support services at agreed rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 5⟩, [⟨.power, "State Fair Council", "retain private legal counsel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fair Council", "contract for representation by Attorney General", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "charge council at state agency rate", ["council contracts for representation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s565_480 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "state fair director", "carry out fairground operations day-to-day", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "state fair director", "contract for law enforcement, security services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 3⟩, [⟨.power, "state fair director", "establish charges and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 4⟩, [⟨.power, "state fair director", "conduct or authorize events and business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 5⟩, [⟨.power, "state fair director", "do proper things for fair, exposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 6⟩, [⟨.power, "state fair director", "delegate powers to subordinate employee", [], ["powers under ORS 565.539"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s565_495 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.effect, "State Fair Council", "owns non-real fairground properties, facilities", [], ["DAS agreement provides otherwise"], "", "", "", [], ""⟩,
        ⟨.effect, "DAS", "owns real fairground properties, facilities", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Fair Council", "capitalize expenditures on fairgrounds real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "DAS and council", "enter exclusive care, custody agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "make periodic lease payments to state", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "agreement", "exceed 10-year fixed term", [], [], "", "10 years", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "terminate agreement by law", ["net loss 3 of 5 years", "a:3 of 5 years"], [], "", "", "", [], ""⟩,
        ⟨.power, "DAS", "dispose of department-owned fairground properties", ["Legislative Assembly terminates agreement"], [], "", "", "", [], ""⟩,
        ⟨.power, "DAS and council", "modify agreement by mutual consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "agreement", "credit lease payments to Treasury account", ["state agency obligations outstanding"], [], "", "", "", [], ""⟩,
        ⟨.duty, "agreement", "give priority to revenue bond obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.duty, "DAS", "apply net sale proceeds per priorities", ["department fairground property sold"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/a", some 4⟩, [⟨.procedure, "DAS", "net proceeds: first, repair department fairgrounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 5⟩, [⟨.procedure, "DAS", "net proceeds: second, pay secured bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/c", some 6⟩, [⟨.procedure, "DAS", "net proceeds: third, pay fairground revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/d", some 7⟩, [⟨.procedure, "DAS", "net proceeds: fourth, acquire new properties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 8⟩, [⟨.duty, "agreement", "apportion insurance proceeds between parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 9⟩, [⟨.permission, "DAS", "seek legislative appropriation for fairground needs", ["parties agree council resources inadequate"], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "expend and account for appropriation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s565_515 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "state fair director", "authorize lawful business at fairgrounds", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "authorized fairgrounds business", "exempt from local business license", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 565.515", "does not waive restaurant, liquor licenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_521 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "State Fair Council", "govern Oregon State Fair and fairgrounds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "conduct fair 3 to 17 days annually", [], [], "", "3 to 17 days", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "State Fair Council", "engage in actions furthering mission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.power, "State Fair Council", "enter contracts and agreements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "obtain DAS approval for lien-creating contract", ["lien exceeds available resources"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.right, "State Fair Council", "sue and be sued in own name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.power, "State Fair Council", "manage, acquire, convey, lease fairground properties", [], ["subsection 3 and ORS 565.495"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.exemption, "fairgrounds construction and maintenance", "exempt from ORS 227.286", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/a", some 7⟩, [⟨.power, "State Fair Council", "solicit support; accept gifts and contributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/a/A", some 8⟩, [⟨.power, "State Fair Council", "expend contribution to benefit fair operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/a/B", some 9⟩, [⟨.power, "State Fair Council", "deposit contribution in acquisition account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/a/C", some 10⟩, [⟨.power, "State Fair Council", "use contribution for consistent purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/b", some 11⟩, [⟨.power, "State Fair Council", "obtain sponsorships and sell rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s565_539 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "State Fair Council", "promptly deposit received moneys into account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "State Fair Council", "invest received moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.effect, "council investments", "limited to ORS 294.035 investments", [], ["subsection 3"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.effect, "council investments", "subject to ORS 294.135 maturity limitations", [], ["subsection 3"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 4⟩, [⟨.effect, "council investments", "subject to ORS 294.145 conduct prohibitions", [], ["subsection 3"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 5⟩, [⟨.power, "State Fair Council", "invest in ORS 294.805 investment pool", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "local government official", "state fair director", [], [], "", "", "ORS 294.805 to 294.895", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 6⟩, [⟨.duty, "state fair director", "provide financial report at council meetings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fair Council", "waive financial report requirement", ["meeting under 30 days since report", "a:30 days"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s565_545 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "State Fair Council", "deposit net profit into designated accounts", ["fiscal year net profit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "State Fair Council", "include net profit, loss information in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "State Fair Council", "notify DAS", ["designated accounts exceed $50 million", "a:$50,000,000"], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "appraise department-owned fairground properties", ["notice received from council"], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "determine outstanding state agency fairground obligations", ["notice received from council"], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "provide appraisal and obligation information", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "include appraisal and obligation information in report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s565_555 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "State Fair Council", "adopt biennial budget under applicable GAAP", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "council biennial budget", "exempt from legislative review, limits, allotments", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Fair Council", "moneys available for use at council discretion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "State Fair Council", "post proposed budget, financial report online", [], [], "prior to adopting, modifying budget", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "hold public hearing for comment on budget", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "adopt budget at subsequent public meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "State Fair Council", "submit to periodic Secretary of State audits", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fair Council", "retain public accounting firm for annual examination", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fair Council", "include public accounting results in annual report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.duty, "State Fair Council", "file annual report with specified entities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s565_565 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.penalty, "unauthorized entrant", "Class D violation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director and council employees", "issue citations for unauthorized entry", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_575 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "State Fair Council", "conduct Oregon State Fair on Salem fairgrounds", [], [], "", "", "City of Salem", [], ""⟩,
        ⟨.duty, "State Fair Council", "dedicate fairground properties and facilities for fair", [], [], "", "", "fairground properties and facilities", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "Department of Administrative Services", "acquire adjacent properties by donation exchange purchase", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Administrative Services", "conduct or approve construction repair or remodeling", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s565_580 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "State Fair Council and General Staff", "enter mutual agreement for armory use", [], ["ORS 565.495"], "", "", "", [], ""⟩,
        ⟨.effect, "control over armory and grounds", "reverts to council when military use ends", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.definition, "control", "excludes power to sell lease or encumber", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s565_610 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.prohibition, "any person", "traffic goods or set up shop without license", [], ["paid license or obtained written consent"], "", "", "within half-mile of fairgrounds", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.exemption, "any person", "ban applies only during public events plus two days", [], [], "", "2 days before and after", "", [], ""⟩,
        ⟨.exemption, "person carrying on regular business", "ban does not apply", [], [], "", "", "within half-mile of premises", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s565_620 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.prohibition, "any person", "enter fairgrounds except through special gates", [], ["through special gates"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_630 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.power, "county fair board and society", "regulate prices licenses and conduct of events", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator of rules and regulations", "Class D violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_640 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.power, "peace officers of fair board", "exercise authority of deputy sheriff and make arrests", [], [], "event plus three days before two after", "", "grounds owned or occupied", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_650 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "justices of the peace", "jurisdiction of offenses against ORS 565.610-565.640", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s565_875 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.right, "any person", "conduct or participate in rodeos in Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state law", "afford rodeos less favorable treatment than exhibitions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "local ordinance or agency rule", "prohibit conducting of or participating in rodeos", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "government", "apply neutral time manner or place regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.power, "rodeo promoter", "establish fees rules policies and procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s565_990 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.penalty, "violator of ORS 565.610 or 565.620", "Class D violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s565_010, c_s565_190, c_s565_210, c_s565_220, c_s565_225, c_s565_230, c_s565_240, c_s565_260, c_s565_265, c_s565_268, c_s565_271, c_s565_275, c_s565_310, c_s565_315, c_s565_325, c_s565_445, c_s565_446, c_s565_447, c_s565_451, c_s565_456, c_s565_460, c_s565_470, c_s565_480, c_s565_495, c_s565_515, c_s565_521, c_s565_539, c_s565_545, c_s565_555, c_s565_565, c_s565_575, c_s565_580, c_s565_610, c_s565_620, c_s565_630, c_s565_640, c_s565_650, c_s565_875, c_s565_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s565_010, c_s565_190, c_s565_210, c_s565_220, c_s565_225, c_s565_230, c_s565_240, c_s565_260, c_s565_265, c_s565_268, c_s565_271, c_s565_275, c_s565_310, c_s565_315, c_s565_325, c_s565_445, c_s565_446, c_s565_447, c_s565_451, c_s565_456, c_s565_460, c_s565_470, c_s565_480, c_s565_495, c_s565_515, c_s565_521, c_s565_539, c_s565_545, c_s565_555, c_s565_565, c_s565_575, c_s565_580, c_s565_610, c_s565_620, c_s565_630, c_s565_640, c_s565_650, c_s565_875, c_s565_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T565.N0
