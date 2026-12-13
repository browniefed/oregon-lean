import UsLaw.Kernel.Norm
import States.OR.Code.T607.S0

namespace States.OR.Rules.Code.T607.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T607.«s607.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T607.«s607.007»
noncomputable abbrev x2 : Sec := States.OR.Code.T607.«s607.008»
noncomputable abbrev x3 : Sec := States.OR.Code.T607.«s607.018»
noncomputable abbrev x4 : Sec := States.OR.Code.T607.«s607.021»
noncomputable abbrev x5 : Sec := States.OR.Code.T607.«s607.024»
noncomputable abbrev x6 : Sec := States.OR.Code.T607.«s607.028»
noncomputable abbrev x7 : Sec := States.OR.Code.T607.«s607.032»
noncomputable abbrev x8 : Sec := States.OR.Code.T607.«s607.044»
noncomputable abbrev x9 : Sec := States.OR.Code.T607.«s607.045»
noncomputable abbrev x10 : Sec := States.OR.Code.T607.«s607.051»
noncomputable abbrev x11 : Sec := States.OR.Code.T607.«s607.055»
noncomputable abbrev x12 : Sec := States.OR.Code.T607.«s607.080»
noncomputable abbrev x13 : Sec := States.OR.Code.T607.«s607.085»
noncomputable abbrev x14 : Sec := States.OR.Code.T607.«s607.261»
noncomputable abbrev x15 : Sec := States.OR.Code.T607.«s607.300»
noncomputable abbrev x16 : Sec := States.OR.Code.T607.«s607.303»
noncomputable abbrev x17 : Sec := States.OR.Code.T607.«s607.304»
noncomputable abbrev x18 : Sec := States.OR.Code.T607.«s607.308»
noncomputable abbrev x19 : Sec := States.OR.Code.T607.«s607.311»
noncomputable abbrev x20 : Sec := States.OR.Code.T607.«s607.313»
noncomputable abbrev x21 : Sec := States.OR.Code.T607.«s607.321»
noncomputable abbrev x22 : Sec := States.OR.Code.T607.«s607.328»
noncomputable abbrev x23 : Sec := States.OR.Code.T607.«s607.332»
noncomputable abbrev x24 : Sec := States.OR.Code.T607.«s607.336»
noncomputable abbrev x25 : Sec := States.OR.Code.T607.«s607.337»
noncomputable abbrev x26 : Sec := States.OR.Code.T607.«s607.338»
noncomputable abbrev x27 : Sec := States.OR.Code.T607.«s607.339»
noncomputable abbrev x28 : Sec := States.OR.Code.T607.«s607.341»
noncomputable abbrev x29 : Sec := States.OR.Code.T607.«s607.344»
noncomputable abbrev x30 : Sec := States.OR.Code.T607.«s607.345»
noncomputable abbrev x31 : Sec := States.OR.Code.T607.«s607.350»
noncomputable abbrev x32 : Sec := States.OR.Code.T607.«s607.355»
noncomputable abbrev x33 : Sec := States.OR.Code.T607.«s607.360»
noncomputable abbrev x34 : Sec := States.OR.Code.T607.«s607.365»
noncomputable abbrev x35 : Sec := States.OR.Code.T607.«s607.505»
noncomputable abbrev x36 : Sec := States.OR.Code.T607.«s607.510»
noncomputable abbrev x37 : Sec := States.OR.Code.T607.«s607.515»
noncomputable abbrev x38 : Sec := States.OR.Code.T607.«s607.520»
noncomputable abbrev x39 : Sec := States.OR.Code.T607.«s607.527»
noncomputable abbrev x40 : Sec := States.OR.Code.T607.«s607.992»

