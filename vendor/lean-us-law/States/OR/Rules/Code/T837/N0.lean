import UsLaw.Kernel.Norm
import States.OR.Code.T837.S0

namespace States.OR.Rules.Code.T837.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T837.«s837.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T837.«s837.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T837.«s837.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T837.«s837.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T837.«s837.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T837.«s837.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T837.«s837.050»
noncomputable abbrev x7 : Sec := States.OR.Code.T837.«s837.055»
noncomputable abbrev x8 : Sec := States.OR.Code.T837.«s837.060»
noncomputable abbrev x9 : Sec := States.OR.Code.T837.«s837.065»
noncomputable abbrev x10 : Sec := States.OR.Code.T837.«s837.070»
noncomputable abbrev x11 : Sec := States.OR.Code.T837.«s837.075»
noncomputable abbrev x12 : Sec := States.OR.Code.T837.«s837.080»
noncomputable abbrev x13 : Sec := States.OR.Code.T837.«s837.085»
noncomputable abbrev x14 : Sec := States.OR.Code.T837.«s837.090»
noncomputable abbrev x15 : Sec := States.OR.Code.T837.«s837.095»
noncomputable abbrev x16 : Sec := States.OR.Code.T837.«s837.100»
noncomputable abbrev x17 : Sec := States.OR.Code.T837.«s837.300»
noncomputable abbrev x18 : Sec := States.OR.Code.T837.«s837.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T837.«s837.320»
noncomputable abbrev x20 : Sec := States.OR.Code.T837.«s837.330»
noncomputable abbrev x21 : Sec := States.OR.Code.T837.«s837.335»
noncomputable abbrev x22 : Sec := States.OR.Code.T837.«s837.340»
noncomputable abbrev x23 : Sec := States.OR.Code.T837.«s837.345»
noncomputable abbrev x24 : Sec := States.OR.Code.T837.«s837.350»
noncomputable abbrev x25 : Sec := States.OR.Code.T837.«s837.360»
noncomputable abbrev x26 : Sec := States.OR.Code.T837.«s837.362»
noncomputable abbrev x27 : Sec := States.OR.Code.T837.«s837.365»
noncomputable abbrev x28 : Sec := States.OR.Code.T837.«s837.370»
noncomputable abbrev x29 : Sec := States.OR.Code.T837.«s837.372»
noncomputable abbrev x30 : Sec := States.OR.Code.T837.«s837.374»
noncomputable abbrev x31 : Sec := States.OR.Code.T837.«s837.375»
noncomputable abbrev x32 : Sec := States.OR.Code.T837.«s837.380»
noncomputable abbrev x33 : Sec := States.OR.Code.T837.«s837.385»
noncomputable abbrev x34 : Sec := States.OR.Code.T837.«s837.387»
noncomputable abbrev x35 : Sec := States.OR.Code.T837.«s837.390»
noncomputable abbrev x36 : Sec := States.OR.Code.T837.«s837.990»
noncomputable abbrev x37 : Sec := States.OR.Code.T837.«s837.995»
noncomputable abbrev x38 : Sec := States.OR.Code.T837.«s837.998»

