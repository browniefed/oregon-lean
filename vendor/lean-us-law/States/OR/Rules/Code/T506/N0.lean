import UsLaw.Kernel.Norm
import States.OR.Code.T506.S0

namespace States.OR.Rules.Code.T506.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T506.«s506.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T506.«s506.006»
noncomputable abbrev x2 : Sec := States.OR.Code.T506.«s506.011»
noncomputable abbrev x3 : Sec := States.OR.Code.T506.«s506.016»
noncomputable abbrev x4 : Sec := States.OR.Code.T506.«s506.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T506.«s506.028»
noncomputable abbrev x6 : Sec := States.OR.Code.T506.«s506.031»
noncomputable abbrev x7 : Sec := States.OR.Code.T506.«s506.036»
noncomputable abbrev x8 : Sec := States.OR.Code.T506.«s506.045»
noncomputable abbrev x9 : Sec := States.OR.Code.T506.«s506.050»
noncomputable abbrev x10 : Sec := States.OR.Code.T506.«s506.109»
noncomputable abbrev x11 : Sec := States.OR.Code.T506.«s506.119»
noncomputable abbrev x12 : Sec := States.OR.Code.T506.«s506.124»
noncomputable abbrev x13 : Sec := States.OR.Code.T506.«s506.129»
noncomputable abbrev x14 : Sec := States.OR.Code.T506.«s506.136»
noncomputable abbrev x15 : Sec := States.OR.Code.T506.«s506.142»
noncomputable abbrev x16 : Sec := States.OR.Code.T506.«s506.147»
noncomputable abbrev x17 : Sec := States.OR.Code.T506.«s506.154»
noncomputable abbrev x18 : Sec := States.OR.Code.T506.«s506.201»
noncomputable abbrev x19 : Sec := States.OR.Code.T506.«s506.211»
noncomputable abbrev x20 : Sec := States.OR.Code.T506.«s506.213»
noncomputable abbrev x21 : Sec := States.OR.Code.T506.«s506.214»
noncomputable abbrev x22 : Sec := States.OR.Code.T506.«s506.215»
noncomputable abbrev x23 : Sec := States.OR.Code.T506.«s506.220»
noncomputable abbrev x24 : Sec := States.OR.Code.T506.«s506.226»
noncomputable abbrev x25 : Sec := States.OR.Code.T506.«s506.231»
noncomputable abbrev x26 : Sec := States.OR.Code.T506.«s506.241»
noncomputable abbrev x27 : Sec := States.OR.Code.T506.«s506.306»
noncomputable abbrev x28 : Sec := States.OR.Code.T506.«s506.316»
noncomputable abbrev x29 : Sec := States.OR.Code.T506.«s506.321»
noncomputable abbrev x30 : Sec := States.OR.Code.T506.«s506.405»
noncomputable abbrev x31 : Sec := States.OR.Code.T506.«s506.450»
noncomputable abbrev x32 : Sec := States.OR.Code.T506.«s506.455»
noncomputable abbrev x33 : Sec := States.OR.Code.T506.«s506.460»
noncomputable abbrev x34 : Sec := States.OR.Code.T506.«s506.462»
noncomputable abbrev x35 : Sec := States.OR.Code.T506.«s506.465»
noncomputable abbrev x36 : Sec := States.OR.Code.T506.«s506.501»
noncomputable abbrev x37 : Sec := States.OR.Code.T506.«s506.506»
noncomputable abbrev x38 : Sec := States.OR.Code.T506.«s506.511»
noncomputable abbrev x39 : Sec := States.OR.Code.T506.«s506.516»
noncomputable abbrev x40 : Sec := States.OR.Code.T506.«s506.518»
noncomputable abbrev x41 : Sec := States.OR.Code.T506.«s506.521»
noncomputable abbrev x42 : Sec := States.OR.Code.T506.«s506.526»
noncomputable abbrev x43 : Sec := States.OR.Code.T506.«s506.531»
noncomputable abbrev x44 : Sec := States.OR.Code.T506.«s506.535»
noncomputable abbrev x45 : Sec := States.OR.Code.T506.«s506.540»
noncomputable abbrev x46 : Sec := States.OR.Code.T506.«s506.550»
noncomputable abbrev x47 : Sec := States.OR.Code.T506.«s506.555»
noncomputable abbrev x48 : Sec := States.OR.Code.T506.«s506.560»
noncomputable abbrev x49 : Sec := States.OR.Code.T506.«s506.605»
noncomputable abbrev x50 : Sec := States.OR.Code.T506.«s506.610»
noncomputable abbrev x51 : Sec := States.OR.Code.T506.«s506.620»
noncomputable abbrev x52 : Sec := States.OR.Code.T506.«s506.625»
noncomputable abbrev x53 : Sec := States.OR.Code.T506.«s506.635»
noncomputable abbrev x54 : Sec := States.OR.Code.T506.«s506.690»
noncomputable abbrev x55 : Sec := States.OR.Code.T506.«s506.695»
noncomputable abbrev x56 : Sec := States.OR.Code.T506.«s506.700»
noncomputable abbrev x57 : Sec := States.OR.Code.T506.«s506.720»
noncomputable abbrev x58 : Sec := States.OR.Code.T506.«s506.750»
noncomputable abbrev x59 : Sec := States.OR.Code.T506.«s506.755»
noncomputable abbrev x60 : Sec := States.OR.Code.T506.«s506.800»
noncomputable abbrev x61 : Sec := States.OR.Code.T506.«s506.895»
noncomputable abbrev x62 : Sec := States.OR.Code.T506.«s506.898»
noncomputable abbrev x63 : Sec := States.OR.Code.T506.«s506.991»
noncomputable abbrev x64 : Sec := States.OR.Code.T506.«s506.995»

