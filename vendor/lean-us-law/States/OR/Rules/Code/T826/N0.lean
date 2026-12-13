import UsLaw.Kernel.Norm
import States.OR.Code.T826.S0

namespace States.OR.Rules.Code.T826.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T826.«s826.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T826.«s826.003»
noncomputable abbrev x2 : Sec := States.OR.Code.T826.«s826.005»
noncomputable abbrev x3 : Sec := States.OR.Code.T826.«s826.007»
noncomputable abbrev x4 : Sec := States.OR.Code.T826.«s826.008»
noncomputable abbrev x5 : Sec := States.OR.Code.T826.«s826.009»
noncomputable abbrev x6 : Sec := States.OR.Code.T826.«s826.010»
noncomputable abbrev x7 : Sec := States.OR.Code.T826.«s826.011»
noncomputable abbrev x8 : Sec := States.OR.Code.T826.«s826.013»
noncomputable abbrev x9 : Sec := States.OR.Code.T826.«s826.015»
noncomputable abbrev x10 : Sec := States.OR.Code.T826.«s826.017»
noncomputable abbrev x11 : Sec := States.OR.Code.T826.«s826.019»
noncomputable abbrev x12 : Sec := States.OR.Code.T826.«s826.021»
noncomputable abbrev x13 : Sec := States.OR.Code.T826.«s826.023»
noncomputable abbrev x14 : Sec := States.OR.Code.T826.«s826.025»
noncomputable abbrev x15 : Sec := States.OR.Code.T826.«s826.027»
noncomputable abbrev x16 : Sec := States.OR.Code.T826.«s826.029»
noncomputable abbrev x17 : Sec := States.OR.Code.T826.«s826.031»
noncomputable abbrev x18 : Sec := States.OR.Code.T826.«s826.033»
noncomputable abbrev x19 : Sec := States.OR.Code.T826.«s826.035»
noncomputable abbrev x20 : Sec := States.OR.Code.T826.«s826.037»
noncomputable abbrev x21 : Sec := States.OR.Code.T826.«s826.039»
noncomputable abbrev x22 : Sec := States.OR.Code.T826.«s826.041»

