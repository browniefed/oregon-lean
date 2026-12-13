import UsLaw.Kernel.Norm
import States.OR.Code.T271.S0

namespace States.OR.Rules.Code.T271.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T271.«s271.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T271.«s271.080»
noncomputable abbrev x2 : Sec := States.OR.Code.T271.«s271.090»
noncomputable abbrev x3 : Sec := States.OR.Code.T271.«s271.100»
noncomputable abbrev x4 : Sec := States.OR.Code.T271.«s271.110»
noncomputable abbrev x5 : Sec := States.OR.Code.T271.«s271.120»
noncomputable abbrev x6 : Sec := States.OR.Code.T271.«s271.130»
noncomputable abbrev x7 : Sec := States.OR.Code.T271.«s271.140»
noncomputable abbrev x8 : Sec := States.OR.Code.T271.«s271.150»
noncomputable abbrev x9 : Sec := States.OR.Code.T271.«s271.160»
noncomputable abbrev x10 : Sec := States.OR.Code.T271.«s271.170»
noncomputable abbrev x11 : Sec := States.OR.Code.T271.«s271.180»
noncomputable abbrev x12 : Sec := States.OR.Code.T271.«s271.190»
noncomputable abbrev x13 : Sec := States.OR.Code.T271.«s271.200»
noncomputable abbrev x14 : Sec := States.OR.Code.T271.«s271.210»
noncomputable abbrev x15 : Sec := States.OR.Code.T271.«s271.220»
noncomputable abbrev x16 : Sec := States.OR.Code.T271.«s271.230»
noncomputable abbrev x17 : Sec := States.OR.Code.T271.«s271.300»
noncomputable abbrev x18 : Sec := States.OR.Code.T271.«s271.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T271.«s271.320»
noncomputable abbrev x20 : Sec := States.OR.Code.T271.«s271.330»
noncomputable abbrev x21 : Sec := States.OR.Code.T271.«s271.335»
noncomputable abbrev x22 : Sec := States.OR.Code.T271.«s271.340»
noncomputable abbrev x23 : Sec := States.OR.Code.T271.«s271.350»
noncomputable abbrev x24 : Sec := States.OR.Code.T271.«s271.360»
noncomputable abbrev x25 : Sec := States.OR.Code.T271.«s271.375»
noncomputable abbrev x26 : Sec := States.OR.Code.T271.«s271.380»
noncomputable abbrev x27 : Sec := States.OR.Code.T271.«s271.390»
noncomputable abbrev x28 : Sec := States.OR.Code.T271.«s271.400»
noncomputable abbrev x29 : Sec := States.OR.Code.T271.«s271.405»
noncomputable abbrev x30 : Sec := States.OR.Code.T271.«s271.410»
noncomputable abbrev x31 : Sec := States.OR.Code.T271.«s271.420»
noncomputable abbrev x32 : Sec := States.OR.Code.T271.«s271.430»
noncomputable abbrev x33 : Sec := States.OR.Code.T271.«s271.440»
noncomputable abbrev x34 : Sec := States.OR.Code.T271.«s271.445»
noncomputable abbrev x35 : Sec := States.OR.Code.T271.«s271.510»
noncomputable abbrev x36 : Sec := States.OR.Code.T271.«s271.520»
noncomputable abbrev x37 : Sec := States.OR.Code.T271.«s271.530»
noncomputable abbrev x38 : Sec := States.OR.Code.T271.«s271.540»
noncomputable abbrev x39 : Sec := States.OR.Code.T271.«s271.600»
noncomputable abbrev x40 : Sec := States.OR.Code.T271.«s271.715»
noncomputable abbrev x41 : Sec := States.OR.Code.T271.«s271.725»
noncomputable abbrev x42 : Sec := States.OR.Code.T271.«s271.729»
noncomputable abbrev x43 : Sec := States.OR.Code.T271.«s271.735»
noncomputable abbrev x44 : Sec := States.OR.Code.T271.«s271.745»
noncomputable abbrev x45 : Sec := States.OR.Code.T271.«s271.755»
noncomputable abbrev x46 : Sec := States.OR.Code.T271.«s271.765»
noncomputable abbrev x47 : Sec := States.OR.Code.T271.«s271.775»
noncomputable abbrev x48 : Sec := States.OR.Code.T271.«s271.785»
noncomputable abbrev x49 : Sec := States.OR.Code.T271.«s271.795»

