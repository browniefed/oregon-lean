import UsLaw.Kernel.Norm
import States.OR.Code.T586.S0

namespace States.OR.Rules.Code.T586.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T586.«s586.210»
noncomputable abbrev x1 : Sec := States.OR.Code.T586.«s586.225»
noncomputable abbrev x2 : Sec := States.OR.Code.T586.«s586.230»
noncomputable abbrev x3 : Sec := States.OR.Code.T586.«s586.235»
noncomputable abbrev x4 : Sec := States.OR.Code.T586.«s586.250»
noncomputable abbrev x5 : Sec := States.OR.Code.T586.«s586.270»
noncomputable abbrev x6 : Sec := States.OR.Code.T586.«s586.275»
noncomputable abbrev x7 : Sec := States.OR.Code.T586.«s586.280»
noncomputable abbrev x8 : Sec := States.OR.Code.T586.«s586.285»
noncomputable abbrev x9 : Sec := States.OR.Code.T586.«s586.290»
noncomputable abbrev x10 : Sec := States.OR.Code.T586.«s586.295»
noncomputable abbrev x11 : Sec := States.OR.Code.T586.«s586.300»
noncomputable abbrev x12 : Sec := States.OR.Code.T586.«s586.315»
noncomputable abbrev x13 : Sec := States.OR.Code.T586.«s586.330»
noncomputable abbrev x14 : Sec := States.OR.Code.T586.«s586.340»
noncomputable abbrev x15 : Sec := States.OR.Code.T586.«s586.350»
noncomputable abbrev x16 : Sec := States.OR.Code.T586.«s586.360»
noncomputable abbrev x17 : Sec := States.OR.Code.T586.«s586.370»
noncomputable abbrev x18 : Sec := States.OR.Code.T586.«s586.380»
noncomputable abbrev x19 : Sec := States.OR.Code.T586.«s586.382»
noncomputable abbrev x20 : Sec := States.OR.Code.T586.«s586.385»
noncomputable abbrev x21 : Sec := States.OR.Code.T586.«s586.395»
noncomputable abbrev x22 : Sec := States.OR.Code.T586.«s586.400»
noncomputable abbrev x23 : Sec := States.OR.Code.T586.«s586.410»
noncomputable abbrev x24 : Sec := States.OR.Code.T586.«s586.415»
noncomputable abbrev x25 : Sec := States.OR.Code.T586.«s586.520»
noncomputable abbrev x26 : Sec := States.OR.Code.T586.«s586.525»
noncomputable abbrev x27 : Sec := States.OR.Code.T586.«s586.527»
noncomputable abbrev x28 : Sec := States.OR.Code.T586.«s586.529»
noncomputable abbrev x29 : Sec := States.OR.Code.T586.«s586.530»
noncomputable abbrev x30 : Sec := States.OR.Code.T586.«s586.550»
noncomputable abbrev x31 : Sec := States.OR.Code.T586.«s586.555»
noncomputable abbrev x32 : Sec := States.OR.Code.T586.«s586.561»
noncomputable abbrev x33 : Sec := States.OR.Code.T586.«s586.710»
noncomputable abbrev x34 : Sec := States.OR.Code.T586.«s586.720»
noncomputable abbrev x35 : Sec := States.OR.Code.T586.«s586.730»
noncomputable abbrev x36 : Sec := States.OR.Code.T586.«s586.990»

