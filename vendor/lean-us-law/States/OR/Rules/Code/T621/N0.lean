import UsLaw.Kernel.Norm
import States.OR.Code.T621.S0

namespace States.OR.Rules.Code.T621.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T621.«s621.003»
noncomputable abbrev x1 : Sec := States.OR.Code.T621.«s621.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T621.«s621.012»
noncomputable abbrev x3 : Sec := States.OR.Code.T621.«s621.015»
noncomputable abbrev x4 : Sec := States.OR.Code.T621.«s621.018»
noncomputable abbrev x5 : Sec := States.OR.Code.T621.«s621.056»
noncomputable abbrev x6 : Sec := States.OR.Code.T621.«s621.057»
noncomputable abbrev x7 : Sec := States.OR.Code.T621.«s621.058»
noncomputable abbrev x8 : Sec := States.OR.Code.T621.«s621.059»
noncomputable abbrev x9 : Sec := States.OR.Code.T621.«s621.060»
noncomputable abbrev x10 : Sec := States.OR.Code.T621.«s621.062»
noncomputable abbrev x11 : Sec := States.OR.Code.T621.«s621.070»
noncomputable abbrev x12 : Sec := States.OR.Code.T621.«s621.072»
noncomputable abbrev x13 : Sec := States.OR.Code.T621.«s621.073»
noncomputable abbrev x14 : Sec := States.OR.Code.T621.«s621.076»
noncomputable abbrev x15 : Sec := States.OR.Code.T621.«s621.078»
noncomputable abbrev x16 : Sec := States.OR.Code.T621.«s621.083»
noncomputable abbrev x17 : Sec := States.OR.Code.T621.«s621.084»
noncomputable abbrev x18 : Sec := States.OR.Code.T621.«s621.088»
noncomputable abbrev x19 : Sec := States.OR.Code.T621.«s621.092»
noncomputable abbrev x20 : Sec := States.OR.Code.T621.«s621.093»
noncomputable abbrev x21 : Sec := States.OR.Code.T621.«s621.094»
noncomputable abbrev x22 : Sec := States.OR.Code.T621.«s621.096»
noncomputable abbrev x23 : Sec := States.OR.Code.T621.«s621.116»
noncomputable abbrev x24 : Sec := States.OR.Code.T621.«s621.117»
noncomputable abbrev x25 : Sec := States.OR.Code.T621.«s621.122»
noncomputable abbrev x26 : Sec := States.OR.Code.T621.«s621.124»
noncomputable abbrev x27 : Sec := States.OR.Code.T621.«s621.161»
noncomputable abbrev x28 : Sec := States.OR.Code.T621.«s621.166»
noncomputable abbrev x29 : Sec := States.OR.Code.T621.«s621.169»
noncomputable abbrev x30 : Sec := States.OR.Code.T621.«s621.171»
noncomputable abbrev x31 : Sec := States.OR.Code.T621.«s621.176»
noncomputable abbrev x32 : Sec := States.OR.Code.T621.«s621.181»
noncomputable abbrev x33 : Sec := States.OR.Code.T621.«s621.183»
noncomputable abbrev x34 : Sec := States.OR.Code.T621.«s621.193»
noncomputable abbrev x35 : Sec := States.OR.Code.T621.«s621.198»
noncomputable abbrev x36 : Sec := States.OR.Code.T621.«s621.203»
noncomputable abbrev x37 : Sec := States.OR.Code.T621.«s621.207»
noncomputable abbrev x38 : Sec := States.OR.Code.T621.«s621.224»
noncomputable abbrev x39 : Sec := States.OR.Code.T621.«s621.226»
noncomputable abbrev x40 : Sec := States.OR.Code.T621.«s621.259»
noncomputable abbrev x41 : Sec := States.OR.Code.T621.«s621.261»
noncomputable abbrev x42 : Sec := States.OR.Code.T621.«s621.266»
noncomputable abbrev x43 : Sec := States.OR.Code.T621.«s621.276»
noncomputable abbrev x44 : Sec := States.OR.Code.T621.«s621.281»
noncomputable abbrev x45 : Sec := States.OR.Code.T621.«s621.297»
noncomputable abbrev x46 : Sec := States.OR.Code.T621.«s621.300»
noncomputable abbrev x47 : Sec := States.OR.Code.T621.«s621.311»
noncomputable abbrev x48 : Sec := States.OR.Code.T621.«s621.320»
noncomputable abbrev x49 : Sec := States.OR.Code.T621.«s621.335»
noncomputable abbrev x50 : Sec := States.OR.Code.T621.«s621.340»
noncomputable abbrev x51 : Sec := States.OR.Code.T621.«s621.345»
noncomputable abbrev x52 : Sec := States.OR.Code.T621.«s621.368»
noncomputable abbrev x53 : Sec := States.OR.Code.T621.«s621.369»
noncomputable abbrev x54 : Sec := States.OR.Code.T621.«s621.405»
noncomputable abbrev x55 : Sec := States.OR.Code.T621.«s621.410»
noncomputable abbrev x56 : Sec := States.OR.Code.T621.«s621.418»
noncomputable abbrev x57 : Sec := States.OR.Code.T621.«s621.435»
noncomputable abbrev x58 : Sec := States.OR.Code.T621.«s621.445»
noncomputable abbrev x59 : Sec := States.OR.Code.T621.«s621.720»
noncomputable abbrev x60 : Sec := States.OR.Code.T621.«s621.730»
noncomputable abbrev x61 : Sec := States.OR.Code.T621.«s621.740»
noncomputable abbrev x62 : Sec := States.OR.Code.T621.«s621.750»
noncomputable abbrev x63 : Sec := States.OR.Code.T621.«s621.991»
noncomputable abbrev x64 : Sec := States.OR.Code.T621.«s621.995»