noncomputable def c_s826_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Combined weight", "empty vehicle weight plus load weight carried", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.definition, "Commercial vehicle", "vehicle transporting persons for compensation or profit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.definition, "Commercial vehicle", "vehicle designed or used for transporting property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.definition, "Department", "Department of Transportation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s826_003 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Department of Transportation", "adopt rules regarding vehicle registration records", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s826_005 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Department of Transportation", "enter into reciprocal registration agreements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "establish proportional registration fee exemptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.effect, "vehicle", "receives privileges if registered in resident's jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.effect, "vehicle", "receives privileges if registered at business location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.effect, "vehicle", "receives privileges if registered pursuant to agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [⟨.right, "department", "retain right to determine proper registration place", [], [], "", "", "", [], ""⟩,
        ⟨.right, "department", "retain right to confer with other jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 6⟩, [⟨.prohibition, "agreement", "provide tax exemptions besides registration fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 7⟩, [⟨.duty, "agreement", "provide reciprocal exemptions for state vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 8⟩, [⟨.procedure, "agreement", "be fair, equitable, and in state interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 9⟩, [⟨.permission, "agreement", "authorize vehicle registration in another jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 10⟩, [⟨.permission, "agreement", "allow lessee or lessor to receive benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 11⟩, [⟨.permission, "agreement", "authorize department to suspend or cancel benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 12⟩, [⟨.duty, "agreement", "be written and filed with department", [], [], "within 10 days or effective date", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 13⟩, [⟨.permission, "agreement", "be limited agreement with bordering state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/a", some 14⟩, [⟨.effect, "border agreement benefits", "extended only to specified vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/b", some 15⟩, [⟨.effect, "border agreement scope", "applicable only within equal boundary area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/c", some 16⟩, [⟨.effect, "border agreement vehicle usage", "substantially equal between areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/d", some 17⟩, [⟨.duty, "border agreement", "describe subject areas and usage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/e", some 18⟩, [⟨.prohibition, "border agreement", "require proportional registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/f", some 19⟩, [⟨.procedure, "border agreement", "comply with mandatory provisions of section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/g", some 20⟩, [⟨.permission, "border agreement", "require permit under ORS 803.610", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12", some 21⟩, [⟨.permission, "agreement", "require display or submission of registration evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s826_007 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Department of Transportation", "enter proportional registration agreements with jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "agreement", "provide proportional registration for commercial vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "agreement", "provide proportional registration individually or fleets", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agreement", "comply with ORS 826.009 and 826.011", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.permission, "agreement", "include provisions facilitating proportional registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.permission, "Department of Transportation", "apportion fees on mileage or equitable basis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [], true⟩,
    ⟨⟨x3, "5/a", some 5⟩, [⟨.prohibition, "agreement", "require proportional registration if Oregon-registered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 6⟩, [⟨.prohibition, "agreement", "require proportional registration if operating under permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/c", some 7⟩, [⟨.prohibition, "agreement", "require proportional registration if ORS 803.305 exempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 8⟩, [⟨.power, "Department of Transportation", "adopt rules to effectuate agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 9⟩, [], true⟩,
    ⟨⟨x3, "7/a", some 10⟩, [⟨.power, "agreement", "provide proportional registration if residence jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b", some 11⟩, [⟨.power, "agreement", "provide proportional registration if commercial base jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/c", some 12⟩, [⟨.power, "agreement", "provide proportional registration if agreement jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 13⟩, [⟨.duty, "agreement", "retain department's right of final determination", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agreement", "retain department's right to confer jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 14⟩, [⟨.permission, "agreement", "authorize department to deny benefits unpaid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "10", some 15⟩, [⟨.permission, "agreement", "provide for joint audits and information exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "11", some 16⟩, [⟨.permission, "agreement", "authorize registration in other base jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "12", some 17⟩, [⟨.permission, "agreement", "allow lessee or lessor proportional benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "13", some 18⟩, [⟨.permission, "agreement", "authorize department to suspend or cancel benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "14", some 19⟩, [⟨.procedure, "Department of Transportation", "file written agreement within 10 days", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "15", some 20⟩, [⟨.effect, "proportionally registered vehicle", "fully registered in Oregon", [], [], "", "", "ORS 803.300 and vehicle code", [], ""⟩,
        ⟨.prohibition, "proportionally registered vehicle", "operate intrastate without ORS chapter 825 authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "16", some 21⟩, [⟨.permission, "agreement", "provide benefits only if multi-jurisdiction registered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "17", some 22⟩, [⟨.power, "Department of Transportation", "refuse proportional registration without reciprocity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "18", some 23⟩, [⟨.prohibition, "agreement", "provide fuel or weight mile tax benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "19", some 24⟩, [⟨.permission, "agreement", "control registration plate, card, and proof requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s826_008 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.definition, "public records", "excludes filed mileage information", [], ["public interest requires disclosure"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.definition, "public records", "excludes audit information from motor carrier", [], ["public interest requires disclosure"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.right, "motor carrier or authorized person", "inspect subsection (1) information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.duty, "Department of Transportation", "disclose subsection (1) records to government agency", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s826_009 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.permission, "commercial vehicle", "register under proportional registration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commercial vehicle", "comply with ORS 826.011", ["registered as fleet"], [], "", "", "", [], ""⟩,
        ⟨.effect, "commercial vehicle", "is registered in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.effect, "ORS 826.007 agreement", "controls qualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.effect, "ORS 826.007 agreement", "controls fee apportionment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.effect, "ORS 826.007 agreement", "controls application and information required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.effect, "ORS 826.007 agreement", "controls plates, cards, and proof requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [⟨.effect, "ORS 826.007 agreement", "controls other proportional registration provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 6⟩, [⟨.permission, "Department of Transportation", "reduce initial registration fees under ORS 826.021", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 7⟩, [⟨.effect, "proportional registration period", "four consecutive quarters", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "fleet vehicles", "registered for same registration period", [], [], "", "", "", [], ""⟩,
        ⟨.right, "carrier", "select beginning calendar quarter", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "require department-chosen registration year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 8⟩, [⟨.power, "Department of Transportation", "issue identification devices for proportionally registered vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 9⟩, [⟨.duty, "applicant", "preserve application records for four years", [], [], "four years", "", "", [], ""⟩,
        ⟨.duty, "applicant", "make records available or pay audit costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "comply with agreement audit provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 10⟩, [⟨.effect, "vehicle code registration provisions", "apply when agreement or section is silent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 11⟩, [⟨.power, "Department of Transportation", "issue temporary permits under ORS 826.029", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 12⟩, [⟨.power, "Department of Transportation", "allow operation on expired registration one quarter", [], [], "", "up to 1 extra quarter", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 13⟩, [⟨.effect, "proportionally registered vehicles", "fully registered in Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "vehicle owner", "operate in intrastate commerce without authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 14⟩, [⟨.permission, "Department of Transportation", "issue registration cards for vehicles", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "vehicle operator", "carry registration card on vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11", some 15⟩, [⟨.power, "Department of Transportation", "suspend or cancel privileges for violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12", some 16⟩, [⟨.permission, "owner", "proportionally register vehicle prior to title issuance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s826_010 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.permission, "carrier", "pay registration fees quarterly", ["apportioned fees exceed $1000 per year"], [], "", "exceeds $1,000 per year", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "carrier", "pay registration fees in equal installments", ["paying quarterly"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.duty, "carrier", "pay $4 administrative processing fee", [], [], "with first quarter payment", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.effect, "quarterly payment authorization", "does not affect ORS 826.009 registration period", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s826_011 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.permission, "commercial vehicle fleet registrant", "register fleet under proportional fleet registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "vehicle", "register under proportional fleet registration", ["qualifies under agreement and section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.effect, "agreement and ORS 826.009", "control proportional fleet qualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.effect, "agreement and ORS 826.009", "control apportionment of fleet fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.effect, "agreement and ORS 826.009", "control fleet application and information required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 5⟩, [⟨.effect, "agreement and ORS 826.009", "control fleet plate and card requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/e", some 6⟩, [⟨.effect, "agreement and ORS 826.009", "control fleet registration and titling provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 7⟩, [⟨.duty, "fleet", "include commercial vehicles designated by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 8⟩, [⟨.procedure, "initial proportional fleet application", "completed according to agreements or rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 9⟩, [⟨.power, "Department of Transportation", "issue distinctive proof of registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 10⟩, [⟨.procedure, "added fleet vehicles", "proportionally registered per agreements or rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 11⟩, [⟨.duty, "fleet registrant", "notify department of vehicle withdrawal", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "require surrender of cards and devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 12⟩, [⟨.power, "Department of Transportation", "deny registrant further benefits until fees paid", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s826_013 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "registered vehicles", "establish registration weight", [], [], "", "", "ORS 826.009, 826.011, or 826.031", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.effect, "registration weight", "determines registration fees under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.penalty, "overweight vehicle", "violation of ORS 803.315", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/A", some 4⟩, [⟨.exemption, "vehicle carrying load", "exempt from weight limit under ORS 376.305-376.390", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/B", some 5⟩, [⟨.exemption, "vehicle carrying load", "exempt from weight limit under variance permit", [], [], "", "over 105,500 pounds", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/C", some 6⟩, [⟨.exemption, "vehicle carrying load", "exempt from weight limit under trip permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/D", some 7⟩, [⟨.exemption, "vehicle carrying load", "exempt from weight limit consisting towed vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 8⟩, [⟨.procedure, "vehicle registrant", "furnish declaration of weight", [], [], "registration, alteration, or reconstruction", "", "", [], ""⟩,
        ⟨.effect, "maximum registration weight", "105,500 pounds", [], [], "", "105,500 pounds", "", [], ""⟩,
        ⟨.duty, "vehicle over 105,500 pounds", "operate under variance permit", [], [], "", "over 105,500 pounds", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 9⟩, [], true⟩,
    ⟨⟨x8, "4/a", some 10⟩, [⟨.exemption, "trailers 8,000 pounds or less", "weight excluded from registration weight", [], [], "", "8,000 pounds or less", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 11⟩, [⟨.exemption, "special trailers and vehicles", "weight excluded from registration weight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/c", some 12⟩, [⟨.exemption, "towed motor vehicles", "weight excluded from registration weight", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s826_015 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "registrant", "include combined weight in weight declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "commercial bus registrant", "declare unloaded weights and person capacities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s826_017 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "registration fees", "as provided in ORS 803.420", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "fees", "payable upon registration and renewal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "apportion fee to reflect registered quarters", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s826_019 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Department of Transportation", "collect International Registration Plan fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Department of Transportation", "calculate fee amount annually", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "total fees collected", "may not exceed annual membership fee", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Transportation", "divide membership fee by prior year applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.appropriation, "collected fees", "used to pay IRP membership fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s826_021 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "Department of Transportation", "use three-fourths fees for Oregon fees", [], [], "registered after first quarter", "minimum $10", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "Department of Transportation", "use one-half fees for Oregon fees", [], [], "registered after first half", "minimum $10", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.duty, "Department of Transportation", "use one-fourth fees for Oregon fees", [], [], "registered after three-fourths period", "minimum $10", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 4⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 5⟩, [⟨.power, "Department of Transportation", "adjust fees or periods by rule", ["changed registration type"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 6⟩, [⟨.power, "Department of Transportation", "adjust fees or periods by rule", ["administrative convenience"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s826_023 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "duplicate or replacement registration card", "fee is $3", [], [], "", "$3", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "original, replacement, duplicate plate", "fee is $3", [], [], "", "$3", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "renewal registration plate", "fee is $3", [], [], "", "$3", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.effect, "replacement registration stickers", "fee is $3", [], [], "", "$3", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.effect, "second plate or sticker", "fee is $3", [], [], "", "$3", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s826_025 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Department of Transportation", "issue duplicate or replacement registration card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.procedure, "applicant", "submit application indicating loss, mutilation, destruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.procedure, "applicant", "pay card fee under ORS 826.023", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s826_027 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "registrant", "transfer registration plates to like vehicle", ["vehicle destroyed or withdrawn"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "registrant", "pay transfer fee, file statement, surrender card", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "issue registration card without further fee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "registrant", "pay registration fees on increased weight", ["transferred vehicle weight exceeds original"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "Department of Transportation", "credit unused fees for withdrawn fleet vehicle", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "refund unused fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s826_029 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Department of Transportation", "issue temporary proportional registration permits", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s826_031 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "owner of vehicle", "register vehicle with Department of Transportation", ["subject to ORS 825.474 tax", "not proportionally or otherwise registered", "operated in state"], [], "", "", "", [], ""⟩,
        ⟨.effect, "registration under section", "in lieu of ORS chapter 803 registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Department of Transportation", "determine application and renewal forms; require information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.effect, "vehicle registered under section", "subject to ORS 825.160; exempt from ORS 806", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "owner of vehicle", "proof of financial responsibility under ORS 803.460", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.effect, "vehicle registered under section", "deemed fully registered for movement or operation", [], ["intrastate movement requiring authority grant"], "", "", "", [], ""⟩,
        ⟨.prohibition, "owner of vehicle", "operate in intrastate commerce without authority", ["authority grant required for intrastate movement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.permission, "owner of vehicle", "register vehicle prior to certificate of title", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section", "does not affect certificate of title requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s826_033 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "ORS chapter 803 vehicle registration provisions", "apply to vehicles registered under chapter", [], ["differing specific provision of this chapter"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s826_035 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Department of Transportation", "issue registration, stickers, plates or identification devices", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "stickers or plates fees", "as provided in ORS 826.023", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.permission, "Department of Transportation", "issue registration cards for registered vehicles", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "vehicle operator", "carry registration card on vehicle at all times", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s826_037 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.permission, "vehicle owner", "register vehicle under staggered registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "staggered registration", "quarterly period running through last day of quarter", [], [], "", "", "", [], ""⟩,
        ⟨.right, "vehicle owner", "elect number of calendar quarters at registration", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "establish staggered registration period over four quarters", [], [], "", "max 4 quarters", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.power, "Department of Transportation", "allow operation on expired plates up to quarter", ["renewal submitted and fees paid by period end", "administrative convenience"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.effect, "section", "does not require issuing plates under one year", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "election of nonconsecutive quarters", "does not require renewing plates", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s826_039 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Department of Transportation", "refund unexpired registration fee", ["vehicle sold and conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "Department of Transportation", "refund unexpired registration fee", ["vehicle sold", "individual seller not remaining or reentering"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "Department of Transportation", "refund unexpired registration fee", ["vehicle sold", "seller does not register assumed business name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "Department of Transportation", "refund unexpired registration fee", ["vehicle sold", "seller does not organize corporation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [⟨.power, "Department of Transportation", "refuse authority until refund repaid", ["refund recipient reenters carrier business within year"], [], "within 1 year of sale", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s826_041 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "Department of Transportation", "appoint registration and fee agents; prescribe duties", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "require agents to give faithful performance bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s826_001, c_s826_003, c_s826_005, c_s826_007, c_s826_008, c_s826_009, c_s826_010, c_s826_011, c_s826_013, c_s826_015, c_s826_017, c_s826_019, c_s826_021, c_s826_023, c_s826_025, c_s826_027, c_s826_029, c_s826_031, c_s826_033, c_s826_035, c_s826_037, c_s826_039, c_s826_041]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s826_001, c_s826_003, c_s826_005, c_s826_007, c_s826_008, c_s826_009, c_s826_010, c_s826_011, c_s826_013, c_s826_015, c_s826_017, c_s826_019, c_s826_021, c_s826_023, c_s826_025, c_s826_027, c_s826_029, c_s826_031, c_s826_033, c_s826_035, c_s826_037, c_s826_039, c_s826_041].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T826.N0
