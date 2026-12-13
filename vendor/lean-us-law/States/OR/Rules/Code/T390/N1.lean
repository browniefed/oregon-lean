import UsLaw.Kernel.Norm
import States.OR.Code.T390.S0

namespace States.OR.Rules.Code.T390.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T390.«s390.835»
noncomputable abbrev x1 : Sec := States.OR.Code.T390.«s390.845»
noncomputable abbrev x2 : Sec := States.OR.Code.T390.«s390.848»
noncomputable abbrev x3 : Sec := States.OR.Code.T390.«s390.851»
noncomputable abbrev x4 : Sec := States.OR.Code.T390.«s390.855»
noncomputable abbrev x5 : Sec := States.OR.Code.T390.«s390.865»
noncomputable abbrev x6 : Sec := States.OR.Code.T390.«s390.875»
noncomputable abbrev x7 : Sec := States.OR.Code.T390.«s390.885»
noncomputable abbrev x8 : Sec := States.OR.Code.T390.«s390.895»
noncomputable abbrev x9 : Sec := States.OR.Code.T390.«s390.905»
noncomputable abbrev x10 : Sec := States.OR.Code.T390.«s390.910»
noncomputable abbrev x11 : Sec := States.OR.Code.T390.«s390.915»
noncomputable abbrev x12 : Sec := States.OR.Code.T390.«s390.925»
noncomputable abbrev x13 : Sec := States.OR.Code.T390.«s390.930»
noncomputable abbrev x14 : Sec := States.OR.Code.T390.«s390.932»
noncomputable abbrev x15 : Sec := States.OR.Code.T390.«s390.934»
noncomputable abbrev x16 : Sec := States.OR.Code.T390.«s390.936»
noncomputable abbrev x17 : Sec := States.OR.Code.T390.«s390.938»
noncomputable abbrev x18 : Sec := States.OR.Code.T390.«s390.940»
noncomputable abbrev x19 : Sec := States.OR.Code.T390.«s390.950»
noncomputable abbrev x20 : Sec := States.OR.Code.T390.«s390.956»
noncomputable abbrev x21 : Sec := States.OR.Code.T390.«s390.959»
noncomputable abbrev x22 : Sec := States.OR.Code.T390.«s390.962»
noncomputable abbrev x23 : Sec := States.OR.Code.T390.«s390.965»
noncomputable abbrev x24 : Sec := States.OR.Code.T390.«s390.968»
noncomputable abbrev x25 : Sec := States.OR.Code.T390.«s390.971»
noncomputable abbrev x26 : Sec := States.OR.Code.T390.«s390.974»
noncomputable abbrev x27 : Sec := States.OR.Code.T390.«s390.977»
noncomputable abbrev x28 : Sec := States.OR.Code.T390.«s390.980»
noncomputable abbrev x29 : Sec := States.OR.Code.T390.«s390.983»
noncomputable abbrev x30 : Sec := States.OR.Code.T390.«s390.986»
noncomputable abbrev x31 : Sec := States.OR.Code.T390.«s390.989»
noncomputable abbrev x32 : Sec := States.OR.Code.T390.«s390.990»
noncomputable abbrev x33 : Sec := States.OR.Code.T390.«s390.992»
noncomputable abbrev x34 : Sec := States.OR.Code.T390.«s390.995»
noncomputable abbrev x35 : Sec := States.OR.Code.T390.«s390.997»

