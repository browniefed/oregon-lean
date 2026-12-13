import UsLaw.Kernel.Norm
import States.OR.Code.T820.S0

namespace States.OR.Rules.Code.T820.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T820.«s820.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T820.«s820.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T820.«s820.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T820.«s820.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T820.«s820.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T820.«s820.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T820.«s820.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T820.«s820.100»
noncomputable abbrev x8 : Sec := States.OR.Code.T820.«s820.105»
noncomputable abbrev x9 : Sec := States.OR.Code.T820.«s820.110»
noncomputable abbrev x10 : Sec := States.OR.Code.T820.«s820.120»
noncomputable abbrev x11 : Sec := States.OR.Code.T820.«s820.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T820.«s820.140»
noncomputable abbrev x13 : Sec := States.OR.Code.T820.«s820.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T820.«s820.160»
noncomputable abbrev x15 : Sec := States.OR.Code.T820.«s820.170»
noncomputable abbrev x16 : Sec := States.OR.Code.T820.«s820.180»
noncomputable abbrev x17 : Sec := States.OR.Code.T820.«s820.190»
noncomputable abbrev x18 : Sec := States.OR.Code.T820.«s820.200»
noncomputable abbrev x19 : Sec := States.OR.Code.T820.«s820.210»
noncomputable abbrev x20 : Sec := States.OR.Code.T820.«s820.220»
noncomputable abbrev x21 : Sec := States.OR.Code.T820.«s820.300»
noncomputable abbrev x22 : Sec := States.OR.Code.T820.«s820.320»
noncomputable abbrev x23 : Sec := States.OR.Code.T820.«s820.330»
noncomputable abbrev x24 : Sec := States.OR.Code.T820.«s820.340»
noncomputable abbrev x25 : Sec := States.OR.Code.T820.«s820.350»
noncomputable abbrev x26 : Sec := States.OR.Code.T820.«s820.360»
noncomputable abbrev x27 : Sec := States.OR.Code.T820.«s820.370»
noncomputable abbrev x28 : Sec := States.OR.Code.T820.«s820.380»
noncomputable abbrev x29 : Sec := States.OR.Code.T820.«s820.400»
noncomputable abbrev x30 : Sec := States.OR.Code.T820.«s820.520»
noncomputable abbrev x31 : Sec := States.OR.Code.T820.«s820.570»

