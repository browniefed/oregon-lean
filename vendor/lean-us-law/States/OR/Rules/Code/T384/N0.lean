import UsLaw.Kernel.Norm
import States.OR.Code.T384.S0

namespace States.OR.Rules.Code.T384.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T384.«s384.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T384.«s384.105»
noncomputable abbrev x2 : Sec := States.OR.Code.T384.«s384.110»
noncomputable abbrev x3 : Sec := States.OR.Code.T384.«s384.115»
noncomputable abbrev x4 : Sec := States.OR.Code.T384.«s384.120»
noncomputable abbrev x5 : Sec := States.OR.Code.T384.«s384.125»
noncomputable abbrev x6 : Sec := States.OR.Code.T384.«s384.130»
noncomputable abbrev x7 : Sec := States.OR.Code.T384.«s384.135»
noncomputable abbrev x8 : Sec := States.OR.Code.T384.«s384.140»
noncomputable abbrev x9 : Sec := States.OR.Code.T384.«s384.145»
noncomputable abbrev x10 : Sec := States.OR.Code.T384.«s384.150»
noncomputable abbrev x11 : Sec := States.OR.Code.T384.«s384.305»
noncomputable abbrev x12 : Sec := States.OR.Code.T384.«s384.310»
noncomputable abbrev x13 : Sec := States.OR.Code.T384.«s384.315»
noncomputable abbrev x14 : Sec := States.OR.Code.T384.«s384.320»
noncomputable abbrev x15 : Sec := States.OR.Code.T384.«s384.325»
noncomputable abbrev x16 : Sec := States.OR.Code.T384.«s384.330»
noncomputable abbrev x17 : Sec := States.OR.Code.T384.«s384.335»
noncomputable abbrev x18 : Sec := States.OR.Code.T384.«s384.340»
noncomputable abbrev x19 : Sec := States.OR.Code.T384.«s384.345»
noncomputable abbrev x20 : Sec := States.OR.Code.T384.«s384.350»
noncomputable abbrev x21 : Sec := States.OR.Code.T384.«s384.355»
noncomputable abbrev x22 : Sec := States.OR.Code.T384.«s384.360»
noncomputable abbrev x23 : Sec := States.OR.Code.T384.«s384.365»
noncomputable abbrev x24 : Sec := States.OR.Code.T384.«s384.405»
noncomputable abbrev x25 : Sec := States.OR.Code.T384.«s384.410»
noncomputable abbrev x26 : Sec := States.OR.Code.T384.«s384.415»
noncomputable abbrev x27 : Sec := States.OR.Code.T384.«s384.420»
noncomputable abbrev x28 : Sec := States.OR.Code.T384.«s384.425»
noncomputable abbrev x29 : Sec := States.OR.Code.T384.«s384.430»
noncomputable abbrev x30 : Sec := States.OR.Code.T384.«s384.435»
noncomputable abbrev x31 : Sec := States.OR.Code.T384.«s384.440»
noncomputable abbrev x32 : Sec := States.OR.Code.T384.«s384.445»