noncomputable def c_s506_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "commercial fishing laws", "laws protecting food fish and fisheries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_006 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "angling", "personal fishing with one line or handline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "boat", "vessel or craft landing food fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "buy", "includes offer to buy, barter or trade", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "commercial purposes", "taking food fish for profit or trade", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "commission", "State Fish and Wildlife Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.definition, "department", "State Department of Fish and Wildlife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.definition, "director", "State Fish and Wildlife Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.definition, "fishing gear", "appliance or device taking food fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.definition, "fixed fishing gear", "stationary gear at fixed location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 9⟩, [⟨.definition, "personal use", "taking food fish not for sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 10⟩, [⟨.definition, "sell", "includes offer or possess for sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 11⟩, [⟨.definition, "take", "fish, hunt, catch, capture or kill", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 12⟩, [⟨.definition, "transport", "transport by any means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14", some 13⟩, [⟨.definition, "waters of this state", "all waters under Oregon jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s506_011 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.definition, "anadromous fish", "includes salmon, striped bass, shad, sturgeon, smelt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.definition, "animals living intertidally on the bottom", "includes starfish, urchins, cucumbers, snails, worms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.definition, "black rockfish", "Sebastes melanops", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.definition, "blue rockfish", "Sebastes mystinus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.definition, "food fish", "animal under Fish and Wildlife jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [], true⟩,
    ⟨⟨x2, "6/a", some 6⟩, [⟨.definition, "nearshore fish", "Enophrys bison", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 7⟩, [⟨.definition, "nearshore fish", "Hemilepidotus hemilepidotus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/c", some 8⟩, [⟨.definition, "nearshore fish", "Hemilepidotus spinosus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/d", some 9⟩, [⟨.definition, "nearshore fish", "Scorpaenichthys marmoratus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/e", some 10⟩, [⟨.definition, "nearshore fish", "Hexagrammos decagrammus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/f", some 11⟩, [⟨.definition, "nearshore fish", "Hexagrammos lagocephalus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/g", some 12⟩, [⟨.definition, "nearshore fish", "Hexagrammos stelleri", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/h", some 13⟩, [⟨.definition, "nearshore fish", "Oxylebius pictus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/i", some 14⟩, [⟨.definition, "nearshore fish", "Sebastes atrovirens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/j", some 15⟩, [⟨.definition, "nearshore fish", "Sebastes auriculatus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/k", some 16⟩, [⟨.definition, "nearshore fish", "Sebastes carnatus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/L", some 17⟩, [⟨.definition, "nearshore fish", "Sebastes caurinus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/m", some 18⟩, [⟨.definition, "nearshore fish", "Sebastes chrysomelas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/n", some 19⟩, [⟨.definition, "nearshore fish", "Sebastes dalli", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/o", some 20⟩, [⟨.definition, "nearshore fish", "Sebastes maliger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/p", some 21⟩, [⟨.definition, "nearshore fish", "Sebastes miniatus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/q", some 22⟩, [⟨.definition, "nearshore fish", "Sebastes nebulosus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/r", some 23⟩, [⟨.definition, "nearshore fish", "Sebastes nigrocinctus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/s", some 24⟩, [⟨.definition, "nearshore fish", "Sebastes rastrelliger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/t", some 25⟩, [⟨.definition, "nearshore fish", "Sebastes serranoides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/u", some 26⟩, [⟨.definition, "nearshore fish", "Sebastes serriceps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 27⟩, [⟨.definition, "shellfish", "includes abalone, clams, crabs, crayfish, shrimp", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s506_016 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "salmon", "Oncorhynchus gorbuscha", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "salmon", "Oncorhynchus keta", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.definition, "salmon", "Oncorhynchus kisutch", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.definition, "salmon", "Oncorhynchus nerka", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.definition, "salmon", "Oncorhynchus tshawytscha", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s506_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.definition, "unlawful to buy", "buying known or reasonably believed illegal fish", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_028 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.definition, "conservation", "managing Oregon food fish for sustained benefits", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_031 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "wildlife laws", "do not affect lawful commercial fishing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "commercial fishing laws", "apply to food fish and control", [], ["ORS 506.045 and 506.050"], "", "", "", [], ""⟩,
        ⟨.effect, "lawful commercial fishing act", "not unlawful despite conflicting wildlife law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_036 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "exclusive jurisdiction over fish and shellfish", [], ["subsection (4)", "ORS 506.045", "ORS 506.050"], "", "", "waters of this state", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "joint jurisdiction over fish in boundary waters", [], [], "", "", "Columbia River and tributaries", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "jurisdiction over outside-taken fish transported into state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "State Fish and Wildlife Commission", "protect, preserve, propagate, develop, promote fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.prohibition, "State Fish and Wildlife Commission", "regulate commercial cultivation of oysters", [], ["authority under ORS 509.140"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s506_045 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.exemption, "qualifying Columbia River Indians", "exempt from specified statutes", [], ["conflicts with June 1855 treaty rights"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_050 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.permission, "USFWS, commission and agents", "conduct fish cultural operations and scientific investigations", [], [], "", "", "waters of this state", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "propagate and stock waters with proper fish", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_109 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.purpose, "State of Oregon", "manage food fish for optimum benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.purpose, "State of Oregon", "maintain food fish species and prevent extinction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.purpose, "State of Oregon", "optimize food fish production and enjoyment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.purpose, "State of Oregon", "permit optimum and equitable food fish utilization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.purpose, "State of Oregon", "develop and maintain access to food fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.purpose, "State of Oregon", "regulate food fish compatible with other uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.purpose, "State of Oregon", "preserve economic contribution of fishing industries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 6⟩, [⟨.purpose, "State of Oregon", "optimize return of Oregon food fish", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s506_119 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "formulate and implement food fish policies", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "administer and carry out commercial fishing laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "promulgate rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_124 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "State Fish and Wildlife Commission", "adopt public and private salmon hatchery rules", [], [], "by July 1, 1984", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "submit quarterly reports to Emergency Board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_129 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "prescribe times, places, manner and amounts", [], ["canned or processed fish"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "State Fish and Wildlife Commission", "prescribe other commercial fishing restrictions or procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 4⟩, [⟨.power, "State Fish and Wildlife Commission", "prescribe take and possession amounts by characteristics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "prescribe closed time periods and areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 6⟩, [⟨.power, "State Fish and Wildlife Commission", "prescribe open periods, open areas, and means", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s506_136 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Commission", "investigate habits, supply, uses and classify fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "classify all fishing gear", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fishing gear classification", "final", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s506_142 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Fish Division", "manage fish and marine life under commission", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_147 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "adopt commercial food fish record keeping requirements", [], ["tribal members exercising treaty-reserved rights"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "subject person", "make records available for inspection", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "request record copies or information for programs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "enter premises during business hours for inspections", [], [], "during normal business hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.permission, "person", "keep records and satisfy requests in electronic form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person", "allow inspection during normal business hours", ["records not supplied electronically"], [], "during normal business hours", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s506_154 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Director", "administer and enforce commercial fishing laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Director", "collect, apply and disseminate food fish information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s506_201 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "acquire real property for hatcheries, fishways, facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "State Fish and Wildlife Commission", "acquire real property to remove logjams", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.power, "State Fish and Wildlife Commission", "acquire real property to carry out statutory duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [⟨.power, "State Fish and Wildlife Commission", "acquire easements by eminent domain", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Fish and Wildlife Commission", "conduct eminent domain proceedings under ORS chapter 35", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "lease, dispose of or grant property easements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "turn over proceeds to State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s506_211 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "acquire fish, eggs or larvae for propagation", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "commission or authorized person", "return 40 percent of hatched fish", [], [], "", "at least 40 percent", "Rogue River", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_213 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Commission", "commence and supervise coastal salmon hatchery construction", [], [], "", "", "Oregon coast", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "select coastal hatchery site", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "maintain and operate constructed coastal hatchery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_214 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.establishment, "Hatchery Construction Fund", "fund in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Department of Fish and Wildlife", "continuously appropriated Hatchery Construction Fund moneys", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Hatchery Construction Fund", "consists of legislative appropriations and department receipts", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Hatchery Construction Fund moneys", "expended solely to improve coastal hatcheries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_215 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "construct, maintain or operate hatcheries in adjoining states", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Fish and Wildlife Commission", "operate hatchery on non-Columbia tributary stream", [], [], "", "", "in an adjoining state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_220 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "State Fish and Wildlife Commission", "erect markers designating closed portion of water", ["deadlines established on waters"], [], "within a reasonable time", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "remove, destroy, alter or mutilate markers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_226 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "State Department of Fish and Wildlife", "use electric shock capturing salmonids for permittee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_231 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "State Department of Fish and Wildlife", "prepare and make available monthly hatchery reports", [], [], "monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "3", some 2⟩, [], true⟩,
    ⟨⟨x25, "4", some 3⟩, [], true⟩,
    ⟨⟨x25, "5", some 4⟩, [], true⟩,
    ⟨⟨x25, "6", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s506_241 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "prescribe fleet reduction program by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_306 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "State Fish and Wildlife Commission", "collect moneys and deposit in specified fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_316 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.procedure, "State Fish and Wildlife Commission", "make expenditures from appropriations upon warrants", [], ["ORS 506.321"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_321 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "accept and use gifts for fishery resource", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Fish and Wildlife Commission", "unappropriated gift moneys appropriated for gift purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_405 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "contract, appoint officers, act for federal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "accept federal funds for fish conservation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s506_450 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.definition, "developmental fishery", "commercial taking of underutilized food fish", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "determine underutilized food fish species by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_455 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.purpose, "State of Oregon", "manage developmental fishery resources for sustainability", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_460 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Commission", "establish annual list of developmental fishery species", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "establish and review commercial harvest programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.duty, "State Fish and Wildlife Commission", "establish methods to obtain biological information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.duty, "State Fish and Wildlife Commission", "establish limited entry developmental harvest systems", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "charge annual developmental fishery participation fee", [], [], "", "not more than $100", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 4⟩, [⟨.duty, "State Fish and Wildlife Commission", "issue developmental fishery permits", [], [], "within 14 days of request", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s506_462 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.right, "permit applicant", "request permit board review of denial", [], [], "", "$125 nonrefundable fee", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "Commercial Fishery Permit Board", "review denial as contested case under ORS 183", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Commercial Fishery Permit Board orders", "not reviewable by commission but appealable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.power, "Commercial Fishery Permit Board", "waive permit renewal requirements for hardship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.power, "Commercial Fishery Permit Board", "delegate renewal waiver authority to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 4⟩, [⟨.power, "Commercial Fishery Permit Board", "adopt rules to carry out powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "remove sustained fishery and establish restricted system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/a", some 6⟩, [], true⟩,
    ⟨⟨x34, "6/b", some 7⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s506_465 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.establishment, "Developmental Fisheries Board", "board in Department of Fish and Wildlife", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "appoint members after commercial fishing consultation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.duty, "State Fish and Wildlife Commission", "appoint two licensed operators of vessels under 60ft", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.duty, "State Fish and Wildlife Commission", "appoint two licensed operators of vessels 60ft+", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 4⟩, [⟨.duty, "State Fish and Wildlife Commission", "appoint one general commercial fishing representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/d", some 5⟩, [⟨.duty, "State Fish and Wildlife Commission", "appoint one representative from processor under 50 employees", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/e", some 6⟩, [⟨.duty, "State Fish and Wildlife Commission", "appoint one representative from processor of 50+ employees", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/f", some 7⟩, [⟨.duty, "State Fish and Wildlife Commission", "appoint one Department of Fish and Wildlife employee", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/g", some 8⟩, [⟨.duty, "State Fish and Wildlife Commission", "appoint one Department of Agriculture employee", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 9⟩, [⟨.prohibition, "Developmental Fisheries Board member", "receive compensation for services as member", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Developmental Fisheries Board member", "receive actual and necessary expense reimbursements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Developmental Fisheries Board", "meet at least once each year", [], [], "at least once yearly", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s506_501 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "enforce commercial fishing laws", [], ["ORS 506.506 to 506.516"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_506 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.purpose, "ORS 506.511 and 506.516", "govern employment and criminal enforcement duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_511 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Department of State Police", "employ sufficient state police for criminal enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.power, "Superintendent of State Police", "appoint federal agents as special enforcement officers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "special enforcement officers", "serve at pleasure of superintendent without compensation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "special enforcement officers", "peace officer powers serving warrants and process", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_516 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "employ deputy fish wardens", ["approved by Governor and Superintendent"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_518 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "appoint uncompensated special deputy fish wardens", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_521 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "commission members, director, wardens, peace officers", "enforce commercial fishing laws within jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "enforcing officers", "subject to direction of commission or director", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_526 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.power, "director, inspector or warden", "arrest person believed violating commercial fishing laws", ["officer has probable cause"], [], "", "", "", [], ""⟩,
        ⟨.power, "director, inspector or warden", "execute criminal process for arrest or detention", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "knowingly or willfully resist such officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.duty, "officer making arrest", "report arrest and disposition to director", [], [], "within 30 days of arrest", "", "", [], ""⟩,
        ⟨.penalty, "officer failing to report", "removal from office by appointing authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.power, "director, inspector or warden", "serve warrants, subpoenas and legal process", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s506_531 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.permission, "peace officers", "make commercial fishing arrests, searches, seizures", [], [], "", "", "on Sunday", [], ""⟩,
        ⟨.duty, "justice of peace or judge", "bind over arrested persons to appear", [], [], "soon on following week day", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_535 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.effect, "justice courts", "concurrent jurisdiction with circuit courts", [], ["otherwise specifically provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.duty, "court or prosecutor", "commence action only on commission/officer/DA order", [], [], "", "", "county where offense committed", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_540 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "offer and authorize rewards for conviction", [], [], "", "max $100 per conviction", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_550 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.power, "ORS 506.521 officers", "search places and examine packages for violations", ["reason to believe evidence present"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_555 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.duty, "court having jurisdiction", "issue search warrant upon proof/probable cause", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_560 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.exemption, "ORS 506.521 officers", "free from civil and criminal liability", [], [], "", "", "commercial fishing arrests/searches/seizures", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_605 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.exemption, "complaint, information or indictment", "need not name particular waters", ["particular waters unknown"], [], "", "", "", [], ""⟩,
        ⟨.effect, "statement that waters are unknown", "sufficient in complaint, information or indictment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_610 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.effect, "possession of food fish", "prima facie evidence of unlawful taking", [], [], "", "", "near closed waters in closed season", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [⟨.effect, "accused persons", "burden of proof shifts to establish lawful take", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_620 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.power, "director or authorized agent", "enter and inspect fish-related places and gear", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_625 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.prohibition, "person", "refuse to testify on self-incrimination grounds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "use compelled testimony in criminal prosecution", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "compelled witness", "immune from prosecution, penalty or forfeiture", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_635 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.effect, "violating fishing gear, boats, vehicles", "subject to execution for fines and costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_690 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [⟨.duty, "commission member or officer", "seize fish taken or possessed unlawfully", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 1⟩, [⟨.permission, "commission", "dispose, sell, preserve or use seized fish", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order seized fish or proceeds forfeited", [], [], "at time of sentencing", "", "", [], ""⟩,
        ⟨.appropriation, "Commercial Fisheries Fund", "deposit proceeds of forfeited fish sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3", some 2⟩, [⟨.duty, "commission", "pay fair market value to owner", ["seized fish not forfeited"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4", some 3⟩, [⟨.duty, "commission", "approve amount to be paid", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "commission", "pay claim from Commercial Fisheries Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Commercial Fisheries Fund", "continuous appropriation for approved amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s506_695 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [⟨.power, "commission member or officer", "seize violating boats, gear, vehicles", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission member or officer", "remove piling driven primarily for violations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seizing agency", "retain custody of seized property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 1⟩, [⟨.power, "court", "forfeit seized property to commission", [], [], "at sentencing", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3", some 2⟩, [⟨.power, "commission", "dispose of forfeited property", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Common School Fund", "deposit clear proceeds of forfeited property sale", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s506_700 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "1", some 0⟩, [⟨.right, "owner of seized property", "require return upon giving written undertaking", [], [], "before entry of judgment", "", "", [], ""⟩,
        ⟨.duty, "owner", "file undertaking with clerk and serve DA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 1⟩, [⟨.duty, "owner", "return property to plaintiff", ["forfeiture required by judgment"], [], "", "", "", [], ""⟩,
        ⟨.power, "ORS 506.521 officer", "maintain action on undertaking if owner fails", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Common School Fund", "deposit clear proceeds of undertaking action", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s506_720 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "sue for damages for unlawful fish taking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 1⟩, [⟨.effect, "damages", "twice fair market value of fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3", some 2⟩, [⟨.power, "commission", "establish fair market value by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "4", some 3⟩, [⟨.prohibition, "debtor of damages or restitution", "apply for or obtain license, tag, permit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s506_750 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "", none⟩, [], true⟩,
    ⟨⟨x58, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "preserve continental shelf marine environment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "uncontrolled commercial harvest by foreign nationals threatens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "state has special interest in high seas", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s506_755 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "1", some 0⟩, [⟨.effect, "State of Oregon", "adopts Fisheries Conservation Zone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "2", some 1⟩, [⟨.power, "commission", "jurisdiction and regulation over commercial fishing zone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "3", some 2⟩, [⟨.duty, "commission", "study fishery and adopt conservation rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "4", some 3⟩, [⟨.effect, "Fisheries Conservation Zone jurisdiction", "includes catch inspection and gear/season rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "5", some 4⟩, [⟨.power, "enforcement officers", "ORS 506.501 to 506.695 enforce rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "6", some 5⟩, [⟨.penalty, "violator of authorized rule", "fine not exceeding $10,000", [], [], "", "max $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x59, "7", some 6⟩, [⟨.effect, "section", "does not abrogate free high seas passage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "8", some 7⟩, [⟨.effect, "section", "does not abrogate international fish compacts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s506_800 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "", none⟩, [], true⟩,
    ⟨⟨x60, "1", some 0⟩, [⟨.permission, "seller", "use alternate snapper names for listed rockfish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x60, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x60, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x60, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x60, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x60, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x60, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x60, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x60, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x60, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x60, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x60, "1/L", some 12⟩, [], true⟩,
    ⟨⟨x60, "2", some 13⟩, [⟨.permission, "seller", "use butterfish or black cod for sablefish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "3", some 14⟩, [⟨.permission, "seller", "use alternate shrimp names for Pandalus jordani", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s506_895 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "", none⟩, [⟨.penalty, "person aiding violation", "incur penalties provided for principal violator", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s506_898 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [⟨.duty, "State Department of Fish and Wildlife", "establish Tillamook Bay Clam Advisory Committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "2", some 1⟩, [⟨.duty, "State Department of Fish and Wildlife", "appoint balanced members representing commercial/noncommercial/conservation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3", some 2⟩, [], true⟩,
    ⟨⟨x62, "3/a", some 3⟩, [⟨.duty, "committee", "make recommendations on bay clam rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/b", some 4⟩, [⟨.duty, "committee", "make recommendations on Tillamook Bay sustainability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/c", some 5⟩, [⟨.duty, "committee", "recommendations on commercial and noncommercial balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/d", some 6⟩, [⟨.duty, "committee", "recommendations on boundaries and seasonal restrictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/e", some 7⟩, [⟨.duty, "committee", "recommendations on closed and open areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/f", some 8⟩, [⟨.duty, "committee", "recommendations on monitoring bay clam take", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/g", some 9⟩, [⟨.duty, "committee", "recommendations on annual take restrictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/h", some 10⟩, [⟨.duty, "committee", "recommendations on limiting commercial take", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/i", some 11⟩, [⟨.duty, "committee", "recommendations on assessing bay clam populations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "4", some 12⟩, [⟨.duty, "department", "consider committee recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "5", some 13⟩, [⟨.duty, "committee", "assist department in bay clam funding requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "6", some 14⟩, [⟨.permission, "committee", "advise department on other clam matters", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s506_991 : Coverage :=
  ⟨x63, [
    ⟨⟨x63, "1", some 0⟩, [⟨.penalty, "violator of commercial fishing law", "Class A misdemeanor", ["committed with culpable mental state"], ["otherwise provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "2", some 1⟩, [⟨.penalty, "violator of commercial fishing law", "Class A violation", ["committed without culpable mental state"], ["otherwise provided"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "3", some 2⟩, [], true⟩,
    ⟨⟨x63, "3/a", some 3⟩, [⟨.penalty, "first conviction", "fine not to exceed $2,500", [], [], "", "max $2,500", "", [], ""⟩], true⟩,
    ⟨⟨x63, "3/b", some 4⟩, [⟨.penalty, "second conviction within 10 years", "fine not to exceed $4,000", [], [], "within 10 years", "max $4,000", "", [], ""⟩], true⟩,
    ⟨⟨x63, "3/c", some 5⟩, [⟨.penalty, "third conviction within 10 years", "fine not to exceed $10,000", [], [], "within 10 years", "max $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x63, "3/d", some 6⟩, [⟨.penalty, "fourth and subsequent conviction", "fine not to exceed $25,000", [], [], "within 10 years", "max $25,000", "", [], ""⟩], true⟩,
    ⟨⟨x63, "4", some 7⟩, [⟨.penalty, "violator of ORS 509.011", "Class C felony", ["12 hours outside season", "value >= $200"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "5", some 8⟩, [⟨.duty, "court or officer", "seize, confiscate, condemn, sell fish", ["person sentenced under this section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "6", some 9⟩, [⟨.definition, "culpable mental state", "meaning given that term in ORS 161.085", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s506_995 : Coverage :=
  ⟨x64, [
    ⟨⟨x64, "1", some 0⟩, [⟨.definition, "gain", "amount of money and property derived", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "2", some 1⟩, [⟨.penalty, "violator gaining at least $5,000", "civil penalty equal to twice gain", [], [], "", "gain >= $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x64, "3", some 2⟩, [⟨.procedure, "department", "impose civil penalties pursuant to ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "4", some 3⟩, [⟨.appropriation, "Commercial Fisheries Fund", "deposit civil penalties received under section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s506_001, c_s506_006, c_s506_011, c_s506_016, c_s506_025, c_s506_028, c_s506_031, c_s506_036, c_s506_045, c_s506_050, c_s506_109, c_s506_119, c_s506_124, c_s506_129, c_s506_136, c_s506_142, c_s506_147, c_s506_154, c_s506_201, c_s506_211, c_s506_213, c_s506_214, c_s506_215, c_s506_220, c_s506_226, c_s506_231, c_s506_241, c_s506_306, c_s506_316, c_s506_321, c_s506_405, c_s506_450, c_s506_455, c_s506_460, c_s506_462, c_s506_465, c_s506_501, c_s506_506, c_s506_511, c_s506_516, c_s506_518, c_s506_521, c_s506_526, c_s506_531, c_s506_535, c_s506_540, c_s506_550, c_s506_555, c_s506_560, c_s506_605, c_s506_610, c_s506_620, c_s506_625, c_s506_635, c_s506_690, c_s506_695, c_s506_700, c_s506_720, c_s506_750, c_s506_755, c_s506_800, c_s506_895, c_s506_898, c_s506_991, c_s506_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s506_001, c_s506_006, c_s506_011, c_s506_016, c_s506_025, c_s506_028, c_s506_031, c_s506_036, c_s506_045, c_s506_050, c_s506_109, c_s506_119, c_s506_124, c_s506_129, c_s506_136, c_s506_142, c_s506_147, c_s506_154, c_s506_201, c_s506_211, c_s506_213, c_s506_214, c_s506_215, c_s506_220, c_s506_226, c_s506_231, c_s506_241, c_s506_306, c_s506_316, c_s506_321, c_s506_405, c_s506_450, c_s506_455, c_s506_460, c_s506_462, c_s506_465, c_s506_501, c_s506_506, c_s506_511, c_s506_516, c_s506_518, c_s506_521, c_s506_526, c_s506_531, c_s506_535, c_s506_540, c_s506_550, c_s506_555, c_s506_560, c_s506_605, c_s506_610, c_s506_620, c_s506_625, c_s506_635, c_s506_690, c_s506_695, c_s506_700, c_s506_720, c_s506_750, c_s506_755, c_s506_800, c_s506_895, c_s506_898, c_s506_991, c_s506_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T506.N0