noncomputable def c_s820_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "motor vehicle", "subject to safety regulation", ["employer-furnished", "transports workers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.effect, "employer", "must employ or use two+ workers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.effect, "workers", "may be any compensated individuals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.effect, "place of employment", "location where workers perform labor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.effect, "vehicles", "may include passenger automobiles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 5⟩, [⟨.permission, "worker transport buses", "be subject to additional bus safety regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 6⟩, [⟨.power, "Department of Consumer and Business Services", "concurrent jurisdiction with DOT over rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.effect, "vehicles in this section", "in addition to ORS 820.020 vehicles", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s820_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "nonprofit passenger vehicles for hire", "subject to safety regulation under ORS 820.030-820.070", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s820_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Department of Transportation", "make and enforce vehicle safety code rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.procedure, "Department of Transportation", "establish minimum standards for vehicle construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.procedure, "Department of Transportation", "establish minimum standards for vehicle operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.procedure, "Department of Transportation", "establish minimum standards for passenger safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.duty, "Department of Transportation", "invite participation of interested organizations and agencies", [], [], "before drafting safety code", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "consider suggestions and prepare tentative draft", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x2, "3/a/A", some 7⟩, [⟨.duty, "Department of Transportation", "publish notices of hearings in newspapers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/B", some 8⟩, [⟨.duty, "Department of Transportation", "distribute copies of tentative draft widely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 9⟩, [⟨.right, "any individuals or groups", "participate in hearings and submit comments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 10⟩, [⟨.duty, "Department of Transportation", "give notice of code adoption like hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 11⟩, [⟨.duty, "Department of Transportation", "distribute copies of safety code widely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 12⟩, [⟨.power, "Department of Transportation", "amend safety code at any time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 13⟩, [⟨.effect, "notice defect or inaccuracy", "shall not invalidate safety code or amendment", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s820_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Department of Transportation", "inspect vehicles subject to safety code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Superintendent of State Police", "assist department in inspections", ["upon request"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s820_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Department of Transportation", "serve safety order upon noncomplying owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Department of Transportation", "order repairs, additions, or safeguards required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "Department of Transportation", "order that driver satisfy minimum standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.right, "aggrieved person", "appeal order under ORS 183.480", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.penalty, "violator of order", "subject to penalty under ORS 820.060", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s820_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "owner or operator", "maintain and operate worker vehicle safely", [], [], "", "", "ORS 820.010 vehicles", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "owner or operator", "maintain and operate vehicle safely", [], [], "", "", "ORS 820.020 vehicles", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [⟨.effect, "vehicle owner", "commits owner violation of safety code", ["violates order under ORS 820.050"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [⟨.effect, "vehicle owner", "commits owner violation of safety code", ["violates safety code under ORS 820.030"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s820_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "driver", "commits driver violation of safety code", ["operates vehicle in violation of code"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s820_100 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "State Board of Education", "adopt and enforce school vehicle standards", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Board of Education", "authorize pre-April 1, 1977 school buses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "governing board of public university", "adopt standards for school vehicles", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "governing board of public university", "authorize pre-April 1, 1977 school buses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "State Board of Education", "adopt and enforce stop arm standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "State Board of Education", "adopt and enforce stop arm camera standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [], true⟩,
    ⟨⟨x7, "5/a", some 5⟩, [⟨.duty, "State Board of Education", "make standards consistent with statutory requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 6⟩, [⟨.duty, "State Board of Education", "make standards consistent with national standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/c", some 7⟩, [⟨.permission, "State Board of Education", "include different requirements for different vehicle classes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/d", some 8⟩, [⟨.permission, "State Board of Education", "include exemptions under ORS 820.150", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s820_105 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.permission, "school buses", "be equipped with octagonal mechanical stop arm", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "school bus stop arms", "have two alternately flashing red lights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s820_110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "State Board of Education", "adopt rules for driver qualifications and reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "governing board of public university", "adopt separate driver standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.effect, "rules and standards", "subject to ORS 820.190 and 820.200", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.duty, "State Board of Education", "make rules consistent with statutory requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 5⟩, [⟨.permission, "State Board of Education", "include different requirements for vehicle classes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/d", some 6⟩, [⟨.permission, "State Board of Education", "include exemptions under ORS 820.150", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 7⟩, [⟨.duty, "Department of Transportation", "notify Department of Education of endorsement suspension", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s820_120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "State Board of Education", "adopt rules for school vehicle inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "governing board of public university", "adopt separate inspection standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 3⟩, [⟨.effect, "rules and standards", "subject to vehicle safety and inspection statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 4⟩, [⟨.permission, "State Board of Education", "include different requirements for vehicle classes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 5⟩, [⟨.permission, "State Board of Education", "include exemptions under ORS 820.150", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s820_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "Department of Transportation", "issue registration for conforming school bus", ["notified vehicle conforms and is safe"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "State Board of Education", "may provide notification for regulated vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "public university governing board", "may provide notification for jurisdictional vehicles", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s820_140 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Department of Transportation", "revoke school bus registration", ["vehicle not maintained per standards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Department of Transportation", "revoke school bus registration", ["vehicle not operated safely over highways"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s820_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "State Board of Education", "establish classes of exempt vehicles by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "governing board of public university", "adopt separate standards for jurisdiction vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 3⟩, [⟨.effect, "exemption under section", "may be based on capacity or use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 4⟩, [⟨.prohibition, "State Board or governing board", "establish exemption for vehicle marked school bus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 5⟩, [⟨.effect, "vehicle determined not school bus", "not school bus under ORS 801.460", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "partial exemption under section", "may remove vehicle from school bus provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/d", some 6⟩, [⟨.effect, "vehicle determined not school activity vehicle", "not school activity vehicle under 801.455", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "partial exemption under section", "may remove vehicle from activity vehicle provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/e", some 7⟩, [⟨.duty, "boards", "consider student safety when adopting rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s820_160 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.prohibition, "person", "display words School Bus on vehicle", [], ["transporting school children to/from school/activity"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.prohibition, "person", "display words School Bus on vehicle", [], ["vehicle complies with ORS 820.100-820.120"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [⟨.penalty, "illegal display of school bus markings", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s820_170 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.prohibition, "person", "display School Bus unless properly marked front/rear", [], [], "", "letters 8 inches high", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.penalty, "improper school bus markings", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s820_180 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.prohibition, "person", "operate or permit noncompliant school vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.prohibition, "person", "cause or permit school vehicle overcrowding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.prohibition, "person", "operate or permit pre-April 1977 bus", [], [], "manufactured before April 1 1977", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.exemption, "person", "overcrowding violation", ["due to unforeseen or unusual circumstances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [⟨.penalty, "unsafe school vehicle operation", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s820_190 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.prohibition, "minor under 18", "drive school bus transporting pupils", [], [], "", "under 18 years", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.prohibition, "minor under 18", "drive school activity vehicle transporting pupils", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.prohibition, "minor under 18", "drive public agency vehicle transporting pupils", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.prohibition, "minor under 18", "drive certain private passenger-carrying vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 5⟩, [⟨.penalty, "minor operating school vehicle", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s820_200 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "minor under 21", "drive public passenger-carrying motor vehicle", [], [], "", "under 21 years", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.penalty, "minor operating public passenger vehicle", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s820_210 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.exemption, "golf carts", "vehicle code registration requirements", ["operated under ORS 810.070 ordinance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.exemption, "golf carts or similar vehicles", "vehicle code registration requirements", ["operated by disabled", "15 mph max"], [], "", "at most 15 mph", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.right, "person", "drive golf carts on designated highway portions", ["under ORS 810.070 ordinance", "local rules"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s820_220 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "person with disability", "operate low-speed vehicle on certain highways", [], [], "", "over 25 mph", "speed designation over 25 mph", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.penalty, "operation in prohibited area", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s820_300 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.permission, "emergency vehicle or ambulance driver", "park or stand disregarding prohibitions", [], ["ORS 820.320 conditions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.permission, "emergency vehicle or ambulance driver", "proceed past red signal or stop sign", [], ["ORS 820.320 conditions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.permission, "emergency vehicle or ambulance driver", "exceed designated speed limits", [], ["ORS 820.320 conditions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.permission, "emergency vehicle or ambulance driver", "disregard movement or turning regulations", [], ["ORS 820.320 conditions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 5⟩, [⟨.permission, "emergency vehicle or ambulance driver", "proceed past flashing bus safety lights", ["driver stops", "meets conditions", "with caution"], ["ORS 820.320 conditions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e/A", some 6⟩, [], true⟩,
    ⟨⟨x21, "1/e/B", some 7⟩, [], true⟩,
    ⟨⟨x21, "2", some 8⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 9⟩, [⟨.duty, "emergency vehicle or ambulance driver", "drive with due regard for safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 10⟩, [⟨.effect, "section provisions", "not defense for criminal negligence or recklessness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 11⟩, [⟨.duty, "emergency vehicle or ambulance driver", "comply with ORS 811.155", [], ["specifically provided in section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s820_320 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.permission, "emergency vehicle or ambulance driver", "exercise privileges only when responding", [], ["returning from emergency"], "", "", "", [], ""⟩,
        ⟨.permission, "driver of emergency vehicle", "exercise privileges when in pursuit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "emergency vehicle or ambulance driver", "use visual signal with warning lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "emergency vehicle or ambulance driver", "use audible signal meeting ORS 820.370", ["proceeding past stop light or sign"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.prohibition, "emergency vehicle or ambulance driver", "use audible signal when parking/standing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e", some 5⟩, [⟨.duty, "emergency vehicle or ambulance driver", "first stop vehicle before proceeding past bus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e/A", some 6⟩, [⟨.duty, "emergency vehicle or ambulance driver", "determine no bus passengers remain on roadway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e/B", some 7⟩, [⟨.duty, "emergency vehicle or ambulance driver", "proceed with caution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/f", some 8⟩, [⟨.duty, "emergency vehicle or ambulance driver", "slow down as necessary for safe operation", ["proceeding past stop light or sign"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/g", some 9⟩, [⟨.prohibition, "emergency vehicle or ambulance driver", "exceed designated speed limit endangering safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 10⟩, [⟨.exemption, "driver of emergency police vehicle", "visual or audible signal requirements", ["signal would hamper offender apprehension"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 11⟩, [⟨.penalty, "illegal emergency vehicle or ambulance operation", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s820_330 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "ambulance driver", "make and sign record under 820.340", ["used in emergency situation"], [], "within 24 hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "owner of ambulance", "preserve required record for seven years", [], [], "not less than 7 years", "7 years", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.duty, "custodian of ambulance record", "make record available to district attorney", ["upon demand", "investigating 820.320 violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [⟨.duty, "custodian of ambulance record", "make record available to OHA representative", ["upon demand", "ascertaining EMS provider identities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 5⟩, [⟨.exemption, "person or ambulance", "section application", ["exempted by ORS 682.035 or 682.079"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 6⟩, [⟨.effect, "authority of political subdivisions", "limited under ORS 682.031", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 7⟩, [⟨.penalty, "failure regarding ambulance records", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s820_340 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "ambulance record", "contain time and date of service request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "ambulance record", "contain names of driver and providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "ambulance record", "contain name and address of transportee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.duty, "ambulance record", "contain reason life jeopardized by delay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [⟨.duty, "ambulance record", "contain pickup location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 5⟩, [⟨.duty, "ambulance record", "contain requester name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 6⟩, [⟨.duty, "ambulance record", "contain begin and end times of service", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s820_350 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Department of Transportation", "prescribe required warning lights for ambulances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.effect, "enforcement of requirements", "provided under ORS 820.360", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s820_360 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.prohibition, "person", "drive or permit noncompliant ambulance", [], [], "", "", "on any highway", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.exemption, "person or ambulance", "section application", ["exempted under ORS 682.035 or 682.079"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.effect, "authority of political subdivisions", "limited under ORS 682.031", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.penalty, "illegal ambulance lighting equipment", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s820_370 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "Department of Transportation", "prescribe sirens or audible signals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "enforcement of requirements", "provided under ORS 820.380", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s820_380 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.prohibition, "person", "drive or permit noncompliant emergency vehicle/ambulance", [], [], "", "", "on any highway", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.exemption, "ambulance or owner/operator", "section application", ["exempted under ORS 682.035 or 682.079"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "authority of political subdivisions", "limited under ORS 682.031", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.penalty, "illegal sirens offense", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s820_400 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.duty, "operator of implement of husbandry", "drive as close as practicable to right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.duty, "operator of implement of husbandry", "operate headlights, clearance lights, reflectors, taillight", ["during hours of darkness"], [], "", "2 headlights", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.prohibition, "person", "operate image display device in vehicle", ["vehicle operated on highway"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/d", some 4⟩, [⟨.duty, "operator of implement of husbandry", "display slow-moving vehicle emblem when driven", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 5⟩, [⟨.penalty, "unlawful operation of implement of husbandry", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s820_520 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "trailer owner", "register and license as travel/special trailer", ["ceases ad valorem manufactured structure assessment"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s820_570 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.prohibition, "person", "move manufactured structure without trip permit", [], ["vehicle transporters under ORS 822.310"], "", "", "highway of state", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.prohibition, "person", "fail to display trip permit on rear", ["trip permit required for move"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/c", some 3⟩, [⟨.prohibition, "person", "move manufactured structure without completed permit", ["trip permit required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 4⟩, [⟨.penalty, "violating trip permit requirements", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s820_010, c_s820_020, c_s820_030, c_s820_040, c_s820_050, c_s820_060, c_s820_070, c_s820_100, c_s820_105, c_s820_110, c_s820_120, c_s820_130, c_s820_140, c_s820_150, c_s820_160, c_s820_170, c_s820_180, c_s820_190, c_s820_200, c_s820_210, c_s820_220, c_s820_300, c_s820_320, c_s820_330, c_s820_340, c_s820_350, c_s820_360, c_s820_370, c_s820_380, c_s820_400, c_s820_520, c_s820_570]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s820_010, c_s820_020, c_s820_030, c_s820_040, c_s820_050, c_s820_060, c_s820_070, c_s820_100, c_s820_105, c_s820_110, c_s820_120, c_s820_130, c_s820_140, c_s820_150, c_s820_160, c_s820_170, c_s820_180, c_s820_190, c_s820_200, c_s820_210, c_s820_220, c_s820_300, c_s820_320, c_s820_330, c_s820_340, c_s820_350, c_s820_360, c_s820_370, c_s820_380, c_s820_400, c_s820_520, c_s820_570].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T820.N0
