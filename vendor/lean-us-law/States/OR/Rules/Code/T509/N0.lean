import UsLaw.Kernel.Norm
import States.OR.Code.T509.S0

namespace States.OR.Rules.Code.T509.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T509.«s509.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T509.«s509.006»
noncomputable abbrev x2 : Sec := States.OR.Code.T509.«s509.011»
noncomputable abbrev x3 : Sec := States.OR.Code.T509.«s509.015»
noncomputable abbrev x4 : Sec := States.OR.Code.T509.«s509.019»
noncomputable abbrev x5 : Sec := States.OR.Code.T509.«s509.025»
noncomputable abbrev x6 : Sec := States.OR.Code.T509.«s509.031»
noncomputable abbrev x7 : Sec := States.OR.Code.T509.«s509.040»
noncomputable abbrev x8 : Sec := States.OR.Code.T509.«s509.070»
noncomputable abbrev x9 : Sec := States.OR.Code.T509.«s509.075»
noncomputable abbrev x10 : Sec := States.OR.Code.T509.«s509.105»
noncomputable abbrev x11 : Sec := States.OR.Code.T509.«s509.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T509.«s509.112»
noncomputable abbrev x13 : Sec := States.OR.Code.T509.«s509.115»
noncomputable abbrev x14 : Sec := States.OR.Code.T509.«s509.120»
noncomputable abbrev x15 : Sec := States.OR.Code.T509.«s509.122»
noncomputable abbrev x16 : Sec := States.OR.Code.T509.«s509.125»
noncomputable abbrev x17 : Sec := States.OR.Code.T509.«s509.130»
noncomputable abbrev x18 : Sec := States.OR.Code.T509.«s509.140»
noncomputable abbrev x19 : Sec := States.OR.Code.T509.«s509.150»
noncomputable abbrev x20 : Sec := States.OR.Code.T509.«s509.155»
noncomputable abbrev x21 : Sec := States.OR.Code.T509.«s509.160»
noncomputable abbrev x22 : Sec := States.OR.Code.T509.«s509.230»
noncomputable abbrev x23 : Sec := States.OR.Code.T509.«s509.235»
noncomputable abbrev x24 : Sec := States.OR.Code.T509.«s509.240»
noncomputable abbrev x25 : Sec := States.OR.Code.T509.«s509.245»
noncomputable abbrev x26 : Sec := States.OR.Code.T509.«s509.355»
noncomputable abbrev x27 : Sec := States.OR.Code.T509.«s509.360»
noncomputable abbrev x28 : Sec := States.OR.Code.T509.«s509.365»
noncomputable abbrev x29 : Sec := States.OR.Code.T509.«s509.370»
noncomputable abbrev x30 : Sec := States.OR.Code.T509.«s509.375»
noncomputable abbrev x31 : Sec := States.OR.Code.T509.«s509.385»
noncomputable abbrev x32 : Sec := States.OR.Code.T509.«s509.415»
noncomputable abbrev x33 : Sec := States.OR.Code.T509.«s509.505»
noncomputable abbrev x34 : Sec := States.OR.Code.T509.«s509.510»
noncomputable abbrev x35 : Sec := States.OR.Code.T509.«s509.515»
noncomputable abbrev x36 : Sec := States.OR.Code.T509.«s509.580»
noncomputable abbrev x37 : Sec := States.OR.Code.T509.«s509.585»
noncomputable abbrev x38 : Sec := States.OR.Code.T509.«s509.590»
noncomputable abbrev x39 : Sec := States.OR.Code.T509.«s509.592»
noncomputable abbrev x40 : Sec := States.OR.Code.T509.«s509.595»
noncomputable abbrev x41 : Sec := States.OR.Code.T509.«s509.600»
noncomputable abbrev x42 : Sec := States.OR.Code.T509.«s509.610»
noncomputable abbrev x43 : Sec := States.OR.Code.T509.«s509.620»
noncomputable abbrev x44 : Sec := States.OR.Code.T509.«s509.625»
noncomputable abbrev x45 : Sec := States.OR.Code.T509.«s509.630»
noncomputable abbrev x46 : Sec := States.OR.Code.T509.«s509.635»
noncomputable abbrev x47 : Sec := States.OR.Code.T509.«s509.645»
noncomputable abbrev x48 : Sec := States.OR.Code.T509.«s509.910»