noncomputable def c_s384_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "county court", "includes board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_105 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Department of Transportation", "acquire, construct, maintain and operate ferry", ["operation determined necessary and convenient"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "operate ferry under contract, employees, or license", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ferry maintenance and operation", "subject to federal navigation laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_110 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Department of Transportation", "construct ferry approaches and appurtenances", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "require licensee to construct approaches and appurtenances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_115 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "department and county court", "enter into cooperative ferry agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department and county court", "apportion ferry costs between county and state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_120 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "ferry operation by state", "discretionary with Department of Transportation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "charging ferry tolls", "discretionary with department and county court", ["operated under cooperative agreement"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_125 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.appropriation, "entire ferry cost and expense", "payable from State Highway Fund", ["ferry operated by department alone"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "state proportion of ferry expense", "paid from State Highway Fund", ["ferry operated under cooperative agreement"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "county proportion of ferry expense", "paid from county road funds", ["ferry operated under cooperative agreement"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_130 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Department of Transportation", "fix, alter and establish ferriage rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Department of Transportation", "establish ferriage rates", ["granting ferry license"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s384_135 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "ferry licensee", "post list of ferriage rates", [], [], "", "", "conspicuous place near ferry landing", [], ""⟩,
        ⟨.procedure, "ferry licensee", "print rates plainly and legibly", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_140 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "ferry licensee", "furnish bond or irrevocable letter of credit", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "ferry licensee", "make bond or letter payable to state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_145 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Department of Transportation", "revoke ferry license and stop operation", ["operator overcharges or breaches license conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Department of Transportation", "revoke ferry license", ["keeper fails to post rates"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s384_150 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "ferry operated under ORS 384.105-384.145", "part of state highway system", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_305 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "department, county, city, town, or port", "establish and operate interstate ferry service", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department, county, city, town, or port", "acquire property and rights for interstate ferry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "department, county, city, town, or port", "contract with others to operate ferry", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s384_310 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "department, county, city, town, or port", "act independently or jointly regarding interstate ferries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_315 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "department and public entities", "enter into agreements with United States", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "department and public entities", "enter into agreements with adjoining state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.power, "department and public entities", "enter into agreements with persons or corporations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s384_320 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.appropriation, "department, county, city, town, or port", "pay interstate ferry costs from available funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_325 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.appropriation, "interstate ferry service", "financed by loans from federal or other sources", [], [], "", "", "", [], ""⟩,
        ⟨.power, "borrowing entity", "pledge net ferry revenues to secure loans", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "loan pledge", "not general obligation of state or locality", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_330 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "interstate ferry operating authority", "issue and sell revenue certificates", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revenue certificates", "payable solely from net ferry revenues", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "purchase revenue certificates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_335 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "Department of Transportation and public bodies", "accept federal funds and enter federal contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Department of Transportation and public bodies", "accept grants, donations, or gifts of property", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s384_340 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "department, county, city, town, or port", "exercise eminent domain under ORS chapter 35", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_345 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.permission, "interstate ferry operating authority", "operate ferry free or on toll", [], [], "", "", "", [], ""⟩,
        ⟨.power, "interstate ferry operating authority", "pledge toll revenues to secure obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_350 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "interstate ferry operating authority", "sell or make ferry available to US", ["needed for national defense"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_355 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "interstate ferry operating authority", "connect ferry service with highways", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interstate ferry service", "part of Oregon highway system", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_360 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "ORS 384.305 to 384.355", "supplemental to other law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_365 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.power, "county court", "contract or contribute for interstate ferry", ["ferry necessary or convenient"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_405 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Department of Transportation", "enter written interstate ferry agreement with Washington", ["in best interest of state"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_410 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "any person", "establish or maintain ferry under ORS 384.405-384.440", [], ["connects state and federal highways"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_415 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "Department of Transportation", "jointly purchase, acquire and operate ferries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "Department of Transportation", "jointly lease, rent or hire and operate ferries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "Department of Transportation", "jointly contract for operation of ferries", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s384_420 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.prohibition, "State of Oregon", "pay over 50 percent of ferry service cost", [], [], "", "over 50 percent", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "pay ferry costs from highway funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_425 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.effect, "ferry and Oregon approach roads", "part of state highway system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "declare ferry part of system by resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_430 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "Department of Transportation", "prescribe necessary rules jointly with Washington officials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "ferry operator", "conform operation to federal and state laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s384_435 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.permission, "Department of Transportation", "carry public liability insurance for state-operated ferries", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "require public liability insurance for contracted ferries", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Transportation", "require other necessary insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_440 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.permission, "ferry operator", "operate ferry free of tolls", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s384_445 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "Umatilla County and Department", "agree with Benton County and Washington for ferry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.power, "Umatilla County and Department", "use road funds for ferry purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.effect, "public ferry and connecting road", "part of Oregon state highway system", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s384_005, c_s384_105, c_s384_110, c_s384_115, c_s384_120, c_s384_125, c_s384_130, c_s384_135, c_s384_140, c_s384_145, c_s384_150, c_s384_305, c_s384_310, c_s384_315, c_s384_320, c_s384_325, c_s384_330, c_s384_335, c_s384_340, c_s384_345, c_s384_350, c_s384_355, c_s384_360, c_s384_365, c_s384_405, c_s384_410, c_s384_415, c_s384_420, c_s384_425, c_s384_430, c_s384_435, c_s384_440, c_s384_445]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s384_005, c_s384_105, c_s384_110, c_s384_115, c_s384_120, c_s384_125, c_s384_130, c_s384_135, c_s384_140, c_s384_145, c_s384_150, c_s384_305, c_s384_310, c_s384_315, c_s384_320, c_s384_325, c_s384_330, c_s384_335, c_s384_340, c_s384_345, c_s384_350, c_s384_355, c_s384_360, c_s384_365, c_s384_405, c_s384_410, c_s384_415, c_s384_420, c_s384_425, c_s384_430, c_s384_435, c_s384_440, c_s384_445].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T384.N0