noncomputable def c_s607_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Class of livestock", "class, species, genus or sex of livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Federal land", "tract of federal land 25,000+ acres", [], [], "", "25,000 acres or more", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Livestock", "bovine species, equines, sheep, goats and swine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Livestock district", "area where livestock cannot run at large", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Open range", "area where livestock lawfully run at large", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s607_007 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Adequate fence", "continuous barrier preventing cattle or equine passage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.definition, "Estray animal", "cattle, bison, equines unlawfully at large", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.definition, "Estray animal", "cattle or equines trespassing on fenced land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.definition, "Taking up", "intentional exertion of control over estray", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s607_008 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "incorporated cities", "are livestock districts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_018 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "landowner", "apply to create or annex livestock district", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "landowner", "file request with county clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "governing body or hearings officer", "schedule public hearing within 30-90 days", [], [], "30 to 90 days after receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x3, "3/a/A", some 4⟩, [⟨.duty, "county clerk", "mail notice to owners within district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/B", some 5⟩, [⟨.duty, "county clerk", "mail notice to owners in annexation area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C", some 6⟩, [⟨.duty, "county clerk", "mail notice to owners within 500 feet", [], [], "", "within 500 feet", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 7⟩, [⟨.duty, "county clerk", "mail notice to recognized community organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 8⟩, [], true⟩,
    ⟨⟨x3, "4/a", some 9⟩, [⟨.procedure, "mailed notice", "explain nature of application and allowed livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 10⟩, [⟨.procedure, "mailed notice", "identify location of proposed or existing district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/c", some 11⟩, [⟨.procedure, "mailed notice", "state hearing date, time, and location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/d", some 12⟩, [⟨.procedure, "mailed notice", "include county contact name and phone number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/e", some 13⟩, [⟨.procedure, "mailed notice", "state application and exhibits inspection details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/f", some 14⟩, [⟨.procedure, "mailed notice", "state staff report availability seven days prior", [], [], "at least 7 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/g", some 15⟩, [⟨.procedure, "mailed notice", "include explanation of testimony and hearing procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 16⟩, [⟨.duty, "county clerk", "mail notice at least 20 days before", [], [], "at least 20 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 17⟩, [⟨.duty, "county clerk", "publish hearing notice in primary newspaper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/a", some 18⟩, [⟨.procedure, "published notice", "state hearing time and place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/b", some 19⟩, [⟨.procedure, "published notice", "identify location of proposed or existing district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/c", some 20⟩, [⟨.procedure, "published notice", "explain application nature and allowed livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 21⟩, [⟨.duty, "county clerk", "publish notice once weekly for two weeks", [], [], "two successive weeks prior", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "forward copy of published notice to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 22⟩, [⟨.duty, "applicant", "provide copies of hearing documents and exhibits", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "governing body or hearings officer", "establish deadline for applicant submission", [], [], "not later than 7 days", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "make submitted documents available for inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 23⟩, [⟨.procedure, "staff report", "available at least seven days prior", [], [], "at least 7 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "10", some 24⟩, [⟨.power, "governing body or hearings officer", "allow continuance or leave record open", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s607_021 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "livestock district", "must contain at least 2,000 acres", [], [], "", "at least 2,000 acres", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.prohibition, "livestock district", "cross county boundaries", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "livestock district", "follow specified survey, water, road, county lines", [], ["subsection 3"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.permission, "proposed livestock district", "use adjacent established district boundary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.effect, "area annexation", "only if contiguous and satisfying boundaries", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s607_024 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "county governing body", "act on livestock district application", [], [], "within 30 days after record closes", "", "", [], ""⟩,
        ⟨.power, "county governing body", "deny or conditionally approve application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.permission, "applicant", "submit petition signed by majority landowners", [], [], "within 90 days after conditional approval", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "declare livestock district established", ["application conditionally approved and petition received"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "deny application for livestock district", ["petition not received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.permission, "applicant", "submit petition for annexation signed by majorities", [], [], "within 90 days after conditional approval", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "declare land annexed to district", ["application conditionally approved and petition received"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "deny application for annexation", ["petition not received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.prohibition, "applicant", "include denied land in application", [], [], "less than 12 months after denial", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s607_028 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "landowners", "withdraw 2,000+ acres from district", [], [], "", "", "area containing 2,000 acres or more", [], ""⟩,
        ⟨.procedure, "all landowners in area", "petition for withdrawal", [], [], "", "", "area proposed to be withdrawn", [], ""⟩,
        ⟨.permission, "landowners", "dissolve livestock district", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "all landowners in district", "petition for dissolution", [], [], "", "", "livestock district proposed dissolved", [], ""⟩,
        ⟨.duty, "applicant", "state application purpose in notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "applicant", "draw boundary under ORS 607.021", [], ["extent boundary follows livestock district"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.prohibition, "county governing body", "allow withdrawal leaving under 2,000 acres", [], [], "", "under 2,000 acres", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.procedure, "county governing body", "reference 1957 order boundaries for action", [], [], "", "", "district subject to 1957 order", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s607_032 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "county clerk", "publish notice of formation or annexation", [], [], "once weekly for two weeks", "", "newspaper with largest general circulation", [], ""⟩,
        ⟨.duty, "county clerk", "include boundaries and penalties in notice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "state district name in notice", ["livestock district formation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "county clerk", "publish notice of withdrawal or dissolution", [], [], "once weekly for two weeks", "", "newspaper with largest general circulation", [], ""⟩,
        ⟨.duty, "county clerk", "state affected area boundaries in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "county clerk", "maintain notice copy in county records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "mail certified copy to department", [], [], "", "", "certified or registered mail", [], ""⟩,
        ⟨.effect, "formation annexation withdrawal or dissolution", "effective on later of dates", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s607_044 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.penalty, "person permitting livestock at large", "liable for damages to possessor", ["livestock district prohibits class running"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_045 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "custodian of livestock", "permit livestock at large on another's land", [], [], "", "", "livestock district prohibiting class", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.exemption, "person", "driving livestock along public road", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "justice and circuit courts", "concurrent jurisdiction over section violations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s607_051 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "districts under 1957 order", "subject to ORS 607.005 to 607.045", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_055 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "unexcluded federal lands", "treated as private lands under statutes", [], ["extent prohibited by federal law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_080 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "owner or possessor of bison", "permit bison or hybrids at large", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_085 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.penalty, "person", "liable to possessor for economic damages", ["subdivision 1 or 2 applies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "person", "permits bison to run at large", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "owner or possessor", "bison running at large or uncontrolled", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s607_261 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.prohibition, "person", "turn non-purebred bull on open range", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "define purebred bull by regulation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "turn female breeding cattle without required bulls", [], [], "", "1 bull per 25 females", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.prohibition, "owner of stallion or jackass", "permit running on open range", [], [], "April 1 to October 31", "18 months or older", "", [], ""⟩,
        ⟨.prohibition, "owner of ram", "permit running at large on range", [], [], "July 1 to October 31", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s607_300 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "State Department of Agriculture", "determine adequacy of fence on open range", ["necessary to determine estray status"], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "adopt rules establishing fence determination fees", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fence determination fees", "must reasonably compensate department costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_303 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.permission, "person finding estray", "take up estray animal", ["owner known", "unlawfully running at large"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "person taking up animal", "give notice to owner", [], [], "within five days", "", "certified or registered mail", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.duty, "person taking up animal", "include description marks and brands in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.duty, "person taking up animal", "state animal will be sold unless redeemed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.duty, "person taking up animal", "state date and sale timing window", [], [], "", "not less 30 nor more 45 days", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [⟨.duty, "person taking up animal", "forward notice copy to department", [], [], "within five days after giving notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s607_304 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "person taking up animal", "deliver animal to department", ["owner does not appear", "48 hours before sale"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Department of Agriculture", "sell estray animal under ORS 607.328", [], [], "", "30 to 45 days after take up", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "person taking up animal", "deliver animal to appearing owner", ["owner pays costs before sale"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.duty, "owner", "pay cost of taking up animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.duty, "owner", "pay cost of giving notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.duty, "owner", "pay cost of keeping animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [⟨.duty, "owner", "pay repair costs for property damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 6⟩, [⟨.duty, "person taking up animal", "notify department of delivery to owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 7⟩, [], true⟩,
    ⟨⟨x17, "4/a", some 8⟩, [⟨.duty, "owner", "pay $150 arbitration fee to department", ["costs disputed", "within 5 days"], [], "", "$150", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 9⟩, [⟨.duty, "owner", "give notice of dispute and arbitration request", ["costs disputed", "within 5 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 10⟩, [⟨.duty, "department", "furnish five arbitrator names to parties", [], [], "upon receiving notice under subsection (4)", "", "", [], ""⟩,
        ⟨.duty, "owner", "give notice of appointed arbitrator", [], [], "within five days after receiving list", "", "", [], ""⟩,
        ⟨.duty, "person taking up animal", "give notice of appointed arbitrator", [], [], "within five days after receiving list", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 11⟩, [⟨.duty, "department", "give written appointment notice to arbitrators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 12⟩, [⟨.duty, "each appointed arbitrator", "notify department in writing whether accepting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "appoint third arbitrator", ["both party arbitrators accept appointment"], [], "", "", "", [], ""⟩,
        ⟨.duty, "third arbitrator", "accept appointment in writing", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "pay each arbitrator $50 from fee", [], [], "", "$50", "", [], ""⟩,
        ⟨.power, "board of arbitration", "hear witnesses inspect and determine costs", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "arbitration decision", "conclusive by majority vote upon receipt", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board of arbitration", "give written notice of decision", [], [], "within 30 days after third appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8/a", some 14⟩, [⟨.effect, "owner right to arbitration", "waived if notice lacks arbitration request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person taking up animal", "deliver animal to department", ["owner arbitration right waived"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "sell animal under ORS 607.328", ["owner arbitration right waived"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8/b", some 15⟩, [⟨.effect, "person taking up animal", "waives arbitration right if appointment notice omitted", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "sell animal", ["person taking up fails to appoint"], [], "", "", "", [], ""⟩,
        ⟨.right, "owner", "immediate possession without paying costs", ["person taking up fails to appoint"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9", some 16⟩, [⟨.permission, "owner", "give notice desiring immediate possession", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person taking up animal", "release animal to owner", ["notice given and cash deposited"], [], "within 48 hours", "", "", [], ""⟩,
        ⟨.appropriation, "department", "pay determined costs and refund balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10", some 17⟩, [⟨.duty, "department", "maintain list of qualified arbitrators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a", some 18⟩, [⟨.duty, "department", "exclude relatives of parties from list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/b", some 19⟩, [⟨.duty, "department", "exclude agents employees or associates from list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/c", some 20⟩, [⟨.duty, "department", "exclude persons with bias or prejudice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "11", some 21⟩, [], true⟩,
    ⟨⟨x17, "11/a", some 22⟩, [⟨.duty, "department", "declare arbitrator disqualified and decision void", ["party intentionally failed to disclose criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "11/b", some 23⟩, [⟨.duty, "department", "select replacement arbitrator from list", ["party intentionally failed to disclose criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "11/c", some 24⟩, [⟨.duty, "department", "direct arbitration undertaken with new arbitrator", ["party intentionally failed to disclose criteria"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s607_308 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.permission, "person taking up animal", "deliver animal and notice to department", [], [], "within five days after taking up", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "dispose of animal under statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_311 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.permission, "person", "take up estray animal on premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.prohibition, "person", "knowingly retain estray without giving notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s607_313 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "person taking up animal", "give written notice to department", [], [], "within five days", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.duty, "person taking up animal", "include description and characteristics in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.duty, "person taking up animal", "include date of taking up in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.duty, "person taking up animal", "include location details in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 4⟩, [⟨.effect, "untimely notifier", "recover only verified costs within 5 days", ["notice given after five days"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s607_321 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "attempt to determine estray owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "department", "make and retain ownership findings record", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.procedure, "department", "20 days to determine estray owner", [], [], "", "20 days", "", [], ""⟩,
        ⟨.duty, "department", "send written notice to owner and finder", ["owner determined within 20 days"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "sell animal under ORS 607.328", ["owner does not claim prior sale"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s607_328 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "State Department of Agriculture", "sell estray animal at public sale", ["unable to determine owner timely"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "State Department of Agriculture", "sell estray animal at public sale", ["delivered under ORS 607.304(1) or (8)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "State Department of Agriculture", "sell estray animal at public sale", ["delivered under ORS 607.308 and unclaimed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 4⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 5⟩, [⟨.duty, "department", "designate time and place of sale", [], [], "at least five days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 6⟩, [⟨.duty, "department", "post notice of sale in two places", [], [], "at least 48 hours before sale", "2 public places", "", [], ""⟩,
        ⟨.exemption, "department", "posting not required", ["adequate notice given under ORS 607.303(2)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s607_332 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "owner", "pay department costs and accrued costs", ["owner appears and claims before sale"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "release animal to owner upon payment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "sell animal under ORS 607.328", ["owner fails to pay costs"], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.procedure, "owner and finder", "proceed with arbitration under ORS 607.304", ["unable to agree on costs"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 3]⟩

noncomputable def c_s607_336 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.right, "purchaser at sale", "clear and absolute title to animal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_337 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "pay costs from sale proceeds by priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.effect, "cost of publication", "first priority payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.effect, "cost of sale", "second priority payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.effect, "transportation costs", "third priority payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d", some 4⟩, [⟨.effect, "feed and care costs", "fourth priority payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/e", some 5⟩, [⟨.effect, "other costs including time and mileage", "fifth priority payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 6⟩, [⟨.duty, "department", "pay deficiency if sale proceeds inadequate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 7⟩, [⟨.duty, "department", "transmit and deposit proceeds balance", [], [], "", "", "Department of Agriculture Account", [], ""⟩,
        ⟨.procedure, "department", "hold proceeds for owner claim", [], [], "one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 8⟩, [⟨.appropriation, "department", "use unclaimed proceeds after one year", ["owner fails to claim within year"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s607_338 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "recover costs from estray sale proceeds", [], [], "", "", "ORS 607.337 (1) costs", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "pay remaining balance to person taking up", [], ["limits under ORS 607.308, 607.313(2), (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "allow only reasonable costs to person", ["delivered under ORS 607.304 (1)"], [], "", "", "", [], ""⟩,
        ⟨.effect, "State Department of Agriculture", "determination of reasonable costs is final", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "submit reasonable costs amount to arbitration", ["written request of person taking up"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "furnish names of five arbitrators", ["submitted to arbitration"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person taking up animal", "appoint one arbitrator from list", [], [], "within five days of receiving list", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "appoint one arbitrator", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "two appointed arbitrators", "jointly appoint third arbitrator from list", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "two appointed arbitrators", "give written notice of third appointment", [], [], "no later than five days", "", "", [], ""⟩,
        ⟨.power, "board of arbitration", "hear witnesses, inspect, decide reasonable costs", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "decision of arbitrators", "is final", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of arbitration", "give written notice of decision", [], [], "within 30 days of appointment", "", "", [], ""⟩,
        ⟨.duty, "person taking up animal", "pay $150 arbitration fee to department", [], [], "at time of written request", "$150 fee", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "pay each appointed arbitrator $50", [], [], "", "$50 each", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "State Department of Agriculture", "pay remaining sale proceeds to owner", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "State Department of Agriculture", "all rights to proceeds vest in department", ["owner fails to establish right", "within one year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.exemption, "State Department of Agriculture", "not required to pay if proceeds insufficient", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s607_339 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.exemption, "State Department of Agriculture", "not liable for proceeds payment or custody", [], ["gross negligence"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_341 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "justice courts", "concurrent jurisdiction with circuit courts", [], [], "", "", "ORS 607.303 to 607.341 violations", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_344 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.definition, "freshly branded", "animal with brand not peeled or healed", [], [], "", "", "ORS 607.345 to 607.360", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_345 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.prohibition, "any person", "interfere with range calves or colts", [], ["accompanied by mothers"], "", "", "under seven months old", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.prohibition, "any person", "sell freshly branded cattle or horses", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s607_350 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "person separating calves or colts", "produce mother of each animal on demand", [], [], "within reasonable time", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_355 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "animals held in violation", "considered estray animals", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "nearest stock inspector", "cause animals disposed of as estrays", ["upon learning of violation"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_360 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.exemption, "calves of milch cows", "ORS 607.345 to 607.355 do not apply", ["furnish milk for household or dairy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.exemption, "freshly branded animal", "ORS 607.345 to 607.355 do not apply", ["prior recorded brand", "legal bill of sale"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.exemption, "young animals under 10 months", "ORS 607.345 to 607.355 do not apply", ["accompanied by mothers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.exemption, "animals other than cattle or horses", "ORS 607.345 to 607.355 do not apply", ["run at large on public range"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s607_365 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.prohibition, "nonowner", "drive or take domestic animal from range", [], ["owner"], "", "more than 10 miles", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.penalty, "violator", "liable to owner for all damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s607_505 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "any person", "permit livestock at large on Klamath highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.definition, "state highway", "highways controlled by Department of Transportation", [], [], "", "", "this section", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s607_510 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.prohibition, "any person", "allow livestock on Oregon Coast Highway part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.prohibition, "any person", "allow livestock on Alsea Highway part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.prohibition, "any person", "allow livestock on Corvallis-Newport Highway part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.prohibition, "any person", "allow livestock on Salmon River Highway part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 4⟩, [⟨.prohibition, "any person", "allow livestock on Wilson River Highway part", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s607_515 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.prohibition, "any person", "permit livestock at large on specified highway", [], [], "", "", "Canyonville to Umpqua National Forest", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_520 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.prohibition, "owner or possessor", "permit livestock at large on highway", [], [], "", "", "Washington County", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s607_527 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.prohibition, "any person", "drive or graze livestock on interstate right-of-way", [], ["case of emergency", "subsection (2) permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.power, "Director of Transportation", "issue written permits for interstate herding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s607_992 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.penalty, "intentional, knowing or reckless violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.penalty, "violator not acting intentionally, knowingly, recklessly", "Class B violation", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/a", some 3⟩, [⟨.penalty, "violator not acting intentionally, knowingly, recklessly", "Class D violation", [], ["previous conviction for ORS 607.045"], "", "", "violates ORS 607.045", [], ""⟩,
        ⟨.definition, "previous conviction", "conviction entered before current violation", [], [], "", "", "paragraph (a)", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 4⟩, [⟨.effect, "presumptive fine", "sixty dollars", [], [], "", "$60", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s607_005, c_s607_007, c_s607_008, c_s607_018, c_s607_021, c_s607_024, c_s607_028, c_s607_032, c_s607_044, c_s607_045, c_s607_051, c_s607_055, c_s607_080, c_s607_085, c_s607_261, c_s607_300, c_s607_303, c_s607_304, c_s607_308, c_s607_311, c_s607_313, c_s607_321, c_s607_328, c_s607_332, c_s607_336, c_s607_337, c_s607_338, c_s607_339, c_s607_341, c_s607_344, c_s607_345, c_s607_350, c_s607_355, c_s607_360, c_s607_365, c_s607_505, c_s607_510, c_s607_515, c_s607_520, c_s607_527, c_s607_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s607_005, c_s607_007, c_s607_008, c_s607_018, c_s607_021, c_s607_024, c_s607_028, c_s607_032, c_s607_044, c_s607_045, c_s607_051, c_s607_055, c_s607_080, c_s607_085, c_s607_261, c_s607_300, c_s607_303, c_s607_304, c_s607_308, c_s607_311, c_s607_313, c_s607_321, c_s607_328, c_s607_332, c_s607_336, c_s607_337, c_s607_338, c_s607_339, c_s607_341, c_s607_344, c_s607_345, c_s607_350, c_s607_355, c_s607_360, c_s607_365, c_s607_505, c_s607_510, c_s607_515, c_s607_520, c_s607_527, c_s607_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T607.N0