noncomputable def c_s271_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "governing body", "board or body with general legislative power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "governmental body", "State, political subdivision, United States, or agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "political subdivision", "local government unit with taxing power", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s271_080 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.permission, "person interested in city property", "file petition to vacate public place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "petitioner", "append written consent of requisite property owners", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "affected real property", "defined by specified lateral and distance boundaries", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "plat vacation consent", "owner consent of two-thirds plat area", [], ["vacation embraces street area"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s271_090 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "petitioner", "present petition to city recording officer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city recording officer", "file petition and inform petitioner of hearing", ["petition found sufficient"], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to inform petitioner", "does not impair governing body jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_100 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "city governing body", "deny petition after notice to petitioners", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city governing body", "fix time for formal hearing", ["no reason petition should not be allowed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_110 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "city recording officer", "publish notice of petition and hearing", [], [], "weekly for two weeks before hearing", "", "", [], ""⟩,
        ⟨.duty, "city recording officer", "post written notice in three public places", ["no newspaper published in city"], [], "", "", "", [], ""⟩,
        ⟨.duty, "city recording officer", "include specified details, deadlines and objections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "city recording officer", "post notice at proposed vacation ends", [], [], "within 5 days after first publication", "", "", [], ""⟩,
        ⟨.procedure, "city recording officer", "post notice in two places 14+ days", [], [], "at least 14 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "city recording officer", "obtain estimated costs from petitioners before publishing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city recording officer", "pay costs to treasury and refund surplus", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s271_120 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "governing body", "hear petition and objections at hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body", "determine requisite consent, notice and public interest", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body", "record determination and vacate by ordinance", ["matters determined in favor of petition"], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body", "deny petition", ["matters not determined in favor"], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body", "grant petition in part and make reservations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_130 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "city governing body", "initiate vacation without petition or consent", [], [], "", "", "authorized by ORS 271.080", [], ""⟩,
        ⟨.duty, "city governing body", "give notice as provided by ORS 271.110", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city governing body", "vacate before hearing or if majority objects", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city governing body", "vacate street affecting market value without consent", [], ["governing body provides for paying damages"], "", "", "", [], ""⟩,
        ⟨.power, "city governing body", "provide for damages by assessment or charter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "city governing body", "join two or more intersecting/parallel streets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.prohibition, "city governing body", "pass plat vacation ordinance without tax certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.right, "affected property owner", "appeal vacation or damages order to circuit court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s271_140 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "title to vacated street", "attaches to bordering lands in equal portions", [], ["original dedications by different persons"], "", "", "", [], ""⟩,
        ⟨.effect, "street area each side", "attaches to abutting property on that side", ["originally dedicated by different persons"], [], "", "", "", [], ""⟩,
        ⟨.effect, "vacated public square title", "vests in city", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_150 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.procedure, "vacation petitioner", "file certified ordinance copy with county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "vacation petitioner", "bear recording and copy preparation costs", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "vacation petitioner", "file certified ordinance copy with assessor, surveyor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_160 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "city governing body", "vacate street for rededication without plat", ["petition proposes replatting or rededicating"], [], "", "", "", [], ""⟩,
        ⟨.duty, "city governing body", "require replatting guarantee or make vacation conditional", ["proposed replatting or rededication meets approval"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_170 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "ORS 271.080 to 271.160", "are alternative to incorporated city charter", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 271.080 to 271.160", "do not impair city public access provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_180 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "city or town governing body", "authorize utility or transportation occupancy of street", [], [], "", "", "within port district", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "city or town governing body", "vacate whole or part of street", [], [], "", "", "within port district", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "city or town governing body", "vacate street between railroad and opposite property", ["railroad owns exclusive strip", "public advantage"], [], "", "", "", [], ""⟩,
        ⟨.effect, "railroad title in vacated area", "same character as surrendered exclusive strip", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s271_190 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "city governing body", "vacate street under ORS 271.180 without consent", [], ["written adjoining owner consent filed"], "", "", "", [], ""⟩,
        ⟨.prohibition, "city governing body", "vacate street within 5000 feet harbor", [], ["port commission or dock body approves"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_200 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "applicant", "petition governing body for vacation or right", [], [], "30 days before action", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "applicant", "publish notice of petition for three weeks", [], [], "prior to expiration of 30-day period", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s271_210 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "city governing body", "hold hearing at next regular meeting", [], [], "after 30 days from petition filing", "", "", [], ""⟩,
        ⟨.power, "city governing body", "pass ordinance vacating property or granting rights", ["majority vote"], [], "", "", "", [], ""⟩,
        ⟨.effect, "vacation ordinance", "takes effect 30 days after mayor approval", [], [], "30 days from passage and approval", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_220 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.procedure, "objector", "file objections with clerk within 30 days", [], [], "within 30 days from petition", "", "", [], ""⟩,
        ⟨.effect, "unfiled objections", "conclusively presumed waived", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "city governing body proceedings", "conclusive on all parties without timely objections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_230 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.procedure, "county court or municipal authority", "record vacation order in deed records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county surveyor", "trace or shade vacated portion on plat copy", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "correct or change original recorded plat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.procedure, "county clerk", "collect deed recording fee", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county clerk", "collect and pay surveyor marking fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s271_300 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "political subdivision of Oregon", "exercise powers in ORS 271.300 to 271.360", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "political subdivision of Oregon", "powers are self-operating without further legislation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.procedure, "political subdivision", "act through duly constituted governing body", [], [], "", "", "", [], ""⟩,
        ⟨.power, "political subdivision", "adopt rules to carry out powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s271_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "political subdivision", "transfer or lease property up to 99 years", [], ["qualified title under subsection 2", "3"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.procedure, "political subdivision", "file complaint in circuit court to transfer", ["qualified title", "cemetery or burial ground"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "defendant", "recover costs or disbursements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.duty, "political subdivision", "notify Department of Transportation of intent", ["within 100 feet rail or 500 crossing"], [], "at least 30 days before listing", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.duty, "Department of Transportation", "share advance notice with rail service providers", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "private provider of rail service", "negotiate or obtain property prematurely", [], ["property offered to general public"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x18, "3/c/A", some 6⟩, [⟨.exemption, "political subdivision", "notice requirement exempt for light rail corridors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c/B", some 7⟩, [⟨.exemption, "political subdivision", "notice requirement exempt if selling to provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c/C", some 8⟩, [⟨.exemption, "political subdivision", "notice requirement exempt for proposed easements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/d", some 9⟩, [], true⟩,
    ⟨⟨x18, "3/d/A", some 10⟩, [⟨.power, "Department of Transportation", "adopt rules identifying exempt rail corridors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/d/B", some 11⟩, [⟨.power, "Department of Transportation", "adopt rules on rail provider advance notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 12⟩, [⟨.prohibition, "political subdivision", "transfer property needed for public use", [], ["public interest furthered", "equal utility exchange"], "", "", "", [], ""⟩,
        ⟨.permission, "political subdivision", "lease property not immediately needed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 13⟩, [⟨.power, "political subdivision", "lease property not yet owned or controlled", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s271_320 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "political subdivision", "exchange trust fund property for equal value", ["held for special trust fund bonds"], [], "", "", "", [], ""⟩,
        ⟨.effect, "received property", "becomes asset of trust fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_330 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "political subdivision", "relinquish title to property to governmental body", ["used 20 years for public purpose"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x20, "2/a/A", some 3⟩, [⟨.power, "political subdivision", "relinquish property to provide low income housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a/B", some 4⟩, [⟨.power, "political subdivision", "relinquish property to provide social services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a/C", some 5⟩, [⟨.power, "political subdivision", "relinquish property to provide child care services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x20, "2/b/A", some 7⟩, [⟨.definition, "qualifying nonprofit corporation", "501c3 public benefit corporation under ORS 65.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/B", some 8⟩, [⟨.definition, "social services and child care services", "education training health and support facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 9⟩, [⟨.power, "political subdivision", "convey real property for open space or parks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "political subdivision", "include use restriction and reversionary clause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 10⟩, [⟨.power, "political subdivision", "convey real property to provide broadband service", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "political subdivision", "include broadband restriction and reversionary clause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 11⟩, [⟨.effect, "transfers under this section", "may include tax foreclosed property without consideration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 12⟩, [⟨.duty, "county court or commissioners", "advertise transfer intention for two successive weeks", ["delinquent taxes or liens represented"], [], "", "", "", [], ""⟩,
        ⟨.power, "county court or commissioners", "proceed with transfer after hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court or commissioners", "convey by deed retaining reversionary interest", [], ["low income housing transfer", "waiver"], "", "", "", [], ""⟩,
        ⟨.permission, "county court or commissioners", "waive right to reversionary interest", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "uncollected taxes and liens", "extinguished upon transfer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s271_335 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "political subdivision", "relinquish reversionary interest in transferred property", ["transfer occurred not less than 20 years"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "political subdivision", "relinquish reversionary interest in transferred property", ["public interest", "transfer under 20 years"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s271_340 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "political subdivision", "ensure exchange value received is not less", [], [], "", "", "exchanges under ORS 271.310 to 271.330", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_350 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "political subdivision governing body", "determine exchange value and cause appraisal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "respective property owners", "bear appraiser compensation equally", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "valuation", "not binding unless mutually satisfactory", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_360 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "executing body", "authorize lease by ordinance or order", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "political subdivision", "provide lessee pays ad valorem taxes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "political subdivision", "consider ad valorem taxes in fixing rent", ["political subdivision pays taxes"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_375 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "counties", "sell lease or exchange grazing lands", [], [], "", "", "chiefly suitable for grazing", [], ""⟩,
        ⟨.effect, "powers granted by section", "additional and not in derogation of powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_380 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "political subdivision", "provide indemnity contract for property occupancy", ["occupying another subdivision's street or property"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_390 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.definition, "Council of governments", "entity created prior to ORS 190.010(5)", [], [], "before September 29 1991", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.definition, "Public body", "meaning given in ORS 287A.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.definition, "Real or personal property", "land improvements fixtures furnishings software capitalized costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 4⟩, [⟨.power, "public body or council", "contract for leasing rental or financing", [], [], "", "", "needed real or personal property", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 5⟩, [⟨.permission, "public body or council", "secure obligations with mortgage or lien", ["authorized by governing body"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 6⟩, [⟨.permission, "public body or council", "pay obligations from lawfully available funds", ["authorized by governing body"], [], "", "", "", [], ""⟩,
        ⟨.power, "public body or council", "pledge lawfully available funds to payment", ["authorized by governing body"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 7⟩, [⟨.permission, "public body or council", "covenant to budget and appropriate sums", ["authorized by organizing document"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/d", some 8⟩, [⟨.power, "public body or council", "issue certificates of participation in payments", ["authorized by governing body"], [], "", "", "", [], ""⟩,
        ⟨.permission, "public body or council", "include covenants securing the obligations", ["authorized by governing body"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 9⟩, [⟨.effect, "lien of pledge mortgage", "valid and binding from contract execution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pledged revenue or property", "immediately subject to superior lien", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "foreclose lien and order sale", [], [], "", "", "county of entity or office", [], ""⟩,
        ⟨.procedure, "foreclosure sale proceeds", "apply to costs then contract amounts", [], [], "", "", "", [], ""⟩,
        ⟨.other, "statutory authority", "in addition to other authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 10⟩, [⟨.power, "public body or council", "enter financing agreement to refinance obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 11⟩, [⟨.prohibition, "public body or council", "exceed property dollar weighted average life", [], [], "", "", "contract weighted average life", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s271_400 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "governing body", "convey vested lands to state agency", [], [], "", "", "political subdivision lands", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_405 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "city or town", "convey property to county", ["governing body deems public benefited"], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "accept conveyed city property or rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_410 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "municipal corporation", "rent lease or give possession", [], [], "", "", "authorized rodeos games racing exhibitions", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_420 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "city or town", "accept general obligation bonds as payment", ["ordinance passed by governing body"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_430 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "political subdivision", "lease space above or below street", ["determined not needed for public"], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body", "determine use will not unreasonably interfere", [], [], "before leasing space", "", "", [], ""⟩,
        ⟨.duty, "governing body", "notify abutting owners and offer hearing", [], [], "before leasing space", "", "", [], ""⟩,
        ⟨.effect, "lease of space", "does not affect prior dedication", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_440 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "political subdivision", "agree with United States on lines", [], [], "", "", "transmission lines across property", [], ""⟩,
        ⟨.effect, "transmission line agreement", "shall not affect nonjoining owners rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_445 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "inform local governments of fiber applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "Governor", "direct departments to ensure locals informed", [], [], "", "", "fiber-optic line applications", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s271_510 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.definition, "industrial facility", "suitable land buildings and equipment", [], ["port facilities railroads PUC utilities"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_520 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.purpose, "Legislative Assembly", "aid industrial development and county powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_530 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], true⟩,
    ⟨⟨x37, "1", some 0⟩, [⟨.power, "each county and city", "acquire industrial facilities by gift", [], [], "", "", "within Oregon", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.power, "each county and city", "lease industrial facilities acquired from nonprofit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/a", some 3⟩, [⟨.power, "county", "sell or convey industrial facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/b", some 4⟩, [⟨.power, "city", "sell or convey industrial facilities", [], [], "", "", "under ORS 221.725 to 221.729", [], ""⟩], true⟩],
    [none, some 0, some 1, some 3, some 4]⟩

noncomputable def c_s271_540 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.prohibition, "county or city", "operate industrial facility as business enterprise", [], ["as a lessor"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_600 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], true⟩,
    ⟨⟨x39, "1/a", some 1⟩, [⟨.definition, "Indian tribe", "meaning given in ORS 97.740", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/b", some 2⟩, [⟨.definition, "Public body", "meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/c", some 3⟩, [⟨.definition, "Public property", "meaning given in ORS 131.705", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 4⟩, [⟨.prohibition, "public body", "use squaw in public property name", [], ["subsection 4 applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 5⟩, [⟨.duty, "public body", "consider tribal language term for replacement", ["changing name containing squaw"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 6⟩, [], true⟩,
    ⟨⟨x39, "4/a", some 7⟩, [⟨.exemption, "public body", "ban does not apply", ["federal law requires squaw"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/b", some 8⟩, [⟨.exemption, "public body", "ban does not apply", ["federal agency named geographic feature"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s271_715 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], true⟩,
    ⟨⟨x40, "1", some 0⟩, [⟨.definition, "Conservation easement", "nonpossessory interest protecting natural scenic values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.definition, "Highway scenic preservation easement", "nonpossessory interest protecting highway scenic values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [], true⟩,
    ⟨⟨x40, "3/a", some 3⟩, [⟨.definition, "Holder", "state county district or specified agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 4⟩, [⟨.definition, "Holder", "qualifying charitable corporation association or trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/c", some 5⟩, [⟨.definition, "Holder", "Indian tribe defined in ORS 97.740", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 6⟩, [⟨.definition, "Third-party right of enforcement", "easement right granted to non-holder entity", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s271_725 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.power, "state or local entities", "acquire conservation easements without eminent domain", ["acquisition in public interest"], ["specifically authorized by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.effect, "easement", "created conveyed or altered like easements", [], ["otherwise provided in ORS 271.715-795"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.power, "state or local entities", "acquire highway scenic easements", [], ["specifically authorized by law"], "", "within 100 yards of highway", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.effect, "easement right or duty", "arises only after holder acceptance recordation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 4⟩, [⟨.effect, "conservation or scenic easement", "unlimited in duration", [], ["instrument provides otherwise", "ORS 271.755(2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "6", some 5⟩, [⟨.effect, "existing property interest", "not impaired by easement", [], ["interest owner consents or joins"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s271_729 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.right, "real property owner", "apply to county assessor for report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [], true⟩,
    ⟨⟨x42, "2/a", some 2⟩, [⟨.procedure, "written report request", "include certified appraisal within three months", [], [], "within 3 months preceding application", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 3⟩, [⟨.procedure, "written report request", "include copy of instrument creating easement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/c", some 4⟩, [⟨.procedure, "written report request", "include fee determined by assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 5⟩, [⟨.duty, "county assessor", "determine assessed value under proposed easement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "prepare and send written report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s271_735 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.duty, "acquiring entity", "hold public hearing in local community", [], [], "before acquiring conservation scenic easement", "", "", [], ""⟩,
        ⟨.right, "interested persons", "appear and be heard at hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.duty, "acquiring entity", "publish notice twice in community newspaper", [], [], "not less than 12 and 5 days", "", "", [], ""⟩,
        ⟨.permission, "acquiring entity", "publish notice by broadcast or telecast", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.duty, "state agency", "mail notice to local governing bodies", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 3⟩, [⟨.exemption, "acquiring entity", "hearing requirements do not apply", [], [], "", "", "specified statutory or bond acquisitions", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s271_745 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [], true⟩,
    ⟨⟨x44, "1", some 0⟩, [⟨.effect, "conservation or scenic easement", "valid though not appurtenant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.effect, "conservation or scenic easement", "valid though assigned to another holder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.effect, "conservation or scenic easement", "valid though not traditional at law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4", some 3⟩, [⟨.effect, "conservation or scenic easement", "valid though imposing negative burden", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5", some 4⟩, [⟨.effect, "conservation or scenic easement", "valid though imposing affirmative obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 5⟩, [⟨.effect, "conservation or scenic easement", "valid though benefit not touching land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7", some 6⟩, [⟨.effect, "conservation or scenic easement", "valid though lacking privity of estate", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s271_755 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [], true⟩,
    ⟨⟨x45, "1/a", some 1⟩, [⟨.right, "burdened property interest owner", "bring action affecting easement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/b", some 2⟩, [⟨.right, "holder of easement", "bring action affecting easement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/c", some 3⟩, [⟨.right, "third-party right holder", "bring action affecting easement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/d", some 4⟩, [⟨.right, "authorized person", "bring action affecting easement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 5⟩, [⟨.power, "court", "modify or terminate easement in equity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s271_765 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.effect, "ORS 271.715 to 271.795", "apply to qualifying interests after 1983", [], [], "created after October 15 1983", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.effect, "ORS 271.715 to 271.795", "apply retroactively if otherwise enforceable", [], ["retroactivity unconstitutional or unlawful"], "created before October 15 1983", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [⟨.effect, "ORS 271.715 to 271.795", "do not invalidate other enforceable interests", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s271_775 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.power, "administering board or body", "make and enforce rules governing easements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_785 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.effect, "burdened real property", "assessed at market value less reduction", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "highway scenic preservation easement", "exempt from assessment and taxation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s271_795 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.purpose, "ORS 271.715 to 271.795", "uniformity among states enacting it", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s271_005, c_s271_080, c_s271_090, c_s271_100, c_s271_110, c_s271_120, c_s271_130, c_s271_140, c_s271_150, c_s271_160, c_s271_170, c_s271_180, c_s271_190, c_s271_200, c_s271_210, c_s271_220, c_s271_230, c_s271_300, c_s271_310, c_s271_320, c_s271_330, c_s271_335, c_s271_340, c_s271_350, c_s271_360, c_s271_375, c_s271_380, c_s271_390, c_s271_400, c_s271_405, c_s271_410, c_s271_420, c_s271_430, c_s271_440, c_s271_445, c_s271_510, c_s271_520, c_s271_530, c_s271_540, c_s271_600, c_s271_715, c_s271_725, c_s271_729, c_s271_735, c_s271_745, c_s271_755, c_s271_765, c_s271_775, c_s271_785, c_s271_795]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s271_005, c_s271_080, c_s271_090, c_s271_100, c_s271_110, c_s271_120, c_s271_130, c_s271_140, c_s271_150, c_s271_160, c_s271_170, c_s271_180, c_s271_190, c_s271_200, c_s271_210, c_s271_220, c_s271_230, c_s271_300, c_s271_310, c_s271_320, c_s271_330, c_s271_335, c_s271_340, c_s271_350, c_s271_360, c_s271_375, c_s271_380, c_s271_390, c_s271_400, c_s271_405, c_s271_410, c_s271_420, c_s271_430, c_s271_440, c_s271_445, c_s271_510, c_s271_520, c_s271_530, c_s271_540, c_s271_600, c_s271_715, c_s271_725, c_s271_729, c_s271_735, c_s271_745, c_s271_755, c_s271_765, c_s271_775, c_s271_785, c_s271_795].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T271.N0
