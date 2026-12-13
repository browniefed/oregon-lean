import UsLaw.Kernel.Norm
import States.OR.Code.T310.S0

namespace States.OR.Rules.Code.T310.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T310.«s310.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T310.«s310.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T310.«s310.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T310.«s310.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T310.«s310.055»
noncomputable abbrev x5 : Sec := States.OR.Code.T310.«s310.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T310.«s310.061»
noncomputable abbrev x7 : Sec := States.OR.Code.T310.«s310.065»
noncomputable abbrev x8 : Sec := States.OR.Code.T310.«s310.070»
noncomputable abbrev x9 : Sec := States.OR.Code.T310.«s310.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T310.«s310.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T310.«s310.105»
noncomputable abbrev x12 : Sec := States.OR.Code.T310.«s310.110»
noncomputable abbrev x13 : Sec := States.OR.Code.T310.«s310.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T310.«s310.143»
noncomputable abbrev x15 : Sec := States.OR.Code.T310.«s310.145»
noncomputable abbrev x16 : Sec := States.OR.Code.T310.«s310.147»
noncomputable abbrev x17 : Sec := States.OR.Code.T310.«s310.150»
noncomputable abbrev x18 : Sec := States.OR.Code.T310.«s310.153»
noncomputable abbrev x19 : Sec := States.OR.Code.T310.«s310.155»
noncomputable abbrev x20 : Sec := States.OR.Code.T310.«s310.156»
noncomputable abbrev x21 : Sec := States.OR.Code.T310.«s310.160»
noncomputable abbrev x22 : Sec := States.OR.Code.T310.«s310.165»
noncomputable abbrev x23 : Sec := States.OR.Code.T310.«s310.170»
noncomputable abbrev x24 : Sec := States.OR.Code.T310.«s310.190»
noncomputable abbrev x25 : Sec := States.OR.Code.T310.«s310.193»
noncomputable abbrev x26 : Sec := States.OR.Code.T310.«s310.200»
noncomputable abbrev x27 : Sec := States.OR.Code.T310.«s310.202»
noncomputable abbrev x28 : Sec := States.OR.Code.T310.«s310.204»
noncomputable abbrev x29 : Sec := States.OR.Code.T310.«s310.206»
noncomputable abbrev x30 : Sec := States.OR.Code.T310.«s310.208»
noncomputable abbrev x31 : Sec := States.OR.Code.T310.«s310.210»
noncomputable abbrev x32 : Sec := States.OR.Code.T310.«s310.212»
noncomputable abbrev x33 : Sec := States.OR.Code.T310.«s310.214»
noncomputable abbrev x34 : Sec := States.OR.Code.T310.«s310.216»
noncomputable abbrev x35 : Sec := States.OR.Code.T310.«s310.218»
noncomputable abbrev x36 : Sec := States.OR.Code.T310.«s310.220»
noncomputable abbrev x37 : Sec := States.OR.Code.T310.«s310.222»
noncomputable abbrev x38 : Sec := States.OR.Code.T310.«s310.228»
noncomputable abbrev x39 : Sec := States.OR.Code.T310.«s310.230»
noncomputable abbrev x40 : Sec := States.OR.Code.T310.«s310.232»
noncomputable abbrev x41 : Sec := States.OR.Code.T310.«s310.234»
noncomputable abbrev x42 : Sec := States.OR.Code.T310.«s310.236»
noncomputable abbrev x43 : Sec := States.OR.Code.T310.«s310.237»
noncomputable abbrev x44 : Sec := States.OR.Code.T310.«s310.238»
noncomputable abbrev x45 : Sec := States.OR.Code.T310.«s310.240»
noncomputable abbrev x46 : Sec := States.OR.Code.T310.«s310.242»
noncomputable abbrev x47 : Sec := States.OR.Code.T310.«s310.244»
noncomputable abbrev x48 : Sec := States.OR.Code.T310.«s310.246»
noncomputable abbrev x49 : Sec := States.OR.Code.T310.«s310.585»
noncomputable abbrev x50 : Sec := States.OR.Code.T310.«s310.595»
noncomputable abbrev x51 : Sec := States.OR.Code.T310.«s310.622»
noncomputable abbrev x52 : Sec := States.OR.Code.T310.«s310.623»
noncomputable abbrev x53 : Sec := States.OR.Code.T310.«s310.800»

