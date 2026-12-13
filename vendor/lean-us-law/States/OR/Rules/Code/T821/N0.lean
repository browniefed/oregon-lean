import UsLaw.Kernel.Norm
import States.OR.Code.T821.S0

namespace States.OR.Rules.Code.T821.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T821.«s821.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T821.«s821.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T821.«s821.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T821.«s821.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T821.«s821.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T821.«s821.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T821.«s821.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T821.«s821.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T821.«s821.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T821.«s821.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T821.«s821.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T821.«s821.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T821.«s821.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T821.«s821.130»
noncomputable abbrev x14 : Sec := States.OR.Code.T821.«s821.140»
noncomputable abbrev x15 : Sec := States.OR.Code.T821.«s821.142»
noncomputable abbrev x16 : Sec := States.OR.Code.T821.«s821.150»
noncomputable abbrev x17 : Sec := States.OR.Code.T821.«s821.160»
noncomputable abbrev x18 : Sec := States.OR.Code.T821.«s821.165»
noncomputable abbrev x19 : Sec := States.OR.Code.T821.«s821.170»
noncomputable abbrev x20 : Sec := States.OR.Code.T821.«s821.172»
noncomputable abbrev x21 : Sec := States.OR.Code.T821.«s821.174»
noncomputable abbrev x22 : Sec := States.OR.Code.T821.«s821.176»
noncomputable abbrev x23 : Sec := States.OR.Code.T821.«s821.190»
noncomputable abbrev x24 : Sec := States.OR.Code.T821.«s821.191»
noncomputable abbrev x25 : Sec := States.OR.Code.T821.«s821.192»
noncomputable abbrev x26 : Sec := States.OR.Code.T821.«s821.195»
noncomputable abbrev x27 : Sec := States.OR.Code.T821.«s821.200»
noncomputable abbrev x28 : Sec := States.OR.Code.T821.«s821.202»
noncomputable abbrev x29 : Sec := States.OR.Code.T821.«s821.203»
noncomputable abbrev x30 : Sec := States.OR.Code.T821.«s821.204»
noncomputable abbrev x31 : Sec := States.OR.Code.T821.«s821.210»
noncomputable abbrev x32 : Sec := States.OR.Code.T821.«s821.220»
noncomputable abbrev x33 : Sec := States.OR.Code.T821.«s821.230»
noncomputable abbrev x34 : Sec := States.OR.Code.T821.«s821.240»
noncomputable abbrev x35 : Sec := States.OR.Code.T821.«s821.250»
noncomputable abbrev x36 : Sec := States.OR.Code.T821.«s821.260»
noncomputable abbrev x37 : Sec := States.OR.Code.T821.«s821.280»
noncomputable abbrev x38 : Sec := States.OR.Code.T821.«s821.285»
noncomputable abbrev x39 : Sec := States.OR.Code.T821.«s821.290»
noncomputable abbrev x40 : Sec := States.OR.Code.T821.«s821.291»
noncomputable abbrev x41 : Sec := States.OR.Code.T821.«s821.292»
noncomputable abbrev x42 : Sec := States.OR.Code.T821.«s821.293»
noncomputable abbrev x43 : Sec := States.OR.Code.T821.«s821.295»
noncomputable abbrev x44 : Sec := States.OR.Code.T821.«s821.310»
noncomputable abbrev x45 : Sec := States.OR.Code.T821.«s821.320»
noncomputable abbrev x46 : Sec := States.OR.Code.T821.«s821.330»
noncomputable abbrev x47 : Sec := States.OR.Code.T821.«s821.335»

