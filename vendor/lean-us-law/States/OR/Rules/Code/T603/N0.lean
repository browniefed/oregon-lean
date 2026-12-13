import UsLaw.Kernel.Norm
import States.OR.Code.T603.S0

namespace States.OR.Rules.Code.T603.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T603.«s603.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T603.«s603.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T603.«s603.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T603.«s603.027»
noncomputable abbrev x4 : Sec := States.OR.Code.T603.«s603.031»
noncomputable abbrev x5 : Sec := States.OR.Code.T603.«s603.034»
noncomputable abbrev x6 : Sec := States.OR.Code.T603.«s603.038»
noncomputable abbrev x7 : Sec := States.OR.Code.T603.«s603.045»
noncomputable abbrev x8 : Sec := States.OR.Code.T603.«s603.055»
noncomputable abbrev x9 : Sec := States.OR.Code.T603.«s603.059»
noncomputable abbrev x10 : Sec := States.OR.Code.T603.«s603.065»
noncomputable abbrev x11 : Sec := States.OR.Code.T603.«s603.075»
noncomputable abbrev x12 : Sec := States.OR.Code.T603.«s603.085»
noncomputable abbrev x13 : Sec := States.OR.Code.T603.«s603.095»
noncomputable abbrev x14 : Sec := States.OR.Code.T603.«s603.200»
noncomputable abbrev x15 : Sec := States.OR.Code.T603.«s603.992»
noncomputable abbrev x16 : Sec := States.OR.Code.T603.«s603.995»

