import UsLaw.Kernel.Norm
import States.OR.Code.T619.S0

namespace States.OR.Rules.Code.T619.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T619.«s619.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T619.«s619.016»
noncomputable abbrev x2 : Sec := States.OR.Code.T619.«s619.021»
noncomputable abbrev x3 : Sec := States.OR.Code.T619.«s619.026»
noncomputable abbrev x4 : Sec := States.OR.Code.T619.«s619.031»
noncomputable abbrev x5 : Sec := States.OR.Code.T619.«s619.036»
noncomputable abbrev x6 : Sec := States.OR.Code.T619.«s619.041»
noncomputable abbrev x7 : Sec := States.OR.Code.T619.«s619.042»
noncomputable abbrev x8 : Sec := States.OR.Code.T619.«s619.046»
noncomputable abbrev x9 : Sec := States.OR.Code.T619.«s619.051»
noncomputable abbrev x10 : Sec := States.OR.Code.T619.«s619.056»
noncomputable abbrev x11 : Sec := States.OR.Code.T619.«s619.061»
noncomputable abbrev x12 : Sec := States.OR.Code.T619.«s619.066»
noncomputable abbrev x13 : Sec := States.OR.Code.T619.«s619.071»
noncomputable abbrev x14 : Sec := States.OR.Code.T619.«s619.095»
noncomputable abbrev x15 : Sec := States.OR.Code.T619.«s619.105»
noncomputable abbrev x16 : Sec := States.OR.Code.T619.«s619.350»
noncomputable abbrev x17 : Sec := States.OR.Code.T619.«s619.355»
noncomputable abbrev x18 : Sec := States.OR.Code.T619.«s619.360»
noncomputable abbrev x19 : Sec := States.OR.Code.T619.«s619.365»
noncomputable abbrev x20 : Sec := States.OR.Code.T619.«s619.370»
noncomputable abbrev x21 : Sec := States.OR.Code.T619.«s619.375»
noncomputable abbrev x22 : Sec := States.OR.Code.T619.«s619.380»
noncomputable abbrev x23 : Sec := States.OR.Code.T619.«s619.411»
noncomputable abbrev x24 : Sec := States.OR.Code.T619.«s619.416»
noncomputable abbrev x25 : Sec := States.OR.Code.T619.«s619.421»
noncomputable abbrev x26 : Sec := States.OR.Code.T619.«s619.426»
noncomputable abbrev x27 : Sec := States.OR.Code.T619.«s619.993»
noncomputable abbrev x28 : Sec := States.OR.Code.T619.«s619.996»