noncomputable def c_s509_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "ORS 506.001 to 506.025 definitions", "apply to this chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_006 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "any person", "unlawfully handle food fish in state waters", [], [], "", "", "waters of this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_011 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.prohibition, "any person", "take or transport food fish during closure", [], [], "", "", "closed waters of state", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.prohibition, "any person", "use boat or gear in closed waters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.prohibition, "any person", "leave fishing gear in condition to take", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 5⟩, [⟨.prohibition, "any person", "buy, receive, possess or sell unlawful fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 6⟩, [⟨.prohibition, "any person", "use vehicle to transport unlawful food fish", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s509_015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "court", "order forfeiture of vessel, vehicle and gear", ["conviction of ORS 509.011"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "court", "deposit clear forfeiture proceeds into School Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Director", "seize food fish taken in violation", ["violation of ORS 509.011"], [], "", "", "", [], ""⟩,
        ⟨.effect, "seized food fish", "subject to forfeiture under ORS 506.690", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s509_019 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.right, "commercial fisher", "consume portion of lawful catch at sea | exempt:fees under ORS 508.505", [], [], "", "", "at sea", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_025 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "any person", "sell or transport angling food fish", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_031 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.purpose, "State of Oregon", "rainbow trout managed as game fish", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "regulate to minimize incidental rainbow trout catch", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "commercial fisher", "immediately return incidental rainbow trout to water", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "buy or sell incidental rainbow trout", [], [], "", "", "within the state", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.exemption, "Indian treaty fishing rights", "unaffected by this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s509_040 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "person taking salmon", "immediately return undersized salmon alive to water", [], ["angling", "a:<20in immature, <15in mature"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.prohibition, "any person", "take, buy, sell, possess undersized salmon", [], ["angling", "a:<20in immature, <15in mature"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.prohibition, "any person", "take, molest, sell or possess spawning salmon", [], ["authorized propagation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.permission, "any person", "take, buy, sell or possess jack salmon", [], ["Pacific Ocean", "a:<15 inches"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [⟨.power, "State Fish and Wildlife Commission", "establish minimum salmon size over 20 inches", [], [], "", ">20 inches", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7]⟩

noncomputable def c_s509_070 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.prohibition, "any person", "sell, process or preserve aged unchilled fish", [], ["artificially chilled", "t:>60 hours out of water"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_075 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "State Fish and Wildlife Commission", "notify packer or possessor of unfit fish", ["food fish unfit for human consumption"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "demand packer keep unfit fish separate", ["unfit fish packed despite warning"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "report matter to state and federal authorities", ["unfit fish packed despite warning"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_105 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.prohibition, "any person", "possess, import or transport unlawfully taken fish", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "transporter of food fish", "require signed statement from shipper", [], [], "before accepting shipments", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x11, "2", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "require statement forwarded to its office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 6⟩, [⟨.power, "Director or representative", "examine records of fish transporters", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s509_112 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "any person", "wantonly waste or destroy food fish", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_115 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "any person", "place fish destructive of food fish", [], ["written authority from commission"], "", "", "waters of this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_120 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "any person", "use electricity to disturb food fish", [], ["permit from director"], "", "", "waters of this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_122 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.definition, "Explosives", "any explosive substances whatever", [], [], "", "", "ORS 509.125 to 509.155", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.definition, "Substance deleterious to fish", "substances inimical to fish", [], [], "", "", "ORS 509.125 to 509.155", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s509_125 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.prohibition, "any person", "place substances driving fish from closed areas", [], [], "", "", "stream with anadromous or food fish", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_130 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "any person", "place substance deleterious to fish", [], [], "", "", "waters where food fishes are", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.prohibition, "any person", "explode explosives", [], [], "", "", "waters of this state", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s509_140 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "person or agency", "apply to commission for permit", ["desires to use explosives or substances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "order granting right to use explosives", ["finds use necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.duty, "State Fish and Wildlife Commission", "designate places and period for use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.duty, "State Fish and Wildlife Commission", "prescribe precautions to save fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.prohibition, "any person", "disregard order or use without permit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s509_150 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.exemption, "State Fish and Wildlife Commission", "use explosives or substances against predatory fish", [], [], "", "", "ORS 509.125 to 509.155", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_155 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "possession of suspected fish", "justifies arrest of person in possession", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person possessing suspected fish", "prove fish were taken by lawful means", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_160 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "Shark fin", "raw or dried fin or tail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.definition, "Spiny dogfish", "shark of Squalidae with two spines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [⟨.prohibition, "person", "possess, sell, trade or distribute shark fin", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 5⟩, [⟨.exemption, "person", "possess, sell, trade, distribute spiny dogfish", ["legally taken under rules and regulations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 6⟩, [⟨.exemption, "licensed commercial shark fisher", "possess, sell, trade or distribute fin", ["consistent with license or permit terms"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 7⟩, [⟨.exemption, "licensed fish processor", "possess, process, sell, trade, distribute fin", ["consistent with license terms"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s509_230 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.prohibition, "any person", "possess food fish taken unlawfully outside Oregon", [], ["provided by law or commission rule", "ORS chapter 513"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x22, "2", some 5⟩, [⟨.prohibition, "any person", "take commercial salmon except by troll", [], [], "", "", "Pacific Ocean within Oregon jurisdiction", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s509_235 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "any person", "use Chinese sturgeon line or similar", [], [], "", "", "waters of this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_240 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.permission, "any person", "use snagging net during closed season", [], [], "", "", "waters of this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_245 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "person desiring snagging net", "obtain snagging permit from director", [], [], "before operating net", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "3", some 2⟩, [], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.effect, "snagging notice", "valid for at most 30 days", [], [], "", "30 days", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s509_355 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.definition, "Citizen of this state", "person maintaining usual abode in state", [], [], "", "", "ORS 509.355 to 509.385", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.definition, "International waters", "waters outside territorial boundaries of country", [], [], "", "", "ORS 509.355 to 509.385", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s509_360 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "ORS 509.355 to 509.385", "inoperative unless CA, WA, Canada laws effective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x27, "2", some 3⟩, [⟨.effect, "certified statements and AG statement", "conclusive proof laws satisfy subsection (1)", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "prosecution", "proof of statements not needed", [], ["demanded by defendant before trial"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s509_365 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.prohibition, "person", "take salmon by net westerly of boundary", [], [], "", "", "waters of Pacific Ocean under jurisdiction", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_370 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.prohibition, "citizen of this state", "take salmon by net", [], [], "", "", "international waters of Pacific Ocean", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_375 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.prohibition, "person", "transport or possess net-taken salmon", [], ["accompanied by valid certificate"], "", "", "waters prohibiting net salmon fishing; within state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_385 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.exemption, "salmon species and areas", "ORS 509.355 to 509.385 do not apply", ["regulated by Pacific Salmon Commission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.exemption, "nets for scientific investigation", "ORS 509.355 to 509.385 do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s509_415 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.prohibition, "person", "take crab commercially except by ring, pot", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "sell or offer unlawfully caught crabs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.prohibition, "person", "take Dungeness crab commercially except by ring/pot", [], [], "", "", "waters of this state", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.duty, "commercial crab fisher", "attach identifying tag to ring or pot", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s509_505 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.prohibition, "person or governmental agency", "deposit matter injurious to shellfish", [], [], "", "", "public waters of this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_510 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.prohibition, "any person", "take shellfish from marked beds", [], ["permission of legal occupants"], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "disturb shellfish, beds, or markers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_515 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.prohibition, "commercial fishing licensee", "possess, land or take krill", [], [], "", "", "Pacific Ocean waters under Oregon jurisdiction", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_580 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.definition, "Artificial obstruction", "human-made device preventing native fish migration", [], [], "", "", "ORS 509.580 to 509.590, 509.600 to 509.645, 509.910", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.definition, "Construction", "original construction, major replacement, or modification", [], [], "", "", "ORS 509.580 to 509.590, 509.600 to 509.645, 509.910", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x36, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x36, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x36, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x36, "3", some 6⟩, [⟨.definition, "Emergency", "unforeseen circumstances requiring immediate action", [], [], "", "", "ORS 509.580 to 509.590, 509.600 to 509.645, 509.910", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Director", "further define emergency by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 7⟩, [⟨.definition, "Fundamental change in permit status", "change in discretionary regulatory approval", [], [], "", "", "ORS 509.580 to 509.590, 509.600 to 509.645, 509.910", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 8⟩, [⟨.definition, "In-proximity", "within same watershed or water basin", [], [], "", "", "ORS 509.580 to 509.590, 509.600 to 509.645, 509.910", [], ""⟩], true⟩,
    ⟨⟨x36, "6", some 9⟩, [⟨.definition, "Native migratory fish", "native fish that migrate for life cycle", [], [], "", "", "ORS 509.580 to 509.590, 509.600 to 509.645, 509.910", [], ""⟩], true⟩,
    ⟨⟨x36, "7", some 10⟩, [⟨.definition, "Net benefit", "increase in overall in-proximity habitat quality", [], [], "", "", "ORS 509.580 to 509.590, 509.600 to 509.645, 509.910", [], ""⟩], true⟩,
    ⟨⟨x36, "8", some 11⟩, [⟨.definition, "Oregon Plan", "guidance statement in ORS 541.898", [], [], "", "", "ORS 509.580 to 509.590, 509.600 to 509.645, 509.910", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s509_585 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.purpose, "State of Oregon", "provide upstream and downstream fish passage", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner or operator", "provide fish passage", [], ["provided in ORS chapter 509"], "", "", "waters with native migratory fish", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.prohibition, "owner or operator", "maintain artificial obstruction without fish passage", [], ["ORS 496.266 or 509.645", "this section"], "", "", "waters inhabited by migratory fish", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.duty, "Department of Fish and Wildlife", "maintain statewide artificial obstruction inventory", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Fish and Wildlife", "establish priority projects list", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Fish and Wildlife", "direct enforcement toward priority projects", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Fish and Wildlife Commission", "formally review and amend priority list", [], [], "at least once every 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 3⟩, [⟨.duty, "owner or operator", "obtain fish presence determination from department", [], [], "prior to construction, change, abandonment", "", "", [], ""⟩,
        ⟨.duty, "owner or operator", "submit fish passage proposal or waiver", ["migratory fish determined present"], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner or operator", "obtain approval of facility or alternatives", [], [], "prior to construction, modification, abandonment", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 4⟩, [⟨.duty, "Department of Fish and Wildlife", "seek cooperative partnerships for fish passage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6", some 5⟩, [⟨.duty, "Department of Fish and Wildlife", "submit proposed passage determination to commission", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proposed determination", "becomes final order", ["protest not timely filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "7/a", some 7⟩, [⟨.duty, "State Fish and Wildlife Commission", "waive fish passage requirement", ["proposed alternatives provide net benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "7/b", some 8⟩, [⟨.effect, "net benefit", "requires greater benefit than fish passage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "7/c", some 9⟩, [⟨.power, "State Fish and Wildlife Director", "adopt rules establishing criteria for adequacy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "7/c/A", some 10⟩, [], true⟩,
    ⟨⟨x37, "7/c/B", some 11⟩, [], true⟩,
    ⟨⟨x37, "7/c/C", some 12⟩, [], true⟩,
    ⟨⟨x37, "7/c/D", some 13⟩, [], true⟩,
    ⟨⟨x37, "7/c/E", some 14⟩, [], true⟩,
    ⟨⟨x37, "7/c/F", some 15⟩, [], true⟩,
    ⟨⟨x37, "7/c/G", some 16⟩, [], true⟩,
    ⟨⟨x37, "7/c/H", some 17⟩, [], true⟩,
    ⟨⟨x37, "7/c/I", some 18⟩, [], true⟩,
    ⟨⟨x37, "7/c/J", some 19⟩, [], true⟩,
    ⟨⟨x37, "7/c/K", some 20⟩, [], true⟩,
    ⟨⟨x37, "7/c/L", some 21⟩, [], true⟩,
    ⟨⟨x37, "7/d", some 22⟩, [⟨.duty, "Department of Fish and Wildlife", "coordinate passage requirements with federal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8", some 23⟩, [⟨.right, "owner or operator", "petition commission for fish passage waiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "9/a", some 25⟩, [⟨.exemption, "artificial obstructions without passage", "exempt from fish passage requirement", ["mitigated, waived, or no benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "9/a/A", some 26⟩, [], true⟩,
    ⟨⟨x37, "9/a/B", some 27⟩, [], true⟩,
    ⟨⟨x37, "9/a/C", some 28⟩, [], true⟩,
    ⟨⟨x37, "9/b", some 29⟩, [⟨.procedure, "State Fish and Wildlife Commission", "review unexpired exemptions", [], [], "at least once every 7 years", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "revoke or amend exemption", ["changed circumstances"], [], "", "", "", [], ""⟩,
        ⟨.right, "owner or operator", "protest commission decision under ORS 509.645", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "10", some 30⟩, [⟨.procedure, "State Fish and Wildlife Commission", "submit determination to FERC", ["fundamental change is license expiration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "11", some 31⟩, [⟨.exemption, "federally licensed hydroelectric projects", "exempt from requirements of section", ["preempted by Federal Power Act"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "12", some 32⟩, [⟨.right, "person subject to commission decision", "contested case hearing under ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s509_590 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Director", "establish Fish Passage Task Force", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Director", "determine task force members and duties", [], [], "", "", "by rule", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "State Department of Fish and Wildlife", "provide necessary staff for task force", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.prohibition, "task force member", "receive compensation for services", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "task force member", "receive reimbursement for official travel expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 3⟩, [⟨.duty, "Fish Passage Task Force", "report semiannually to appropriate legislative committee", [], [], "semiannually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s509_592 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Fish Passage Task Force", "advise department on subaccount projects and expenditures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "State Department of Fish and Wildlife", "maintain record of subaccount deposits and expenditures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Fish and Wildlife", "make annual report available on website", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s509_595 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], true⟩,
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Director", "report to Governor and designated officials", [], [], "prior to adopting fish passage rules", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Director", "report to Governor and designated officials", [], [], "prior to establishing passage adequacy criteria", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.duty, "State Fish and Wildlife Director", "report semiannually to Governor and designated officials", [], [], "semiannually", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s509_600 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.prohibition, "any person", "destroy, injure or take fish near fishway", [], ["subsection (2)"], "", "", "within 600 feet of fishway", [], ""⟩], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.prohibition, "any person", "hinder, disturb or obstruct fish near fishway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.prohibition, "any person", "place anything in fishway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/c", some 3⟩, [⟨.prohibition, "any person", "use fishing gear within 600 feet", [], [], "", "", "within 600 feet of fishway", [], ""⟩], true⟩,
    ⟨⟨x41, "1/d", some 4⟩, [⟨.prohibition, "any person", "take fish within 600 feet", [], [], "", "", "within 600 feet of fishway", [], ""⟩], true⟩,
    ⟨⟨x41, "1/e", some 5⟩, [⟨.prohibition, "any person", "injure fishway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 6⟩, [⟨.power, "State Fish and Wildlife Commission", "authorize taking fish near fishway", [], [], "", "", "within 600 feet of fishway", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s509_610 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.duty, "person owning or operating obstruction", "keep fish passage in repair", [], ["ORS 509.645"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.penalty, "person neglecting or refusing compliance", "separate offense per day of noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.duty, "person owning or operating obstruction", "maintain, monitor and evaluate fish passage effectiveness", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s509_620 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "condemn inadequate passage and order new installation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_625 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.power, "State Department of Fish and Wildlife", "inspect artificial obstruction to determine passage advisability", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "order construction of fish passage", ["commission determines emergency exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "improve or rebuild useless or inadequate fish passage", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Fish and Wildlife Commission", "interfere with obstruction's prime purpose", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subsection (2)", "does not require commission rebuilding passage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/a", some 3⟩, [⟨.power, "State Fish and Wildlife Commission", "order passage installation if funding arranged", ["arranges nonowner funding of 60 percent"], [], "", "at least 60 percent", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x44, "3/b/A", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "order passage installation without funding sources", ["person already obligated under ORS 509.585"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/b/B", some 6⟩, [⟨.power, "State Fish and Wildlife Commission", "order passage installation without funding sources", ["commission declares emergency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/b/C", some 7⟩, [⟨.power, "State Fish and Wildlife Commission", "order passage installation without funding sources", ["no water right or unlawfully installed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4", some 8⟩, [⟨.power, "State Fish and Wildlife Commission", "remove, replace or repair obstruction at owner's expense", ["obligated owner fails to provide passage"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s509_630 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.power, "State Department of Fish and Wildlife", "inspect natural obstruction for passage advisability", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "construct fish passage around natural obstruction", ["deemed advisable"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s509_635 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.effect, "Oregon City fishways", "under care and control of commission", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "make necessary extensions, additions, alterations or repairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.power, "commission or authorized representatives", "remove artificial obstructions above falls", [], [], "", "", "Willamette River above falls", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s509_645 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.right, "person owning or operating obstruction", "request alternative dispute resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.right, "person owning or operating obstruction", "file protest with commission", [], [], "within 30 days from receipt", "", "", [], ""⟩,
        ⟨.duty, "person owning or operating obstruction", "identify grounds for protesting department determinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.power, "State Fish and Wildlife Commission", "approve, deny or modify proposed determinations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s509_910 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "maintain action to enjoin statutory violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.procedure, "court", "try action in specified county circuit court", [], [], "", "", "Marion, Multnomah, or violation county", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 2⟩, [⟨.effect, "action against nonresident corporation", "deemed action of local nature", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "plaintiff", "serve summons on corporation, agent or Secretary", [], [], "", "", "principal office county or statutory agent", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s509_001, c_s509_006, c_s509_011, c_s509_015, c_s509_019, c_s509_025, c_s509_031, c_s509_040, c_s509_070, c_s509_075, c_s509_105, c_s509_110, c_s509_112, c_s509_115, c_s509_120, c_s509_122, c_s509_125, c_s509_130, c_s509_140, c_s509_150, c_s509_155, c_s509_160, c_s509_230, c_s509_235, c_s509_240, c_s509_245, c_s509_355, c_s509_360, c_s509_365, c_s509_370, c_s509_375, c_s509_385, c_s509_415, c_s509_505, c_s509_510, c_s509_515, c_s509_580, c_s509_585, c_s509_590, c_s509_592, c_s509_595, c_s509_600, c_s509_610, c_s509_620, c_s509_625, c_s509_630, c_s509_635, c_s509_645, c_s509_910]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s509_001, c_s509_006, c_s509_011, c_s509_015, c_s509_019, c_s509_025, c_s509_031, c_s509_040, c_s509_070, c_s509_075, c_s509_105, c_s509_110, c_s509_112, c_s509_115, c_s509_120, c_s509_122, c_s509_125, c_s509_130, c_s509_140, c_s509_150, c_s509_155, c_s509_160, c_s509_230, c_s509_235, c_s509_240, c_s509_245, c_s509_355, c_s509_360, c_s509_365, c_s509_370, c_s509_375, c_s509_385, c_s509_415, c_s509_505, c_s509_510, c_s509_515, c_s509_580, c_s509_585, c_s509_590, c_s509_592, c_s509_595, c_s509_600, c_s509_610, c_s509_620, c_s509_625, c_s509_630, c_s509_635, c_s509_645, c_s509_910].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T509.N0