noncomputable def c_s621_003 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "container", "specified receptacles holding milk or dairy products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "cream", "portion of milk consisting of milk fat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "dairy products", "butter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "dairy products", "cheese, frozen desserts and mixes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 5⟩, [⟨.definition, "dairy products", "specified processed forms of milk, whey, cream", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 6⟩, [], true⟩,
    ⟨⟨x0, "4/a", some 7⟩, [⟨.definition, "dairy products plant", "establishment receiving, processing milk for consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 8⟩, [⟨.definition, "dairy products plant", "place where milk is collected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/c", some 9⟩, [⟨.definition, "dairy products plant", "bulk tank truck or mobile equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/d", some 10⟩, [⟨.definition, "dairy products plant", "location of nonprocessing cooperative marketing agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 11⟩, [⟨.definition, "department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 12⟩, [⟨.definition, "disease-free herd", "cows, sheep, or goats not infected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 13⟩, [⟨.definition, "distributor", "person processing, bottling, distributing purchased milk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 14⟩, [⟨.definition, "fluid milk", "milk or fluid product for consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 15⟩, [⟨.definition, "frozen dessert", "food product standardized under ORS 621.311", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 16⟩, [⟨.definition, "frozen dessert mix", "unfrozen blended ingredients for frozen desserts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 17⟩, [⟨.definition, "frozen dessert retailer", "person freezing desserts for direct consumer sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 18⟩, [⟨.definition, "frozen dessert wholesaler", "person freezing or making desserts for sale", [], ["retailer, specified care/educational facilities"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 19⟩, [], true⟩,
    ⟨⟨x0, "13/a", some 20⟩, [⟨.definition, "imitation milk product", "compound of milk and nonmilk fat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/b", some 21⟩, [⟨.definition, "imitation milk product", "compound resembling fluid milk standard of identity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 22⟩, [⟨.definition, "milk", "lacteal secretion of cows, sheep, goats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 23⟩, [⟨.definition, "milk hauler", "person transporting bulk fluid milk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 24⟩, [⟨.definition, "nonprocessing distributor", "person selling fluid milk under own brand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 25⟩, [⟨.definition, "pasteurize", "heat treatment rendering harmless bacterial organisms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 26⟩, [⟨.definition, "producer", "person producing unpasteurized milk without bottling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19", some 27⟩, [], true⟩,
    ⟨⟨x0, "19/a", some 28⟩, [⟨.definition, "producer-distributor", "person bottling on premises where produced", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/b", some 29⟩, [⟨.definition, "producer-distributor", "person buying, pasteurizing, and bottling milk", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s621_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "apply for restraining order or injunction", ["believes person in violation"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "State Department of Agriculture", "no security required for restraining order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "applicant or licensee", "collaterally litigate licensing matter in proceeding", ["heard or could be heard administratively"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.exemption, "person owning small herd", "specified statutes and standards", ["direct sale", "limited producing animals"], [], "", "<=3 cows, <=9 sheep/goats", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "person selling small-herd milk", "sell directly at premises where produced", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "person selling small-herd milk", "exceed producing animal limits on premises", [], [], "", "<=2 cows, <=9 sheep/goats", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s621_015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "State Department of Agriculture", "deposit chapter fees into Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Department of Agriculture", "continuously appropriated fees to administer chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_018 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "permit entry of foreign fluid milk", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "governmental unit", "state, territory, or political subdivision thereof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "investigate fluid milk regulation in producing unit", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "issue import permit to operating person", ["system reasonably ensures substantially equal quality"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.effect, "foreign fluid milk regulation recognition", "granted only upon reciprocal recognition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.power, "State Department of Agriculture", "give full faith and credit to suspensions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "State Department of Agriculture", "arrange information exchange with recognized units", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s621_056 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "licensee or distributor", "employ grader to grade purchased milk", [], [], "before commingling or losing identity", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_057 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "grader", "make true written record of milk grade", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "grader", "include name, dates, and quantity in record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "distributor, producer-distributor or licensee", "retain record for 30 days", [], [], "", "30 days", "", [], ""⟩,
        ⟨.right, "producer and department", "inspect milk grade record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_058 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "establish grades and quality standards by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "change grades and standards by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "adopt safety or marketability rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s621_059 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "State Department of Agriculture", "adopt cheese definitions and standards by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "conform cheese rules to federal standards", [], [], "", "", "to extent practicable and applicable", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "change rules to conform to federal changes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_060 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "establish fluid milk quality standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.effect, "fluid milk quality standards", "based on cow, sheep, goat health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.effect, "fluid milk quality standards", "based on dairy and plant facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.effect, "fluid milk quality standards", "based on sanitary maintenance standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.effect, "fluid milk quality standards", "based on transportation facilities and sanitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [⟨.effect, "fluid milk quality standards", "based on human nutritional value and quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f", some 7⟩, [⟨.effect, "fluid milk quality standards", "based on hearing findings affecting wholesomeness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 8⟩, [⟨.power, "State Department of Agriculture", "establish fluid milk definitions and identity standards", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "conform identity standards to federal standards", [], [], "", "", "to extent practicable and applicable", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "change standards conforming to federal alterations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s621_062 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.prohibition, "person", "sell nonconforming fluid milk", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_070 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "person", "use grade designation without license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_072 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "State Department of Agriculture", "issue grade designation license", ["written application made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "State Department of Agriculture", "issue grade designation license", ["designated fee paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.duty, "State Department of Agriculture", "issue grade designation license", ["producing or distributing fluid milk"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.duty, "State Department of Agriculture", "issue grade designation license", ["grade requirements met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 5⟩, [⟨.duty, "producer and producer-distributor", "obtain separate license for each activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [⟨.effect, "grade designation license", "personal and non-transferable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 7⟩, [⟨.duty, "milk hauler, receiver or grader", "obtain license to sample and grade", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "demonstrate milk sanitation knowledge by written examination", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "give examinations at necessary times and places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 8⟩, [⟨.duty, "State Department of Agriculture", "inspect physical facilities and investigate factors", [], [], "before and after license issuance", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 9⟩, [⟨.effect, "license", "expires on next June 30", [], [], "annually June 30", "", "", [], ""⟩,
        ⟨.duty, "applicant", "accompany application or renewal with fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 10⟩, [], true⟩,
    ⟨⟨x12, "7/a", some 11⟩, [⟨.power, "State Department of Agriculture", "adopt fee schedules for samplers and graders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b", some 12⟩, [⟨.power, "State Department of Agriculture", "adopt fee schedules for distributors and producer-distributors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/c", some 13⟩, [⟨.power, "State Department of Agriculture", "adopt fee schedules for producers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 14⟩, [⟨.power, "State Department of Agriculture", "determine distributor fee on annual gross volume", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "use prior year gross volume or estimate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "adjust renewal fee for prior year estimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9", some 15⟩, [⟨.power, "State Department of Agriculture", "determine producer fee on annual gross sales", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "use prior year gross sales or estimate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "adjust renewal producer fee for prior estimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "10", some 16⟩, [⟨.prohibition, "State Department of Agriculture", "establish fees higher than July 1, 2025", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Department of Agriculture", "change same license fee more than annually", [], [], "", "once per year", "", [], ""⟩], true⟩,
    ⟨⟨x12, "11", some 17⟩, [⟨.duty, "distributor or producer-distributor", "obtain license for each physical facility", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "milk hauler or station operator", "exempt from distributor license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "12", some 18⟩, [⟨.power, "State Department of Agriculture", "refuse, suspend or revoke license for violations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s621_073 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "suspend grade designation privilege for violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "suspension of grade privilege", "shall not exceed 10 days", [], [], "", "max 10 days", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "ensure violation corrected before lifting suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.exemption, "suspension under this section", "exempt from ORS 183.413 to 183.470", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person", "appeal under specified APA sections", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person", "present defenses to criminal prosecution or seek declaration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s621_076 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.prohibition, "person", "sell or transport fluid milk violating 621.070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.prohibition, "person", "sell or transport fluid milk with unlabeled container", [], ["identified unpasteurized bulk shipments for pasteurization"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [⟨.prohibition, "person", "bottle unpasteurized fluid milk off production premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 4⟩, [⟨.prohibition, "producer or producer-distributor", "sell fluid milk during grade license suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 5⟩, [⟨.prohibition, "distributor", "knowingly purchase fluid milk from suspended licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 6⟩, [⟨.prohibition, "distributor", "knowingly purchase fluid milk from unlicensed person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 7⟩, [⟨.duty, "nonprocessing distributor", "label container with bottler identity or code", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s621_078 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "license additional users of milk processing plant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "primary operator and additional users", "maintain physical facilities conforming to all licenses", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Department of Agriculture", "recognize more than one primary operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "assess independent license fee to additional user", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "establish alternate license dates for additional users", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.power, "State Department of Agriculture", "determine operator and user responsibilities by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.duty, "primary operator of plant", "notify department of lease expiration or termination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s621_083 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "State Department of Agriculture", "establish procedure and equipment standards for graders", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_084 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "purchasers of milk from producers", "weigh, sample and test fluid milk", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_088 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.prohibition, "person", "sell or possess watered milk or cream", [], ["reconstitution", "transport for solids recovery"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s621_092 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.right, "producer of milk or cream", "be present at weighing, sampling, testing", [], [], "", "", "", [], ""⟩,
        ⟨.right, "producer of milk or cream", "take samples and have them privately tested", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "distributor, producer-distributor or licensee", "notify producer of testing time and place", ["requested by producer"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_093 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.right, "producer damaged by inaccurate testing", "bring action for damages against licensee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_094 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "revoke license or perform testing operations", ["failure to comply", "written consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "employ competent personnel for testing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "pay salary and necessary expenses of personnel", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "distributor, producer-distributor or licensee", "reimburse department monthly for salary and expenses", [], [], "monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "State Department of Agriculture", "perform testing until licensee is compliant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "return control of testing to licensee", ["satisfied licensee compliant"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s621_096 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "promulgate weighing, sampling and testing regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "ensure purchased milk is tested for fat", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_116 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "person", "sell unpasteurized cow milk or products retail", [], ["to licensees", "exempt cheese", "ORS 621.012"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_117 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "distributor, producer-distributor or licensee", "sell unpasteurized milk or products for consumption", [], ["pasteurized", "disease-free goats or sheep"], "", "", "", [], ""⟩,
        ⟨.permission, "distributor, producer-distributor or licensee", "sell milk if single reactor slaughtered", ["no additional reactors on retest"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "distributor, producer-distributor or licensee", "sell milk after multiple reactors on retest", [], [], "until herd regains brucellosis-free status", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_122 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.prohibition, "person", "operate pasteurization equipment without licensed supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.prohibition, "licensee", "sell unpasteurized uncertified milk or cream", [], ["to licensee for manufacturing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.prohibition, "person", "knowingly sell unpasteurized uncertified milk", [], ["permitted by listed ORS sections", "to licensee for manufacturing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.prohibition, "licensee", "sell milk product processed without pasteurization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.prohibition, "person", "knowingly sell unpasteurized dairy product", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.exemption, "aged cheese", "pasteurization requirement of (4) and (5)", [], ["cottage or department-designated cheese"], "", "aged 60 days", "", [], ""⟩,
        ⟨.duty, "cheese manufacturer or seller", "display manufacture date on cheese or container", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 6⟩, [⟨.prohibition, "person", "falsely represent item as pasteurized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 7⟩, [⟨.duty, "licensee", "provide for grading of milk transported or received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "9", some 8⟩, [⟨.prohibition, "person", "alter, remove, or tamper with condemnation tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10", some 9⟩, [], true⟩,
    ⟨⟨x25, "10/a", some 10⟩, [⟨.prohibition, "licensee or grader", "negligently sample, weigh, or test milk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/b", some 11⟩, [⟨.prohibition, "licensee or grader", "fraudulently manipulate weight, sample, or test", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/c", some 12⟩, [⟨.prohibition, "licensee or grader", "make false entry of weight or test", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s621_124 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.prohibition, "person", "knowingly sell fluid milk from brucellosis herd", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "veterinarian", "perform brucellosis tests under section", [], [], "", "", "state or USDA veterinarians", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_161 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.prohibition, "person", "operate dairy products plant without valid license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person", "obtain separate license for each plant operated", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "milk hauler or receiving station operator", "dairy products plant license requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_166 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.definition, "mobile milk tanker", "tank attached to bulk equipment transporting milk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.procedure, "applicant", "apply for license on department forms", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "license and renewal", "expire June 30 or date by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "dairy products plant license", "personal and non-transferable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "dairy products plant", "submit fee for each mobile milk tanker", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "mobile milk tanker", "tanker fee while transporting to outlets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [], true⟩,
    ⟨⟨x28, "4/a", some 4⟩, [⟨.power, "department", "adopt license fee schedule for tankers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/b", some 5⟩, [⟨.power, "department", "adopt fee schedule for dairy plants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 6⟩, [⟨.power, "department", "determine plant fee based on gross volume", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "department", "use gross volume of prior year", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "department", "base fee on estimated gross sales", ["applicant lacks full year data"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "department", "adjust renewal fee to reflect actual volume", ["previous fee based on estimate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6", some 7⟩, [⟨.prohibition, "department", "adopt tanker fee exceeding 2025 level", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "adopt plant fee exceeding 2025 level", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "change license fee more than annually", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s621_169 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "department", "issue plant license to additional user", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "additional user license", "covers all plant operations by licensee", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "recognize more than one primary operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.power, "department", "assess license fee to additional user", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "annual gross volume", "independent of other users or primary operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.power, "department", "establish license dates for additional users", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.power, "department", "determine responsibilities of primary operator and users", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.duty, "primary operator", "notify department upon lease expiration or termination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s621_171 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "department", "issue plant or distributor facility license", ["facility complies with prescribed standards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "department", "refuse, revoke, or suspend license", ["licensee noncompliant with listed provisions"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_176 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "department", "prescribe minimum construction standards for plants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "2", some 1⟩, [], true⟩,
    ⟨⟨x31, "3", some 2⟩, [], true⟩,
    ⟨⟨x31, "4", some 3⟩, [], true⟩,
    ⟨⟨x31, "5", some 4⟩, [], true⟩,
    ⟨⟨x31, "6", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s621_181 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "department", "prescribe minimum sanitation standards for plants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "3", some 2⟩, [], true⟩,
    ⟨⟨x32, "4", some 3⟩, [], true⟩,
    ⟨⟨x32, "5", some 4⟩, [], true⟩,
    ⟨⟨x32, "6", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s621_183 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.prohibition, "person", "operate plant or facility violating standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_193 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "department", "prescribe farm bulk storage facility standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "3", some 2⟩, [], true⟩,
    ⟨⟨x34, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s621_198 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "producer", "store milk in nonconforming bulk facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.prohibition, "licensee", "receive or purchase milk from nonconforming facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_203 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "department", "condemn unfit container", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "provide method of identifying condemned containers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.effect, "product in condemned tagged container", "conclusively presumed unfit for human consumption", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "condemn product by mixing red coloring", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "authorize pasteurizer operators and graders to condemn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.power, "department", "lift condemnation of repaired container", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "authorize operators and graders to lift condemnation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s621_207 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.prohibition, "unauthorized person", "remove condemnation tag or marking from container", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.prohibition, "person", "place dairy product in condemned marked container", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.prohibition, "person", "use contents of condemned container for manufacturing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s621_224 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.effect, "fluid milk", "subject to department bacterial standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_226 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "grader", "immediately affix condemnation tag to unlawful product", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "prescribe form of condemnation tags", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "grader", "mix harmless red coloring with condemned product", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.definition, "unlawful", "product containing foreign matter rendering unfit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [⟨.definition, "unlawful", "product stale, cheesy, rancid, or foaming", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s621_259 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "licensee", "ensure pasteurization under direct licensed supervision", ["pasteurization equipment used"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_261 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "department", "promulgate regulations on pasteurization equipment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "prescribe regulations for recording thermometers", ["heat authorized for pasteurization"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_266 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.procedure, "applicant", "apply for pasteurizer operator license on forms", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "restrict license to limited line of activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.duty, "applicant", "pass examination, demonstrate ability, and pay fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.effect, "license", "expires June 30 of even-numbered years", [], [], "", "", "", [], ""⟩,
        ⟨.right, "licensee", "renew license upon application and fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 3⟩, [⟨.power, "department", "establish fee by rule", [], [], "", "not to exceed $50", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 4⟩, [⟨.exemption, "pre-1991 lifetime licensee", "license application and renewal provisions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "lifetime licensee", "submit biennial registration form by June 30", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s621_276 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.power, "department", "require licensee demonstrate knowledge of changes", ["law or regulations change"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.procedure, "licensee", "meet additional requirements within 30 to 60 days", [], [], "within 30 to 60 days", "", "", [], ""⟩,
        ⟨.effect, "applicable license", "suspended automatically if knowledge not demonstrated", [], [], "after 60 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_281 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.power, "department", "revoke, suspend, or limit license", ["licensee fails to comply with provisions"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_297 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.power, "chief laboratory officer", "certify laboratories to perform dairy analyses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "certified laboratory", "pay annual fee not exceeding $100", [], [], "on or before July 1", "up to $100", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_300 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.power, "department", "approve Ring or Whey Test for brucellosis", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_311 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.power, "department", "establish definitions and identity standards by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_320 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.duty, "distributor or seller", "label frozen dessert per department rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "conform rules to 21 CFR part 101", [], ["impracticable or inapplicable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.exemption, "retailer", "package labeling if bold sign displayed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_335 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.duty, "frozen dessert wholesaler", "obtain separate wholesale license for each establishment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [⟨.power, "department", "issue wholesale license upon $60 fee", [], [], "", "$60", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 2⟩, [⟨.effect, "wholesale license", "expires June 30 or date by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "wholesale license", "personal and non-transferable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s621_340 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.prohibition, "frozen dessert wholesaler", "sell frozen dessert with excessive bacteria count", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "cultured milk frozen desserts", "bacteria count standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_345 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.prohibition, "person", "sell nonconforming imitation frozen dessert", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_368 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.power, "department", "revoke wholesale license for violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_369 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.effect, "possession of retail containers", "prima facie evidence of intent to sell", [], [], "", "", "violation proceedings under ORS 621.340", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_405 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [⟨.prohibition, "person", "manufacture, possess, or sell nonconforming condensed milk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 1⟩, [⟨.duty, "department", "establish definitions and identity standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x54, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s621_410 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [⟨.prohibition, "person", "manufacture or sell condensed milk from unlawful milk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 1⟩, [⟨.prohibition, "person", "manufacture or sell condensed milk with vegetable fat", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_418 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "establish standards of quality and identity", [], [], "", "", "imitation milk products", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 1⟩, [], true⟩,
    ⟨⟨x56, "2/a", some 2⟩, [⟨.duty, "State Department of Agriculture", "consider composition and purity of ingredients", [], [], "", "", "imitation milk product standards", [], ""⟩], true⟩,
    ⟨⟨x56, "2/b", some 3⟩, [⟨.duty, "State Department of Agriculture", "consider nutritional value of ingredients", [], [], "", "", "imitation milk product standards", [], ""⟩], true⟩,
    ⟨⟨x56, "2/c", some 4⟩, [⟨.duty, "State Department of Agriculture", "consider degree of sanitation maintained", [], [], "", "", "imitation milk product standards", [], ""⟩], true⟩,
    ⟨⟨x56, "3", some 5⟩, [⟨.prohibition, "person", "sell nonconforming imitation milk product", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s621_435 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [⟨.prohibition, "substitute or imitation dealer", "use genuine dairy terms in names/labels", [], ["imitation milk products"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 1⟩, [⟨.prohibition, "person described in subsection (1)", "use dairy representations suggesting milk content", [], [], "", "", "substitute or imitation products", [], ""⟩], true⟩,
    ⟨⟨x57, "3", some 2⟩, [⟨.exemption, "person", "true non-misleading statement of ingredients allowed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "4", some 3⟩, [⟨.exemption, "interstate products", "subsections (1) and (2) do not apply", [], [], "", "", "manufactured for out-of-state shipping", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s621_445 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "1", some 0⟩, [], true⟩,
    ⟨⟨x58, "1/a", some 1⟩, [⟨.duty, "owner or manager", "serve colored butter substitute in triangular pats", [], [], "", "", "public eating place", [], ""⟩], true⟩,
    ⟨⟨x58, "1/b", some 2⟩, [⟨.duty, "owner or manager", "serve colored butter substitute on marked parchment", [], [], "", "", "public eating place", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 3⟩, [⟨.power, "State Department of Agriculture", "administer and enforce this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s621_720 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "", none⟩, [⟨.duty, "State Department of Agriculture", "maintain procedures to enforce milk testing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "make laboratory facilities available for testing", [], [], "", "", "milk fat content", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_730 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "maintain facilities and equipment for testing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "2", some 1⟩, [⟨.power, "producer or milk industry person", "request official milk testing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "3", some 2⟩, [⟨.prohibition, "milk handler or dealer", "retaliate against producer exercising testing rights", [], [], "", "", "", [], ""⟩,
        ⟨.right, "producer or seller", "maintain action for damages against retaliator", [], [], "", "", "", [], ""⟩,
        ⟨.right, "prevailing party", "reasonable attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "4", some 3⟩, [⟨.power, "department", "establish reasonable fees to reimburse services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s621_740 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1", some 0⟩, [⟨.duty, "producer or person requesting testing", "pay fees established under ORS 621.730", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2", some 1⟩, [⟨.power, "department", "forward itemized statement to requester and purchaser", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "first handler, distributor or licensee", "pay itemized amount and deduct from producer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "purchaser refusing deduction", "pay itemized amount to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "3", some 2⟩, [⟨.effect, "requester of services", "primarily responsible for payment to department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "take actions to collect amount due", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s621_750 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "promulgate milk testing rules", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "grader", "split sample at time of sampling", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "grader and producer", "place split portion in container and seal/sign", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "dealer, handler or purchaser", "forward split sample to department", [], [], "", "", "expense of producer", [], ""⟩,
        ⟨.duty, "department", "combine samples and make official test", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "forward test copy to producer and purchaser", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "dealer, handler or purchaser", "adjust payments to producer", ["department test varies over 0.1 percent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "2", some 1⟩, [⟨.duty, "department", "make official milk fat testing available", [], [], "", "", "other persons under chapter", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s621_991 : Coverage :=
  ⟨x63, [
    ⟨⟨x63, "", none⟩, [⟨.penalty, "violator of listed sections/rules", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s621_995 : Coverage :=
  ⟨x64, [
    ⟨⟨x64, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "impose civil penalty for listed violations", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "continuing violation", "each day considered separate violation", [], ["department finds different period appropriate"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "2", some 1⟩, [⟨.power, "department", "adopt schedule of civil penalties by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "civil penalty", "not exceed $10,000 for each violation", [], [], "", "max $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x64, "3", some 2⟩, [⟨.procedure, "department", "impose civil penalty under ORS 183.745", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person cited", "file written hearing application within 10 days", [], [], "within 10 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "4", some 3⟩, [⟨.appropriation, "department", "deposit civil penalties into Department of Agriculture Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s621_003, c_s621_010, c_s621_012, c_s621_015, c_s621_018, c_s621_056, c_s621_057, c_s621_058, c_s621_059, c_s621_060, c_s621_062, c_s621_070, c_s621_072, c_s621_073, c_s621_076, c_s621_078, c_s621_083, c_s621_084, c_s621_088, c_s621_092, c_s621_093, c_s621_094, c_s621_096, c_s621_116, c_s621_117, c_s621_122, c_s621_124, c_s621_161, c_s621_166, c_s621_169, c_s621_171, c_s621_176, c_s621_181, c_s621_183, c_s621_193, c_s621_198, c_s621_203, c_s621_207, c_s621_224, c_s621_226, c_s621_259, c_s621_261, c_s621_266, c_s621_276, c_s621_281, c_s621_297, c_s621_300, c_s621_311, c_s621_320, c_s621_335, c_s621_340, c_s621_345, c_s621_368, c_s621_369, c_s621_405, c_s621_410, c_s621_418, c_s621_435, c_s621_445, c_s621_720, c_s621_730, c_s621_740, c_s621_750, c_s621_991, c_s621_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s621_003, c_s621_010, c_s621_012, c_s621_015, c_s621_018, c_s621_056, c_s621_057, c_s621_058, c_s621_059, c_s621_060, c_s621_062, c_s621_070, c_s621_072, c_s621_073, c_s621_076, c_s621_078, c_s621_083, c_s621_084, c_s621_088, c_s621_092, c_s621_093, c_s621_094, c_s621_096, c_s621_116, c_s621_117, c_s621_122, c_s621_124, c_s621_161, c_s621_166, c_s621_169, c_s621_171, c_s621_176, c_s621_181, c_s621_183, c_s621_193, c_s621_198, c_s621_203, c_s621_207, c_s621_224, c_s621_226, c_s621_259, c_s621_261, c_s621_266, c_s621_276, c_s621_281, c_s621_297, c_s621_300, c_s621_311, c_s621_320, c_s621_335, c_s621_340, c_s621_345, c_s621_368, c_s621_369, c_s621_405, c_s621_410, c_s621_418, c_s621_435, c_s621_445, c_s621_720, c_s621_730, c_s621_740, c_s621_750, c_s621_991, c_s621_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T621.N0
