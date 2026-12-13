import UsLaw.Kernel.Norm
import States.OR.Code.T805.S0

namespace States.OR.Rules.Code.T805.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T805.«s805.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T805.«s805.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T805.«s805.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T805.«s805.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T805.«s805.037»
noncomputable abbrev x5 : Sec := States.OR.Code.T805.«s805.040»
noncomputable abbrev x6 : Sec := States.OR.Code.T805.«s805.045»
noncomputable abbrev x7 : Sec := States.OR.Code.T805.«s805.047»
noncomputable abbrev x8 : Sec := States.OR.Code.T805.«s805.050»
noncomputable abbrev x9 : Sec := States.OR.Code.T805.«s805.060»
noncomputable abbrev x10 : Sec := States.OR.Code.T805.«s805.080»
noncomputable abbrev x11 : Sec := States.OR.Code.T805.«s805.090»
noncomputable abbrev x12 : Sec := States.OR.Code.T805.«s805.092»
noncomputable abbrev x13 : Sec := States.OR.Code.T805.«s805.100»
noncomputable abbrev x14 : Sec := States.OR.Code.T805.«s805.103»
noncomputable abbrev x15 : Sec := States.OR.Code.T805.«s805.105»
noncomputable abbrev x16 : Sec := States.OR.Code.T805.«s805.106»
noncomputable abbrev x17 : Sec := States.OR.Code.T805.«s805.107»
noncomputable abbrev x18 : Sec := States.OR.Code.T805.«s805.110»
noncomputable abbrev x19 : Sec := States.OR.Code.T805.«s805.115»
noncomputable abbrev x20 : Sec := States.OR.Code.T805.«s805.120»
noncomputable abbrev x21 : Sec := States.OR.Code.T805.«s805.200»
noncomputable abbrev x22 : Sec := States.OR.Code.T805.«s805.205»
noncomputable abbrev x23 : Sec := States.OR.Code.T805.«s805.207»
noncomputable abbrev x24 : Sec := States.OR.Code.T805.«s805.210»
noncomputable abbrev x25 : Sec := States.OR.Code.T805.«s805.220»
noncomputable abbrev x26 : Sec := States.OR.Code.T805.«s805.222»
noncomputable abbrev x27 : Sec := States.OR.Code.T805.«s805.225»
noncomputable abbrev x28 : Sec := States.OR.Code.T805.«s805.230»
noncomputable abbrev x29 : Sec := States.OR.Code.T805.«s805.240»
noncomputable abbrev x30 : Sec := States.OR.Code.T805.«s805.250»
noncomputable abbrev x31 : Sec := States.OR.Code.T805.«s805.255»
noncomputable abbrev x32 : Sec := States.OR.Code.T805.«s805.256»
noncomputable abbrev x33 : Sec := States.OR.Code.T805.«s805.260»
noncomputable abbrev x34 : Sec := States.OR.Code.T805.«s805.261»
noncomputable abbrev x35 : Sec := States.OR.Code.T805.«s805.263»
noncomputable abbrev x36 : Sec := States.OR.Code.T805.«s805.264»
noncomputable abbrev x37 : Sec := States.OR.Code.T805.«s805.266»
noncomputable abbrev x38 : Sec := States.OR.Code.T805.«s805.268»
noncomputable abbrev x39 : Sec := States.OR.Code.T805.«s805.272»
noncomputable abbrev x40 : Sec := States.OR.Code.T805.«s805.274»
noncomputable abbrev x41 : Sec := States.OR.Code.T805.«s805.278»
noncomputable abbrev x42 : Sec := States.OR.Code.T805.«s805.279»
noncomputable abbrev x43 : Sec := States.OR.Code.T805.«s805.283»
noncomputable abbrev x44 : Sec := States.OR.Code.T805.«s805.285»
noncomputable abbrev x45 : Sec := States.OR.Code.T805.«s805.287»
noncomputable abbrev x46 : Sec := States.OR.Code.T805.«s805.289»
noncomputable abbrev x47 : Sec := States.OR.Code.T805.«s805.300»
noncomputable abbrev x48 : Sec := States.OR.Code.T805.«s805.310»
noncomputable abbrev x49 : Sec := States.OR.Code.T805.«s805.320»
noncomputable abbrev x50 : Sec := States.OR.Code.T805.«s805.322»
noncomputable abbrev x51 : Sec := States.OR.Code.T805.«s805.340»
noncomputable abbrev x52 : Sec := States.OR.Code.T805.«s805.350»
noncomputable abbrev x53 : Sec := States.OR.Code.T805.«s805.360»
noncomputable abbrev x54 : Sec := States.OR.Code.T805.«s805.370»
noncomputable abbrev x55 : Sec := States.OR.Code.T805.«s805.380»
noncomputable abbrev x56 : Sec := States.OR.Code.T805.«s805.390»
noncomputable abbrev x57 : Sec := States.OR.Code.T805.«s805.400»
noncomputable abbrev x58 : Sec := States.OR.Code.T805.«s805.410»