noncomputable def c_s390_835 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.purpose, "people of Oregon", "highest use is recreation and wildlife", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "maintain free-flowing water quantities", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "construct dam or reservoir on waters", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "construct or use water diversion facility", [], ["prior right", "permitted by commission"], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "administer and enforce subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.prohibition, "any person", "fill, remove, alter beds or banks", [], ["recreational prospecting", "permitted by Director"], "", "", "", [], ""⟩,
        ⟨.power, "Director of State Lands", "administer and enforce subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.power, "Director of State Lands", "issue temporary permit for bed alteration", ["emergency circumstances"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of State Lands", "include permit conditions after agency consultation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "emergency circumstances", "prompt action needed to prevent harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 5⟩, [⟨.right, "adversely affected person", "appeal permit grant or denial", [], [], "", "", "ORS 196.835", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 6⟩, [⟨.exemption, "Fish and Wildlife Commission", "authority over passage, propagation, management unaffected", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Water Resources Commission", "authority to maintain stream gauges unaffected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 7⟩, [⟨.power, "Water Resources Commission", "issue water right for consumption", ["necessity found", "required findings made"], [], "", "<=0.005 cfs or 0.1 cfs", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 8⟩, [⟨.procedure, "Water Resources Commission", "find free-flowing character not significantly impaired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 9⟩, [⟨.procedure, "Water Resources Commission", "find water right consistent with law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/c", some 10⟩, [⟨.procedure, "Water Resources Commission", "find diversion consistent with statutory purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/d", some 11⟩, [], true⟩,
    ⟨⟨x0, "6/d/A", some 12⟩, [⟨.procedure, "Water Resources Commission", "find human consumption applicant lacks alternatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/d/B", some 13⟩, [⟨.procedure, "Water Resources Commission", "find denial causes loss of expectations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/d/C", some 14⟩, [⟨.procedure, "Water Resources Commission", "find diversion includes monitoring equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/e", some 15⟩, [], true⟩,
    ⟨⟨x0, "6/e/A", some 16⟩, [⟨.procedure, "Water Resources Commission", "find livestock right prevents stream watering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/e/B", some 17⟩, [⟨.procedure, "Water Resources Commission", "find livestock applicant lacks alternatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/e/C", some 18⟩, [⟨.procedure, "Water Resources Commission", "find livestock excluded from stream zone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 19⟩, [⟨.duty, "Water Resources Commission", "consider existing or potential cumulative impacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 20⟩, [⟨.prohibition, "Water Resources Commission", "allow consumption exceeding flow limits", [], ["agencies unanimously agree", "flows unimpaired"], "", "<=1% flow or 1 cfs", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/a", some 21⟩, [], true⟩,
    ⟨⟨x0, "8/b", some 22⟩, [], true⟩,
    ⟨⟨x0, "9/a", some 24⟩, [⟨.exemption, "ground water application", "provisions of section do not apply", [], ["director finds surface flows reduced"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/b", some 25⟩, [⟨.duty, "Water Resources Department", "review ground water applications for reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/c", some 26⟩, [⟨.duty, "Water Resources Department", "consider timing and specified hydrologic factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/d", some 27⟩, [⟨.duty, "Water Resources Director", "issue order denying application", ["reduction found"], ["mitigation provided", "finding overcome"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/d/A", some 28⟩, [], true⟩,
    ⟨⟨x0, "9/d/B", some 29⟩, [], true⟩,
    ⟨⟨x0, "9/e", some 30⟩, [⟨.duty, "Water Resources Director", "issue order approving application", ["no reduction found", "requirements met"], ["subsection (13)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/f", some 31⟩, [⟨.procedure, "any person", "protest ground water order", [], [], "", "", "ground water application procedures", [], ""⟩], true⟩,
    ⟨⟨x0, "9/g", some 32⟩, [⟨.duty, "Water Resources Director", "condition permit to allow use regulation", [], [], "issued after July 19, 1995", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/h", some 33⟩, [⟨.exemption, "ground water user", "exempt uses under ORS 537.545 unaffected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 34⟩, [⟨.power, "Commission or Director", "include mitigation conditions in water permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 35⟩, [⟨.duty, "Commission or Director", "administer water laws conforming with section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 36⟩, [⟨.definition, "measurably reduce", "reduction exceeding 1% flow or 1 cfs", [], ["agencies unanimously agree", "flows unimpaired"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12/a", some 37⟩, [], true⟩,
    ⟨⟨x0, "12/b", some 38⟩, [], true⟩,
    ⟨⟨x0, "13", some 39⟩, [⟨.procedure, "Water Resources Director", "make required findings before authorizing appropriation", ["amounts up to subsection 12"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/a", some 40⟩, [⟨.procedure, "Water Resources Director", "find appropriation will not impair flows", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/b", some 41⟩, [⟨.procedure, "Water Resources Director", "find appropriation consistent with water laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/c", some 42⟩, [⟨.procedure, "Water Resources Director", "find appropriation consistent with statutory purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 43⟩, [⟨.prohibition, "any person", "placer mine on scenic waterway waters", [], ["recreational placer mining"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 44⟩, [⟨.exemption, "recreational prospector", "obtain permit for minor alteration", [], [], "", "<1 cu yd site; <=5 cu yd yr", "", [], ""⟩,
        ⟨.prohibition, "recreational prospector", "recreational prospecting where fish eggs present", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 45⟩, [⟨.effect, "recreational placer mining", "must comply with ORS chapter 196", [], ["recreational prospecting without permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 46⟩, [], true⟩,
    ⟨⟨x0, "17/a", some 47⟩, [⟨.prohibition, "recreational placer miner", "dam, divert waterway, or obstruct fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/b", some 48⟩, [⟨.prohibition, "recreational placer miner", "nozzle, sluice, dig outside wet perimeter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/c", some 49⟩, [⟨.prohibition, "recreational placer miner", "move boulders, logs except by hand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/d", some 50⟩, [⟨.prohibition, "recreational placer miner", "disturb rooted or embedded woody plants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/e", some 51⟩, [⟨.prohibition, "recreational placer miner", "excavate from streambank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/f", some 52⟩, [⟨.duty, "recreational placer miner", "level pits, piles, furrows upon leaving", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/g", some 53⟩, [⟨.prohibition, "recreational placer miner", "operate suction dredge without DEQ permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/h", some 54⟩, [⟨.prohibition, "recreational placer miner", "conduct mining on federal lands unlawfully", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/i", some 55⟩, [⟨.prohibition, "recreational placer miner", "impede boating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/j", some 56⟩, [⟨.prohibition, "recreational placer miner", "dredge near residence or campground overnight", [], ["federal mining site"], "6 p.m. to 8 a.m.", "", "within 500 feet", [], ""⟩], true⟩,
    ⟨⟨x0, "17/k", some 57⟩, [⟨.prohibition, "recreational placer miner", "dredge in designated swimming area", [], ["federal mining site"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 58⟩, [], true⟩,
    ⟨⟨x0, "18/a", some 59⟩, [⟨.definition, "Bed", "land within wet perimeter and gravel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18/b", some 60⟩, [⟨.definition, "Prospecting", "search for minerals using nonmotorized methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18/c", some 61⟩, [⟨.definition, "Recreational placer mining", "defined mining with dredge under size limits", [], ["recreational prospecting without permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18/d", some 62⟩, [⟨.definition, "Wet perimeter", "underwater area or surrounded gravel island", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62]⟩

noncomputable def c_s390_845 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "State Parks and Recreation Department", "administer scenic waterways to protect values", [], ["ORS 390.835"], "", "", "", [], ""⟩,
        ⟨.duty, "State Parks and Recreation Department", "emphasize aesthetic, wildlife, and recreation features", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "State Parks and Recreation Department", "adopt rules governing related adjacent land | proc:ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.prohibition, "any person", "construct roads, railroads, or utilities", [], ["necessary for uses", "department approval"], "", "", "within scenic waterway", [], ""⟩,
        ⟨.duty, "department", "require sharing of land and airspace", ["practicable"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "locate roads, railroads, utilities to minimize disturbance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.duty, "harvester", "harvest forest crops maintaining natural beauty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.duty, "occupants of adjacent land", "avoid pollution of scenic waterway waters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.prohibition, "any person", "disturb surface for prospecting or mining", [], ["department approval under subsection 4 or 5"], "", "", "related adjacent land", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 6⟩, [⟨.prohibition, "any person", "erect commercial or industrial structures", [], ["department approval under subsection 4 or 5", "existing use"], "", "", "related adjacent land", [], ""⟩,
        ⟨.duty, "any person", "erect structures in harmony with natural beauty", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "construct or maintain visible outdoor advertising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 7⟩, [⟨.prohibition, "any person", "put adjacent land to prohibited uses", [], ["written notice 1 year prior", "emergency public safety"], "", "", "", [], ""⟩,
        ⟨.permission, "owner of land", "act in emergencies without prior notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 8⟩, [⟨.duty, "department", "determine if proposal impairs natural beauty", [], [], "upon receipt of notice", "", "", [], ""⟩,
        ⟨.duty, "department", "notify owner in writing to proceed", ["proposal does not impair natural beauty"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "notify owner; delay proposal 1 year", ["proposal substantially impairs natural beauty"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 9⟩, [⟨.permission, "department and owner", "agree upon modifications of proposal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 10⟩, [⟨.power, "department", "acquire land or interests by purchase, gift, exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 11⟩, [⟨.duty, "department", "enter negotiations upon owner's written request", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "owner", "submit written plan setting forth proposed uses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department or owner", "give written notice terminating negotiations", [], [], "3 months after request", "", "", [], ""⟩,
        ⟨.permission, "owner", "use land in conformity with submitted plan", [], [], "9 months after termination notice", "", "", [], ""⟩,
        ⟨.effect, "land use agreement", "terminable upon 1 year's written notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 12⟩, [], true⟩,
    ⟨⟨x1, "6/a", some 13⟩, [⟨.power, "department", "institute condemnation proceedings", [], ["agreement entered", "proposal abandoned"], "9 months after proposal notice; with WRC concurrence", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b", some 14⟩, [⟨.power, "department", "institute condemnation proceedings", ["land used in violation", "with WRC concurrence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/c", some 15⟩, [⟨.power, "department", "institute condemnation proceedings", ["land use impairs beauty without notice", "with WRC concurrence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 16⟩, [⟨.prohibition, "owner of land", "receive condemnation award for improvements", ["constructed after December 3, 1970"], ["1 year notice given", "department approval"], "", "", "", [], ""⟩,
        ⟨.right, "owner of land", "receive at least December 3, 1970 value", ["owned land continuously for 2 years prior"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "acquire scenic easement by condemnation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/a", some 17⟩, [⟨.effect, "beneficial water use right", "not affected by condemnation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/b", some 18⟩, [⟨.right, "owner of other land", "retain access to lake or river", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 19⟩, [⟨.duty, "department", "provide copies of rules upon written request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 20⟩, [⟨.duty, "department", "furnish copy of notice upon written request", [], [], "", "at member's expense", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 21⟩, [⟨.power, "department", "enter agreement with tribe or government agency", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s390_848 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "State Parks and Recreation Department", "establish pass system by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Parks and Recreation Department", "establish reasonable pass fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Parks and Recreation Department", "establish form of proof of fee payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "pass system", "include issuance by governmental entities or private persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "department", "issue annual passes without charge", [], [], "", "", "abutting property owners and immediate family", [], ""⟩,
        ⟨.exemption, "minority interest holders", "no free pass for entity owning land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.appropriation, "department", "moneys continually appropriated for specified purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 4⟩, [⟨.appropriation, "department", "pass system operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 5⟩, [⟨.appropriation, "department", "river-user oriented law enforcement services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 6⟩, [⟨.appropriation, "department", "river recreation information and education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/d", some 7⟩, [⟨.appropriation, "department", "developing and maintaining river recreation facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/e", some 8⟩, [⟨.appropriation, "department", "maintenance, enhancement, protection of scenic waterway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 9⟩, [⟨.effect, "use of moneys", "limited to designated Deschutes River areas", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s390_851 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "any person", "boat, camp, fish without pass", [], ["appropriate pass issued"], "", "", "scenic portions of Deschutes River", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.exemption, "peace officers and government employees", "exempt while discharging official duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.exemption, "Warm Springs Tribal members", "exempt from pass requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.penalty, "violator", "Class C violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s390_855 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "State Parks and Recreation Department", "study and recommend additional scenic waterways", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "designate additional scenic waterways", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Parks and Recreation Department", "consult specified agencies and conduct hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "criterion 1", "river relatively free-flowing and scene pleasing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "criterion 2", "river and setting possess outstanding values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.effect, "criterion 3", "river large enough to sustain recreation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s390_865 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "designation of scenic waterway", "effective day after legislative adjournment sine die", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "disapprove designation by joint resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_875 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.permission, "governing body", "transfer public land to department jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "administer transferred land as scenic waterway", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body", "administer nontransferred land consistent with act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_885 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "State Parks and Recreation Department", "accept property title in exchange for land", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Parks and Recreation Department", "exchange properties of approximately equal value", ["practicable"], [], "", "", "", [], ""⟩,
        ⟨.power, "State Parks and Recreation Department", "equalize unequal values with cash or property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_895 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "State Parks and Recreation Department", "use available federal moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_905 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "ORS 390.805 to 390.925", "does not affect other agencies' jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "other state agencies", "endeavor to act consistently with act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_910 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "State Parks and Recreation Department", "enter intergovernmental agreements to form advisory committees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "intergovernmental agreement", "provide committee membership for county representative", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "choose county representative from recommendations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_915 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "assessor", "value encumbered property less easement reduction | proc:ORS 308.232", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "scenic easement", "exempt from assessment and taxation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_925 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "State Parks and Recreation Department", "obtain injunctions and relief against violations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_930 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "Managing agencies", "specified state, federal, tribal, local entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x13, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x13, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x13, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x13, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x13, "2", some 10⟩, [⟨.definition, "Recreation area", "Deschutes River Scenic Waterway Recreation Area", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s390_932 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.establishment, "Legislature", "creates Deschutes River Scenic Waterway Recreation Area", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_934 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "State Parks and Recreation Department", "manage recreation area in cooperation with agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "State Parks and Recreation Department", "adopt management plan by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Parks and Recreation Department", "implement plan and prepare budget", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s390_936 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "State Parks and Recreation Department", "adopt rules to administer provisions | proc:ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_938 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "managing agencies", "allow compatible existing uses and recreation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "managing agencies", "stress segment design and facility development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x17, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x17, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x17, "2/g", some 8⟩, [], true⟩,
    ⟨⟨x17, "3", some 9⟩, [⟨.duty, "managing agencies", "consider other options before restricting access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 10⟩, [⟨.duty, "managing agencies", "place special emphasis on wildfire protection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 11⟩, [⟨.duty, "managing agencies", "permanently adopt 1986 fire season rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 12⟩, [⟨.duty, "managing agencies", "require boater passes contain specified information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c", some 13⟩, [⟨.duty, "managing agencies", "establish entry information centers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/d", some 14⟩, [⟨.duty, "managing agencies", "conduct cadet patrols to facilitate compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s390_940 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "department and managing agencies", "manage recreation area according to statutes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "federal and tribal agencies", "encouraged to manage lands consistently", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_950 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.other, "Legislature", "title is Oregon Recreation Trails System Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_956 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.purpose, "Legislature", "establish trails near urban and scenic areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.purpose, "Legislature", "provide recreation trail system and designation methods", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s390_959 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "system of Oregon recreation trails", "composed of established trails", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Parks and Recreation Department", "establish uniform marker for trails system", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_962 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "State Parks and Recreation Department", "establish Oregon recreation trails over public lands", ["trails meet criteria", "consent given"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.power, "State Parks and Recreation Department", "establish Oregon recreation trails over private lands", ["trails meet criteria", "statutory limitations met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 3⟩, [⟨.duty, "State Parks and Recreation Department", "give special recognition to urban trail needs", [], [], "", "", "in establishing trails", [], ""⟩,
        ⟨.duty, "State Parks and Recreation Department", "designate primary permitted trail travel modes", [], [], "upon establishing trail", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 4⟩, [⟨.definition, "primary kind of trail", "footpath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 5⟩, [⟨.definition, "primary kind of trail", "horseback riding trail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 6⟩, [⟨.definition, "primary kind of trail", "bicycle path", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 7⟩, [⟨.effect, "ORS 390.950 to 390.989", "does not affect consistent motorized trail statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s390_965 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "State Parks and Recreation Department", "establish trails after public meetings", [], [], "", "", "planned trail areas", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "State Parks and Recreation Department", "emphasize trail development across public lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.prohibition, "State Parks and Recreation Department", "cross private residential land within 300 feet", [], ["consent of owner"], "", "300 feet", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.duty, "State Parks and Recreation Department", "select trails minimizing adverse effects on neighbors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [⟨.duty, "State Parks and Recreation Department", "harmonize trail development with compatible use plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 5⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 6⟩, [⟨.procedure, "department", "consider proposed route and permitted travel modes", [], [], "before establishing trail; at public meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 7⟩, [⟨.procedure, "department", "consider adjacent scenic or cultural areas", [], [], "before establishing trail; at public meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 8⟩, [⟨.procedure, "department", "consider characteristics making proposed trail suitable", [], [], "before establishing trail; at public meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/d", some 9⟩, [⟨.procedure, "department", "consider land ownership status and current use", [], [], "before establishing trail; at public meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/e", some 10⟩, [⟨.procedure, "department", "consider estimated land acquisition costs", [], [], "before establishing trail; at public meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/f", some 11⟩, [⟨.procedure, "department", "consider trail development and maintenance plans", [], [], "before establishing trail; at public meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/g", some 12⟩, [⟨.procedure, "department", "consider policing problems and adjacent private hazards", [], [], "before establishing trail; at public meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/h", some 13⟩, [⟨.procedure, "department", "consider anticipated public and private participation", [], [], "before establishing trail; at public meeting", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s390_968 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "State Parks and Recreation Department", "select rights of way for designated trails", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "State Parks and Recreation Department", "locate rights of way protecting natural features", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "State Parks and Recreation Department", "avoid highways developments and conflicting activities", [], [], "", "", "in so far as reasonably practicable", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 3⟩, [⟨.effect, "trail right of way", "does not limit lawful adjacent land use", [], ["by agreement or zoning law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 4⟩, [⟨.procedure, "department and federal agency", "agree on trail right of way location", [], [], "", "", "across federal lands", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 5⟩, [⟨.duty, "department", "endeavor to obtain local and council advice", [], [], "", "", "in selecting right of way", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 6⟩, [⟨.duty, "department", "hold public hearing in area of selection", [], [], "", "", "area where selection is made", [], ""⟩,
        ⟨.power, "department", "revise location and width of right of way", ["federal consent", "after hearing", "advice considered"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s390_971 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.power, "State Parks and Recreation Department", "enter cooperative agreements for trail management", [], [], "", "", "within administered trail boundaries", [], ""⟩,
        ⟨.duty, "parties to agreement", "make temporary relocation provision for commercial forestry", [], [], "", "", "commercial forestland crossings", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.power, "State Parks and Recreation Department", "acquire lands or interests in lands", [], [], "", "", "within administered trail boundaries", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 3⟩, [⟨.power, "State Parks and Recreation Department", "exchange state-owned property for trail land", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "exchanged properties", "must be of approximately equal value", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department or grantor", "equalize exchanged values by paying cash", ["values not approximately equal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 4⟩, [⟨.duty, "department", "attempt cooperative agreements for outside trail lands", [], [], "", "", "outside state or federal boundaries", [], ""⟩,
        ⟨.power, "department", "acquire private lands or interests therein", ["agreements not entered within one year"], [], "after one year from selection", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 5⟩, [⟨.duty, "department", "administer trails to retain natural features", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "provide campsites shelters and related facilities", [], [], "", "", "along trails in remote areas", [], ""⟩,
        ⟨.power, "department", "permit compatible utility or motor vehicle crossings", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "general public", "use motorized vehicles along Oregon recreation trails", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "authorize motorized vehicle use for emergencies access", [], [], "", "", "", [], ""⟩,
        ⟨.right, "private landowner or agents", "use motorized vehicles in accordance with agreement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "state laws and regulations", "continue applying to trail lands", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 390.950 to 390.989", "does not prohibit pre-existing private roads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 6⟩, [⟨.duty, "department", "endeavor to induce youth work project agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 7⟩, [⟨.duty, "department", "endeavor to develop educational trail values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 8⟩, [⟨.duty, "department", "place and maintain criminal trespass warning signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 9⟩, [⟨.power, "department", "adopt rules governing trail protection and use", ["federal concurrence", "consultation completed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "9", some 10⟩, [⟨.power, "department", "close trails during high fire danger", ["recommendation of State Forester", "non-forest-district lands"], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "close trails to protect public safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10", some 11⟩, [⟨.exemption, "recreational trail fire land", "not considered an operation area under chapter", [], ["fire started within an operation"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s390_974 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "State Parks and Recreation Department", "consult and cooperate on available right-of-ways", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_977 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.establishment, "Oregon Recreation Trails Advisory Council", "seven-member council established", [], [], "", "7 members", "", [], ""⟩,
        ⟨.duty, "State Parks and Recreation Commission", "appoint council members for four-year terms", [], [], "", "4-year terms", "", [], ""⟩,
        ⟨.power, "State Parks and Recreation Commission", "appoint member to fill vacancy immediately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "commission and department", "consult with council on trail matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.exemption, "council members", "serve without compensation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "pay council members expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.duty, "council", "select member as chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.effect, "majority of council members", "constitutes quorum for business transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 5⟩, [⟨.procedure, "council", "meet at call of chairperson or majority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s390_980 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.appropriation, "State Parks and Recreation Department", "use federal moneys for trail purposes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Parks and Recreation Department", "receive donated funds or property for trails", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Parks and Recreation Department", "grant donated funds indemnifying adjacent landowners", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_983 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "trail easement or agreement property", "valued at real market value less reduction", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "trail easement", "exempt from assessment and taxation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_986 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "State Parks and Recreation Department", "obtain injunctions against trail law violations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_989 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.prohibition, "State Parks and Recreation Department", "exercise eminent domain under trail provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s390_990 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.penalty, "violator of ORS 390.678", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.penalty, "violator of ORS 390.124 rule", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [⟨.penalty, "violator of ORS 390.340 rule", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/d", some 4⟩, [⟨.penalty, "violator of ORS 390.729", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/e", some 5⟩, [⟨.penalty, "violator of ORS 390.845 rule", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 6⟩, [⟨.penalty, "violator of park speed limit rule", "penalties provided under ORS 811.109", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s390_992 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.penalty, "violator of listed coastal statutes", "civil penalty up to $10,000 per day", [], [], "", "up to $10000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.power, "State Parks and Recreation Department", "obtain injunctions against coastal statute violators", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s390_995 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.penalty, "violator of ORS 390.640", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.penalty, "violator of trail rules", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.penalty, "violator of ocean shore provisions", "Class B misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "each day of ocean shore violation", "considered separate offense", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s390_997 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "person convicted of bias crime", "enter State Parks lands or waters", [], [], "six months to five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "court", "notify department of conviction judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 3⟩, [⟨.exemption, "convicted person performing community service", "ban on entering department property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 4⟩, [⟨.exemption, "convicted person", "ban on State Capitol State Park", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s390_835, c_s390_845, c_s390_848, c_s390_851, c_s390_855, c_s390_865, c_s390_875, c_s390_885, c_s390_895, c_s390_905, c_s390_910, c_s390_915, c_s390_925, c_s390_930, c_s390_932, c_s390_934, c_s390_936, c_s390_938, c_s390_940, c_s390_950, c_s390_956, c_s390_959, c_s390_962, c_s390_965, c_s390_968, c_s390_971, c_s390_974, c_s390_977, c_s390_980, c_s390_983, c_s390_986, c_s390_989, c_s390_990, c_s390_992, c_s390_995, c_s390_997]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s390_835, c_s390_845, c_s390_848, c_s390_851, c_s390_855, c_s390_865, c_s390_875, c_s390_885, c_s390_895, c_s390_905, c_s390_910, c_s390_915, c_s390_925, c_s390_930, c_s390_932, c_s390_934, c_s390_936, c_s390_938, c_s390_940, c_s390_950, c_s390_956, c_s390_959, c_s390_962, c_s390_965, c_s390_968, c_s390_971, c_s390_974, c_s390_977, c_s390_980, c_s390_983, c_s390_986, c_s390_989, c_s390_990, c_s390_992, c_s390_995, c_s390_997].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T390.N1