noncomputable def c_s603_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Custom processing establishment", "stationary establishment preparing meat for owner's return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Custom slaughtering establishment", "establishment slaughtering meat animals for owner's return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Equipment", "machinery, fixtures, containers, and apparatus in establishment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 5⟩, [⟨.definition, "Establishment", "building, vehicle, or structure for slaughter/preparation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 6⟩, [⟨.definition, "Establishment", "business grounds and department-prescribed additional areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 7⟩, [⟨.definition, "Meat animal", "vertebrate animal lawful for human consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 8⟩, [⟨.definition, "Meat or meat product", "edible muscle and accompanying tissue of animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 9⟩, [⟨.definition, "Meat seller establishment", "establishment selling but not processing meat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 10⟩, [⟨.definition, "Nonslaughtering processing establishment", "building or vehicle preparing meat without slaughtering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 11⟩, [⟨.definition, "Poultry", "domesticated fowls or birds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 12⟩, [⟨.definition, "Prepared", "manufactured, processed, cut, wrapped, cooked, or cured", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 13⟩, [⟨.definition, "Slaughterhouse", "establishment wherein meat animals are slaughtered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 14⟩, [⟨.definition, "Unwholesome", "diseased, contaminated, putrid, unsound, or unfit meat", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s603_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "State of Oregon", "protect livestock industry against meat animal theft", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "take measures protecting consumer health and welfare", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s603_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person", "sell meat products without license", [], ["first obtaining and maintaining license"], "", "", "", [], ""⟩,
        ⟨.effect, "meat licenses", "expire June 30 or per rule", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "licensee", "postmark renewal application before expiration date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "applicant", "apply on prescribed forms with necessary info", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "meat license", "personal and nontransferable per location", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "establishment", "obtain new license upon ownership or location change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "slaughterhouse applicant", "submit surety bond or letter of credit", ["weekly animal purchases exceed $10,000"], [], "", "", "", [], ""⟩,
        ⟨.effect, "surety bond or credit", "twice average daily purchases or $20,000", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "prescribe form and approve bond or credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 4⟩, [⟨.duty, "meat seller establishment", "obtain license and pay fee", [], [], "", "", "", [], ""⟩,
        ⟨.right, "meat seller establishment", "only preparation described in ORS 603.010(8)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 5⟩, [⟨.duty, "nonslaughtering processing establishment", "obtain license and pay fee", [], [], "", "", "", [], ""⟩,
        ⟨.right, "nonslaughtering processing establishment", "sell meat products at same location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 6⟩, [⟨.duty, "slaughterhouse", "obtain license and pay fee", [], [], "", "", "", [], ""⟩,
        ⟨.right, "slaughterhouse", "sell meat products at same location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/d", some 7⟩, [⟨.duty, "custom establishment", "obtain license and pay fee", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "custom establishment", "sell meat products without meat seller license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/e", some 8⟩, [⟨.duty, "poultry or rabbit establishment", "obtain license and pay fee", [], [], "", "", "", [], ""⟩,
        ⟨.right, "poultry or rabbit establishment", "sell only poultry or rabbit products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 9⟩, [⟨.duty, "licensee", "display license conspicuously at licensed address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 10⟩, [⟨.power, "department", "adopt license fee schedules by rule", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "determine fee based on annual gross volume", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "use prior year volume within Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "base fee on estimated gross sales", ["full calendar year volume unavailable"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "adjust renewal fee to reflect actual volume", ["previous fee based on estimate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 11⟩, [⟨.prohibition, "department", "adopt fee exceeding 2025 license year", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "change same fee more than once annually", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s603_027 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "transferor of meat business", "apply for refund of unexpired license fee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "transferee of business", "fee capped at transferor's refund amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "applicant", "apply for refund as prescribed by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s603_031 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "department", "license additional users of establishment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "additional user license", "covers all operations by licensee there", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "recognize multiple primary operators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "department", "assess license fee to additional user", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "establishment gross volume", "independent of other users and primary operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "department", "establish license dates for additional users", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.power, "department", "determine primary and additional user responsibilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "primary operator", "notify department of lease expiration or termination", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "establishment lease to user", "not transfer of business by itself", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s603_034 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "department", "suspend, revoke, or deny license", ["establishment violates meat sanitation standards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "department", "forthwith suspend or revoke license", ["licensee convicted or fails bond requirement"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "department", "render revocation or suspension notice by mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "department", "approve multiple activities at establishment", ["compliance with laws for each activity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.exemption, "person", "slaughtering own meat animal for personal consumption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s603_038 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.definition, "poultry", "domesticated birds whether live or dead", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.definition, "rabbit", "member of Leporidae family live or dead", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 4⟩, [⟨.exemption, "qualifying poultry or rabbit processor", "exempt from ORS 603.025 and 616.706", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "qualifying poultry or rabbit processor", "slaughter over 1,000 birds or rabbits", [], [], "", "not more than 1,000", "", [], ""⟩,
        ⟨.duty, "qualifying poultry or rabbit processor", "slaughter only self-raised disease-free animals", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "qualifying poultry or rabbit processor", "slaughter, process, or sell other products", [], ["specified animals and poultry eggs"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 5⟩, [⟨.duty, "qualifying poultry or rabbit processor", "slaughter at compliant business premises", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "qualifying poultry or rabbit processor", "allow other persons to use establishment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 6⟩, [⟨.duty, "qualifying poultry or rabbit processor", "comply with federal interstate commerce limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 7⟩, [⟨.duty, "exempt person", "maintain slaughtering, sales, and sanitation records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "exempt person", "allow department to inspect records and establishment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 8⟩, [⟨.effect, "poultry and rabbit exemption", "in addition to personal use exemption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s603_045 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "custom establishment", "buy or sell meat without inspection mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "custom establishment", "mark packages of slaughtered meat", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "custom establishment", "mark packages \"Not Inspected\" and \"Not For Sale\"", [], [], "", "letters at least 3/8 inch", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "custom establishment", "provide owner carcass and product weight certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "custom establishment", "provide owner ownership certificate and tags", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [], true⟩,
    ⟨⟨x7, "5/a", some 5⟩, [⟨.duty, "custom establishment", "record and deliver animal breed and brand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 6⟩, [⟨.duty, "custom establishment", "record and deliver received animal source info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/c", some 7⟩, [⟨.duty, "custom establishment", "record and deliver meat product recipient info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 8⟩, [⟨.duty, "custom establishment", "maintain and utilize establishment per rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 9⟩, [], true⟩,
    ⟨⟨x7, "7/a", some 10⟩, [⟨.duty, "custom establishment", "record number and kind or breed characteristics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b", some 11⟩, [⟨.duty, "custom establishment", "record source and delivery date of animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/c", some 12⟩, [⟨.duty, "custom establishment", "record recipient and delivery date of meat", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s603_055 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "establishment", "maintain and utilize facilities per rules", [], ["establishments subject to ORS 603.045"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s603_059 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "premises owner or occupier", "permit premises to remain health hazard", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s603_065 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "licensee", "render animal insensible before shackling or cutting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "licensee", "slaughter in accordance with religious ritual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.prohibition, "licensee", "slaughter by unauthorized method", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensee", "position uninsensible animals causing pain", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s603_075 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "department", "impose brand inspection service fee", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "brand inspection service fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "waive service fee under appropriate circumstances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s603_085 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "department", "promulgate rules to enforce meat laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s603_095 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "department", "pay received moneys into Service Fund", [], ["ORS 603.075"], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "Service Fund moneys for agricultural enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s603_200 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "processor", "pay producer within two business days", [], ["contract or agreement providing otherwise"], "second business day after delivery", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "meat seller", "pay processor within seven business days", [], ["contract or agreement providing otherwise"], "seventh business day after delivery", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.penalty, "delinquent payor", "pay interest at one percent monthly", [], [], "", "1 percent per month", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 5⟩, [], true⟩,
    ⟨⟨x14, "4/a", some 6⟩, [⟨.definition, "meat animal", "meaning provided in ORS 603.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b", some 7⟩, [⟨.definition, "meat or meat product", "meaning provided in ORS 603.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c", some 8⟩, [⟨.definition, "meat seller", "person required to obtain 603.025(4)(a) license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/d", some 9⟩, [⟨.definition, "processor", "person required to obtain 603.025(4)(b)-(e) license", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s603_992 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.penalty, "violator of chapter", "misdemeanor", [], ["subsections (2) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.penalty, "violator of ORS 603.065", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.penalty, "violator of ORS 603.059", "Class D violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unremoved nuisance", "considered additional offense every five days", [], [], "each succeeding five days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s603_995 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "department", "impose civil penalty for violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "continuing violation", "each day considered separate violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "department", "adopt schedule of civil penalties", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "civil penalties", "not to exceed $10,000 per violation", [], [], "", "maximum $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.procedure, "department", "impose penalty under ORS 183.745", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "aggrieved party", "apply for hearing within 10 days", [], [], "within 10 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.appropriation, "department", "deposit penalty moneys in Agriculture Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s603_010, c_s603_015, c_s603_025, c_s603_027, c_s603_031, c_s603_034, c_s603_038, c_s603_045, c_s603_055, c_s603_059, c_s603_065, c_s603_075, c_s603_085, c_s603_095, c_s603_200, c_s603_992, c_s603_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s603_010, c_s603_015, c_s603_025, c_s603_027, c_s603_031, c_s603_034, c_s603_038, c_s603_045, c_s603_055, c_s603_059, c_s603_065, c_s603_075, c_s603_085, c_s603_095, c_s603_200, c_s603_992, c_s603_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T603.N0