noncomputable def c_s586_210 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Grain", "wheat, corn, barley and designated grains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Handling", "receiving and loading out grain for storage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Public terminal warehouse", "public warehouse in designated inspection city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Public warehouse", "structure receiving grain for storage or handling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Warehouseman", "person or entity controlling public warehouse", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s586_225 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.exemption, "warehouse or facility", "ORS 586.210 to 586.561", ["only receives grain under listed conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.power, "State Department of Agriculture", "prescribe non-storage purposes by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.effect, "undocumented grain", "considered deposited for storage and handling", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "undocumented facility and operator", "subject to ORS 586.210 to 586.561", [], [], "during license period", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s586_230 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "inspect public warehouses; investigate complaints", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "make rules to enforce ORS 586.210-586.730", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "annually inspect warehouses, facilities and records", ["sufficient funds are available"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s586_235 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Director of Agriculture", "enter cooperative inspection agreements with states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_250 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.prohibition, "department officer or employee", "neglect duty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.prohibition, "department officer or employee", "inspect, sample or weigh commodities improperly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.prohibition, "department officer or employee", "accept money or consideration improperly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.prohibition, "any person", "improperly influence department personnel", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s586_270 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "public warehouse operator", "procure warehouse license annually", [], [], "before July 1 or rule date", "", "", [], ""⟩,
        ⟨.exemption, "holder of federal warehouse license", "state warehouse license and inspection fees", ["furnishes copies of license, bond"], [], "", "", "", [], ""⟩,
        ⟨.duty, "license holder", "post license in warehouse office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "applicant for license", "apply on department-furnished forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x5, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x5, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x5, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x5, "3", some 8⟩, [⟨.duty, "applicant for license", "submit $500 annual license fee", [], [], "", "$500 per public warehouse", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 9⟩, [⟨.duty, "State Department of Agriculture", "issue license", ["application valid", "provisions complied with"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s586_275 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "State Department of Agriculture", "revoke or refuse warehouse license", ["violation or noncompliant premises"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_280 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "public warehouse operator", "issue negotiable receipt without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "any person", "operate public warehouse without license", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s586_285 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "State Department of Agriculture", "apply to circuit court for injunction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit courts", "issue temporary or permanent injunction", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_290 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "licensed warehouseman", "post department-furnished sign at main entrance", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "permit sign to remain when unlicensed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.duty, "warehouseman", "remove sign immediately", ["license expired, revoked or unbonded"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.duty, "warehouseman", "discontinue public warehouse operation immediately", ["license expired, revoked or unbonded"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.duty, "warehouseman", "maintain unlicensed warehouse sign at entrance", ["license expired, revoked or unbonded", "t:for at least one year"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s586_295 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "public warehouse", "maintain suitable, sanitary and safe storage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_300 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "public warehouseman", "give bond executed by corporate surety", [], [], "on or before July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "Department of Agriculture", "determine schedule and fix bond amount", [], [], "", "$20,000 to $200,000; 8 to 15 cents/bu", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.effect, "bond amount", "20 cents per bushel of rated capacity", ["no financial statement or audit provided"], [], "", "$20,000 to $500,000", "", [], ""⟩,
        ⟨.permission, "warehouseman", "submit letter of credit or securities", ["no financial statement or audit provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.duty, "warehouseman", "obtain department bond approval conditioned on faithful performance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "surety liability", "limited to amount specified in bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 5⟩, [⟨.permission, "warehouseman", "give single bond for all warehouses operated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 6⟩, [⟨.effect, "federal warehouse bond", "considered in lieu of state bond", ["subdivisions (4)(a) through (4)(d) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 7⟩, [⟨.procedure, "warehouseman", "file proof of federal filing and approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 8⟩, [⟨.duty, "Department of Agriculture", "be satisfied with form of bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/c", some 9⟩, [⟨.duty, "surety", "be corporation authorized as surety in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/d", some 10⟩, [⟨.duty, "federal warehouse bond", "meet other requirements of ORS 586.210-586.730", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 11⟩, [⟨.power, "Department of Agriculture", "require additional bond within statutory limit", ["business methods or conditions advise increase"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 12⟩, [⟨.effect, "warehouseman license", "automatically suspended for failure to maintain bond", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Agriculture", "remove suspension or issue license", [], ["satisfied required bond obtained"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s586_315 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "warehouseman", "keep stored grain fully insured", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "file certificate of insurance with license application", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Agriculture", "issue license", [], ["certificate of insurance received"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.right, "grain depositor", "relieve warehouseman of insurance duty in writing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "keep written waiver notice in files", [], [], "at least two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "Department of Agriculture", "immediately suspend warehouseman license", ["section violated"], [], "", "", "", [], ""⟩,
        ⟨.effect, "license suspension", "remains until compliance with section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s586_330 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "warehouseman", "make just, fair and reasonable charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Department of Agriculture", "declare existing charge or regulation unreasonable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "Department of Agriculture", "declare and order just charge or regulation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s586_340 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "warehouseman", "post annual rate schedule conspicuously", [], [], "first week in July", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "keep rate schedule posted conspicuously", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "warehouseman", "change rates during ensuing year", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "warehouseman", "discriminate in rates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_350 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.prohibition, "warehouseman", "charge unequal compensation for like grain service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.prohibition, "warehouseman", "give undue or unreasonable preference or advantage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.prohibition, "warehouseman", "subject person to undue prejudice or disadvantage", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s586_360 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "warehouseman", "receive suitable grain tendered without discrimination", [], [], "", "", "to warehouse capacity", [], ""⟩,
        ⟨.permission, "warehouseman", "reserve adequate storage for local producer customers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "warehouseman", "issue load slip immediately upon receipt of grain", [], [], "immediately upon receipt", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "issue warehouse receipt within 10 days of demand", [], ["exempted by ORS 586.380(3)"], "within 10 days after demand", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s586_370 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Department of Agriculture", "print, bind, and deliver warehouse receipt blanks", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "use receipt forms for unauthorized purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "prospective warehouse operator", "file requisition for blank warehouse receipts", [], [], "for ensuing license year", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.procedure, "prospective warehouse operator", "specify warehouseman name in requisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.procedure, "prospective warehouse operator", "specify warehouse numbers in requisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.procedure, "prospective warehouse operator", "specify blank form quantities in requisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [⟨.procedure, "prospective warehouse operator", "specify warehouse location in requisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/e", some 6⟩, [⟨.procedure, "prospective warehouse operator", "specify principal place of business in requisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/f", some 7⟩, [⟨.procedure, "prospective warehouse operator", "specify handling and storage rates in requisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/g", some 8⟩, [⟨.procedure, "prospective warehouse operator", "specify other required info in requisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 9⟩, [⟨.duty, "warehouseman", "state cash or other advances on receipts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 10⟩, [⟨.duty, "warehouseman", "pay for receipt forms in advance", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "warehouseman", "file requisitions for additional receipts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s586_380 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "any person", "issue receipts not furnished by department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "any person", "issue receipts consecutively numbered and dated", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "possess unauthorized warehouse receipt blanks for issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "ORS 586.210 to 586.730", "does not prevent nonnegotiable load slip issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.exemption, "federally operated warehouses", "receipts furnished by department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s586_382 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "warehouseman", "keep separate records for warehouse business", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "enter own or affiliated grain like other depositors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "future grain sale before storage", "not transaction subject to chapter until stored", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "issue receipt immediately upon grain deposit", [], [], "immediately upon deposit", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "warehouseman", "issue receipt to new purchaser immediately", [], [], "immediately upon purchase", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s586_385 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "warehouseman", "issue receipt for grain not in warehouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "warehouseman", "note partial withdrawal or replace negotiable receipt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "warehouseman", "letter nonnegotiable receipt with Not Negotiable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.effect, "warehouseman", "liable to good faith purchaser of uncancelled receipt", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s586_395 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "warehouseman", "liable for grain injury caused by ordinary negligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.power, "warehouseman", "sell hazardous grain if not removed after request", ["unnoticed condition causes hazard", "owner fails to remove"], [], "", "", "", [], ""⟩,
        ⟨.power, "warehouseman", "dispose of unsold hazardous grain lawfully without liability", ["unable to sell after reasonable effort"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.duty, "warehouseman", "deliver grain upon proper demand and charges paid", [], [], "prior to sale or disposition", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [⟨.power, "warehouseman", "satisfy lien charges from disposition proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "hold excess proceeds for delivery on demand", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s586_400 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "warehouse delivery duty", "governed by ORS 77.4030", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.effect, "warehouse delivery duty", "fulfilled by delivery in order of ordinary diligence", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "delivery within 48 hours", "deemed to comply with subsection", ["receiving facilities provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.prohibition, "warehouse", "fail to deliver grain as provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.right, "person entitled to delivery", "sue warehouse for actual or liquidated damages", ["warehouse fails to deliver grain"], [], "", "1 cent per bushel per day", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s586_410 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "receipt or load slip owner", "furnish written loading and shipping instructions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "load and bill shipments in exact accordance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warehouseman", "liable for excess freight or damages from failure", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_415 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "warehouseman", "transfer or remove stored grain without approval", [], ["written approval of receipt holder"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_520 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "Department of Agriculture", "inspect warehouse and check receipts upon request", [], [], "", "$25 advance fee", "", [], ""⟩,
        ⟨.duty, "Department of Agriculture", "refund excess fee or collect additional examination cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "Department of Agriculture", "inspect warehouse and business whenever deemed proper", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "maintain safe ingress and egress to compartments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "cooperate with and assist department during inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.effect, "warehouse property and records", "subject to department inspection during business hours", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "maintain adequate records and filing systems", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warehouseman", "retain canceled receipts and ownership records", [], [], "at least 3 years from cancellation", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s586_525 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "warehouseman", "cover shortage", ["department gives notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "warehouseman", "give additional bond", ["department gives notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "warehouseman", "submit to inspection", ["department gives notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 4⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 5⟩, [⟨.duty, "department", "apply for order to possess grain, property", ["warehouseman fails to comply with notice"], [], "after 24 hours or allowed time", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 6⟩, [⟨.duty, "department", "apply for order enjoining warehouseman interference", ["warehouseman fails to comply with notice"], [], "after 24 hours or allowed time", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 7⟩, [⟨.duty, "department", "give written notice to warehouseman's surety", [], [], "upon taking possession", "", "", [], ""⟩,
        ⟨.permission, "department", "notify receipt holders to present receipts", [], [], "upon taking possession", "", "", [], ""⟩,
        ⟨.power, "department", "cause audit of warehouse affairs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "determine and compute grain shortage", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "notify warehouseman, surety, and affected depositors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 8⟩, [⟨.duty, "department", "retain possession of grain, books, property", [], ["claims satisfied, pro rata, or ordered"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 9⟩, [⟨.power, "department", "petition for receiver to operate/liquidate warehouse", ["warehouseman insolvent or cannot satisfy claims"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 10⟩, [⟨.right, "warehouseman", "serve show-cause notice on department", [], [], "within 10 days of possession; hearing in 5-15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 11⟩, [⟨.effect, "department expenses", "first charge and lien on warehouseman assets", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "department", "recover expenses by civil action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8", some 12⟩, [⟨.power, "department or receiver", "include cost of adequate liability insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9", some 13⟩, [⟨.effect, "provisions of section", "not a waiver of state immunity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s586_527 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "department", "obtain settlement for depositors", ["receiver or 586.525 action inadvisable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.duty, "department", "give notice to receipt holders to file", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.duty, "department", "fix reasonable filing time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 4⟩, [⟨.duty, "department", "investigate claims and verify circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 5⟩, [⟨.power, "department", "settle claims with surety without action", ["claimants approve"], [], "", "", "", [], ""⟩,
        ⟨.effect, "settlement with surety", "final between surety and claimants", [], ["appealed within 30 days"], "30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 6⟩, [⟨.duty, "department", "file declaratory judgment action without jury", ["claimant or surety disagrees"], [], "", "", "", [], ""⟩,
        ⟨.effect, "court order", "final between surety and claimants", [], ["appealed as prescribed by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s586_529 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "court", "appoint department employee as receiver", ["unable or inadvisable another qualified person"], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "pay receiver up to $2,000", ["nonemployee appointed", "insufficient assets"], [], "", "not to exceed $2,000", "", [], ""⟩,
        ⟨.right, "department", "reimbursement from receivership assets on priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "department", "make warehouseman surety a party", [], [], "", "", "", [], ""⟩,
        ⟨.power, "receiver", "give notice and time to file claims", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiver", "investigate claims and determine shares", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiver", "determine amount due from surety", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "adopt or amend receiver findings after hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order distribution and surety payments", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "court orders", "final settlement between concerned parties", [], ["appealed as authorized by law"], "", "", "", [], ""⟩,
        ⟨.power, "receiver", "continue business and take protective actions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s586_530 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "department", "fix standard grades for received grain", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "establish standard grades for forage products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.procedure, "department", "establish or change standards per ORS 632.900-632.935", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s586_550 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "department", "supply warehousemen copy of grades, rules", [], [], "immediately after establishing grades", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.duty, "public warehouseman", "keep copy on file in warehouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.duty, "public warehouseman", "keep copy on file in office", ["office maintained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 4⟩, [⟨.duty, "public warehouseman", "post furnished placard notice conspicuously", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 5⟩, [⟨.duty, "warehouseman", "exhibit copy and permit examination", ["interested party applies"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s586_555 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "each warehouseman", "report information to department", ["required by department"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_561 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "person operating public warehouse", "notify receipt holders, depositors, department", [], [], "at least 30 days before closing", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "person operating public warehouse", "publish intention notice in county newspaper", ["address unknown"], [], "once weekly for 2 weeks; 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.duty, "owners of grain", "remove grain before expiration date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [], true⟩,
    ⟨⟨x32, "4/a", some 6⟩, [⟨.duty, "warehouse", "obtain and maintain bond per 586.300", ["notice deficient", "storage or liability remains"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/b", some 7⟩, [⟨.power, "department", "invoke procedures under ORS 586.525", ["notice deficient", "storage or liability remains"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7]⟩

noncomputable def c_s586_710 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.duty, "department", "pay collected fees to State Treasury", [], ["fees paid under ORS 586.270"], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "continuously appropriates fees for chapter administration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s586_720 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.exemption, "public warehouse complying with chapter", "exempt from other warehouse regulatory laws", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.effect, "ORS chapter 77", "applies to public warehouse", [], ["inconsistent with ORS 586.210 to 586.730"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s586_730 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "warehouseman", "violate specified sections or department orders", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "warehouseman", "aid or abet violation of orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.prohibition, "non-warehouseman person", "violate specified sections or department orders", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "non-warehouseman person", "aid or abet violation of orders", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s586_990 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.penalty, "violator of ORS 586.250", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.penalty, "violator of ORS 586.730", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.penalty, "violator of specified sections", "specific fine violation", [], [], "", "up to $3,000 per offense", "", [], ""⟩,
        ⟨.effect, "continuing violation", "each day is separate offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.penalty, "violator of 586.382, 586.385, 586.395", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s586_210, c_s586_225, c_s586_230, c_s586_235, c_s586_250, c_s586_270, c_s586_275, c_s586_280, c_s586_285, c_s586_290, c_s586_295, c_s586_300, c_s586_315, c_s586_330, c_s586_340, c_s586_350, c_s586_360, c_s586_370, c_s586_380, c_s586_382, c_s586_385, c_s586_395, c_s586_400, c_s586_410, c_s586_415, c_s586_520, c_s586_525, c_s586_527, c_s586_529, c_s586_530, c_s586_550, c_s586_555, c_s586_561, c_s586_710, c_s586_720, c_s586_730, c_s586_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s586_210, c_s586_225, c_s586_230, c_s586_235, c_s586_250, c_s586_270, c_s586_275, c_s586_280, c_s586_285, c_s586_290, c_s586_295, c_s586_300, c_s586_315, c_s586_330, c_s586_340, c_s586_350, c_s586_360, c_s586_370, c_s586_380, c_s586_382, c_s586_385, c_s586_395, c_s586_400, c_s586_410, c_s586_415, c_s586_520, c_s586_525, c_s586_527, c_s586_529, c_s586_530, c_s586_550, c_s586_555, c_s586_561, c_s586_710, c_s586_720, c_s586_730, c_s586_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T586.N0