noncomputable def c_s310_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "county court or commissioners", "estimate and determine county money to raise", [], [], "in July of each year", "", "", [], ""⟩,
        ⟨.duty, "county court or commissioners", "enter determination in records", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "county court or commissioners", "levy tax sufficient to defray county expenses", [], [], "in July of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "county court or commissioners", "levy required and permitted taxes", [], [], "in July of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "county court or commissioners", "reduce levy amount by eliminated budget item", ["necessity eliminated by Legislative Assembly"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "extend reduced levy upon rolls", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_055 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "operating taxes", "ad valorem property taxes under rate limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.definition, "operating taxes for July 1, 1997", "sum of ORS 310.200 to 310.242 ad valorem taxes", [], ["taxes in subparagraphs (A) to (G)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x4, "2/a/C", some 5⟩, [], true⟩,
    ⟨⟨x4, "2/a/D", some 6⟩, [], true⟩,
    ⟨⟨x4, "2/a/E", some 7⟩, [], true⟩,
    ⟨⟨x4, "2/a/F", some 8⟩, [], true⟩,
    ⟨⟨x4, "2/a/G", some 9⟩, [], true⟩,
    ⟨⟨x4, "2/b", some 10⟩, [⟨.definition, "operating taxes for July 1, 1997", "sum including specified taxes without reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/A", some 11⟩, [], true⟩,
    ⟨⟨x4, "2/b/B", some 12⟩, [], true⟩,
    ⟨⟨x4, "2/b/C", some 13⟩, [], true⟩,
    ⟨⟨x4, "3", some 14⟩, [⟨.power, "taxing district", "levy full amount of operating taxes", [], [], "tax years beginning July 1, 1998", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 15⟩, [⟨.definition, "operating taxes", "ad valorem taxes at limit or lesser certified", [], [], "", "", "tax years beginning July 1, 1998", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 16⟩, [⟨.definition, "operating taxes", "ad valorem taxes at permanent limit or lesser", ["district imposing operating taxes first time"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s310_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "public corporation", "file written notice certifying tax rates or amounts", [], [], "not later than July 15", "", "", [], ""⟩,
        ⟨.duty, "public corporation", "accompany notice with two copies categorizing ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.duty, "taxing district", "state rate or amount within permanent limit", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.duty, "taxing district", "state local option taxes five years or less", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.duty, "taxing district", "state local option taxes for capital projects", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "2/d", some 5⟩, [⟨.duty, "taxing district", "state bonded debt amount not subject to limits", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x5, "2/e/A", some 7⟩, [⟨.duty, "taxing district", "state bond principal and interest before Dec 1996", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "2/e/B", some 8⟩, [⟨.duty, "taxing district", "state formal written borrowing before Dec 1996", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "2/e/C", some 9⟩, [⟨.duty, "taxing district", "state refunding bond principal and interest", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "2/e/D", some 10⟩, [⟨.duty, "taxing district", "state pension and disability obligations", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 12⟩, [⟨.duty, "taxing district", "list each rate or amount by category", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 13⟩, [⟨.duty, "taxing district", "list separately portion allocable to each category", ["item allocable to multiple categories"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 14⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 15⟩, [⟨.duty, "taxing district", "state total to be raised by tax", [], [], "", "", "other taxes on property notice", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 16⟩, [⟨.duty, "taxing district", "state each amount subject to constitutional limits", [], [], "", "", "other taxes on property notice", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 17⟩, [⟨.duty, "authorized district", "state total money raised property by property", [], [], "", "", "other fees, charges, assessments, tolls", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 18⟩, [⟨.duty, "taxing district", "provide documents required under ORS 294.458(3)", ["subject to Local Budget Law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 19⟩, [⟨.duty, "taxing district", "give notice and documents to county assessors", [], [], "not later than July 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 20⟩, [⟨.power, "Department of Revenue", "prescribe form of notice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "taxing district", "state amounts and rates in specified units", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "taxing district", "accompany notice with copies given other counties", ["notice given to multiple counties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 21⟩, [⟨.power, "county assessor", "extend time for notice or correction", [], [], "up to October 1", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s310_061 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "county assessor", "determine hypothetical maximum operating taxes", ["district certifies rate less than maximum"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.effect, "maximum operating tax rate", "determined for each zone of district", [], [], "", "", "solely for subsection (1) purposes", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.effect, "maximum operating tax rate", "equals district rate times zone percentage", ["district provides partial K-12 in zone", "s:solely for subsection (1) purposes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "county assessor", "report calculated amount to Department of Education", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s310_065 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "county assessor", "include tax in district rate computation", ["notice not given at specified time"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_070 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "county assessor", "extend on tax roll only compliant taxes", ["reported taxes exceed constitutional or statutory limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Department of Revenue", "notify governing body and county assessor", ["taxes incorrectly categorized"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "extend taxes on roll complying with Constitution", ["taxes incorrectly categorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.definition, "incorrectly categorized", "statute does not authorize imposition as reported", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.definition, "incorrectly categorized", "court has finally determined different category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.duty, "Department of Revenue", "notify governing body and county assessor", ["notice incorrectly characterizes item attributes"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "extend taxes on roll complying with Constitution", ["notice incorrectly characterizes item attributes"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s310_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "county assessor", "compute item rates, category rates, total rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "item rate of tax", "amount divided by assessed value", ["item reported is an amount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "county assessor", "carry rate to specified decimals and truncate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "express truncated rate per thousand dollars assessed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.effect, "category rates for taxing district", "sum of reported and computed category rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.effect, "total tax rate of district", "sum of truncated tax rates for year", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s310_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "ad valorem property tax", "applies to all taxable property shown", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "furnish verified certificate of aggregate valuation", ["upon application of district officer"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_105 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "county assessor", "adjust rates to reflect statutory offsets", ["district in multiple counties has offsets"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "county assessor", "make adjustments to ensure uniform taxation rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "rate adjustments under section", "shall not affect permanent or statutory limits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s310_110 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "certified ad valorem tax amount", "apportioned by county proportion of assessed value", ["district lies in multiple counties"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "adjust assessed value to reflect boundary change", ["effective boundary change affects district levy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "county assessor", "estimate assessed value of joint district", ["unable to certify value by Sept 25"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "complete and certify estimate to other assessors", [], [], "fifth business day after Sept 25", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "use estimate as basis for apportionment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s310_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "interpret Article XI section 11b uniformly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/A", some 2⟩, [⟨.definition, "Actual cost", "direct or indirect costs incurred for goods, services, capital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/B", some 3⟩, [⟨.definition, "Actual cost", "costs listed in this subparagraph", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 4⟩, [⟨.definition, "Assessment for local improvement", "charge not exceeding actual local improvement cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 5⟩, [⟨.definition, "Bonded indebtedness", "written agreement promising payment at future date", [], [], "", "at least 1 year", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/A", some 7⟩, [⟨.definition, "Capital construction", "structure construction or modification useful over year", [], [], "issued or obligated before dates", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/A/i", some 8⟩, [⟨.definition, "Capital construction", "land acquisition in conjunction with structure construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/A/ii", some 9⟩, [⟨.definition, "Capital construction", "machinery or materials becoming integral to structure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/A/iii", some 10⟩, [⟨.definition, "Capital construction", "activities related to capital construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/A/iv", some 11⟩, [⟨.definition, "Capital construction", "acquisition of existing structures with capital construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/B", some 12⟩, [⟨.definition, "Capital construction", "meaning in subparagraph A except C and D", [], [], "issued on or after 1996-12-05", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/C", some 13⟩, [⟨.definition, "Capital construction", "public safety vehicles useful 5+ years", [], [], "", "useful life 5+ years", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/D", some 14⟩, [], true⟩,
    ⟨⟨x13, "1/d/D/i", some 15⟩, [⟨.definition, "Capital construction", "anticipated maintenance and repairs excluded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/D/ii", some 16⟩, [⟨.definition, "Capital construction", "supplies and equipment not intrinsic excluded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d/D/iii", some 17⟩, [⟨.definition, "Capital construction", "non-intrinsic furnishings excluded", [], ["acquired with structure or damage repair"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e/A", some 19⟩, [⟨.definition, "Capital costs", "costs of assets useful over one year", [], [], "", "useful life over 1 year", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e/B", some 20⟩, [⟨.definition, "Capital costs", "routine maintenance or supplies excluded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f/A", some 22⟩, [⟨.definition, "Capital improvements", "qualifying property having useful life over year", [], [], "issued or obligated before dates", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f/B", some 23⟩, [⟨.definition, "Capital improvements", "meaning in subparagraph A except C and D", [], [], "issued on or after 1996-12-05", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f/C", some 24⟩, [⟨.definition, "Capital improvements", "public safety vehicles useful 5+ years", [], [], "", "useful life 5+ years", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f/D", some 25⟩, [], true⟩,
    ⟨⟨x13, "1/f/D/i", some 26⟩, [⟨.definition, "Capital improvements", "anticipated maintenance and repairs excluded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f/D/ii", some 27⟩, [⟨.definition, "Capital improvements", "supplies and equipment not intrinsic excluded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f/D/iii", some 28⟩, [⟨.definition, "Capital improvements", "non-intrinsic furnishings excluded", [], ["acquired with structure or damage repair"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/g", some 29⟩, [⟨.definition, "Direct consequence of ownership", "tax obligation arising solely from property ownership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/h/A", some 31⟩, [], true⟩,
    ⟨⟨x13, "1/h/A/i", some 32⟩, [⟨.definition, "Exempt bonded indebtedness", "bonded indebtedness authorized by Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/h/A/i/ii", some 33⟩, [⟨.definition, "Exempt bonded indebtedness", "general obligation debt issued on/before 1990-11-06", [], [], "on or before 1990-11-06", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/h/A/i/iii", some 34⟩, [⟨.definition, "Exempt bonded indebtedness", "voter-approved debt issued post-1990 approved pre-1996", [], [], "issued after 1990-11-06", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/h/A/i/iv", some 35⟩, [⟨.definition, "Exempt bonded indebtedness", "voter-approved debt meeting constitutional election rules", [], [], "approved on or after 1996-12-05", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/h/A/i/v", some 36⟩, [⟨.definition, "Exempt bonded indebtedness", "voter-approved capital cost debt post-2011", [], [], "incurred on/after 2011-01-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/h/B", some 37⟩, [⟨.definition, "Exempt bonded indebtedness", "bonded indebtedness refunding exempt bonded indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/i", some 38⟩, [⟨.definition, "Incurred charge", "charge controllable by owner not exceeding cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/i/A", some 39⟩, [⟨.definition, "Incurred charge", "charge based on quantity within owner control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/i/B", some 40⟩, [⟨.definition, "Incurred charge", "goods or services provided on specific request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/i/C", some 41⟩, [⟨.definition, "Incurred charge", "goods or services provided after owner default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/j", some 42⟩, [⟨.definition, "Local improvement", "capital construction project meeting statutory criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/j/A", some 43⟩, [⟨.definition, "Local improvement", "project providing special benefit to specific properties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/j/B", some 44⟩, [⟨.definition, "Local improvement", "costs assessed in single assessment upon completion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/j/C", some 45⟩, [⟨.definition, "Local improvement", "assessment payable with interest over 10+ years", [], [], "", "at least 10 years", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/k/A", some 47⟩, [⟨.definition, "Maintenance and repairs, the need for which could be reasonably anticipated", "expensable activities keeping property in operating condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/k/B", some 48⟩, [], true⟩,
    ⟨⟨x13, "1/k/B/i", some 49⟩, [⟨.definition, "Maintenance and repairs, the need for which could be reasonably anticipated", "unexpected repair, damage repair, or replacements excluded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/k/B/ii", some 50⟩, [⟨.definition, "Maintenance and repairs, the need for which could be reasonably anticipated", "street and highway construction excluded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/L", some 51⟩, [⟨.definition, "Projected useful life", "reasonably estimated useful life from project inception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/m", some 52⟩, [⟨.definition, "Routine obligations of ownership", "standard of property care established by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/n", some 53⟩, [⟨.definition, "Single assessment", "complete assessment process for local improvement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/o", some 54⟩, [⟨.definition, "Special benefit only to specific properties", "special and peculiar benefit under ORS 223.389", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/p", some 55⟩, [], true⟩,
    ⟨⟨x13, "1/p/A", some 56⟩, [⟨.definition, "Specific request", "affirmative act to obtain goods or services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/p/B", some 57⟩, [⟨.definition, "Specific request", "affirmative act causing delivery of goods/services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/p/C", some 58⟩, [⟨.definition, "Specific request", "failure to change prior owner request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/q", some 59⟩, [⟨.definition, "Structure", "temporary or permanent building or improvement attached", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/r", some 60⟩, [⟨.definition, "Supplies and equipment intrinsic to a structure", "supplies and equipment necessary for structure function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/s", some 61⟩, [⟨.definition, "Tax on property", "tax imposed on property ownership direct consequence", [], ["incurred charges", "local improvements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 62⟩, [⟨.effect, "owner of property", "controls charge if capable of taking action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 63⟩, [⟨.effect, "owner of property", "has direct control if having ability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 64⟩, [⟨.effect, "capital construction project", "local improvement status unaffected by general benefit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64]⟩

noncomputable def c_s310_143 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "unit of local government", "certify taxable property tax to assessor", [], [], "each year", "", "", [], ""⟩,
        ⟨.prohibition, "unit of local government", "certify non-property tax to assessor", [], ["otherwise specifically provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.procedure, "unit of local government", "certify total amount to be raised", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.procedure, "unit of local government", "certify dollars and cents per property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.procedure, "unit of local government", "certify rate per $1,000 assessed value", [], [], "", "$1,000", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 4⟩, [⟨.duty, "unit of local government", "pay court-ordered refunds for uncertified taxes", ["court determines tax subject to limits"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court or local government", "pay refunds from unsegregated tax account", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "assessor", "need not redetermine other property taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 5⟩, [⟨.procedure, "taxpayer", "claim refund for calculation error from unit", [], [], "within ORS 311.806 time limit", "", "", [], ""⟩,
        ⟨.duty, "unit of local government", "pay refund for calculation error from funds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "unit of local government", "pay calculation-error refund from unsegregated account", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "assessor", "need not redetermine other property taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 6⟩, [⟨.procedure, "claimant", "claim refund from non-governmental entity", [], [], "within ORS 311.806(2) time", "", "", [], ""⟩,
        ⟨.duty, "entity", "pay refund for calculation error from funds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "entity", "pay refund from unsegregated collections account", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "assessor", "need not redetermine other property taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s310_145 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "unit of local government", "classify imposed taxes, fees, and charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.definition, "category", "taxes on property under Section 11b limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.definition, "category", "incurred charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.definition, "category", "assessments for local improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.definition, "category", "taxes for exempt bonded indebtedness debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/e", some 5⟩, [⟨.definition, "category", "taxes, fees, and charges outside Section 11b", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 6⟩, [⟨.effect, "ordinance or resolution", "serves as classification notice under ORS 305.580-305.591", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s310_147 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "county assessor", "establish code area system by code numbers", [], [], "each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "county assessor", "compute tentative consolidated property tax rate per code", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county assessor", "determine code area tentative rate per category", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county assessor", "sum category rates of code area districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.duty, "county assessor", "compute consolidated category rate after statutory adjustment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "exempt bonded indebtedness category", "tentative consolidated rate is consolidated category rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.effect, "total consolidated rate", "equals sum of category rates after adjustment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.duty, "county assessor", "indicate code area number on assessment roll", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "compile duplicate list of all code areas", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "code area list", "constitutes part of certificate under ORS 311.105", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5]⟩

noncomputable def c_s310_150 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "exempt bonded indebtedness category", "taxes funding exempt bonded indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.definition, "public school system category", "taxes funding public schools excluding bonded debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.definition, "other government operations category", "taxes funding other government operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.duty, "assessor", "determine if category taxes meet limits", [], [], "before extending taxes on roll", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 6⟩, [⟨.duty, "assessor", "determine if taxes exceed limits", [], [], "", "$5 school, $10 other government", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 7⟩, [⟨.effect, "consolidated rate", "adjusted to $5 per $1,000", ["tentative rate exceeds $5"], [], "", "$5 per $1,000 RMV", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 8⟩, [⟨.effect, "consolidated rate", "adjusted to $10 per $1,000", ["tentative rate exceeds $10"], [], "", "$10 per $1,000 RMV", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/d", some 9⟩, [⟨.effect, "consolidated rate", "tentative consolidated rate is consolidated rate", [], [], "", "", "exempt bonded indebtedness category", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 10⟩, [⟨.duty, "assessor", "reduce taxes by applying reduction ratio", ["category taxes exceed category limit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/a", some 12⟩, [⟨.duty, "assessor", "calculate and apply reduction ratio", ["local option taxes adopted in area"], [], "", "", "to local option taxes only", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 13⟩, [⟨.definition, "local option taxes", "includes urban renewal division from local option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/c", some 14⟩, [⟨.effect, "reduction ratio numerator", "maximum category rate minus non-local-option rate", [], [], "", "not less than zero", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/d", some 15⟩, [⟨.effect, "reduction ratio denominator", "total rate of category local option taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/e", some 16⟩, [⟨.duty, "assessor", "multiply reduction ratio by local option taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/f", some 17⟩, [⟨.duty, "assessor", "redetermine if total taxes exceed limits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reduced taxes", "used to compute consolidated rate", ["taxes do not exceed limit"], [], "", "", "", [], ""⟩,
        ⟨.effect, "category taxes", "subject to further reduction under subsection (6)", ["taxes still exceed limit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/a", some 19⟩, [⟨.procedure, "assessor", "determine reduction ratio under this subsection", ["no local option taxes or eliminated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 20⟩, [⟨.effect, "reduction ratio numerator", "maximum rate permitted for category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/c", some 21⟩, [⟨.effect, "reduction ratio denominator", "tentative consolidated category rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/d", some 22⟩, [⟨.duty, "assessor", "multiply reduction ratio by component tax items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 23⟩, [⟨.duty, "assessor", "categorize all urban renewal moneys under (3)(c)", [], [], "", "", "urban renewal special levy or division", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s310_153 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "assessor", "determine total amount raised for each district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "determined amounts", "serve as basis for assessor's certificate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s310_155 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.definition, "taxes to fund public schools", "taxes used exclusively for educational services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩,
    ⟨⟨x19, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x19, "2/a/A/i", some 4⟩, [⟨.definition, "educational services", "includes preschools, schools, colleges, public universities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a/A/ii", some 5⟩, [⟨.definition, "educational services", "includes career schools, adult education, disability facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a/B", some 6⟩, [⟨.definition, "educational services", "excludes general public recreation, libraries, child care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 7⟩, [⟨.definition, "support services", "includes clerical, admin, property, transport, counseling services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s310_156 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "community college library system taxes", "considered funding other government operations", ["system established before September 9, 1995"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "public library system", "meaning given in ORS 357.400 (1993)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s310_160 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "unit of property", "contiguous property under common ownership for integrated purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "unit of property", "all land and improvements in operating unit", [], [], "", "", "specially assessed or partially exempt property", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.definition, "unit of property", "all real property within timeshare plan", [], [], "", "", "timeshare properties", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.definition, "unit of property", "all personal property in single tax account", [], [], "", "", "personal property not in mixed operating unit", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.definition, "unit of property", "entire improved parcel", [], [], "", "", "land and improvements separately owned operating unit", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s310_165 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "assessor", "determine maximum taxes using lesser value", [], [], "", "", "partially exempt property", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "assessor", "determine maximum taxes using lesser value", [], [], "", "", "specially assessed property", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.effect, "real market value of unit", "excludes value of exempt part", ["exempt part identifiable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.duty, "assessor", "determine additional taxes based on RMV", ["disqualification from assessment or partial exemption"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s310_170 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], false⟩],
    [none]⟩

noncomputable def c_s310_190 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.prohibition, "assessor", "extend authorized tax on roll", ["challenge filed under ORS 258.016 (7)"], [], "until challenge resolved", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "assessor", "extend tax on roll", ["challenge resolved validating election"], [], "first tax year after resolution", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.effect, "tax", "extended for same number of years", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s310_193 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "taxing district", "notify assessor of challenge and resolution", ["challenge received under ORS 258.016"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_200 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.purpose, "ORS 310.200 to 310.242", "set tax reduction procedure for 1997", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_202 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "local option taxes", "taxes under Article XI section 11(4)/(7)(c)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.definition, "Measure 5 assessed value rate", "rate determined under ORS 310.238", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.definition, "Measure 5 imposed tax estimate", "amount determined under ORS 310.210", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.definition, "Measure 5 value", "real market or specially assessed value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.definition, "Measure 47 comparison taxes", "taxes calculated under ORS 310.212", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 5⟩, [⟨.definition, "operating taxes", "meaning given in ORS 310.055", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 6⟩, [⟨.definition, "permanent rate limit on operating taxes", "maximum operating tax rate under section 11(3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8", some 7⟩, [⟨.definition, "Pre-reduction Measure 50 taxes", "Measure 5 estimate minus non-reduced taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9", some 8⟩, [], true⟩,
    ⟨⟨x27, "9/a", some 9⟩, [⟨.definition, "qualified taxing district obligations", "levy repaying pre-1996 pledged bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/b", some 10⟩, [⟨.definition, "qualified taxing district obligations", "levy repaying pre-1996 written borrowings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/c", some 11⟩, [⟨.definition, "qualified taxing district obligations", "levy repaying refunding bonds for eligible debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/d", some 14⟩, [⟨.definition, "qualified taxing district obligations", "local pension and disability plan obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10", some 15⟩, [⟨.definition, "statutory rate limit on operating taxes", "maximum operating rate after supplemental reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "11", some 16⟩, [⟨.definition, "urban renewal increment", "meaning given increment in ORS 457.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 14, some 15, some 16]⟩

noncomputable def c_s310_204 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.definition, "hospital facility", "facility with beds, staff, and medical services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_206 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.effect, "notice required under ORS 310.060", "provided under this section", [], [], "tax year beginning July 1, 1997", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "public corporation", "file notice of ad valorem levy and ordinance", [], [], "tax year beginning July 1, 1997", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [], true⟩,
    ⟨⟨x29, "3/a", some 3⟩, [⟨.duty, "taxing district", "state pre-reduction levy amount in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x29, "3/b/A", some 5⟩, [⟨.duty, "taxing district", "state levy amount supporting hospital facility", [], ["city, county, or school district"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b/B", some 6⟩, [⟨.duty, "taxing district", "state 1995 levy amount supporting hospital facility", [], ["city, county, or school district"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/c", some 7⟩, [⟨.duty, "taxing district", "state levy not subject to constitutional reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/d", some 8⟩, [⟨.duty, "taxing district", "state replacement serial or one-year levy amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/e", some 9⟩, [⟨.duty, "taxing district", "state local option tax rate, amount, date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/f", some 10⟩, [⟨.duty, "taxing district", "state exempt bonded indebtedness levy amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/g", some 11⟩, [], true⟩,
    ⟨⟨x29, "3/g/A", some 12⟩, [⟨.duty, "taxing district", "identify pre-1996 bonded debt repayment amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/g/B", some 13⟩, [⟨.duty, "taxing district", "identify pre-1996 written borrowing repayment amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/g/C", some 14⟩, [⟨.duty, "taxing district", "identify refunding bond debt repayment amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/g/D", some 15⟩, [⟨.duty, "taxing district", "identify pension and disability plan obligation amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/h", some 16⟩, [⟨.duty, "taxing district", "state 1995 levy amount for same obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a", some 18⟩, [⟨.duty, "taxing district", "state unlevied entitled amount under designated heading", ["district levies less than full entitlement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 19⟩, [⟨.duty, "taxing district", "state lesser operating tax amount under designated heading", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/a", some 21⟩, [⟨.duty, "taxing district", "list each rate or amount by category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/b", some 22⟩, [⟨.duty, "taxing district", "list each allocable portion as separate item", ["item allocable to multiple categories"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 23⟩, [⟨.duty, "taxing district", "comply with ORS 310.060 (3)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 21, some 22, some 23]⟩

noncomputable def c_s310_208 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "urban renewal agency", "certify 1995-law amount to assessor", [], ["Measure 50", "ORS 310.212-310.242"], "tax year beginning July 1, 1997", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x30, "2", some 3⟩, [⟨.duty, "urban renewal agency", "include notice of potential special levy", ["plan is existing urban renewal plan"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "urban renewal agency", "make special levy", ["plan is not existing plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.procedure, "urban renewal agency", "determine real market value under section 11(11)(a)(A)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s310_210 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "assessor", "calculate Measure 5 imposed tax estimate", [], [], "after receiving all levy certifications", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "assessor", "compute ad valorem property taxes", [], [], "", "", "each property", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.exemption, "assessor", "exempt from Measure 50 provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.exemption, "assessor", "exempt from ORS 310.212 to 310.242", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 4⟩, [⟨.exemption, "assessor", "exempt from offset laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 5⟩, [⟨.definition, "Measure 5 imposed tax estimate", "amount of taxes determined under subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 6⟩, [⟨.prohibition, "assessor", "consider local option taxes in estimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 7⟩, [⟨.procedure, "assessor", "determine real market value under Constitution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s310_212 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "assessor", "determine Measure 47 comparison taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x32, "2/a/A", some 3⟩, [⟨.duty, "assessor", "subtract taxes for exempt bonded indebtedness", [], [], "", "", "from 1995 ad valorem taxes", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a/B", some 4⟩, [⟨.duty, "assessor", "subtract urban renewal taxes", [], [], "", "", "from 1995 ad valorem taxes", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a/C", some 5⟩, [⟨.duty, "assessor", "subtract qualified taxing district obligation taxes", [], [], "", "", "from 1995 ad valorem taxes", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 6⟩, [⟨.duty, "assessor", "calculate dollar value of offsets", ["conditions in (A) and (B) met"], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "add property's share of offsets", ["conditions in (A) and (B) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b/A", some 7⟩, [⟨.other, "county", "contains taxing district with qualifying offsets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b/B", some 8⟩, [⟨.other, "taxing district", "not school, ESD, or community college", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a", some 10⟩, [⟨.procedure, "assessor", "determine amount subtracted for each category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/b", some 11⟩, [⟨.procedure, "assessor", "multiply net category taxes by obligation ratio", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/c", some 12⟩, [⟨.effect, "total of three categories", "amount subtracted under subsection (2)(a)(C)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 13⟩, [⟨.duty, "assessor", "reduce subsection (2) amount by 10%", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 14⟩, [], true⟩,
    ⟨⟨x32, "5/a", some 15⟩, [⟨.duty, "assessor", "determine 1997 added roll value", ["new property or improvements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/b", some 16⟩, [⟨.duty, "assessor", "determine 1997 added roll value", ["partition or subdivision"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/c", some 17⟩, [⟨.duty, "assessor", "determine 1997 added roll value", ["rezoning and consistent use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/d", some 18⟩, [⟨.duty, "assessor", "determine 1997 added roll value", ["omitted property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/e", some 19⟩, [⟨.duty, "assessor", "determine 1997 added roll value", ["disqualification from exemption or special assessment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 20⟩, [⟨.duty, "assessor", "divide reduced amount by net value", [], [], "", "", "code area", [], ""⟩], true⟩,
    ⟨⟨x32, "7/a", some 22⟩, [⟨.duty, "assessor", "multiply property value by comparison rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/b", some 23⟩, [⟨.duty, "assessor", "add amounts to arrive at taxes", [], [], "", "", "each property", [], ""⟩], true⟩,
    ⟨⟨x32, "7/c", some 24⟩, [⟨.duty, "assessor", "total amounts for code area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8", some 25⟩, [⟨.duty, "assessor", "allocate comparison taxes to taxing districts", [], [], "", "", "code area", [], ""⟩], true⟩,
    ⟨⟨x32, "9", some 26⟩, [⟨.duty, "assessor", "subtract hospital facility taxes", ["nonschool, noncity, noncounty district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "10", some 27⟩, [⟨.duty, "assessor", "subtract qualifying operating tax levy taxes", ["election conditions in (a) or (b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "10/a", some 28⟩, [⟨.other, "election", "at least 50 percent voted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "10/b", some 29⟩, [⟨.other, "election", "general election in even-numbered year", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s310_214 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.other, "taxing district", "not school, ESD, or community college", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.other, "taxing district", "additions to value exceed 10 percent", [], [], "", ">10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.other, "taxing district", "no voter approval of tax base", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 4⟩, [⟨.duty, "assessor", "increase comparison taxes by reducing percentage", ["district described in subsection (1)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s310_216 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "assessor", "determine pre-reduction Measure 50 taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.duty, "assessor", "subtract exempt bonded indebtedness taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.duty, "assessor", "subtract certified qualified obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 4⟩, [⟨.duty, "assessor", "subtract urban renewal indebtedness taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/d", some 5⟩, [⟨.duty, "assessor", "subtract hospital facility taxes", ["district other than city, county, school"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x34, "2/e/A", some 7⟩, [⟨.duty, "assessor", "subtract operating tax levy taxes", ["at least 50 percent voted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/e/B", some 8⟩, [⟨.duty, "assessor", "subtract operating tax levy taxes", ["general election in even-numbered year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 9⟩, [⟨.definition, "pre-reduction Measure 50 tax", "amount determined under subsection (2)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s310_218 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "assessor", "compare taxes and determine preliminary percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.definition, "preliminary reduction percentage", "percentage determined under this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s310_220 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "assessor", "certify required information to department", [], [], "", "", "each taxing district and code area", [], ""⟩], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.procedure, "assessor", "certify preliminary reduction percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.procedure, "assessor", "certify pre-reduction Measure 50 tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.procedure, "assessor", "certify Measure 47 comparison tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.procedure, "assessor", "certify assessed value of additions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 4⟩, [⟨.procedure, "assessor", "certify comparison taxes from additions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "6", some 5⟩, [⟨.procedure, "assessor", "certify taxes for qualified pension obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "7", some 6⟩, [⟨.procedure, "assessor", "certify non-bond urban renewal taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "8", some 7⟩, [⟨.procedure, "assessor", "certify voter-approved operating tax levies", ["election conditions in (a) or (b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "8/a", some 8⟩, [⟨.other, "election", "at least 50 percent voted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "8/b", some 9⟩, [⟨.other, "election", "general election in even-numbered year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "9", some 10⟩, [⟨.procedure, "assessor", "certify other required information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s310_222 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "compute statewide constitutional reduction percentage", [], [], "", "17 percent statewide average", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x37, "1/b/A", some 3⟩, [⟨.duty, "Department of Revenue", "compute supplemental reduction for pre-reduction taxes", [], [], "", "17 percent statewide average", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b/B", some 4⟩, [⟨.duty, "Department of Revenue", "compute supplemental reduction for pension obligations", [], [], "", "17 percent statewide average", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b/C", some 5⟩, [⟨.duty, "Department of Revenue", "compute supplemental reduction for urban renewal", [], [], "", "17 percent statewide average", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b/D", some 6⟩, [], true⟩,
    ⟨⟨x37, "1/b/D/i", some 7⟩, [⟨.duty, "Department of Revenue", "compute supplemental reduction for operating levy", ["at least 50 percent voted"], [], "", "17 percent statewide average", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b/D/ii", some 8⟩, [⟨.duty, "Department of Revenue", "compute supplemental reduction for operating levy", ["general election even year"], [], "", "17 percent statewide average", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 9⟩, [⟨.duty, "Department of Revenue", "compute constitutional reduction percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 10⟩, [⟨.effect, "constitutional reduction percentage", "equals percentage certified under ORS 310.220", ["statewide reduction equals 17 percent"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "calculate supplemental statutory reduction", ["statewide reduction equals 17 percent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 11⟩, [⟨.procedure, "Department of Revenue", "calculate district constitutional reduction percentage", ["statewide reduction greater than 17%"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "calculate supplemental statutory reduction", ["statewide reduction greater than 17%"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 12⟩, [⟨.procedure, "Department of Revenue", "calculate district constitutional reduction percentage", ["statewide reduction less than 17%"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "calculate supplemental statutory reduction", ["statewide reduction less than 17%"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6/a", some 14⟩, [⟨.procedure, "Department of Revenue", "compute supplemental statutory reduction percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6/b", some 15⟩, [⟨.duty, "Department of Revenue", "multiply certified taxes by 17 percent", [], [], "", "17 percent", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6/c", some 16⟩, [⟨.effect, "supplemental reduction", "percentage equivalent of specified fraction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6/d", some 17⟩, [], true⟩,
    ⟨⟨x37, "6/d/A", some 18⟩, [⟨.duty, "Department of Revenue", "add supplemental reduction to constitutional reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6/d/B", some 19⟩, [⟨.duty, "Department of Revenue", "reduce other certified taxes by percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "7/a", some 21⟩, [⟨.duty, "Department of Revenue", "recalculate constitutional reduction percentages", ["statewide percentage not 17% post-compression"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "7/b", some 22⟩, [⟨.duty, "Department of Revenue", "adjust reduction percentages for pre-compression rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8", some 23⟩, [], false⟩,
    ⟨⟨x37, "8/a", some 24⟩, [⟨.duty, "Department of Revenue", "certify constitutional reduction percentages to assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8/b", some 25⟩, [⟨.duty, "Department of Revenue", "certify statutory reduction percentages to assessor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s310_228 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], true⟩,
    ⟨⟨x38, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "determine statewide constitutional reduction amount", [], [], "", "", "school districts", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b", some 2⟩, [⟨.duty, "Department of Revenue", "determine statewide constitutional reduction amount", [], [], "", "", "education service districts", [], ""⟩], true⟩,
    ⟨⟨x38, "1/c", some 3⟩, [⟨.duty, "Department of Revenue", "determine statewide constitutional reduction amount", [], [], "", "", "community college districts", [], ""⟩], true⟩,
    ⟨⟨x38, "1/d", some 4⟩, [⟨.duty, "Department of Revenue", "determine statewide constitutional reduction amount", [], [], "", "", "community college service districts", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 5⟩, [⟨.effect, "appropriated amounts", "constitute state replacement obligation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s310_230 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Department of Revenue", "subtract comparison taxes for excess additions", ["statewide additions exceed 4 percent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "Department of Revenue", "adjust supplemental statutory reduction percentage", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s310_232 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "assessor", "subtract urban renewal increment from value", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_234 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "assessor", "adjust operating tax rate for offset", ["district other than school, ESD, college"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "assessor", "use adjusted rate for other purposes", [], ["except as provided in section"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_236 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.duty, "assessor", "determine post-reduction Measure 50 taxes", [], [], "upon receipt of reduction percentages", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [], true⟩,
    ⟨⟨x42, "2/a", some 2⟩, [⟨.duty, "assessor", "multiply reduction percentage and add taxes", ["hospital facility taxes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 3⟩, [⟨.duty, "assessor", "multiply reduction percentage and add taxes", ["qualifying voter-approved operating tax levy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b/A", some 4⟩, [⟨.other, "election", "at least 50 percent voted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b/B", some 5⟩, [⟨.other, "election", "general election in even-numbered year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 6⟩, [⟨.duty, "assessor", "calculate operating tax rate", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "permanent rate limit", "rate determined under subsection (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/a", some 8⟩, [⟨.duty, "assessor", "repeat calculation using total reduction percentage", ["supplemental statutory reduction certified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/b", some 9⟩, [⟨.duty, "assessor", "calculate operating tax rate", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "statutory rate limit", "rate determined under paragraph (b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 10⟩, [⟨.duty, "assessor", "adjust rate to produce certified amount", ["rate produces excess operating taxes"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "assessor", "use adjusted rate for other purposes", [], ["ORS 310.234"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6", some 11⟩, [], true⟩,
    ⟨⟨x42, "6/a", some 12⟩, [⟨.duty, "assessor", "determine rate per $1,000", [], [], "", "", "qualified obligations taxes", [], ""⟩], true⟩,
    ⟨⟨x42, "6/b", some 13⟩, [⟨.duty, "assessor", "determine rate per $1,000", [], [], "", "", "local option taxes", [], ""⟩], true⟩,
    ⟨⟨x42, "6/c", some 14⟩, [⟨.duty, "assessor", "determine rate per $1,000", [], [], "", "", "exempt bonded indebtedness taxes", [], ""⟩], true⟩,
    ⟨⟨x42, "7", some 15⟩, [⟨.procedure, "assessor", "divide tax amount by assessed value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8", some 16⟩, [⟨.duty, "assessor", "determine total rate and category rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "9", some 17⟩, [⟨.duty, "assessor", "determine pre-compression consolidated rates", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s310_237 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.effect, "taxing district", "qualifies for reallocation", [], [], "", "", "county with qualifying expired levies", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [⟨.effect, "taxing district", "qualifies for reallocation", [], [], "", "", "county with replacement levies approved", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c", some 3⟩, [⟨.effect, "taxing district", "qualifies for reallocation", [], [], "", "", "qualifying local option taxes", [], ""⟩], true⟩,
    ⟨⟨x43, "1/d", some 4⟩, [⟨.effect, "taxing district", "qualifies for reallocation", [], [], "", "over $1.2 million", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/e", some 5⟩, [⟨.effect, "taxing district", "qualifies for reallocation", [], [], "", "over $900,000", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 6⟩, [], true⟩,
    ⟨⟨x43, "2/a", some 7⟩, [⟨.effect, "total Measure 5 tax estimate", "includes replacement authority portion", [], [], "", "", "qualifying taxing districts", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 8⟩, [⟨.effect, "district Measure 5 tax estimate", "includes replacement authority", ["district imposed 1996 levy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/c", some 9⟩, [⟨.procedure, "Department of Revenue", "allocate Measure 47 taxes based on ratio", [], [], "", "", "county taxing districts", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 12⟩, [⟨.effect, "taxing district", "recomputed rate serves as statutory rate limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 13⟩, [⟨.duty, "Department of Revenue", "recalculate taxes for each district separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "5", some 14⟩, [⟨.definition, "replacement authority", "portion of levy incorporated into permanent limit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 12, some 13, some 14]⟩

noncomputable def c_s310_238 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.duty, "assessor", "convert constitutional rate limit into assessed value rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.duty, "assessor", "sum converted rates and exempt bonded rate", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sum of rates", "constitutes Measure 5 assessed value rate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s310_240 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "assessor", "determine urban renewal increment tax rate", [], [], "", "", "qualifying code area; 1997 tax year", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "assessor", "use lesser of consolidated or Measure 5 rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.duty, "assessor", "multiply rate by urban renewal increment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "determine total taxes on urban renewal increment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "4", some 3⟩, [⟨.duty, "assessor", "compare calculated amount with certified amount", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "determine special levy for any difference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "5", some 4⟩, [⟨.duty, "assessor", "determine special levy rate per $1,000 assessed", [], [], "", "", "qualifying municipality and area", [], ""⟩,
        ⟨.duty, "assessor", "add special levy rate to pre-compression rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "6", some 5⟩, [⟨.procedure, "assessor", "make tax increment calculations under ORS 457", [], [], "tax years beginning July 1, 1998", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s310_242 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.duty, "assessor", "adjust pre-compression consolidated rates to real market value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.duty, "assessor", "compare pre-compression category rates with statutory limits", [], [], "", "$5 or $10 per $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [⟨.effect, "consolidated category rate", "compressed under subsection (4) or (5)", ["rate exceeds statutory limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/a", some 6⟩, [⟨.effect, "reduction ratio", "calculated and applied only to local option taxes", ["qualifying local option taxes adopted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/b", some 7⟩, [⟨.effect, "numerator of reduction ratio", "equals maximum rate minus non-local-option rate", [], [], "", "not less than zero", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/c", some 8⟩, [⟨.definition, "denominator for reduction ratio", "total rate of all category local option taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/d", some 9⟩, [⟨.duty, "assessor", "multiply reduction ratio by local option tax rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/d/A", some 10⟩, [⟨.duty, "assessor", "recompute rates per $1,000 of assessed value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/d/B", some 11⟩, [⟨.duty, "assessor", "recompute total local option taxes for code area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/d/C", some 12⟩, [⟨.duty, "assessor", "recompute code area local option tax rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/a", some 14⟩, [⟨.effect, "reduction ratio", "determined under subsection (5)", ["no local option taxes or eliminated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/b", some 17⟩, [⟨.definition, "numerator of reduction ratio", "maximum rate permitted for the category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/c", some 18⟩, [⟨.definition, "denominator of reduction ratio", "pre-compression consolidated category rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/d", some 19⟩, [⟨.duty, "assessor", "multiply reduction ratio by each category tax item", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sum of reduced rates", "constitutes consolidated category rate for property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/d/A", some 20⟩, [⟨.duty, "assessor", "recompute rates per $1,000 of assessed value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/d/B", some 21⟩, [⟨.duty, "assessor", "recompute total local option taxes for code area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/d/C", some 22⟩, [⟨.duty, "assessor", "recompute total category taxes for code area", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s310_244 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.effect, "section", "applies to city with compressed Measure 5 estimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [], true⟩,
    ⟨⟨x47, "2/a", some 2⟩, [⟨.prohibition, "Department of Revenue", "reduce Measure 50 taxes below Measure 47 taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/b", some 3⟩, [⟨.prohibition, "Department of Revenue", "reduce Measure 50 taxes below pre-reduction taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 4⟩, [⟨.prohibition, "Department of Revenue", "reduce post-reduction Measure 50 taxes below $228,000", [], [], "", "minimum $228,000; i:qualifying March 1997 local option tax", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 5⟩, [⟨.duty, "Department of Revenue", "increase city post-reduction tax rate to comply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 6⟩, [⟨.duty, "Department of Revenue", "adjust post-reduction tax rates of overlapping districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6", some 7⟩, [⟨.procedure, "Department of Revenue", "base calculations on estimates including code area compression", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "7", some 8⟩, [⟨.duty, "Department of Revenue", "recalculate constitutional reduction percentages until equaling 17 percent", ["statewide reduction percentage changes"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s310_246 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.power, "Department of Revenue", "adjust permanent rate limits to correct mistakes", [], [], "by June 30, 1998", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.prohibition, "assessor", "change assessment and tax roll under section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s310_585 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.duty, "county treasurer", "distribute property tax relief money to taxing districts", [], [], "", "", "in accordance with ORS 311.390", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_595 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.procedure, "county officer", "use rates specified in ORS 310.090 for apportionment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_622 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.right, "manufactured structure assessed under tax laws", "eligible to be a homestead under tax laws", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "manufactured structure homestead", "includes land and improvements", ["assessed as real property"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_623 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.right, "floating home assessed under property tax laws", "eligible to be a homestead under tax laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s310_800 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [], true⟩,
    ⟨⟨x53, "1/a", some 1⟩, [⟨.definition, "authorized representative", "senior citizen authorized to perform service on behalf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/b", some 2⟩, [⟨.definition, "homestead", "owner-occupied principal residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/c", some 3⟩, [⟨.definition, "senior citizen", "person 60 years of age or older", [], [], "", "60 years or older", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/d", some 4⟩, [⟨.definition, "tax-exempt entity", "entity exempt under IRC 501(c) per ORS 305.842", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/e", some 5⟩, [⟨.definition, "taxing unit", "county, city or district authorized to impose taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 6⟩, [⟨.power, "tax-exempt entity", "establish property tax work-off program for senior citizens", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contracting senior citizen", "considered independent contractor under tax and workers' compensation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "taxing unit", "be considered employer for unemployment compensation purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 7⟩, [⟨.power, "taxing unit", "enter agreement with tax-exempt entity for work-off program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "taxing unit", "accept volunteer or public service from senior citizen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "4", some 8⟩, [⟨.power, "taxing unit", "provide funds or make grants for work-off program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def all : List Coverage := [c_s310_010, c_s310_020, c_s310_030, c_s310_040, c_s310_055, c_s310_060, c_s310_061, c_s310_065, c_s310_070, c_s310_090, c_s310_100, c_s310_105, c_s310_110, c_s310_140, c_s310_143, c_s310_145, c_s310_147, c_s310_150, c_s310_153, c_s310_155, c_s310_156, c_s310_160, c_s310_165, c_s310_170, c_s310_190, c_s310_193, c_s310_200, c_s310_202, c_s310_204, c_s310_206, c_s310_208, c_s310_210, c_s310_212, c_s310_214, c_s310_216, c_s310_218, c_s310_220, c_s310_222, c_s310_228, c_s310_230, c_s310_232, c_s310_234, c_s310_236, c_s310_237, c_s310_238, c_s310_240, c_s310_242, c_s310_244, c_s310_246, c_s310_585, c_s310_595, c_s310_622, c_s310_623, c_s310_800]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s310_010, c_s310_020, c_s310_030, c_s310_040, c_s310_055, c_s310_060, c_s310_061, c_s310_065, c_s310_070, c_s310_090, c_s310_100, c_s310_105, c_s310_110, c_s310_140, c_s310_143, c_s310_145, c_s310_147, c_s310_150, c_s310_153, c_s310_155, c_s310_156, c_s310_160, c_s310_165, c_s310_170, c_s310_190, c_s310_193, c_s310_200, c_s310_202, c_s310_204, c_s310_206, c_s310_208, c_s310_210, c_s310_212, c_s310_214, c_s310_216, c_s310_218, c_s310_220, c_s310_222].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s310_228, c_s310_230, c_s310_232, c_s310_234, c_s310_236, c_s310_237, c_s310_238, c_s310_240, c_s310_242, c_s310_244, c_s310_246, c_s310_585, c_s310_595, c_s310_622, c_s310_623, c_s310_800].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T310.N0