noncomputable def c_s805_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.permission, "antique vehicle owner", "register vehicle permanently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.procedure, "antique vehicle owner", "apply for permanent antique registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "antique vehicle owner", "pay antique vehicle permanent registration fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.effect, "antique vehicle permanently registered", "subject to use limitations under 805.030", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s805_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.procedure, "owner", "apply for permanent registration of vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.procedure, "owner", "pay permanent registration fee under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.effect, "permanently registered vehicle", "subject to use limitations under ORS 805.030", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s805_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.prohibition, "person", "use permanently registered vehicle outside specified uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.prohibition, "person", "use permanently registered vehicle primarily for transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s805_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "racing activity vehicle", "may be registered only under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "racing activity vehicle", "be registered for permanent registration period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.procedure, "owner", "apply for permanent registration of vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.procedure, "owner", "pay permanent registration fee under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.power, "department", "issue special interest registration plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.effect, "permanently registered vehicle", "subject to use limitations under ORS 805.037", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s805_037 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.prohibition, "person", "use registered racing vehicle outside specified activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.permission, "person", "drive vehicle between home and racetrack", [], [], "", "", "within 90-mile radius of home", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.permission, "person", "test drive vehicle for maintenance or repair", [], [], "", "", "within 30-mile radius of site", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s805_040 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "government-owned vehicles", "subject to regular vehicle registration requirements", [], ["ORS 805.040", "ORS 805.045", "ORS 805.060"], "", "", "", [], ""⟩,
        ⟨.definition, "government-owned vehicle", "vehicle operated under lease by specified government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "registration period", "ownership registration period under ORS 803.400", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "registration", "valid upon transfer to another government agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "government agency", "pay registration fee under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "government agency", "meet pollution control certification requirements", [], ["exempted under ORS 815.300"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.permission, "government agency", "register school buses or activity vehicles under ORS 805.050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.definition, "government-owned vehicles", "vehicles owned by federally recognized Indian tribe", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s805_045 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "issue regular series plates to state vehicle", ["approval granted under ORS 283.390"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "issue wine country plates for Wine Board vehicle", ["approval granted under ORS 283.390", "board requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.effect, "registration period", "same as regular registration period for type", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 5⟩, [⟨.effect, "regular plate fee", "fee established under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 6⟩, [⟨.effect, "wine country plate fee", "regular type fee plus ORS 805.266 surcharge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 7⟩, [⟨.duty, "registrant", "meet pollution control requirements under ORS 815.310", [], ["exempted under ORS 815.300"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7]⟩

noncomputable def c_s805_047 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Department of Transportation", "issue regular series plates to county vehicle", ["requested by county"], [], "", "", "", [], ""⟩,
        ⟨.effect, "registration period", "same as regular registration period for type", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "registration fee", "fee established under ORS 803.420(6)(a)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "registrant", "meet pollution control requirements under ORS 815.310", [], ["exempted under ORS 815.300"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_050 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Department of Transportation", "provide registration for qualifying vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.effect, "vehicle", "must be a motor vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.effect, "vehicle", "used exclusively for authorized school transportation", [], ["ORS 803.600"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.effect, "vehicle", "meet school bus or activity vehicle requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.effect, "vehicle", "owned operated or leased by government or school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 5⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 6⟩, [⟨.prohibition, "department", "register vehicle subject to ORS chapter 825", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 7⟩, [⟨.prohibition, "department", "register vehicle regulated by city under ORS 221.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 8⟩, [⟨.effect, "registered vehicles", "subject to general vehicle registration requirements", [], ["otherwise provided by this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 9⟩, [⟨.effect, "registration period", "ownership registration period under ORS 803.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 10⟩, [⟨.effect, "registration fee", "fee for school vehicles under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/c", some 11⟩, [⟨.duty, "registrant", "meet pollution control requirements under ORS 815.310", [], ["exempted under ORS 815.300"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 12⟩, [], true⟩,
    ⟨⟨x8, "4/a", some 13⟩, [⟨.duty, "department", "suspend or revoke registration", ["used for nonqualifying purposes without trip permit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 14⟩, [⟨.duty, "department", "suspend or revoke registration", ["noncompliant with ORS 820.100 to 820.120"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s805_060 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Department of Transportation", "issue regular series plates for undercover vehicle", ["requested by law enforcement agency"], [], "", "", "", [], ""⟩,
        ⟨.effect, "registration period", "same as regular registration period for type", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "registration fee", "fee established under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Department of Transportation", "enter agreements with other states for plate exchange", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "provide plates of other states to agencies", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "law enforcement agency", "use out-of-state plates instead of regular series plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "registrant", "certify compliance with ORS 815.310", [], ["exempted under ORS 815.300"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s805_080 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "campers", "subject to vehicle code provisions", [], ["specific provisions made for campers"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s805_090 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "nonfarm tractors", "subject to vehicle code provisions for motor trucks", [], ["specific provisions made for tractors"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "nonfarm tractor", "vehicle used other than primarily in agricultural operations", [], ["ORS 803.305", "fixed load vehicle"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s805_092 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Department of Transportation", "adopt minimum safety standards by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.prohibition, "Department of Transportation", "issue registration to noncompliant low-speed or medium-speed electric vehicle", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_100 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Department of Transportation", "provide registration for qualified disabled veterans", [], ["just cause for refusal"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.effect, "registration fee", "one-time fee established under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.power, "department", "limit registrations to number of qualifying household veterans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.prohibition, "department", "register commercial vehicle under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 5⟩, [⟨.effect, "disabled veteran", "disability results from service in US Armed Forces", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 6⟩, [⟨.effect, "disabled veteran", "honorably discharged after 90 days or service-connected injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 7⟩, [⟨.effect, "qualifying veteran", "presents certification letter from US VA or military", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 8⟩, [⟨.effect, "registration period", "exempt from renewal requirement and renewal fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner", "comply with ORS 815.310", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "suspend registration until proof of compliance submitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 9⟩, [⟨.power, "department", "suspend or revoke registration of unqualified person or vehicle", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s805_103 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Department of Transportation", "provide Congressional Medal of Honor registration plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "qualifying recipient", "provides certificate from US Department of Veterans Affairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "registration plates", "considered customized plates under ORS 805.250", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "waive customized plate fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.prohibition, "department", "issue plates if applicant has another issued vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [], true⟩,
    ⟨⟨x14, "5/a", some 5⟩, [⟨.duty, "department", "issue plates with unique background design", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/b", some 6⟩, [⟨.duty, "department", "issue plates with specific configuration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/c", some 7⟩, [⟨.duty, "department", "include words Medal of Honor on plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/d", some 8⟩, [⟨.duty, "department", "include image of Congressional Medal of Honor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/e", some 9⟩, [⟨.effect, "plates", "meet requirements under ORS 803.535", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 10⟩, [⟨.duty, "owner", "remove registration plate upon transfer or total destruction", [], [], "", "", "", [], ""⟩,
        ⟨.right, "recipient", "retain registration plate", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "owner", "place plate on another vehicle without transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 11⟩, [⟨.power, "department", "transfer registration plates to qualifying owner's vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 12⟩, [⟨.duty, "department", "cancel plates issued to unqualified person or vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 13⟩, [⟨.power, "department", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s805_105 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish veterans' recognition registration plate program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "adopt rules on general veteran group qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "adopt rules on circumstances to cease plate issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.power, "Department of Transportation", "adopt rules on proof of veteran status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.power, "Department of Transportation", "adopt rules on proof of Gold Star Family", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "issue Gold Star Family plate to nonqualifying person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 6⟩, [⟨.duty, "Department of Transportation", "collect surcharge of $2.50 per plate annually", [], [], "", "$2.50 per plate", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 7⟩, [⟨.duty, "Department of Transportation", "deposit net surcharge proceeds in ORS 406.050 trust fund", [], ["paragraph (c) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 8⟩, [⟨.right, "veterans' group", "designate account for net surcharge proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "keep records and deposit net proceeds in account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 9⟩, [⟨.duty, "department", "waive surcharge and transfer amount to trust fund", ["Gold Star Family request", "funds available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d/A", some 10⟩, [], true⟩,
    ⟨⟨x15, "2/d/B", some 11⟩, [], true⟩,
    ⟨⟨x15, "2/e", some 12⟩, [⟨.procedure, "department", "make deposits quarterly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 14⟩, [⟨.duty, "Director of Veterans' Affairs", "design plate in consultation with Department of Transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 15⟩, [⟨.duty, "department", "add words or military decal for veterans' group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/c", some 16⟩, [⟨.duty, "department", "add gold star decal and words Gold Star Family", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/d", some 17⟩, [⟨.effect, "veterans' recognition registration plates", "comply with ORS 803.535", [], ["otherwise required by design"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 18⟩, [⟨.duty, "department", "determine number of sets to manufacture", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "cease production if under 500 sets issued", [], [], "", "500 sets", "", [], ""⟩,
        ⟨.effect, "veterans' group plates", "included in total plate count", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 19⟩, [⟨.definition, "sibling", "includes whole, half, adoptive, step, or domestic partner siblings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s805_106 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Director of Veterans' Affairs", "pay anticipated issuance costs to Department of Transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "veterans' group", "pay anticipated costs of group-specific plate", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "create or issue plates before costs paid", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "costs of issuing", "includes computer programming costs and vendor set-up fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_107 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.right, "surviving spouse", "use plates on vehicle or keep as memento", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s805_110 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Department of Transportation", "register motor vehicle for qualifying former POW", [], ["just cause for refusal"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.effect, "vehicle registration fee", "one-time fee under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.prohibition, "Department of Transportation", "register vehicle if household member registered vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.prohibition, "Department of Transportation", "register commercial vehicle or over 10,000 pounds", [], [], "", "loaded weight > 10,000 pounds", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 5⟩, [⟨.definition, "former prisoner of war", "forcibly interned in duty by wartime enemy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 6⟩, [⟨.definition, "former prisoner of war", "forcibly interned under comparable circumstances non-wartime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 7⟩, [⟨.permission, "surviving spouse of former POW", "continue using registration plates or keep them", [], [], "upon death of former POW", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 8⟩, [⟨.power, "Department of Transportation", "suspend or revoke registration", ["owner or vehicle not qualified"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s805_115 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Department of Transportation", "provide registration for active National Guard members", [], ["just cause for refusal"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.effect, "registration or renewal fee", "regular registration fee for vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.permission, "motor vehicle owner", "register vehicle specified in ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.definition, "person eligible for registration", "person certified as active National Guard member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.power, "Department of Transportation", "suspend revoke or refuse renewal", ["owner or vehicle not eligible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 5⟩, [⟨.duty, "Oregon Military Department", "notify Department of Transportation of member termination", [], [], "within 30 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s805_120 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.permission, "owner of fleet of vehicles", "register vehicles as fleet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "fleet-registered vehicles", "subject to regular vehicle code rules", [], ["otherwise provided under this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.duty, "registered owner of fleet", "maintain required number of vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.effect, "fleet registration or renewal", "annual or biennial as determined by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 5⟩, [⟨.effect, "individual fleet vehicle registration", "does not expire while fleet valid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/d", some 6⟩, [⟨.duty, "Department of Transportation", "assign fleet identification and issue fleet identifiers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "establish appropriate form of fleet identification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/e", some 7⟩, [⟨.duty, "registered owner of fleet", "display issued identification on assigned vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/f", some 8⟩, [⟨.duty, "Department of Transportation", "describe vehicles and fleet on cards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/g", some 9⟩, [⟨.procedure, "applicant for fleet registration", "apply in manner determined by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/h", some 10⟩, [⟨.duty, "fleet owner", "maintain records and permit audits inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/i", some 11⟩, [⟨.procedure, "Department of Transportation", "add and transfer fleet vehicles by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/j", some 12⟩, [⟨.duty, "fleet owner", "mark fleet vehicles per department requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/k", some 13⟩, [⟨.power, "Department of Transportation", "adjust fee payments and registration periods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/L", some 14⟩, [⟨.effect, "fleet registration fees", "same as for individually registered vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/m", some 15⟩, [⟨.power, "Department of Transportation", "charge vehicle entry and renewal fees", [], [], "", "", "under ORS 803.420", [], ""⟩], true⟩,
    ⟨⟨x20, "3/n", some 16⟩, [⟨.power, "Department of Transportation", "schedule time for payment of fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/o", some 17⟩, [⟨.duty, "fleet owner", "comply with fleet registration rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/p", some 18⟩, [⟨.duty, "Department of Transportation", "cancel registration if owner noncompliant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/q", some 19⟩, [⟨.permission, "fleet owner", "certify pollution control compliance under ORS 815.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/r", some 20⟩, [⟨.duty, "Department of Transportation", "establish odometer disclosure reporting procedures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "retain odometer information without printing on certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 21⟩, [⟨.permission, "fleet owner", "request fleet registrations expire same month", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/a", some 22⟩, [⟨.duty, "Department of Transportation", "adjust expiration date of all fleet vehicles", ["owner requests single expiration month"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b", some 23⟩, [⟨.duty, "Department of Transportation", "adjust added registered vehicle expiration date", ["vehicle already registered in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/c", some 24⟩, [⟨.duty, "Department of Transportation", "assign corresponding expiration date to added vehicle", ["vehicle never before registered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 25⟩, [⟨.duty, "Department of Transportation", "prorate all registration fees", ["department adjusts or assigns dates"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 26⟩, [⟨.power, "Department of Transportation", "adopt rules for administration of section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s805_200 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "Department of Transportation", "design distinguishing indicia for government-owned vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "design distinguishing indicia for specific vehicles", [], ["ORS 805.040 805.105 or 805.205"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [⟨.prohibition, "person", "transfer distinguishing registration indicia", [], ["otherwise provided", "new owner qualifies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.power, "Department of Transportation", "adopt rules on indicia disposition upon transfer", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "cancel or revoke registration for noncompliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s805_205 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue registration plates for qualifying groups", [], ["subsection (7) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "specify circumstances to cease plate issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "group with issued plates", "file annual qualification statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 4⟩, [⟨.duty, "Department of Transportation", "collect annual surcharge per plate", [], ["paragraphs (b) and (c)", "a:$2.50 to $16 per plate"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 5⟩, [⟨.duty, "Department of Transportation", "collect higher education surcharge per plate", [], [], "", "$8 per plate per year", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 6⟩, [⟨.duty, "Department of Transportation", "collect Share the Road surcharge", [], [], "", "$5 per year", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 7⟩, [⟨.effect, "plates issued under this section", "from current regular issue", [], ["paragraphs (a) and (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a", some 8⟩, [⟨.duty, "Department of Transportation", "include words logo or mascot on request", ["institution of higher education"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 9⟩, [⟨.duty, "Department of Transportation", "include fallen officer decal on request", ["fallen public safety officer group"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 10⟩, [⟨.duty, "Department of Transportation", "cease production if under 500 sets", ["under 500 sets issued in year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 11⟩, [⟨.power, "eligible group", "designate account for net surcharge proceeds", [], ["subsection (6) of this section"], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "keep records and deposit proceeds quarterly", [], [], "at least quarterly", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "deposit into Passenger Rail Transportation Account", ["group specifies no account"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/a", some 13⟩, [⟨.duty, "institution of higher education", "designate general fund account for enrichment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/b", some 14⟩, [⟨.duty, "Department of Transportation", "deposit Share the Road proceeds evenly", [], [], "at least quarterly", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "deposit proceeds into Passenger Rail Account", ["designated accounts cease to exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/c", some 15⟩, [⟨.duty, "Department of Transportation", "deposit Keep Kids Safe proceeds quarterly", [], [], "at least quarterly", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "deposit into Keep Kids Safe Account", ["foundation account ceases to exist"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Early Learning/Care", "distribute Keep Kids Safe moneys to counties", [], [], "beginning of each biennium; a:$1,000 each then pro rata", "", "", [], ""⟩,
        ⟨.duty, "each county", "use moneys solely to reduce abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 16⟩, [⟨.prohibition, "Department of Transportation", "accept new group plate applications", [], [], "on or after August 12, 2015", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s805_207 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.establishment, "Department of Early Learning/Care", "Keep Kids Safe Registration Plate Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Early Learning/Care", "continuously appropriated to distribute to counties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s805_210 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "vehicle of special interest owner", "apply to use special interest plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "vehicle of special interest owner", "maintain as collector item not primary transport", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "vehicle of special interest owner", "supply desired special interest plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "vehicle of special interest owner", "include plates with application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 4⟩, [⟨.power, "Department of Transportation", "determine available special interest plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 5⟩, [], true⟩,
    ⟨⟨x24, "3/a", some 6⟩, [⟨.duty, "special interest registration plates", "be issued by State of Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/b", some 7⟩, [⟨.duty, "special interest registration plates", "have distinctive numbers and characters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/c", some 8⟩, [⟨.duty, "special interest registration plates", "be legible durable and adequate design", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/d", some 9⟩, [⟨.duty, "special interest registration plates", "be from vehicle manufacture year or period", ["from series in current use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 10⟩, [⟨.duty, "Department of Transportation", "grant permission for single plate alone", ["issued in single-plate year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 11⟩, [⟨.power, "Department of Transportation", "affix distinctive sticker to each plate", ["from series in current use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 12⟩, [⟨.power, "Department of Transportation", "approve restored plates", ["fully reflectorized if originally reflectorized"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s805_220 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue elected official plates to official", ["official applies and qualifies"], [], "", "", "", [], ""⟩,
        ⟨.permission, "qualifying elected official", "display plates in lieu of regular plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.effect, "elected official plates", "considered customized plates for ORS 805.250 fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.duty, "Department of Transportation", "assign plates to specific vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.power, "applicant", "obtain plates in addition to regular plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 5⟩, [⟨.prohibition, "person", "transfer plates between vehicles", [], ["as provided by rule"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/e", some 6⟩, [⟨.effect, "elected official plates", "valid for term of office", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "provide validation sticker for subsequent term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/f", some 7⟩, [⟨.permission, "person", "retain plates after term of office", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "plates", "invalid on vehicle while not holding office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 8⟩, [], true⟩,
    ⟨⟨x25, "3/a", some 9⟩, [⟨.effect, "Secretary of State", "qualifies for elected official plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 10⟩, [⟨.effect, "State Treasurer", "qualifies for elected official plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/c", some 11⟩, [⟨.effect, "Members of Legislative Assembly", "qualify for elected official plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/d", some 12⟩, [⟨.effect, "Members of Congressional Delegation", "qualify for elected official plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 13⟩, [⟨.exemption, "Governor vehicle plates", "section does not affect authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 14⟩, [⟨.power, "Department of Transportation", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s805_222 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish special registration program; provide plates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "Department of Transportation", "issue plates to certain registered vehicles", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules for other registered vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.prohibition, "Department of Transportation", "issue plates containing political/religious beliefs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [], true⟩,
    ⟨⟨x26, "4/a", some 4⟩, [⟨.duty, "Department of Transportation", "adopt rules describing general eligibility qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/b", some 5⟩, [⟨.duty, "Department of Transportation", "adopt rules specifying cessation circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/c", some 6⟩, [⟨.duty, "Department of Transportation", "adopt rules requiring annual eligibility statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/d", some 7⟩, [⟨.duty, "Department of Transportation", "adopt rules specifying plate application manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 8⟩, [⟨.duty, "Department of Transportation", "collect $40 surcharge per set", [], [], "", "$40", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "distribute surcharge moneys per subsection (8)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 9⟩, [⟨.duty, "Department of Transportation", "develop unique plate design per entity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "comply with ORS 803.535 design requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 10⟩, [⟨.power, "Department of Transportation", "determine manufacturing quantities for approved plates", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "cease plate production if under threshold", ["fewer than 2,000 issued yearly"], [], "", "2,000 sets", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8", some 11⟩, [⟨.power, "eligible entity", "designate account for net surcharge proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "keep accurate plate issuance records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "deposit net surcharge moneys into account", [], [], "at least quarterly", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "deposit moneys in Rail Account", ["no account specified", "at least quarterly"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s805_225 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "requesting entity", "submit application per department rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.duty, "requesting entity", "pay anticipated plate program costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "refund unneeded program cost payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.duty, "requesting entity", "collect and hold prepaid vouchers", [], [], "", "at least 3,000 vouchers", "", [], ""⟩,
        ⟨.duty, "requesting entity", "submit 3,000 vouchers with fees", ["at least 3,000 received"], [], "", "3,000 vouchers", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 4⟩, [⟨.duty, "Department of Transportation", "begin plate design, production, and issuance", ["entity submits application, costs, vouchers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x27, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x27, "2/c", some 7⟩, [], true⟩,
    ⟨⟨x27, "3", some 8⟩, [⟨.definition, "costs of adding a new plate", "programming costs and vendor set-up fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 9⟩, [⟨.power, "Department of Transportation", "adopt administration and implementation rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s805_230 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.right, "licensed amateur radio resident", "obtain special amateur radio registration plates", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensed amateur radio resident", "submit fee under ORS 805.250", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "former licensee", "return special plates to department", ["radio license revoked or expired"], [], "", "", "", [], ""⟩,
        ⟨.right, "former licensee", "receive regular registration plates in lieu", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_240 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "Department of Transportation", "issue customized registration plates upon request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "comply with ORS 803.535 requirements", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fee for customized plates", "as provided under ORS 805.250", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s805_250 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "registration plate fees", "as established in section or 803.570", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "amateur radio operator plate fee", "$5 fee", [], [], "", "$5", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.effect, "customized plate original/renewal fee", "$50 annual fee", [], [], "", "$50", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.effect, "customized duplicate/replacement plate fee", "$12 fee", [], [], "", "$12", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.exemption, "special interest registration plate", "approved without cost; stickers cost $1", [], [], "", "$1", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 5⟩, [], true⟩,
    ⟨⟨x30, "4/a", some 6⟩, [⟨.effect, "original dealer plate fee", "ORS 803.570 fee only", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b", some 7⟩, [⟨.effect, "replacement dealer plate fee", "$10 per plate; $3 for motorcycles/etc", [], [], "", "$10 or $3", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/c", some 8⟩, [⟨.effect, "additional/renewal dealer plate fee", "$42 per plate; $9 for motorcycles/etc", [], [], "", "$42 or $9", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 9⟩, [⟨.effect, "special vehicle transporter plate fee", "$5 per plate or device", [], [], "", "$5", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s805_255 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish salmon registration plate program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules for other registered vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "Department of Transportation", "collect $7.50 annual surcharge per plate", [], [], "", "$7.50 yearly", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "distribute surcharge as provided in 805.256", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_256 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "Department of Transportation", "transfer half net surcharge to Watershed Fund", [], [], "", "50%", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a/A", some 2⟩, [⟨.purpose, "Watershed Conservation Grant Fund", "protect or restore native salmon habitat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a/B", some 3⟩, [⟨.purpose, "Watershed Conservation Grant Fund", "restore functions by removing migration obstructions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 4⟩, [⟨.appropriation, "State Parks and Recreation Department", "half net surcharge continuously appropriated", [], [], "", "50%", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 5⟩, [⟨.definition, "cost of administration of program", "department expenses above normal plate costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s805_260 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish cultural registration plate program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules for other registered vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "Department of Transportation", "collect $25 surcharge per plate", [], [], "", "$25", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "distribute surcharge as provided in 805.261", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.duty, "Department of Transportation", "design plates with Trust Board consultation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "comply with ORS 803.535 design requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s805_261 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "Department of Transportation", "transfer net surcharge to Cultural Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.definition, "cost of administration of program", "department expenses above normal plate costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_263 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish Crater Lake registration plate program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules for other registered vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "Department of Transportation", "collect $15 surcharge per plate", [], [], "", "$15", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "distribute surcharge as provided in 805.264", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_264 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "Department of Transportation", "transfer net surcharge to Community Foundation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.definition, "cost of administration of program", "department expenses above normal plate costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_266 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish wine country registration plate program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "Department of Transportation", "collect $30 surcharge per set", [], [], "", "$30", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "transfer surcharge moneys per ORS 805.272", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_268 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Department of Transportation", "design plates consulting Commission and Salem", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "Department of Transportation", "comply with ORS 803.535 plate requirements", [], ["as required by subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_272 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Department of Transportation", "deposit net surcharge into Tourism account", [], [], "at least quarterly", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.appropriation, "Oregon Tourism Commission", "net surcharge proceeds continuously appropriated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.definition, "cost of administration of program", "department expenses above normal plate costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s805_274 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.duty, "Oregon Tourism Commission", "distribute half moneys as matching grants", [], [], "", "50%", "", [], ""⟩,
        ⟨.power, "Oregon Tourism Commission", "establish maximum grant amount per biennium", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon Tourism Commission", "fund more than 50% project cost", [], [], "", "at most 50%", "", [], ""⟩,
        ⟨.duty, "matching grant applicant", "show 1:1 match and 50% cash", [], [], "", "1:1 match; 50% cash", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.duty, "Oregon Tourism Commission", "distribute half moneys based on acreage", [], [], "", "50%", "", [], ""⟩,
        ⟨.power, "Oregon Tourism Commission", "designate regional tourism promotion agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Tourism Commission", "require by rule collaboration on plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 3⟩, [⟨.duty, "Oregon Tourism Commission", "submit annual distribution report to Legislature", [], [], "on or before October 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 4⟩, [⟨.power, "Oregon Tourism Commission", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 5⟩, [], true⟩,
    ⟨⟨x40, "4/a", some 6⟩, [⟨.definition, "Mid-Willamette Valley region", "Marion, Polk and Yamhill Counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/b", some 7⟩, [⟨.definition, "Tourism promotion", "meaning given in ORS 320.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/c", some 8⟩, [⟨.definition, "Tourism promotion agency", "meaning given in ORS 320.300", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s805_278 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish Trail Blazers registration plate program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules for other registered vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "Department of Transportation", "collect $40 surcharge per set", [], [], "", "$40", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "distribute surcharge moneys per ORS 805.279", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.permission, "vehicle owner", "transfer plates from vehicle to vehicle", ["department stops issuing plates", "legible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.duty, "Department of Transportation", "include Trail Blazers name or logo", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "design plate in consultation with team", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "final design of plate", "subject to approval by Trail Blazers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "enter into intellectual property agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 4⟩, [⟨.duty, "Department of Transportation", "comply with ORS 803.535 plate requirements", [], ["otherwise required by approved design"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s805_279 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.duty, "Department of Transportation", "transfer net surcharge to Blazers Foundation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Portland Trail Blazers", "responsible for National Basketball Association royalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.duty, "Trail Blazers Foundation", "use surcharge proceeds for youth grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.duty, "Trail Blazers Foundation", "submit annual report to transportation committee", [], [], "each year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s805_283 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish breast cancer awareness plate program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules for other registered vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.duty, "Department of Transportation", "collect $40 surcharge per set", [], [], "", "$40", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "distribute surcharge moneys per ORS 805.285", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.permission, "vehicle owner", "transfer plates from vehicle to vehicle", ["department stops issuing plates", "legible"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s805_285 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.duty, "Department of Transportation", "transfer net surcharge to Health Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.appropriation, "Oregon Health Authority", "deposited moneys continuously appropriated for cancer program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_287 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish Pacific Wonderland plate program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules for plate issuance", [], [], "", "", "vehicles outside ORS 803.420 (6)(a)", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "department", "collect $100 surcharge per plate set", [], [], "when plates issued", "$100", "", [], ""⟩,
        ⟨.procedure, "department", "transfer surcharge moneys under ORS 805.289", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.permission, "vehicle owners", "transfer plates from vehicle to vehicle", ["issuance stopped", "legible and usable"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s805_289 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.procedure, "Department of Transportation", "transfer 50% surcharge to Capitol Foundation", [], [], "", "50%", "", [], ""⟩,
        ⟨.procedure, "Department of Transportation", "transfer 50% surcharge to Historical Society", [], [], "", "50%", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.definition, "cost of administration of the Pacific Wonderland registration plate program", "sum of department expenses above normal costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_300 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.permission, "farmer motor vehicle owner", "apply for and receive farm vehicle registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1", some 0⟩, [⟨.effect, "farm vehicle registration", "application is under ORS 805.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.effect, "farm vehicle registration", "qualification is under ORS 805.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.effect, "farm vehicle registration", "fees are under ORS 803.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 3⟩, [⟨.effect, "farm vehicle registration", "registration period is under ORS 803.415", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 4⟩, [⟨.prohibition, "farm vehicle registrant", "use vehicle outside ORS 805.390 purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6", some 5⟩, [⟨.effect, "farm vehicles", "regulation status under ORS chapter 825", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "7", some 6⟩, [⟨.effect, "farm vehicle registration", "transfer subject to ORS 805.340", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "8", some 7⟩, [⟨.effect, "farm vehicle registration", "cancellation subject to ORS 805.380", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s805_310 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.duty, "applicant", "operate qualifying farm ranch or orchard", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "cooperatives and corporations", "qualify for farm vehicle licenses", ["owned by over 100 shareholders"], [], "", "", "", [], ""⟩,
        ⟨.definition, "shareholder", "meaning given in ORS 60.001", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s805_320 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.duty, "applicant", "certify application in prescribed form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1", some 0⟩, [⟨.duty, "applicant", "provide name and address", [], ["ORS 192.846 participants"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [⟨.duty, "applicant", "provide number of acres from tax statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 2⟩, [⟨.duty, "applicant", "provide type and amount produced annually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4", some 3⟩, [⟨.duty, "applicant", "provide number of trucks and vehicle weight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5", some 4⟩, [], true⟩,
    ⟨⟨x49, "5/a", some 5⟩, [⟨.duty, "applicant", "state vehicle used under ORS 805.390", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5/b", some 6⟩, [⟨.duty, "applicant", "state vehicle not used outside permitted purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5/c", some 7⟩, [⟨.duty, "applicant", "state vehicle is needed in farm operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "6", some 8⟩, [⟨.duty, "applicant", "provide any other required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "7", some 9⟩, [⟨.duty, "applicant", "provide regular registration required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "8", some 10⟩, [⟨.duty, "applicant", "include declaration under penalties for false certification", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s805_322 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.duty, "owner of 4+ axle vehicle", "show satisfaction of ORS 805.320 annually", [], [], "annually", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s805_340 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.duty, "new owner", "reregister vehicle before operating on highway", [], ["qualified under ORS 805.310"], "prior to operation", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s805_350 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [⟨.prohibition, "person", "use farm vehicle outside permitted purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 1⟩, [⟨.penalty, "violator of section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_360 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [⟨.prohibition, "new owner", "operate farm vehicle before properly registering it", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 1⟩, [⟨.right, "person", "register vehicle if qualifications met", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 2⟩, [⟨.penalty, "violator of section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s805_370 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [⟨.prohibition, "person", "knowingly certify falsely on registration application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 1⟩, [⟨.penalty, "violator of section", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s805_380 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "", none⟩, [⟨.power, "Department of Transportation", "investigate and verify registration application information", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "cancel farm vehicle registration", ["violations or disqualification occurs"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "owner", "register canceled vehicle under ORS 805.300", [], [], "one year after cancellation", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s805_390 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "", none⟩, [⟨.effect, "farm registered vehicles", "may only be used as described herein", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1", some 0⟩, [⟨.permission, "farmer", "transport own agricultural commodities or livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/a", some 1⟩, [⟨.effect, "products", "not finished if used in agricultural production", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/b", some 2⟩, [⟨.effect, "products", "not finished if used to produce another", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/c", some 3⟩, [⟨.effect, "products", "not finished if visible character not changed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/d", some 4⟩, [⟨.effect, "products", "not finished if ordinarily requiring further processing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 5⟩, [⟨.permission, "farmer", "conduct transportation incidental to farm operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "3", some 6⟩, [⟨.permission, "farmer", "transport supplies equipment materials consumed on farm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "4", some 7⟩, [⟨.permission, "farmer", "transport farm forest products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "5", some 8⟩, [⟨.permission, "farmer", "transport items for another farmer on exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "6", some 9⟩, [⟨.permission, "farmer", "operate vehicle for farmer or family personal use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "7", some 10⟩, [], true⟩,
    ⟨⟨x56, "7/a", some 11⟩, [⟨.prohibition, "farm vehicle registrant", "transport piling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "7/b", some 12⟩, [⟨.prohibition, "farm vehicle registrant", "transport poles over 30 inches circumference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "7/c", some 13⟩, [⟨.prohibition, "farm vehicle registrant", "transport logs over 8.5 feet length", [], ["logs under 16.5 feet", "16000 lbs"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "8", some 14⟩, [⟨.permission, "farm vehicle registrant", "operate under ORS 825.102 permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "9", some 15⟩, [⟨.permission, "farm vehicle registrant", "partially operate for hire under ORS 825.024", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "10", some 16⟩, [⟨.permission, "farmer", "rent or borrow vehicles to haul own products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "11", some 17⟩, [⟨.permission, "transporting farmer", "transport straw if farmer baled it", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s805_400 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [⟨.permission, "qualifying person", "choose proportional registration in lieu of 805.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/a", some 1⟩, [⟨.duty, "applicant", "submit certified application containing ORS 805.320 info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/b", some 2⟩, [⟨.duty, "department", "issue identification devices", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "determine design by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/c", some 3⟩, [⟨.effect, "identification device", "subject to cancellation under ORS 805.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 4⟩, [], true⟩,
    ⟨⟨x57, "2/a", some 5⟩, [⟨.prohibition, "person", "use vehicle outside ORS 805.390 purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/b", some 6⟩, [⟨.effect, "vehicle", "subject to ORS chapter 825 under 825.024", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s805_410 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "1", some 0⟩, [⟨.power, "Department of Transportation", "investigate proportional registration application information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "cancel identification device", ["operated in violation of limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "cancel identification device", ["falsely certified application"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 3⟩, [⟨.prohibition, "owner", "register canceled vehicle under ORS 805.300", [], [], "one year after cancellation", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s805_010, c_s805_020, c_s805_030, c_s805_035, c_s805_037, c_s805_040, c_s805_045, c_s805_047, c_s805_050, c_s805_060, c_s805_080, c_s805_090, c_s805_092, c_s805_100, c_s805_103, c_s805_105, c_s805_106, c_s805_107, c_s805_110, c_s805_115, c_s805_120, c_s805_200, c_s805_205, c_s805_207, c_s805_210, c_s805_220, c_s805_222, c_s805_225, c_s805_230, c_s805_240, c_s805_250, c_s805_255, c_s805_256, c_s805_260, c_s805_261, c_s805_263, c_s805_264, c_s805_266, c_s805_268, c_s805_272, c_s805_274, c_s805_278, c_s805_279, c_s805_283, c_s805_285, c_s805_287, c_s805_289, c_s805_300, c_s805_310, c_s805_320, c_s805_322, c_s805_340, c_s805_350, c_s805_360, c_s805_370, c_s805_380, c_s805_390, c_s805_400, c_s805_410]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s805_010, c_s805_020, c_s805_030, c_s805_035, c_s805_037, c_s805_040, c_s805_045, c_s805_047, c_s805_050, c_s805_060, c_s805_080, c_s805_090, c_s805_092, c_s805_100, c_s805_103, c_s805_105, c_s805_106, c_s805_107, c_s805_110, c_s805_115, c_s805_120, c_s805_200, c_s805_205, c_s805_207, c_s805_210, c_s805_220, c_s805_222, c_s805_225, c_s805_230, c_s805_240, c_s805_250, c_s805_255, c_s805_256, c_s805_260, c_s805_261, c_s805_263, c_s805_264, c_s805_266, c_s805_268, c_s805_272, c_s805_274, c_s805_278, c_s805_279, c_s805_283, c_s805_285, c_s805_287, c_s805_289, c_s805_300, c_s805_310, c_s805_320].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s805_322, c_s805_340, c_s805_350, c_s805_360, c_s805_370, c_s805_380, c_s805_390, c_s805_400, c_s805_410].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T805.N0