noncomputable def c_s837_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.exemption, "federally certificated air commerce aircraft", "registration requirements do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.exemption, "military aircraft of United States", "registration requirements do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.exemption, "reciprocally exempt foreign aircraft", "registration requirements do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.exemption, "classes designated by State Aviation Board", "registration requirements do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s837_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "any person", "fly aircraft without federal pilot certificate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "person", "register aircraft required by ORS 837.040-837.070", [], ["exempted by ORS 837.005"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "pilot operating within state", "keep and present federal certificate on demand", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "owner of flight-capable civil aircraft", "register civil aircraft with department", [], [], "", "", "based in Oregon", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "owner of civil aircraft", "register civil aircraft with department", [], [], "", "", "commercial operations in Oregon", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 4⟩, [⟨.exemption, "owner", "need not register aircraft exempt under 837.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 5⟩, [⟨.exemption, "owner", "need not register aircraft taxed under 308.558", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.effect, "owner", "federal permit does not exempt registration compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.duty, "owner applying for registration", "file department application form", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Aviation Board", "adopt rules specifying application form information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 9⟩, [⟨.duty, "owner of civil aircraft based in Oregon", "register aircraft within 60 days", [], [], "within 60 days of requirement", "", "", [], ""⟩,
        ⟨.duty, "owner of non-based commercial aircraft", "register aircraft before commercial use in Oregon", [], [], "prior to first commercial use", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/b", some 10⟩, [⟨.power, "Oregon Department of Aviation", "impose late fee for untimely registration", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Aviation Board", "adopt rules establishing late fee schedule", [], [], "", "maximum registration fee amount", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 11⟩, [⟨.procedure, "application for registration", "must include registration fee and late fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 12⟩, [⟨.effect, "aircraft registration", "not complete until owner receives notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s837_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "aircraft registration applicant", "pay specified fee under schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Oregon Department of Aviation", "collect unpaid previous years' fees and penalties", [], [], "prior to registration renewal", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s837_050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Oregon Department of Aviation", "transfer unpaid registration moneys to State Aviation Account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_055 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Director of Department of Aviation", "assign distinctive number and register application facts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "Oregon Department of Aviation", "deliver certificate of registration to owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 3⟩, [⟨.duty, "aircraft operator", "carry registration certificate in aircraft at times", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 4⟩, [⟨.prohibition, "any person", "use non-director sign denoting Oregon registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [⟨.right, "applicant", "obtain duplicate registration certificate on loss proof", [], [], "", "$15 fee", "", [], ""⟩,
        ⟨.effect, "application for registration facts", "are public record open to public inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 6⟩, [⟨.effect, "aircraft registration", "does not constitute evidence of legal ownership", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s837_060 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "registrations under ORS 837.040", "expire annually on anniversary of registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "aircraft owner", "renew registration on or before expiration date", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Department of Aviation", "impose late fee for untimely renewal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s837_065 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "Director of Department of Aviation", "charge dishonored check fee under ORS 30.701(5)", ["registration fee check returned uncollectible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Director of Department of Aviation", "suspend registration", ["dishonored check fee unpaid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Director of Department of Aviation", "authorize employee or officer to seize certificate", ["dishonored check fee unpaid"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s837_070 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "title to certificate of registration", "vests in purchaser upon purchase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "purchaser of registered aircraft", "file application to transfer registration", [], [], "within 10 days after purchase", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "seller of registered aircraft", "notify director of sale", [], [], "within 10 days after sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.duty, "director", "transfer license and number and record transfer", [], [], "", "$15 fee", "", [], ""⟩,
        ⟨.effect, "sale or transfer of registered aircraft", "invalid without compliance with section", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "purchaser of unregistered aircraft", "register aircraft under ORS 837.040 and 837.045", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s837_075 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "aircraft dealer", "apply for dealer's license", [], [], "", "$250 annual fee", "", [], ""⟩,
        ⟨.effect, "dealer's license", "in lieu of registration under ORS 837.040", [], ["used in commercial operations"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.permission, "aircraft dealer", "register aircraft under ORS 837.040", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "aircraft dealer", "advise purchaser of requirements and furnish forms", ["unregistered aircraft sold"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s837_080 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.prohibition, "person", "operate aircraft under influence of intoxicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.prohibition, "person", "operate aircraft carelessly or recklessly endangering life", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.penalty, "person committing prohibited operation", "punishable under ORS 837.990", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s837_085 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "person", "throw or drop article from aircraft", [], ["permit", "emergency", "open water", "flying ground"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.exemption, "person using airplane", "crop dusting or pest control exempt", [], ["due regard for safety"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s837_090 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "person", "land on highways or public grounds", [], ["emergency", "permission from authorities"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_095 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.prohibition, "person", "fly over fort without written permission", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "photograph or map fort without written permission", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_100 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Director of Department of Aviation", "issue citations for ORS 837.990 violations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_300 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.definition, "Aircraft", "meaning given that term in ORS 836.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.definition, "Law enforcement agency", "agency employing peace officers or prosecuting offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.definition, "Public body", "meaning given that term in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.definition, "Unmanned aircraft system", "unmanned flying machine and its associated elements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.definition, "Warrant", "warrant issued under ORS 133.525 to 133.703", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s837_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "law enforcement agency", "operate UAS, acquire or disclose UAS information", [], ["ORS 837.310 to 837.345"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.effect, "unlawfully acquired UAS info and evidence", "not admissible and not disclosable in proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.prohibition, "any person", "use unlawful UAS evidence for suspicion or cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s837_320 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.permission, "law enforcement agency", "operate UAS, acquire or disclose UAS info", ["warrant is issued"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.permission, "law enforcement agency", "operate UAS, acquire or disclose UAS info", ["probable cause of crime", "exigent circumstances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.duty, "court", "specify authorized operation period in warrant", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "provide for UAS operation exceeding 30 days", [], [], "", "max 30 days", "", [], ""⟩,
        ⟨.power, "court", "renew warrant after 30-day expiration", ["upon motion and good cause shown"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s837_330 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.permission, "law enforcement agency", "operate UAS acquiring info about consenting individual", ["individual gave written consent"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_335 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.permission, "law enforcement agency", "operate UAS, acquire or disclose UAS info", [], [], "", "", "search and rescue activities", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.permission, "law enforcement agency", "operate UAS, acquire or disclose UAS info", ["law enforcement reasonably believes imminent threat", "sworn statement filed in 48 hours"], [], "", "", "assisting individual in emergency", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.permission, "law enforcement agency", "operate UAS, acquire or disclose UAS info", ["Governor declared state of emergency", "preserving safety or assessing damage", "operated in proclaimed area"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x21, "3/b", some 6⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s837_340 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.permission, "law enforcement agency", "operate UAS, acquire or disclose UAS info", [], [], "", "", "reconstruction of scene or physical assessment", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.prohibition, "law enforcement agency", "operate UAS exceeding five days under section", [], [], "max 5 days", "", "reconstruction of scene or physical assessment", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s837_345 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.permission, "law enforcement agency", "operate UAS for training in UAS use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.permission, "law enforcement agency", "operate UAS for training in UAS info-gathering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 4⟩, [⟨.effect, "training UAS info and derivative evidence", "not admissible and not disclosable in proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 5⟩, [⟨.prohibition, "any person", "use training UAS evidence for suspicion or cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s837_350 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "State Parks and Recreation Commission", "adopt rules managing park UAS use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.permission, "State Parks and Recreation Commission", "allow department, agents, contractors to use UAS", [], [], "", "", "rules adopted under section", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.permission, "State Parks and Recreation Commission", "allow UAS use for resources, emergencies, property", [], [], "", "", "rules adopted under section", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s837_360 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.definition, "educational institution", "education service district, school district, college, university", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.prohibition, "public body", "operate UAS without registering with department", [], ["educational institution"], "", "", "airspace over state", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.prohibition, "educational institution", "operate UAS without registering as user", [], [], "", "", "airspace over state", [], ""⟩,
        ⟨.prohibition, "Oregon Department of Aviation", "require educational institution register individual UAS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 4⟩, [⟨.penalty, "Oregon Department of Aviation", "impose civil penalty up to $10,000", [], [], "", "up to $10,000", "violating subsection (2)", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 5⟩, [⟨.effect, "evidence obtained in violation of subsection (2)", "inadmissible and unusable for suspicion or cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/a", some 7⟩, [⟨.duty, "Oregon Department of Aviation", "establish registry of registered UAS", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Department of Aviation", "charge fee reimbursing registry maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/b", some 8⟩, [⟨.prohibition, "Oregon Department of Aviation", "charge registry fee to educational institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 9⟩, [], true⟩,
    ⟨⟨x25, "6/a", some 10⟩, [⟨.duty, "Oregon Department of Aviation", "require public body name for registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6/b", some 11⟩, [⟨.duty, "Oregon Department of Aviation", "require UAS operators' name and contact info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6/c", some 12⟩, [⟨.duty, "Oregon Department of Aviation", "require identifying UAS info by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/a", some 14⟩, [], true⟩,
    ⟨⟨x25, "7/a/A", some 15⟩, [⟨.duty, "registered public body", "report frequency of UAS use during preceding year", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/a/B", some 16⟩, [⟨.duty, "registered public body", "report UAS use purposes during preceding year", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/a/C", some 17⟩, [⟨.duty, "registered public body", "report how public accesses policies and procedures", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7/b", some 18⟩, [⟨.duty, "Oregon Department of Aviation", "adopt rules requiring educational institutions maintain records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 19⟩, [⟨.power, "State Aviation Board", "adopt rules for UAS registration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s837_362 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "public body operating UAS", "establish policies and procedures for data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.duty, "public body operating UAS", "post UAS policies and procedures publicly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.duty, "public body operating UAS", "post text of ORS 192.345 publicly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 4⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 5⟩, [⟨.duty, "public body operating UAS", "include data retention length in policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 6⟩, [⟨.duty, "public body operating UAS", "include third-party data storage specifications in policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/c", some 7⟩, [⟨.duty, "public body operating UAS", "include intergovernmental disclosure policy in policies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s837_365 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.prohibition, "person", "operate projectile-firing UAS", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.prohibition, "person", "operate UAS designed and capable of serious injury", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 4⟩, [⟨.penalty, "person", "Class A misdemeanor", [], ["paragraphs (b) and (c)"], "", "", "violating subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 5⟩, [⟨.penalty, "person", "Class C felony", ["violating subsection (1)", "UAS fires projectile"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x27, "2/c/A", some 7⟩, [⟨.penalty, "person", "Class B felony", ["violating subsection (1)", "projectile causes serious physical injury"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c/B/i", some 9⟩, [⟨.penalty, "person", "Class B felony", ["violating subsection (1)", "designed or modified causing injury", "design or modification causes injury"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c/B/ii", some 10⟩, [⟨.penalty, "person", "Class B felony", ["violating subsection (1)", "designed or modified causing injury", "design or modification causes injury"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 11⟩, [⟨.exemption, "person", "subsection (1) does not apply", ["all conditions in 3/a through 3/e met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a", some 12⟩, [], true⟩,
    ⟨⟨x27, "3/b", some 13⟩, [], true⟩,
    ⟨⟨x27, "3/c", some 14⟩, [], true⟩,
    ⟨⟨x27, "3/d", some 15⟩, [], true⟩,
    ⟨⟨x27, "3/e", some 16⟩, [], true⟩,
    ⟨⟨x27, "4", some 17⟩, [⟨.exemption, "specified educational entities", "subsection (3)(c) notification requirement does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/a", some 18⟩, [], true⟩,
    ⟨⟨x27, "4/b", some 19⟩, [], true⟩,
    ⟨⟨x27, "4/c", some 20⟩, [], true⟩,
    ⟨⟨x27, "4/d", some 21⟩, [], true⟩,
    ⟨⟨x27, "4/e", some 22⟩, [], true⟩,
    ⟨⟨x27, "4/f", some 23⟩, [], true⟩,
    ⟨⟨x27, "5", some 24⟩, [⟨.prohibition, "person", "use projectile-capable UAS for crowd management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 25⟩, [⟨.definition, "school", "institution of learning for grades K through 12", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s837_370 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.prohibition, "person", "operate UAS over private premises harassing occupant", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.exemption, "law enforcement agency", "subsection (1) does not apply", [], [], "", "", "under ORS 837.335", [], ""⟩], true⟩,
    ⟨⟨x28, "3/a", some 3⟩, [⟨.penalty, "violator of subsection (1)", "Class B violation", [], ["paragraphs (b) and (c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/b", some 4⟩, [⟨.penalty, "violator of subsection (1)", "Class A violation", ["one prior conviction under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/c", some 5⟩, [⟨.penalty, "violator of subsection (1)", "Class B misdemeanor", ["two or more prior convictions under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/d", some 6⟩, [⟨.power, "court", "prohibit possessing UAS as probation condition", ["sentence of probation under paragraph (c)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s837_372 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.definition, "critical infrastructure facility", "specified enclosed or posted facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x29, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x29, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x29, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x29, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x29, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x29, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x29, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x29, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x29, "1/L", some 12⟩, [], true⟩,
    ⟨⟨x29, "1/m", some 13⟩, [], true⟩,
    ⟨⟨x29, "1/n", some 14⟩, [], true⟩,
    ⟨⟨x29, "2", some 15⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 16⟩, [⟨.penalty, "person intentionally or knowingly", "Class A violation", [], ["subsection (3)"], "", "", "operates UAS over facility at or below 400ft", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 17⟩, [⟨.penalty, "person intentionally or knowingly", "Class A violation", [], ["subsection (3)"], "", "", "allows UAS contact with critical infrastructure facility", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 18⟩, [⟨.exemption, "specified persons and entities", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/a", some 19⟩, [], true⟩,
    ⟨⟨x29, "3/b", some 20⟩, [], true⟩,
    ⟨⟨x29, "3/c", some 21⟩, [], true⟩,
    ⟨⟨x29, "3/d", some 22⟩, [], true⟩,
    ⟨⟨x29, "3/e", some 23⟩, [], true⟩,
    ⟨⟨x29, "3/f", some 24⟩, [], true⟩,
    ⟨⟨x29, "3/g", some 25⟩, [], true⟩,
    ⟨⟨x29, "3/h", some 26⟩, [], true⟩,
    ⟨⟨x29, "3/i", some 27⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s837_374 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.penalty, "person possessing UAS", "Class A violation", [], ["subsection (5)"], "", "", "recklessly directs laser at aircraft in air", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.penalty, "person possessing UAS", "Class A violation", [], ["subsection (5)"], "", "", "recklessly crashes UAS into aircraft in air", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.penalty, "person possessing UAS", "Class A violation", [], ["subsection (5)"], "", "", "recklessly prevents takeoff or landing of aircraft", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 4⟩, [⟨.penalty, "person possessing UAS", "Class B misdemeanor", [], [], "", "", "recklessly interferes with emergency response effort", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 5⟩, [], true⟩,
    ⟨⟨x30, "3/a", some 6⟩, [⟨.penalty, "person possessing UAS", "Class A misdemeanor", [], ["subsection (5)"], "", "", "knowingly directs laser at aircraft in air", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b", some 7⟩, [⟨.penalty, "person possessing UAS", "Class A misdemeanor", [], ["subsection (5)"], "", "", "knowingly crashes UAS into aircraft in air", [], ""⟩], true⟩,
    ⟨⟨x30, "3/c", some 8⟩, [⟨.penalty, "person possessing UAS", "Class A misdemeanor", [], ["subsection (5)"], "", "", "knowingly prevents takeoff or landing of aircraft", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 9⟩, [⟨.penalty, "person possessing UAS", "Class C felony", [], ["subsection (5)"], "", "", "knowingly interferes with emergency response effort", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 10⟩, [⟨.penalty, "person possessing UAS", "Class A felony", ["causes death or serious physical injury"], [], "", "", "actions listed in 5/a to 5/d", [], ""⟩], true⟩,
    ⟨⟨x30, "5/a", some 11⟩, [], true⟩,
    ⟨⟨x30, "5/b", some 12⟩, [], true⟩,
    ⟨⟨x30, "5/c", some 13⟩, [], true⟩,
    ⟨⟨x30, "5/d", some 14⟩, [], true⟩,
    ⟨⟨x30, "6", some 15⟩, [⟨.penalty, "person possessing UAS", "Class A misdemeanor", ["prior conviction under subsection (1) or (2)"], [], "", "", "violates subsection (1) or (2)", [], ""⟩], true⟩,
    ⟨⟨x30, "7", some 18⟩, [⟨.duty, "court", "declare UAS contraband and order forfeiture", [], [], "sentencing", "", "second or subsequent conviction under section", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 18]⟩

noncomputable def c_s837_375 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.penalty, "person interfering with UAS", "liable to owner for at least $5,000", [], [], "", "at least $5,000", "", [], ""⟩,
        ⟨.duty, "court", "award reasonable attorney fees to prevailing plaintiff", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_380 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.right, "real property owner or occupant", "bring action against UAS operator", ["prior overflight", "prior notice given"], ["subsections (2) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x32, "2", some 3⟩, [⟨.prohibition, "real property owner or occupant", "bring action under section", ["in landing flight path", "taking off or landing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x32, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x32, "3", some 6⟩, [⟨.prohibition, "real property owner or occupant", "bring action under section", ["operated commercially under FAA authorization"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 7⟩, [⟨.right, "prevailing plaintiff", "recover treble damages for trespass and injunction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 8⟩, [⟨.right, "prevailing plaintiff", "recover attorney fees under ORS 20.080", ["pleaded amount is $10,000 or less"], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 9⟩, [⟨.power, "Attorney General", "bring UAS nuisance or trespass action", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "award reasonable attorney fees to Attorney General", ["Attorney General prevails"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s837_385 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "Legislative Assembly", "sole authority to regulate UAS ownership or operation", [], ["expressly authorized by state statute"], "", "", "", [], ""⟩,
        ⟨.prohibition, "local government", "regulate UAS ownership or operation", [], ["expressly authorized by state statute"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_387 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "local government", "enact ordinance regulating park UAS takeoff and landing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.duty, "local government", "allow utility providers UAS use for line inspection", [], [], "", "", "ordinance under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.duty, "local government", "allow public bodies UAS use for emergencies", [], [], "", "", "ordinance under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 4⟩, [⟨.duty, "local government", "provide affirmative defense for emergency landings", [], [], "", "", "ordinance under subsection (1)", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s837_390 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.exemption, "Armed Forces of the United States", "specified UAS statutory provisions do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s837_990 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.penalty, "person violating chapter, rule, order", "Class A violation", [], ["otherwise provided in section", "ORS 153.022"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.penalty, "person violating ORS 837.080", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s837_995 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.penalty, "unmanned aircraft operator", "Class A felony", ["fires projectile at airborne aircraft"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.penalty, "person interfering with aircraft", "Class C felony", ["unauthorized control of official aircraft"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s837_998 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "Director of Aviation", "impose civil penalty up to $720", [], ["subsection 2 of this section"], "", "up to $720", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.power, "Director of Aviation", "impose civil penalty up to $2,500", [], [], "", "up to $2,500", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.procedure, "Director of Aviation", "impose penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s837_005, c_s837_010, c_s837_015, c_s837_030, c_s837_040, c_s837_045, c_s837_050, c_s837_055, c_s837_060, c_s837_065, c_s837_070, c_s837_075, c_s837_080, c_s837_085, c_s837_090, c_s837_095, c_s837_100, c_s837_300, c_s837_310, c_s837_320, c_s837_330, c_s837_335, c_s837_340, c_s837_345, c_s837_350, c_s837_360, c_s837_362, c_s837_365, c_s837_370, c_s837_372, c_s837_374, c_s837_375, c_s837_380, c_s837_385, c_s837_387, c_s837_390, c_s837_990, c_s837_995, c_s837_998]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s837_005, c_s837_010, c_s837_015, c_s837_030, c_s837_040, c_s837_045, c_s837_050, c_s837_055, c_s837_060, c_s837_065, c_s837_070, c_s837_075, c_s837_080, c_s837_085, c_s837_090, c_s837_095, c_s837_100, c_s837_300, c_s837_310, c_s837_320, c_s837_330, c_s837_335, c_s837_340, c_s837_345, c_s837_350, c_s837_360, c_s837_362, c_s837_365, c_s837_370, c_s837_372, c_s837_374, c_s837_375, c_s837_380, c_s837_385, c_s837_387, c_s837_390, c_s837_990, c_s837_995, c_s837_998].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T837.N0
