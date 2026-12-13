import UsLaw.Kernel.Norm
import States.OR.Code.T542.S0

namespace States.OR.Rules.Code.T542.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T542.«s542.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T542.«s542.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T542.«s542.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T542.«s542.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T542.«s542.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T542.«s542.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T542.«s542.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T542.«s542.075»
noncomputable abbrev x8 : Sec := States.OR.Code.T542.«s542.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T542.«s542.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T542.«s542.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T542.«s542.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T542.«s542.210»
noncomputable abbrev x13 : Sec := States.OR.Code.T542.«s542.510»
noncomputable abbrev x14 : Sec := States.OR.Code.T542.«s542.520»
noncomputable abbrev x15 : Sec := States.OR.Code.T542.«s542.550»
noncomputable abbrev x16 : Sec := States.OR.Code.T542.«s542.610»
noncomputable abbrev x17 : Sec := States.OR.Code.T542.«s542.620»
noncomputable abbrev x18 : Sec := States.OR.Code.T542.«s542.630»
noncomputable abbrev x19 : Sec := States.OR.Code.T542.«s542.750»

noncomputable def c_s542_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "cooperation between state and federal authorities", "utilize land, water, and power resources", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "contract with federal agency for water investigations", ["approved by Governor"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Water Resources Commission", "bear expense proportion exceeding federal party's proportion", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "ORS 542.010 to 542.050", "induce beneficial use of water", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Water Resources Commission", "prepare report on feasibility and costs", [], [], "as soon as practicable", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "have report printed and distributed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Department", "keep maps, plans, and reports open to public", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Water Resources Commission", "withhold unappropriated water for project under investigation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "withhold water until investigation costs repaid", ["feasible project", "construction funds not provided"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "issue permit without requiring repayment", ["cooperating party provides construction funds"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Water Resources Commission", "approve conflicting permit to appropriate water", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Water Resources Commission", "assign plans or information", [], ["order after hearing interested parties"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Water Resources Commission", "remit returned moneys to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "returned moneys", "credited to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s542_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Water Resources Commission", "grant permits for segregated minor project portions", [], ["serious interference with balance of project"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Water Resources Commission", "establish gauging stations on streams", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "make surveys and profiles for power development", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "prepare topographic maps of adjacent territory", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "record maps and information in department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "publish summary of information for public", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "enter contracts to carry out surveys economically", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.right, "persons employed under ORS 542.060", "enter and cross all lands in state", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "persons employed under ORS 542.060", "do no unnecessary damage to private property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Water Resources Commission", "identify qualifying water projects; recommend funding", ["Governor approves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "existing project", "eligible for funding under subsection (1)", [], [], "identified within five years operable", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s542_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "Water Resources Commission", "cooperate with federal agencies; enter contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "State Treasurer", "credit Federal Waterpower Act moneys to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "Water Resources Commission", "accept and expend hydrologic investigation moneys", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "keep received moneys in separate accounts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "keep true and full accounting", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "declare public necessity for Willamette River works", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Water Resources Commission", "act for state regarding Willamette Project", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s542_210 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.permission, "United States and authorized agencies", "construct dams and structures in Rogue River", ["comply with Oregon laws"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "United States and authorized agencies", "place fish-interfering structure in Rogue River", [], [], "", "", "specified reach to Pacific Ocean", [], ""⟩,
        ⟨.prohibition, "any person", "construct structure in Rogue River bed", [], ["authorized by section"], "", "", "below Jackson County line", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_510 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "Legislative Assembly", "ratifies Goose Lake Compact as state law", ["compact effective under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "Goose Lake Compact", "becomes effective", ["ratified by Oregon, California", "consented by Congress"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s542_520 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "A", some 0⟩, [⟨.purpose, "compacting states", "facilitate orderly development of basin water resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "B", some 1⟩, [⟨.purpose, "compacting states", "further cooperation; prohibit unconsented water export", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1", some 4⟩, [], true⟩,
    ⟨⟨x14, "_1/A", some 5⟩, [⟨.definition, "Goose Lake Basin", "drainage area delineated on official map", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/B", some 6⟩, [⟨.definition, "Person", "Oregon, California, individual or other entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/C", some 7⟩, [⟨.definition, "Water, waters or water resources", "surface or subsurface water in basin", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_2", some 8⟩, [], true⟩,
    ⟨⟨x14, "_2/A", some 9⟩, [⟨.effect, "compacting states", "recognize existing vested basin water rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_2/B", some 10⟩, [⟨.effect, "Goose Lake Compact", "does not affect basin appropriation laws", [], ["as provided in Article III"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_2/C", some 11⟩, [⟨.prohibition, "any person", "export basin water without both legislatures' consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_2/D", some 12⟩, [⟨.right, "person", "construct and operate interstate water facilities", ["appropriation secured under applicable state laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_2/E", some 13⟩, [⟨.effect, "interstate water facilities", "subject to laws of constructing state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_3", some 14⟩, [⟨.effect, "Goose Lake Compact", "no commission needed to administer compact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_4", some 15⟩, [⟨.permission, "legislatures of California and Oregon", "terminate compact at any time", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "established compact rights", "continue unimpaired upon termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_5", some 16⟩, [⟨.right, "state", "maintain court action to protect rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_6", some 17⟩, [], true⟩,
    ⟨⟨x14, "_6/A", some 18⟩, [⟨.effect, "Goose Lake Compact", "becomes operative upon state ratifications and consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_6/B", some 19⟩, [⟨.effect, "Goose Lake Compact", "remains in effect until amended or terminated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_6/C", some 20⟩, [⟨.procedure, "proponent of amendment or termination", "file copy with specified counties", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_7", some 21⟩, [], true⟩,
    ⟨⟨x14, "_7/A", some 22⟩, [⟨.exemption, "United States of America", "water rights and powers not impaired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_7/B", some 23⟩, [⟨.exemption, "United States of America", "federal property exempt from state taxation; no payment obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_7/C", some 24⟩, [⟨.exemption, "United States of America", "federal property subject to state laws only as otherwise applicable", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s542_550 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "Columbia River Compact", "effective upon specified states' enactment and consent", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "contracting states", "promote regional natural resources management", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "agreement", "operative immediately upon state enactments and consent", [], [], "", "", "", [], ""⟩,
        ⟨.establishment, "contracting states", "create Columbia River Governance Commission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each state", "appoint six legislators to commission", [], [], "", "6 legislators; max 3 per party", "", [], ""⟩,
        ⟨.effect, "commissioner", "four-year term; holds office until qualified", [], [], "", "4 years", "", [], ""⟩,
        ⟨.procedure, "state concerned", "fill vacancy for unexpired term; remove commissioner", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commissioner", "delegate voting power in writing to deputy", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "each state", "limited to one vote", [], [], "", "1 vote", "", [], ""⟩,
        ⟨.duty, "Columbia River Governance Commission", "assess agency programs; participate in federal decisions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Columbia River Governance Commission", "recommend coordination of state police powers", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Columbia River Governance Commission", "draft and recommend Columbia River legislation", ["after consulting advisory committee"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Columbia River Governance Commission", "present legislative recommendations to Governors", [], [], "over one month before meeting", "", "", [], ""⟩,
        ⟨.duty, "Columbia River Governance Commission", "consult with and advise pertinent state agencies", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Columbia River Governance Commission", "recommend management strategies and statutory changes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Columbia River Governance Commission", "elect chairperson and vice chairperson", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Columbia River Governance Commission", "appoint and discharge officers and employees; fix compensation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Columbia River Governance Commission", "adopt rules and regulations for business", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Columbia River Governance Commission", "establish offices; meet within signatory states", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Columbia River Governance Commission", "meet at least once a year", [], [], "at least once a year", "", "", [], ""⟩,
        ⟨.effect, "commission action", "requires affirmative vote of majority of states", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "natural resource recommendations", "require majority vote of interested compacting states", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "signatory states' resource agencies", "act collaboratively as official research agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Columbia River Governance Commission", "establish advisory committee representative of interests", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "state", "state powers and conservation legislation not limited", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "report continued absence of representation to Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "signatory states", "make available annual commission funding", [], [], "", "60 percent border; 40 percent other", "", [], ""⟩,
        ⟨.effect, "annual contribution", "figured to nearest one hundred dollars", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Article X", "effective upon four states' enactment and consent", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "compact", "binding upon each state until renounced", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "renouncing state", "send six months' written notice to withdraw", [], [], "six months prior", "", "", [], ""⟩,
        ⟨.power, "Nevada or tributary state", "become contracting state by enacting compact", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "compact purposes and duties", "extend to joint programs upon state admission", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Article XII", "effective upon four states' enactment and consent", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_610 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "Legislative Assembly", "ratifies Klamath River Basin Compact as law", ["compact effective under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "Klamath River Basin Compact", "effective upon two states' ratification and consent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s542_620 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "A", some 0⟩, [⟨.purpose, "compact", "promote development and conservation of Klamath water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "B", some 1⟩, [⟨.purpose, "compact", "further intergovernmental cooperation and equitable water distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1", some 5⟩, [], true⟩,
    ⟨⟨x17, "_1/A", some 6⟩, [⟨.definition, "Klamath River Basin", "drainage area of Klamath River and tributaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/B", some 7⟩, [⟨.definition, "Upper Klamath River Basin", "drainage area upstream from state boundary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/C", some 8⟩, [⟨.definition, "Commission", "Klamath River Compact Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/D", some 9⟩, [⟨.definition, "Klamath Project", "area delineated on incorporated official map", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/E", some 10⟩, [⟨.definition, "Person", "individual or entity including either state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/F", some 11⟩, [⟨.definition, "Keno", "point on Klamath River at needle dam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/G", some 12⟩, [⟨.definition, "Water or waters", "surface waters in streams lakes or otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/H", some 13⟩, [⟨.definition, "Domestic use", "water use for sustenance sanitation municipal livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/I", some 14⟩, [⟨.definition, "Industrial use", "water use in manufacturing operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_1/J", some 15⟩, [⟨.definition, "Irrigation use", "water use for producing agricultural crops", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2", some 16⟩, [], true⟩,
    ⟨⟨x17, "_2/A", some 17⟩, [⟨.right, "vested right holders", "established water rights recognized and subsisting", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Klamath Project", "waters reasonably required for domestic irrigation uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/B", some 18⟩, [⟨.right, "any person", "acquire unappropriated water rights by appropriation", [], ["subdivision E of Article XI"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/B/1", some 19⟩, [⟨.duty, "each state", "give preference to higher use applications", ["insufficient water for conflicting applications"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/B/1/a", some 20⟩, [], true⟩,
    ⟨⟨x17, "_2/B/1/b", some 21⟩, [], true⟩,
    ⟨⟨x17, "_2/B/1/c", some 22⟩, [], true⟩,
    ⟨⟨x17, "_2/B/1/d", some 23⟩, [], true⟩,
    ⟨⟨x17, "_2/B/1/e", some 24⟩, [], true⟩,
    ⟨⟨x17, "_2/B/1/f", some 25⟩, [⟨.effect, "perfected right", "priority governed by priority in time", [], ["superiority under subdivision C"], "", "", "", [], ""⟩,
        ⟨.effect, "priority date", "date of filing water application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each state", "promptly provide commission complete application information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/B/2", some 28⟩, [], true⟩,
    ⟨⟨x17, "_2/B/2/a", some 29⟩, [⟨.prohibition, "appropriator in Oregon", "divert waters from Upper Klamath Basin", [], ["waters from Fourmile Lake drainage"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/B/2/b", some 30⟩, [⟨.duty, "water user in Oregon", "return unconsumed diverted water above Keno", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/B/3", some 31⟩, [], true⟩,
    ⟨⟨x17, "_2/B/3/a", some 32⟩, [⟨.prohibition, "appropriator in California", "take diverted waters outside Upper Basin", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/B/3/b", some 33⟩, [⟨.duty, "water user in California", "return surface return flows above Keno", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/C/1", some 35⟩, [⟨.effect, "domestic or irrigation rights", "superior to lower basin or out-of-basin", [], [], "", "", "", [], ""⟩,
        ⟨.right, "superior rights holders", "exercise rights without payment of compensation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "superior irrigation rights", "limited to 100,000 California 200,000 Oregon", [], [], "", "100,000 acres CA; 200,000 OR", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_2/C/2", some 38⟩, [⟨.right, "any person", "acquire and exercise water storage rights", ["does not interfere with superior uses"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_3", some 41⟩, [⟨.purpose, "each state", "provide efficient hydroelectric power head use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_4", some 42⟩, [], true⟩,
    ⟨⟨x17, "_4/A", some 43⟩, [⟨.right, "each state", "construct and operate interstate water facilities", [], [], "", "", "Upper Klamath River Basin", [], ""⟩], true⟩,
    ⟨⟨x17, "_4/B", some 44⟩, [⟨.duty, "state exercising interstate right", "establish operate and maintain permanent gaging stations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state exercising interstate right", "file USGS-standard station information with commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_5", some 45⟩, [], true⟩,
    ⟨⟨x17, "_5/A", some 46⟩, [⟨.right, "either state", "acquire property rights in other state", [], ["subject to commission approval"], "", "", "", [], ""⟩,
        ⟨.duty, "state receiving election request", "expeditiously acquire and convey property rights", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "requesting state", "pay all property acquisition costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_5/B", some 49⟩, [⟨.effect, "interstate facilities", "subject to host state laws", [], ["permit storage release and conveyance"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_5/C", some 50⟩, [⟨.duty, "state holding interstate property", "pay annual in-lieu taxes to subdivisions", [], [], "", "10-year average annual taxes", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_6", some 51⟩, [], true⟩,
    ⟨⟨x17, "_6/A", some 52⟩, [⟨.purpose, "states", "recognize pollution risks and need for cooperation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_6/B", some 53⟩, [], true⟩,
    ⟨⟨x17, "_6/B/1", some 54⟩, [⟨.duty, "commission", "cooperate with entities on pollution control standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_6/B/2", some 55⟩, [⟨.duty, "commission", "disseminate public pollution control information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_6/C", some 56⟩, [⟨.duty, "each state", "abate and control interstate pollution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_6/C/1", some 57⟩, [⟨.duty, "commission", "investigate and recommend corrective pollution action", ["complaint by state agency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_6/C/2", some 58⟩, [⟨.duty, "commission", "hold hearing on uncorrected pollution", ["no corrective action in reasonable time"], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "issue pollution correction order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_6/C/3", some 59⟩, [⟨.duty, "person under order", "comply with commission pollution order", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state or federal court", "enforce or review commission pollution order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_6/D", some 60⟩, [⟨.duty, "state water agencies", "make water quality data available to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_7", some 61⟩, [], true⟩,
    ⟨⟨x17, "_7/A", some 62⟩, [⟨.prohibition, "any person", "divert waters from Jenny Creek basin", ["commission determines waters required in basin"], ["vested rights as of effective date"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_7/B", some 63⟩, [⟨.duty, "each state", "exercise powers to control Klamath River flow", [], [], "", "", "downstream from hydroelectric power plant", [], ""⟩], true⟩,
    ⟨⟨x17, "_8", some 64⟩, [], true⟩,
    ⟨⟨x17, "_8/A/1", some 66⟩, [⟨.establishment, "commission", "administer Klamath River Basin Compact", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "California and Oregon", "appoint designated state representatives", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "President of United States", "appoint federal representative to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/2", some 67⟩, [⟨.right, "state representative", "one vote in commission", [], [], "", "1 vote", "", [], ""⟩,
        ⟨.duty, "federal representative", "serve as chairman without vote", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each government", "fix and pay compensation of representative", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "action by commission", "effective only if both voting members agree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/3", some 68⟩, [⟨.duty, "commission", "meet to establish formal organization", [], [], "within 60 days after effective date", "", "", [], ""⟩,
        ⟨.duty, "commission", "adopt initial rules and regulations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "establish office within Upper Klamath Basin", [], [], "", "", "Upper Klamath River Basin", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/4", some 69⟩, [⟨.duty, "commission", "appoint executive director to serve at pleasure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "executive director", "act as secretary and custodian of records", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "appoint and discharge consulting and clerical personnel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "require employees to post official bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/5", some 70⟩, [⟨.right, "public", "inspect commission records during office hours", [], [], "during established office hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/6", some 71⟩, [⟨.exemption, "member officer or employee", "civil liability for good-faith compact actions", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "member officer or employee", "civil liability for subordinate's acts", [], ["failed due care", "failed suspension action"], "", "", "", [], ""⟩,
        ⟨.prohibition, "claimant", "institute damage suit without verified written claim", [], [], "within 90 days after occurrence", "", "", [], ""⟩,
        ⟨.duty, "commission", "arrange defense of official duty suits", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "insure members officers and employees against liability", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "paragraph provisions", "impose no liability not otherwise existing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/7", some 74⟩, [⟨.power, "commission", "incur obligations and pay necessary expenses", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "commission", "pledge credit of any government", [], ["with constitutional authority of legislative body"], "", "", "", [], ""⟩,
        ⟨.prohibition, "commission", "incur obligations prior to adequate funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/8", some 75⟩, [], true⟩,
    ⟨⟨x17, "_8/A/8/a", some 76⟩, [⟨.power, "commission", "borrow accept or contract for personnel services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/8/b", some 77⟩, [⟨.power, "commission", "accept donations gifts grants equipment and services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/8/c", some 78⟩, [⟨.power, "commission", "acquire hold and dispose of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/8/d", some 79⟩, [⟨.power, "commission", "make necessary studies surveys and investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/9", some 80⟩, [⟨.right, "public", "attend all commission action meetings", [], ["management of internal affairs"], "", "", "", [], ""⟩,
        ⟨.power, "commission", "act on internal affairs in executive session", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/10", some 81⟩, [⟨.duty, "state representatives", "appoint arbitration forum upon disagreement", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "fix terms and compensation of arbitration forum", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "disagreed matters", "decided by majority of arbitration forum", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each state", "abide by arbitration forum decision", [], [], "", "", "", [], ""⟩,
        ⟨.right, "each state", "have arbitration decision reviewed by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/A/11", some 82⟩, [⟨.right, "commission", "access all properties in basin through representatives", [], [], "", "", "Klamath River Basin", [], ""⟩,
        ⟨.power, "commission", "obtain court order to enforce access right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/B/1", some 84⟩, [⟨.duty, "commission", "submit estimated expenditure budget to state Governors", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each state", "appropriate and pay half of estimated expenditures", [], [], "", "one-half", "", [], ""⟩,
        ⟨.duty, "each state", "appropriate initial sum for first meeting", [], [], "", "not less than $12,000", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/B/2", some 85⟩, [⟨.duty, "commission", "keep accurate accounts audited yearly by CPA", [], [], "yearly", "", "", [], ""⟩,
        ⟨.duty, "commission", "include audit report in annual report", [], [], "", "", "", [], ""⟩,
        ⟨.right, "public", "inspect commission accounts during office hours", [], [], "during established office hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/B/3", some 86⟩, [⟨.duty, "commission", "transmit annual report to Governors legislatures President", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/C/1", some 88⟩, [⟨.power, "commission", "adopt amend or repeal rules and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/C/2", some 89⟩, [⟨.procedure, "commission", "hold public hearing before rulemaking", [], ["internal affairs", "emergency matters"], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "give adequate advance notice of hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/C/3", some 90⟩, [⟨.power, "commission", "adopt emergency rules without prior hearing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "emergency rules", "effective for not longer than 90 days", [], [], "at most 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_8/C/4", some 91⟩, [⟨.duty, "commission", "publish rules and regulations in convenient form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_9", some 92⟩, [], true⟩,
    ⟨⟨x17, "_9/A", some 93⟩, [], true⟩,
    ⟨⟨x17, "_9/A/1", some 94⟩, [⟨.effect, "compact", "does not affect Indian water irrigation rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_9/A/2", some 95⟩, [⟨.effect, "compact", "does not deprive Indians of federal treaty rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_9/A/3", some 96⟩, [⟨.effect, "compact", "does not affect US obligations to Indians", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_9/A/4", some 97⟩, [⟨.effect, "compact", "does not alter Act of August 13 1954", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_9/B", some 98⟩, [⟨.effect, "irrigated reservation lands", "count toward 200,000 acre limitation", [], [], "", "", "Klamath Indian Reservation", [], ""⟩], true⟩,
    ⟨⟨x17, "_10", some 99⟩, [], true⟩,
    ⟨⟨x17, "_10/A", some 100⟩, [⟨.effect, "compact", "does not impair federal water rights or jurisdiction", [], ["federal implementing legislation in Article XIII"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_10/B", some 101⟩, [⟨.exemption, "United States property", "state or local taxation", [], ["provided by Act of Congress"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_10/C", some 102⟩, [⟨.effect, "federal water works", "subject to state laws only as preexisting", [], ["federal implementing legislation in Article XIII"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_10/D", some 103⟩, [⟨.effect, "compact", "does not adversely affect Crater Lake or Lava Beds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_10/E", some 104⟩, [⟨.exemption, "waterfowl management water uses", "compact provisions", [], [], "", "", "Upper Klamath River Basin", [], ""⟩,
        ⟨.effect, "compact", "does not affect Migratory Bird Conservation Act rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_11", some 105⟩, [], true⟩,
    ⟨⟨x17, "_11/A", some 106⟩, [⟨.duty, "each state and water claimants", "subject to terms of compact", [], [], "", "", "Klamath River Basin", [], ""⟩], true⟩,
    ⟨⟨x17, "_11/B", some 107⟩, [⟨.right, "either state", "maintain action in court for compact protection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_11/C", some 108⟩, [⟨.effect, "unconstitutional compact provisions", "severable from remaining valid provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_11/D", some 109⟩, [⟨.effect, "compact provisions", "self-executing and conditions of state water permits", [], ["matters requiring commission discretion"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_11/E", some 110⟩, [⟨.purpose, "states and Congress", "compact creates no precedent for other streams", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12", some 111⟩, [], true⟩,
    ⟨⟨x17, "_12/A", some 112⟩, [⟨.effect, "compact", "effective upon ratification by states and Congress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12/B", some 113⟩, [⟨.duty, "United States", "comply with requirements for post-compact developments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12/B/1", some 114⟩, [⟨.duty, "United States", "recognize and be bound by Article III(A)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12/B/2", some 115⟩, [⟨.prohibition, "United States", "impair water rights without just compensation", [], ["annual depletions exceed 340,000 acre-feet"], "", "340,000 acre-feet", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12/B/3", some 118⟩, [⟨.duty, "United States", "comply with Jenny Creek diversion limitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12/B/4", some 119⟩, [⟨.duty, "United States", "comply with limitations of Article III(B)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12/B/5", some 120⟩, [⟨.duty, "United States", "return California irrigation wastewater upstream from Keno", [], ["Secretary finds alternate plan more feasible"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12/C", some 121⟩, [⟨.right, "United States", "same compact privileges as other water users", ["exercising water rights under state law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_12/D", some 122⟩, [⟨.effect, "Act of Congress", "does not relieve compliance with state law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "_13", some 123⟩, [⟨.permission, "signatory states", "terminate compact by mutual legislative consent", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "established compact rights", "continue valid after compact termination", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 28, some 29, some 30, some 31, some 32, some 33, some 35, some 38, some 41, some 42, some 43, some 44, some 45, some 46, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 66, some 67, some 68, some 69, some 70, some 71, some 74, some 75, some 76, some 77, some 78, some 79, some 80, some 81, some 82, some 84, some 85, some 86, some 88, some 89, some 90, some 91, some 92, some 93, some 94, some 95, some 96, some 97, some 98, some 99, some 100, some 101, some 102, some 103, some 104, some 105, some 106, some 107, some 108, some 109, some 110, some 111, some 112, some 113, some 114, some 115, some 118, some 119, some 120, some 121, some 122, some 123]⟩

noncomputable def c_s542_630 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Water Resources Director", "be sole state representative administering compact", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Water Resources Director", "receive additional compensation for compact representation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Water Resources Director", "receive actual and necessary traveling expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s542_750 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Water Resources Commission", "make surveys and plans under Watershed Act", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "prepare report setting forth survey results", [], [], "as soon as practicable", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "correlate work with Natural Resources Conservation Service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "Water Resources Commission", "contract with USDA agencies for project data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "expedite project investigation to reduce construction delay", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s542_010, c_s542_020, c_s542_030, c_s542_040, c_s542_050, c_s542_060, c_s542_070, c_s542_075, c_s542_080, c_s542_090, c_s542_100, c_s542_110, c_s542_210, c_s542_510, c_s542_520, c_s542_550, c_s542_610, c_s542_620, c_s542_630, c_s542_750]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s542_010, c_s542_020, c_s542_030, c_s542_040, c_s542_050, c_s542_060, c_s542_070, c_s542_075, c_s542_080, c_s542_090, c_s542_100, c_s542_110, c_s542_210, c_s542_510, c_s542_520, c_s542_550, c_s542_610, c_s542_620, c_s542_630, c_s542_750].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T542.N0