noncomputable def c_s821_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.exemption, "cross-country motor vehicle", "specified equipment prohibitions", ["meets 821.020 and 821.040"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "2", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [⟨.effect, "ORS 816.300", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [⟨.effect, "ORS 816.330", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 6⟩, [⟨.effect, "ORS 816.360", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 7⟩, [⟨.effect, "ORS 815.100", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/e", some 8⟩, [⟨.effect, "ORS 815.115", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/f", some 9⟩, [⟨.effect, "ORS 815.185", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/g", some 10⟩, [⟨.effect, "ORS 815.200", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/h", some 11⟩, [⟨.effect, "ORS 815.040", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/i", some 12⟩, [⟨.effect, "ORS 815.220", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/j", some 13⟩, [⟨.effect, "ORS 815.225", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/k", some 14⟩, [⟨.effect, "ORS 815.230", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/L", some 15⟩, [⟨.effect, "ORS 815.235", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/m", some 16⟩, [⟨.effect, "ORS 815.240", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/n", some 17⟩, [⟨.effect, "ORS 815.250", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/o", some 18⟩, [⟨.effect, "ORS 815.255", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/p", some 19⟩, [⟨.effect, "ORS 815.260", "inapplicable to exempt off-road vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/q", some 20⟩, [⟨.effect, "ORS 814.260 to 814.280", "inapplicable to exempt off-road vehicle", [], ["requirements in 821.202 and 821.203"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s821_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.effect, "ORS 821.010 exemption", "applies to public lands", [], ["areas posted closed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.effect, "ORS 821.010 exemption", "applies to public non-gravel roads", [], ["areas posted closed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.effect, "ORS 821.010 exemption", "applies to designated off-road parking lots", [], ["areas posted closed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.effect, "ORS 821.010 exemption", "applies to designated public 2-lane gravel", [], ["areas posted closed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.effect, "ORS 821.010 exemption", "applies to designated ATV access routes", [], ["areas posted closed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 6⟩, [⟨.exemption, "areas posted closed", "off-road vehicle equipment exemption does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s821_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "State Parks and Recreation Department", "establish required brake types for off-road vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "State Parks and Recreation Department", "establish required flag type for sand operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "State Parks and Recreation Department", "require other safety equipment by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.power, "State Parks and Recreation Department", "adopt muffler noise emission standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s821_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "off-road vehicle operator", "equip vehicle with compliant muffler", [], [], "", "", "ORS 821.020 areas", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "off-road vehicle operator", "equip vehicle with compliant brakes", [], [], "", "", "ORS 821.020 areas", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "off-road vehicle operator", "equip with windshield wiper", ["operated on highway", "tall windshield"], [], "", "", "ORS 821.020 areas", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "off-road vehicle operator", "keep windshield unobstructed", ["operated off highway", "windshield equipped"], [], "", "", "ORS 821.020 areas", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "off-road vehicle operator", "equip vehicle with compliant flag", ["operated on sand"], [], "", "", "ORS 821.020 areas", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.duty, "off-road vehicle operator", "equip vehicle with required safety equipment", [], [], "", "", "ORS 821.020 areas", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [⟨.duty, "off-road vehicle operator", "display headlights and taillights", [], [], "half-hour after sunset to sunrise", "", "ORS 821.020 areas", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 8⟩, [⟨.exemption, "motorcycles and mopeds", "windshield wiper requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 9⟩, [⟨.penalty, "operation without required equipment", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s821_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "local and state agency authority", "limited as imposed under ORS 801.040", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.appropriation, "Department of Transportation", "use snowmobile regulatory fees under ORS 802.110/802.120", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s821_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.permission, "person", "operate Class I-IV ATV on public highways", ["subdivision 1, 2, or 3 holds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s821_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue snowmobile titles under ORS 821.070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.effect, "titling fee provisions", "same for snowmobiles as other vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.effect, "transfer provisions", "same for snowmobiles as other vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.effect, "title content provisions", "same as other vehicles", [], ["department determines inappropriate"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.effect, "title issuance party provisions", "same for snowmobiles as other vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/e", some 5⟩, [⟨.effect, "validity times and requirements", "same for snowmobiles as other vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/f", some 6⟩, [⟨.effect, "ORS 819.010 to 819.040", "same for snowmobiles as other vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/g", some 7⟩, [⟨.power, "Department of Transportation", "apply other vehicle title provisions by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/h", some 8⟩, [⟨.effect, "salvage title provisions", "same for snowmobiles as other vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 9⟩, [⟨.procedure, "applicant for snowmobile title", "apply in form prescribed by department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "require application info; combine with registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 10⟩, [⟨.duty, "certified snowmobile dealers", "accept title applications and fees from purchasers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s821_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "person", "fail to title snowmobile in state", ["owner in state or operating", "untitled under ORS 821.060"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.exemption, "snowmobile", "requirement to title under section", ["owned and operated by US or state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.exemption, "snowmobile", "requirement to title under section", ["owned and operated by this state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.exemption, "snowmobile", "requirement to title under section", ["exempted from registration by ORS 821.090"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 5⟩, [⟨.exemption, "snowmobile", "requirement to title under section", ["new vehicle held by dealer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s821_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue snowmobile registration to qualified owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.procedure, "owner", "complete application in prescribed manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.procedure, "application", "state name and address of each owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.procedure, "application", "contain proof of title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.procedure, "owner", "pay registration fee under ORS 821.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 5⟩, [⟨.duty, "certificated vehicle dealers", "accept snowmobile registration application and fees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules implementing subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 6⟩, [⟨.prohibition, "Department of Transportation", "issue snowmobile registration", [], ["snowmobile titled under ORS 821.060, 821.070"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 7⟩, [⟨.effect, "snowmobile registration and renewal", "valid for two years", [], [], "", "2 years", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 8⟩, [], true⟩,
    ⟨⟨x8, "5/a", some 9⟩, [⟨.duty, "Department of Transportation", "register snowmobile", ["qualification for registration met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/b", some 10⟩, [⟨.duty, "Department of Transportation", "assign registration number to snowmobile", ["qualification for registration met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/c", some 11⟩, [⟨.duty, "Department of Transportation", "issue and deliver registration certificate", ["qualification for registration met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/d", some 12⟩, [⟨.duty, "Department of Transportation", "issue date tag or tags", [], [], "original registration and each renewal", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 13⟩, [⟨.effect, "snowmobile registration", "not valid without validating tag and certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 14⟩, [⟨.duty, "Department of Transportation", "provide procedures for registration renewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 15⟩, [⟨.power, "Department of Transportation", "adopt rules on snowmobile registration procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s821_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.purpose, "section", "establishes exemptions from registration under ORS 821.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.exemption, "snowmobile", "registration requirements", ["owned and operated by US or state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.exemption, "snowmobile", "registration requirements", ["owned and operated by Oregon or locality"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.exemption, "snowmobile", "registration requirements", ["owned by non-resident", "registered out of state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.effect, "subsection 3 exemption", "granted only to extent of reciprocity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.effect, "subsection 3 exemption", "granted for up to 60 days", [], [], "", "up to 60 days", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 5⟩, [⟨.exemption, "snowmobile", "registration requirements", ["operated under ORS 821.130 permit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 6⟩, [⟨.exemption, "snowmobile", "registration requirements", ["operated under ORS 822.040 dealer plates"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 7⟩, [⟨.exemption, "snowmobile", "registration requirements", ["used exclusively in farming, forestry, nursery"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s821_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.prohibition, "person", "operate unregistered snowmobile", ["snowmobile not registered under ORS 821.080"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.other, "ORS 821.090", "establishes exemptions from section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s821_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.prohibition, "snowmobile owner", "fail to renew registration and pay fee", ["in state", "registration expires"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s821_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.prohibition, "owner or operator", "fail to properly display registration numbers", ["numbers unissued, not displayed, or improperly displayed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.procedure, "owner or operator", "permanently affix registration numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.procedure, "owner or operator", "display registration numbers clearly visibly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.procedure, "owner or operator", "display registration numbers in prescribed manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.procedure, "owner or operator", "use painted numbers or decals in contrast", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [⟨.procedure, "owner or operator", "maintain registration numbers in legible condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [⟨.procedure, "owner or operator", "affix validating date tags as prescribed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 7⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s821_130 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "out-of-state snowmobile permit", "vehicle permit granting authority to operate snowmobile", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x13, "2", some 4⟩, [⟨.duty, "Department of Transportation", "establish out-of-state snowmobile permit program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 5⟩, [⟨.effect, "permit program", "issue permits only where registration not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 6⟩, [⟨.effect, "out-of-state permit", "valid for not more than 60 days", [], [], "", "maximum 60 days", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 7⟩, [⟨.procedure, "permit application", "state name and address of each owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 8⟩, [⟨.effect, "permit fees", "as provided under ORS 821.320", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s821_140 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.prohibition, "person", "fail to carry out-of-state permit", ["permit issued", "not carried during operation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s821_142 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.prohibition, "person", "fail to carry out-of-state ATV permit", ["permit issued", "not carried during operation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s821_150 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.prohibition, "person", "operate snowmobile without carrying driver license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.prohibition, "person", "operate snowmobile without carrying operator permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.exemption, "person", "operation without driving privileges prohibition", ["operating while taking course from instructor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [⟨.effect, "operator or owner", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s821_160 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "snowmobile operator permit", "authorizes operation without driver license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "Department of Transportation", "issue permit to safety education qualified person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "Department of Transportation", "adopt rules for courses and permit issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 3⟩, [⟨.effect, "safety education course", "must be given by designated instructor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 4⟩, [⟨.effect, "department rules", "provide for designated instructors and permit issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 5⟩, [⟨.power, "Department of Transportation", "provide for instructors and permits through organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 6⟩, [⟨.exemption, "person", "ORS 821.150 driving privileges requirement", ["operating while taking course from instructor"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s821_165 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.definition, "public lands", "includes private land funded under ORS 390.560", [], [], "", "", "ORS 821.170 to 821.293", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s821_170 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.prohibition, "person 16 or older", "operate Class I ATV on public lands", [], ["holds valid Class I permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.prohibition, "child under 16", "operate Class I ATV on public lands", [], ["conditions met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.duty, "child under 16", "be accompanied by permitted adult 18+", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.duty, "child under 16", "hold valid Class I ATV operator permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 4⟩, [⟨.duty, "child under 16", "meet State Parks rider fit guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 5⟩, [⟨.exemption, "Class I ATV", "section requirements", ["exclusive farm/forestry use", "on owner's land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x19, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x19, "4", some 8⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s821_172 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "person 16 or older", "operate Class III ATV on public lands", [], ["holds valid Class III permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "child under 16", "operate Class III ATV on public lands", [], ["accompanied by permitted adult", "holds permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.duty, "child under 16", "be accompanied by permitted adult 18+", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.duty, "child under 16", "hold valid Class III ATV operator permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.prohibition, "child under 7", "operate Class III ATV on public lands", [], [], "", "under 7 years", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 5⟩, [⟨.exemption, "Class III ATV", "section requirements", ["exclusive farm/forestry use", "on owner's land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/a", some 6⟩, [], true⟩,
    ⟨⟨x20, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x20, "5", some 8⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s821_174 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "person", "operate Class I, III or IV ATV", ["driving privileges suspended or revoked"], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "in violation of ORS 811.175 or 811.182", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s821_176 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.prohibition, "person", "operate Class IV ATV on public lands", [], ["holds valid driver license"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.exemption, "child under 16", "subsection (1) prohibition", ["meets manufacturer age", "accompanied", "holds permit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.effect, "child under 16", "complies with manufacturer minimum age recommendation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.effect, "child under 16", "accompanied by permitted adult 18+", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.effect, "child under 16", "holds Class IV ATV operator permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 5⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 6⟩, [⟨.exemption, "Class IV ATV", "section requirements", ["used exclusively in farming, agricultural, forestry"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 7⟩, [⟨.exemption, "Class IV ATV", "section requirements", ["used on land owned or leased"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 8⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s821_190 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.prohibition, "person", "operate off-road vehicle on highway right-of-way", [], [], "", "", "highway shoulder, bank, median, construction", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.prohibition, "person", "operate off-road vehicle across railroad right-of-way", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 4⟩, [⟨.effect, "ORS 821.190", "applies to snowmobiles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 5⟩, [⟨.effect, "ORS 821.190", "applies to Class I ATVs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 6⟩, [⟨.effect, "ORS 821.190", "applies to unequipped Class II ATVs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/d", some 7⟩, [⟨.effect, "ORS 821.190", "applies to Class III ATVs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/e", some 8⟩, [⟨.effect, "ORS 821.190", "applies to Class IV ATVs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 9⟩, [⟨.other, "ORS 821.055 and 821.200", "establish exemptions from this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 10⟩, [⟨.effect, "operator or owner", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 11⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s821_191 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "person", "operate Class I, II, IV ATV on highway", ["conditions in paragraphs (1)(a) to (1)(f) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "person", "use ATV for agricultural transport", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "person", "hold valid driver license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "person", "comply with posted speed limits; maximum 20mph", [], [], "", "maximum 20 mph", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/d", some 4⟩, [⟨.duty, "person", "operate closely as practicable to right edge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/e", some 5⟩, [⟨.duty, "person", "equip vehicle with lighted headlight and taillight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/f", some 6⟩, [⟨.duty, "person", "display slow-moving vehicle emblem under ORS 815.060", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 7⟩, [⟨.prohibition, "person", "operate agricultural ATV in violation of conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 8⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s821_192 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.prohibition, "person", "operate ATV in violation of posted restrictions", [], [], "", "", "public lands closed or restricted", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s821_195 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.prohibition, "person", "operate ATV without permit and decal", [], [], "", "", "area/trail posted requiring permits and decals", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.exemption, "ATV", "permit and decal requirement", ["reciprocal nonresident", "under 61 consecutive days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.exemption, "ATV", "permit and decal requirement", ["owned and operated by government entity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 4⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s821_200 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.purpose, "section", "establishes exemptions from ORS 821.190", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.permission, "person", "cross highway or railroad right of way", ["meets crossing conditions (1)(a) to (1)(g)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.procedure, "person", "cross at approximately 90 degree angle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.procedure, "person", "cross where no obstruction prevents safe crossing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.procedure, "person", "come to complete stop before entering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.duty, "person", "yield right of way to traffic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/e", some 5⟩, [⟨.procedure, "person", "cross railroad at established public crossing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/f", some 6⟩, [⟨.procedure, "person", "cross highway at intersection or >100ft away", [], [], "", ">100 feet", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/g", some 7⟩, [⟨.duty, "person", "operator under 12 accompanied by adult 18+", ["snowmobile operator under 12"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 8⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 9⟩, [⟨.permission, "person", "operate snowmobile or ATV on highway", ["covered with snow/ice and closed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 10⟩, [⟨.permission, "person", "operate snowmobile or ATV on highway", ["for safe loading or unloading"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 11⟩, [⟨.permission, "person", "operate snowmobile or ATV on highway", ["highway posted to permit operation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/d", some 12⟩, [⟨.permission, "person", "operate snowmobile or ATV on highway", ["emergency when automobile travel impractical"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/e", some 13⟩, [⟨.permission, "person", "operate snowmobile or ATV on highway", ["traveling along designated trail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 14⟩, [], true⟩,
    ⟨⟨x27, "3/a", some 15⟩, [⟨.permission, "person", "operate snowmobile or ATV on railroad", ["right of way posted for operation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 16⟩, [⟨.permission, "person", "operate snowmobile or ATV on railroad", ["in an emergency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/c", some 17⟩, [⟨.permission, "person", "operate snowmobile or ATV on railroad", ["operated by railroad personnel or contractor"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s821_202 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.prohibition, "person under 18", "ride ATV without fastened motorcycle helmet", [], [], "", "", "public premises or highway", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.prohibition, "person 18 or older", "ride ATV without fastened motorcycle helmet", [], [], "", "", "designated ATV highway access route", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 4⟩, [⟨.exemption, "ATV rider", "helmet requirement", ["exclusive farm, forestry, or nursery use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 5⟩, [⟨.exemption, "ATV rider", "helmet requirement", ["on land owned or leased"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 6⟩, [⟨.exemption, "ATV rider", "helmet requirement", ["registered Class II with roof/roll bar"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 7⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s821_203 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.prohibition, "person", "carry passenger under 18 without fastened helmet", [], [], "", "", "open premises or highway", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.prohibition, "parent, guardian or custodian", "allow child under 18 ride without helmet", [], [], "", "", "open premises or highway", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 4⟩, [⟨.exemption, "all-terrain vehicle", "helmet requirement", ["exclusive farming, forestry, nursery operations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 5⟩, [⟨.exemption, "all-terrain vehicle", "helmet requirement", ["used on vehicle owner's land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 6⟩, [⟨.exemption, "all-terrain vehicle", "helmet requirement", ["Class II registered", "has roof or roll bar"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 7⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s821_204 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "enforcement officer", "issue citation to parent, guardian or custodian", ["child 11 or younger violates 821.202"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.permission, "enforcement officer", "issue citation to child or to parent", ["child 12 to 17 violates 821.202"], ["to both"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s821_210 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.prohibition, "person", "operate snowmobile without lighted head and taillight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.prohibition, "person", "operate snowmobile without adequate braking device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/c", some 3⟩, [⟨.prohibition, "person", "operate snowmobile without adequate muffling device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 4⟩, [⟨.duty, "Department of State Police", "establish noise level testing procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 5⟩, [⟨.permission, "racing snowmobile operator", "use bypass or cutout device", [], [], "", "", "designated racing area", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 6⟩, [⟨.effect, "snowmobile owner or operator", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 7⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s821_220 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.prohibition, "person", "operate all-terrain vehicle without adequate brake", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.prohibition, "person", "operate all-terrain vehicle without operating muffler", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 3⟩, [⟨.duty, "Parks and Recreation Department", "establish noise level testing procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 4⟩, [⟨.duty, "racing ATV operator", "comply with motor sports regulations", [], [], "", "", "designated racing area", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 5⟩, [⟨.effect, "all-terrain vehicle owner, operator", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 6⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s821_230 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.prohibition, "person", "operate ATV during limited visibility unlighted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.exemption, "all-terrain vehicle", "headlight or taillight equipment requirement", [], ["operated during limited visibility"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s821_240 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.prohibition, "person", "operate snowmobile or ATV carrying loaded weapon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.exemption, "concealed handgun licensee", "prohibition on operating while carrying firearm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.exemption, "law enforcement officer", "prohibition on operating while carrying weapon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 4⟩, [⟨.exemption, "retired law enforcement officer", "prohibition on operating while carrying weapon", [], ["convicted of disqualifying offense"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 5⟩, [], true⟩,
    ⟨⟨x34, "3/a", some 6⟩, [⟨.definition, "unloaded", "no live cartridge in aligned chamber", [], [], "", "", "revolver", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 7⟩, [⟨.definition, "unloaded", "not capped or primed", [], [], "", "", "muzzle-loader", [], ""⟩], true⟩,
    ⟨⟨x34, "3/c", some 8⟩, [⟨.definition, "unloaded", "no live cartridge in chamber", [], [], "", "", "other firearms", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 9⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s821_250 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.prohibition, "owner or person in control", "authorize incapable person crossing highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.prohibition, "owner or person in control", "authorize intoxicated person crossing highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [⟨.effect, "snowmobile or ATV operator, owner", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s821_260 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.prohibition, "person", "harass or chase animals from snowmobile, ATV", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.prohibition, "person", "hunt from snowmobile or ATV", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [], true⟩,
    ⟨⟨x36, "2/a", some 4⟩, [⟨.exemption, "Fish and Wildlife Commission officers", "hunting and harassing prohibition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 5⟩, [⟨.exemption, "commission contractors", "hunting and harassing prohibition", [], [], "", "", "performance of duties", [], ""⟩], true⟩,
    ⟨⟨x36, "2/c", some 6⟩, [⟨.exemption, "research permit holders", "hunting and harassing prohibition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 7⟩, [⟨.effect, "snowmobile or ATV operator, owner", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 8⟩, [⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s821_280 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.prohibition, "person", "operate snowmobile or ATV causing environmental damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.effect, "snowmobile or ATV owner, operator", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s821_285 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.prohibition, "person", "operate Class III ATV damaging trees, crops", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.effect, "Class III ATV owner, operator", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s821_290 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], true⟩,
    ⟨⟨x39, "1/a", some 1⟩, [⟨.prohibition, "person", "operate snowmobile or ATV at unreasonable speed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/b", some 2⟩, [⟨.prohibition, "person", "operate snowmobile or ATV negligently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 3⟩, [⟨.effect, "snowmobile or ATV owner, operator", "may be liable under ORS 821.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 4⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s821_291 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child operating Class I without permit", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child operating Class I unaccompanied", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 3⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child operating Class I violating fit", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 4⟩, [], true⟩,
    ⟨⟨x40, "2/a", some 5⟩, [⟨.exemption, "Class I all-terrain vehicle", "section requirements", ["exclusive farming, forestry, nursery operations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/b", some 6⟩, [⟨.exemption, "Class I all-terrain vehicle", "section requirements", ["used on vehicle owner's land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 7⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s821_292 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child 7-15 operating unaccompanied", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child 7-15 operating without permit", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 3⟩, [], true⟩,
    ⟨⟨x41, "2/a", some 4⟩, [⟨.exemption, "Class III all-terrain vehicle", "section requirements", ["exclusive farming, forestry, nursery operations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/b", some 5⟩, [⟨.exemption, "Class III all-terrain vehicle", "section requirements", ["used on vehicle owner's land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 6⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s821_293 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child operating Class IV without permit", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child operating Class IV unaccompanied", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child operating below manufacturer age", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x42, "1/d", some 4⟩, [⟨.prohibition, "parent, guardian or custodian", "permit child operating Class IV violating fit", [], [], "", "", "public lands", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 5⟩, [], true⟩,
    ⟨⟨x42, "2/a", some 6⟩, [⟨.exemption, "Class IV all-terrain vehicle", "section requirements", ["exclusive farming, forestry, nursery operations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 7⟩, [⟨.exemption, "Class IV all-terrain vehicle", "section requirements", ["used on vehicle owner's land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 8⟩, [⟨.penalty, "violator", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s821_295 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.prohibition, "person", "operate ATV on groomed or ski trail", [], [], "designated snow use period", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.exemption, "emergency vehicles and grooming equipment", "prohibition on operating in snow area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s821_310 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.effect, "snowmobile or ATV owner, operator", "liable for treble property damages", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "treble liability", "is in addition to other penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s821_320 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], true⟩,
    ⟨⟨x45, "1", some 0⟩, [⟨.appropriation, "Department of Transportation", "snowmobile registration fee", [], [], "", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.appropriation, "Department of Transportation", "snowmobile registration renewal fee", [], [], "", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.appropriation, "Department of Transportation", "snowmobile out-of-state permit fee", [], [], "", "$7", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s821_330 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.duty, "Oregon Transportation Commission", "designate ATV highway access routes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.duty, "Oregon Transportation Commission", "consult advisory committee before designating routes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [⟨.effect, "access route operating authority", "effective upon posting of notice signs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s821_335 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.establishment, "state", "All-Terrain Vehicle Highway Access Routes Committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.effect, "committee", "consists of seven members", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x47, "3/a/A", some 4⟩, [⟨.power, "Parks and Recreation Director", "appoint two ATV user representatives", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/a/B", some 5⟩, [⟨.power, "Parks and Recreation Director", "appoint one city or county representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/a/C", some 6⟩, [⟨.power, "Parks and Recreation Director", "appoint one law enforcement representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/a/D", some 7⟩, [⟨.power, "Parks and Recreation Director", "appoint one public representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/a/E", some 8⟩, [⟨.power, "Parks and Recreation Director", "appoint one nonvoting department representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/b", some 9⟩, [⟨.power, "Director of Transportation", "appoint one nonvoting department representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 10⟩, [], true⟩,
    ⟨⟨x47, "4/a", some 11⟩, [⟨.duty, "committee", "accept and evaluate proposed access routes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/b", some 12⟩, [⟨.duty, "committee", "conduct field reviews and consult stakeholders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/b/A", some 13⟩, [], true⟩,
    ⟨⟨x47, "4/b/B", some 14⟩, [], true⟩,
    ⟨⟨x47, "4/b/C", some 15⟩, [], true⟩,
    ⟨⟨x47, "4/b/D", some 16⟩, [], true⟩,
    ⟨⟨x47, "4/b/E", some 17⟩, [], true⟩,
    ⟨⟨x47, "4/b/F", some 18⟩, [], true⟩,
    ⟨⟨x47, "4/c", some 19⟩, [⟨.duty, "committee", "conduct public meeting on proposed route", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/d", some 20⟩, [⟨.duty, "committee", "submit report to department and commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 21⟩, [], true⟩,
    ⟨⟨x47, "5/a", some 22⟩, [⟨.duty, "committee", "consider connectivity need in recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5/b", some 23⟩, [⟨.duty, "committee", "consider minimizing adverse landowner effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5/c", some 24⟩, [⟨.duty, "committee", "consider road conditions in recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5/d", some 25⟩, [⟨.duty, "committee", "consider local community desire for routes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5/e", some 26⟩, [⟨.duty, "committee", "consider consistency with adjacent local use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5/f", some 27⟩, [⟨.duty, "committee", "consider safety in recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5/g", some 28⟩, [⟨.duty, "committee", "consider other important factors in recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6", some 29⟩, [⟨.effect, "voting majority", "constitutes quorum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "7", some 30⟩, [⟨.effect, "official committee action", "requires approval of voting majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "8", some 31⟩, [⟨.duty, "committee", "elect one member as chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "9", some 32⟩, [⟨.duty, "appointing authority", "appoint to fill vacancy immediately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "10", some 33⟩, [⟨.procedure, "committee", "meet upon call of chair or majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "11", some 34⟩, [⟨.power, "committee", "adopt operating rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "12", some 35⟩, [⟨.duty, "Parks and Recreation Department", "provide staff support to committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "13", some 36⟩, [⟨.exemption, "committee members", "compensation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "committee members", "be reimbursed for travel expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "14", some 37⟩, [⟨.duty, "Parks and Recreation Department", "assist committee and furnish information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37]⟩

noncomputable def all : List Coverage := [c_s821_010, c_s821_020, c_s821_030, c_s821_040, c_s821_050, c_s821_055, c_s821_060, c_s821_070, c_s821_080, c_s821_090, c_s821_100, c_s821_110, c_s821_120, c_s821_130, c_s821_140, c_s821_142, c_s821_150, c_s821_160, c_s821_165, c_s821_170, c_s821_172, c_s821_174, c_s821_176, c_s821_190, c_s821_191, c_s821_192, c_s821_195, c_s821_200, c_s821_202, c_s821_203, c_s821_204, c_s821_210, c_s821_220, c_s821_230, c_s821_240, c_s821_250, c_s821_260, c_s821_280, c_s821_285, c_s821_290, c_s821_291, c_s821_292, c_s821_293, c_s821_295, c_s821_310, c_s821_320, c_s821_330, c_s821_335]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s821_010, c_s821_020, c_s821_030, c_s821_040, c_s821_050, c_s821_055, c_s821_060, c_s821_070, c_s821_080, c_s821_090, c_s821_100, c_s821_110, c_s821_120, c_s821_130, c_s821_140, c_s821_142, c_s821_150, c_s821_160, c_s821_165, c_s821_170, c_s821_172, c_s821_174, c_s821_176, c_s821_190, c_s821_191, c_s821_192, c_s821_195, c_s821_200, c_s821_202, c_s821_203, c_s821_204, c_s821_210, c_s821_220, c_s821_230, c_s821_240, c_s821_250, c_s821_260, c_s821_280, c_s821_285, c_s821_290, c_s821_291, c_s821_292, c_s821_293].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s821_295, c_s821_310, c_s821_320, c_s821_330, c_s821_335].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T821.N0