noncomputable def c_s619_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Adulterated, misbranded and similar terms", "meanings defined in designated statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Animal food slaughtering or processing establishment", "establishment slaughtering or preparing animal food", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Capable of use as human food", "meat animal product not denatured", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Custom processing establishment", "stationary establishment preparing meat for owner compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Custom slaughtering establishment", "establishment slaughtering meat animals for owner compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Equipment", "machinery, fixtures, containers, and apparatus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [], true⟩,
    ⟨⟨x0, "8/a", some 8⟩, [⟨.definition, "Establishment", "building, structure or vehicle slaughtering or preparing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/b", some 9⟩, [⟨.definition, "Establishment", "ground used for establishment business", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "prescribe additional noncontiguous areas as establishment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 10⟩, [⟨.definition, "Federal Meat Inspection Act", "Act approved March 4, 1907", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 11⟩, [⟨.definition, "Food", "article used for food or drink", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 12⟩, [⟨.definition, "Label", "matter upon immediate container of article", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person labeling", "display information on outside container or wrapper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 13⟩, [⟨.definition, "Labeling", "all labels and written matter accompanying article", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 14⟩, [⟨.definition, "Meat animal", "vertebrate animal lawful for human consumption", [], ["fish and aquatic mammals"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 15⟩, [⟨.definition, "Meat or meat product", "edible skeletal or designated muscle tissue", [], ["lips, snout or ear muscle"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 16⟩, [⟨.definition, "Meat by-product", "edible part other than meat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 17⟩, [⟨.definition, "Official mark", "official inspection legend or identifying symbol", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 18⟩, [⟨.definition, "Person", "individual, partnership, association, or business organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 19⟩, [⟨.definition, "Poultry", "domesticated fowls or birds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19", some 20⟩, [⟨.definition, "Prepared", "ground, cooked, frozen, cured, wrapped or processed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "20", some 21⟩, [⟨.definition, "Unwholesome", "diseased, contaminated, putrid, unsound or unfit meat", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s619_016 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "ORS 619.010 to 619.066", "known as State Meat Inspection Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_021 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.purpose, "ORS 576.024, 619.010 to 619.071, 619.370 and 619.993", "recognize federal Act and protect public health", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "take measures complementing federal Act enforcement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "exercise general sanitary and quality control", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_026 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "every establishment", "be kept clean, healthful and sanitary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.effect, "equipment not cleaned daily", "unclean, unhealthful and insanitary condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.effect, "meat products not securely protected", "unclean, unhealthful and insanitary condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.effect, "persons and clothing unclean", "unclean, unhealthful and insanitary condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.effect, "refuse not removed daily", "unclean, unhealthful and insanitary condition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s619_031 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "person", "operate animal food establishment without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "department", "adopt rules establishing license fee schedules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "base fee on annual gross dollar volume", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "license", "expires June 30 or date by rule", [], [], "next June 30 or rule date", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "department", "not establish fee higher than 2025 level", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "change same license fee over once yearly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.effect, "designated ORS chapter 603 provisions", "apply to animal food establishments", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "animal food establishments", "remainder of ORS chapter 603", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.exemption, "specified ORS chapter 603 licensees", "additional animal food license requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.power, "department", "promulgate animal food sanitation and health rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a", some 6⟩, [⟨.duty, "department", "consider provisions of ORS chapter 596", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 7⟩, [⟨.duty, "department", "consider procedures preventing human consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 8⟩, [], true⟩,
    ⟨⟨x4, "7/a", some 9⟩, [⟨.prohibition, "licensed person", "sell unwholesome animal food", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/b", some 10⟩, [⟨.prohibition, "licensed person", "sell meat animal carcass for human consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/c", some 11⟩, [⟨.duty, "licensed person", "keep complete records of purchased meat animals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/d", some 12⟩, [⟨.duty, "licensed person", "keep complete records of carcass sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/e", some 13⟩, [⟨.duty, "licensed person", "comply with ORS 619.026", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s619_036 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "inspect equipment, meat, and premises", [], [], "at reasonable times", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "seize, embargo food or quarantine facility", ["in violation of specified sections"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "inspect records kept under ORS 619.031(7)", [], [], "at reasonable times", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s619_041 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "State Department of Agriculture", "notify owner or person in charge", ["establishment or vehicle kept insanitary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "State Department of Agriculture", "post condemnation notice on establishment/vehicle", ["establishment or vehicle kept insanitary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.prohibition, "any person", "remove notice without prior department approval", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "violation of this section", ["continued use or unauthorized removal"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s619_042 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.definition, "amenable species", "meaning given in 21 USC 601(w)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.definition, "equines", "members of family Equidae", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.definition, "nonamenable species", "meaning given by department by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.definition, "processing", "activities regulated under ORS 619 or 603", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 5⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 6⟩, [⟨.power, "department", "establish state inspection program for meat", [], [], "", "", "amenable species", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 7⟩, [⟨.power, "department", "establish state inspection program for poultry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 8⟩, [⟨.power, "department", "administer or enforce rules under subsection (2)", ["full federal approval for program"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 9⟩, [⟨.power, "department", "adopt rules for state inspection program", [], [], "", "", "meat from nonamenable species", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 10⟩, [⟨.duty, "department", "impose requirements at least equal to federal", [], [], "", "", "rules adopted under this section", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 11⟩, [], true⟩,
    ⟨⟨x7, "6/a", some 12⟩, [⟨.duty, "department", "inspect meat and poultry products", [], ["subsections (3) and (7)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/b", some 13⟩, [⟨.power, "department", "license establishments under either program", [], ["subsections (3) and (7)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/c", some 14⟩, [⟨.power, "department", "establish license requirements and fee schedules", [], ["subsections (3) and (7)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 15⟩, [⟨.prohibition, "department", "inspect processing or sale of equines", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s619_046 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.power, "State Department of Agriculture", "adopt rules on storage/handling of meat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.power, "State Department of Agriculture", "adopt rules preventing unwholesome animals as food", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.power, "State Department of Agriculture", "adopt standards and definitions of identity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 5⟩, [⟨.permission, "State Department of Agriculture", "consider meat inspection programs of other jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 6⟩, [⟨.permission, "State Department of Agriculture", "consider economic, health and welfare consequences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 7⟩, [⟨.permission, "State Department of Agriculture", "consider necessary procedures to prohibit unwholesome meat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 8⟩, [⟨.permission, "State Department of Agriculture", "consider minimum standards of refrigeration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s619_051 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "any person", "possess unwholesome un-denatured unidentified meat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "any person", "transport meat animal carcass not thoroughly protected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.prohibition, "any person", "sell meat without USDA-auspices slaughter", ["federal inspection regulations established"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.prohibition, "any person", "engage in chapter 603 activity unlicensed", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s619_056 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.prohibition, "any person", "keep or offer pork product for sale", [], ["treated to destroy trichinae", "fresh pure pork muscle"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_061 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "retail meat seller and slaughterer", "mark, tag or identify packages of meat", [], [], "", "", "custom-handled for animal owner", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_066 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "meat seller", "conform labeling to chapters 616 and 618", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_071 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.appropriation, "department", "pay moneys into Agriculture Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "continuously appropriated to administer 619.010-619.071", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_095 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "inspect donated game meat for fitness", [], ["inspected by trained ODFW/OSP employees"], "", "", "", [], ""⟩,
        ⟨.duty, "charitable organizations", "process donated game meat at approved establishment", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "charitable organizations", "serve approved donated game meat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.definition, "charitable organization", "specified public institutions and ODFW-approved organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.definition, "game meat", "antelope, bighorn sheep, deer, elk, etc.", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s619_105 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.exemption, "specified public employees", "civil or criminal sanctions", ["good faith inspection under ORS 619.095"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_350 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.definition, "fryer", "chicken slaughtered under age six months", [], ["context requires otherwise"], "", "under 6 months", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_355 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "seller", "conspicuously identify Oregon-grown fryers and parts", [], [], "", "", "exposed or offered for sale", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.exemption, "seller", "conspicuous Oregon-grown fryer identification", ["sold on-farm", "no outside fryers offered"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s619_360 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.prohibition, "any person", "transport fryer for sale without identification", [], ["ORS 619.375", "common carrier"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_365 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.prohibition, "any person", "willfully misrepresent grower or state of origin", [], [], "", "", "fryers or parts", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.prohibition, "any person", "willfully represent frozen fryers as fresh", [], [], "", "", "fryers or parts", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s619_370 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "any person", "sell or expose chemically preserved fryer", [], ["labeled with preservative list", "1/16 inch letters"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "chemical preservative", "substance retarding deterioration of fryer", [], ["salt, sugars, vinegars, spices, smoke"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.exemption, "fryer or container", "subsections (1) and (2)", ["bearing label under 9 CFR 381.120"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s619_375 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.exemption, "grower", "ORS 619.350 to 619.380", ["transporting to warehouse, inspection or processing"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_380 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "circuit courts", "enjoin violations of ORS 619.350-619.380", ["upon petition of department"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_411 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "commission", "Oregon Sheep Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.definition, "lamb", "animals defined as lamb under USDA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.definition, "immediate container", "receptacle used in transporting/offering lamb", [], ["package liners"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.definition, "label", "required machine-printed, stamped, or stenciled information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s619_416 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "seller", "label Oregon produced and processed lamb \"Grown in Oregon\"", [], [], "", "letters >= 3/16 inch", "", [], ""⟩,
        ⟨.procedure, "seller", "place label inside transparent material or tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.permission, "producer, processor, retailer", "label out-of-state processed lamb \"Grown in Oregon\"", ["developed tracking system proving Oregon production"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.prohibition, "any person", "place \"Oregon\" on non-Oregon-produced lamb", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s619_421 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.prohibition, "any person", "willfully misrepresent grower, state, or country", [], [], "", "", "lamb", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.prohibition, "any person", "willfully represent frozen lamb as fresh", [], [], "", "", "lamb", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s619_426 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "circuit courts", "enjoin violations of ORS 619.411-619.426", ["upon petition of Oregon Sheep Commission"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_993 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "ORS 619.010-619.071, 619.370, or rules", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s619_996 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "impose civil penalty for violation", [], [], "", "", "chapter 619 or rules", [], ""⟩,
        ⟨.effect, "State Department of Agriculture", "each continuing day is separate violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "department", "adopt rules establishing civil penalty schedule", [], [], "", "up to $10,000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.procedure, "department", "impose penalty pursuant to ORS 183.745", [], [], "hearing application within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.appropriation, "department", "deposit civil penalties in General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s619_010, c_s619_016, c_s619_021, c_s619_026, c_s619_031, c_s619_036, c_s619_041, c_s619_042, c_s619_046, c_s619_051, c_s619_056, c_s619_061, c_s619_066, c_s619_071, c_s619_095, c_s619_105, c_s619_350, c_s619_355, c_s619_360, c_s619_365, c_s619_370, c_s619_375, c_s619_380, c_s619_411, c_s619_416, c_s619_421, c_s619_426, c_s619_993, c_s619_996]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s619_010, c_s619_016, c_s619_021, c_s619_026, c_s619_031, c_s619_036, c_s619_041, c_s619_042, c_s619_046, c_s619_051, c_s619_056, c_s619_061, c_s619_066, c_s619_071, c_s619_095, c_s619_105, c_s619_350, c_s619_355, c_s619_360, c_s619_365, c_s619_370, c_s619_375, c_s619_380, c_s619_411, c_s619_416, c_s619_421, c_s619_426, c_s619_993, c_s619_996].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T619.N0
