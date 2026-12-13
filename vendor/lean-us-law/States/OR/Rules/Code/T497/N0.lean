import UsLaw.Kernel.Norm
import States.OR.Code.T497.S0

namespace States.OR.Rules.Code.T497.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T497.«s497.002»
noncomputable abbrev x1 : Sec := States.OR.Code.T497.«s497.006»
noncomputable abbrev x2 : Sec := States.OR.Code.T497.«s497.012»
noncomputable abbrev x3 : Sec := States.OR.Code.T497.«s497.014»
noncomputable abbrev x4 : Sec := States.OR.Code.T497.«s497.016»
noncomputable abbrev x5 : Sec := States.OR.Code.T497.«s497.022»
noncomputable abbrev x6 : Sec := States.OR.Code.T497.«s497.026»
noncomputable abbrev x7 : Sec := States.OR.Code.T497.«s497.032»
noncomputable abbrev x8 : Sec := States.OR.Code.T497.«s497.036»
noncomputable abbrev x9 : Sec := States.OR.Code.T497.«s497.041»
noncomputable abbrev x10 : Sec := States.OR.Code.T497.«s497.061»
noncomputable abbrev x11 : Sec := States.OR.Code.T497.«s497.071»
noncomputable abbrev x12 : Sec := States.OR.Code.T497.«s497.075»
noncomputable abbrev x13 : Sec := States.OR.Code.T497.«s497.079»
noncomputable abbrev x14 : Sec := States.OR.Code.T497.«s497.102»
noncomputable abbrev x15 : Sec := States.OR.Code.T497.«s497.104»
noncomputable abbrev x16 : Sec := States.OR.Code.T497.«s497.112»
noncomputable abbrev x17 : Sec := States.OR.Code.T497.«s497.116»
noncomputable abbrev x18 : Sec := States.OR.Code.T497.«s497.121»
noncomputable abbrev x19 : Sec := States.OR.Code.T497.«s497.123»
noncomputable abbrev x20 : Sec := States.OR.Code.T497.«s497.124»
noncomputable abbrev x21 : Sec := States.OR.Code.T497.«s497.126»
noncomputable abbrev x22 : Sec := States.OR.Code.T497.«s497.127»
noncomputable abbrev x23 : Sec := States.OR.Code.T497.«s497.132»
noncomputable abbrev x24 : Sec := States.OR.Code.T497.«s497.134»
noncomputable abbrev x25 : Sec := States.OR.Code.T497.«s497.136»
noncomputable abbrev x26 : Sec := States.OR.Code.T497.«s497.138»
noncomputable abbrev x27 : Sec := States.OR.Code.T497.«s497.139»
noncomputable abbrev x28 : Sec := States.OR.Code.T497.«s497.141»
noncomputable abbrev x29 : Sec := States.OR.Code.T497.«s497.142»
noncomputable abbrev x30 : Sec := States.OR.Code.T497.«s497.146»
noncomputable abbrev x31 : Sec := States.OR.Code.T497.«s497.151»
noncomputable abbrev x32 : Sec := States.OR.Code.T497.«s497.153»
noncomputable abbrev x33 : Sec := States.OR.Code.T497.«s497.156»
noncomputable abbrev x34 : Sec := States.OR.Code.T497.«s497.158»
noncomputable abbrev x35 : Sec := States.OR.Code.T497.«s497.162»
noncomputable abbrev x36 : Sec := States.OR.Code.T497.«s497.170»
noncomputable abbrev x37 : Sec := States.OR.Code.T497.«s497.218»
noncomputable abbrev x38 : Sec := States.OR.Code.T497.«s497.228»
noncomputable abbrev x39 : Sec := States.OR.Code.T497.«s497.238»
noncomputable abbrev x40 : Sec := States.OR.Code.T497.«s497.248»
noncomputable abbrev x41 : Sec := States.OR.Code.T497.«s497.249»
noncomputable abbrev x42 : Sec := States.OR.Code.T497.«s497.252»
noncomputable abbrev x43 : Sec := States.OR.Code.T497.«s497.258»
noncomputable abbrev x44 : Sec := States.OR.Code.T497.«s497.268»
noncomputable abbrev x45 : Sec := States.OR.Code.T497.«s497.298»
noncomputable abbrev x46 : Sec := States.OR.Code.T497.«s497.308»
noncomputable abbrev x47 : Sec := States.OR.Code.T497.«s497.312»
noncomputable abbrev x48 : Sec := States.OR.Code.T497.«s497.318»
noncomputable abbrev x49 : Sec := States.OR.Code.T497.«s497.325»
noncomputable abbrev x50 : Sec := States.OR.Code.T497.«s497.327»
noncomputable abbrev x51 : Sec := States.OR.Code.T497.«s497.350»
noncomputable abbrev x52 : Sec := States.OR.Code.T497.«s497.360»
noncomputable abbrev x53 : Sec := States.OR.Code.T497.«s497.400»
noncomputable abbrev x54 : Sec := States.OR.Code.T497.«s497.415»
noncomputable abbrev x55 : Sec := States.OR.Code.T497.«s497.423»
noncomputable abbrev x56 : Sec := States.OR.Code.T497.«s497.441»
noncomputable abbrev x57 : Sec := States.OR.Code.T497.«s497.655»
noncomputable abbrev x58 : Sec := States.OR.Code.T497.«s497.660»

noncomputable def c_s497_002 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "resident", "physically resided in state six consecutive months", [], ["ORS 497.006"], "6 consecutive months", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "resident", "does not include mere property owner/taxpayer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/A", some 3⟩, [⟨.definition, "resident", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/B", some 4⟩, [⟨.definition, "resident", "does not include person claiming outside residency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 5⟩, [⟨.definition, "nonresident", "any person other than a resident", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s497_006 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.definition, "dependent children", "children of active military under specified criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/A", some 2⟩, [⟨.definition, "dependent children", "under 18 and not emancipated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/B", some 3⟩, [⟨.definition, "dependent children", "under 23, full-time student, dependent for support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 4⟩, [⟨.definition, "resident member of the uniformed services", "member of uniformed services meeting residency criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b/A", some 5⟩, [⟨.definition, "resident member of the uniformed services", "resides while assigned to Oregon facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b/B", some 6⟩, [⟨.definition, "resident member of the uniformed services", "resides while serving on ship homeported Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b/C", some 7⟩, [⟨.definition, "resident member of the uniformed services", "resides elsewhere and filed Oregon taxes timely", [], [], "12 months before leaving duty", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 8⟩, [⟨.definition, "uniformed services", "specified armed forces, reserves, NOAA, PHS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c/A", some 9⟩, [⟨.definition, "uniformed services", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c/B", some 10⟩, [⟨.definition, "uniformed services", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c/C", some 11⟩, [⟨.definition, "uniformed services", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c/D", some 12⟩, [⟨.definition, "uniformed services", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c/E", some 13⟩, [⟨.definition, "uniformed services", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 14⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 15⟩, [⟨.effect, "resident service member, spouse, dependent", "resident persons for purchasing licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 16⟩, [⟨.effect, "nonresident member of uniformed services", "resident persons for purchasing licenses", [], ["purchasing controlled hunt tags"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 17⟩, [⟨.effect, "foreign exchange student", "resident person for purchasing licenses", ["furnishes satisfactory evidence of attending school"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s497_012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "license holder", "angle, hunt or trap on Snake River", [], [], "", "", "Snake River waters or islands", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.prohibition, "Oregon license holder", "angle, hunt, trap on Idaho side", [], [], "", "", "Idaho shoreline, sloughs or tributaries", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.prohibition, "Idaho license holder", "angle, hunt, trap on Oregon side", [], [], "", "", "Oregon shoreline, sloughs or tributaries", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s497_014 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.permission, "valid Oregon or Washington license holder", "take fish or shellfish in specified waters", [], [], "", "", "within 3 miles coast or Columbia", [], ""⟩,
        ⟨.duty, "person other than Washington resident", "hold valid Oregon license", ["landing fish or taking shellfish by boat"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person landing fish by boat", "comply with Oregon fish/shellfish laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "subsection (1)", "applies only upon commission reciprocity determination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s497_016 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "commission", "prescribe validity period of licenses and permits", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_022 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "commission", "appoint agents to issue licenses and permits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "prescribe procedure for issuing licenses and permits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agents of commission", "issue licenses and collect fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x5, "2/a/A", some 3⟩, [⟨.duty, "issuing agent", "charge and collect $5 fee", [], [], "", "$5", "resident annual sportspac", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a/B", some 4⟩, [⟨.duty, "issuing agent", "charge and collect $10 fee", [], [], "", "$10", "nonresident annual hunting license", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a/C", some 5⟩, [⟨.duty, "issuing agent", "charge and collect $10 fee", [], [], "", "$10", "nonresident annual big game tags", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a/D", some 6⟩, [⟨.duty, "issuing agent", "charge and collect $2 fee", [], [], "", "$2", "any other license, tag, permit", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 7⟩, [⟨.duty, "county clerk agent", "deposit agent fees in county general fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department employee agent", "deposit agent fees in State Wildlife Fund", [], [], "", "", "", [], ""⟩,
        ⟨.right, "non-computerized agent", "retain agent fees for issuance services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/A", some 8⟩, [⟨.right, "computerized agent", "retain not less than $2.50 fee", [], [], "", "not less than $2.50", "resident annual sportspac", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/B", some 9⟩, [⟨.right, "computerized agent", "retain not less than $7.50 fee", [], [], "", "not less than $7.50", "nonresident annual hunting license", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/C", some 10⟩, [⟨.right, "computerized agent", "retain not less than $7.50 fee", [], [], "", "not less than $7.50", "nonresident annual big game tags", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/D", some 11⟩, [⟨.right, "computerized agent", "retain not less than $1 fee", [], [], "", "not less than $1", "other licenses or contract services", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 12⟩, [⟨.power, "commission", "revoke or suspend agent authority", ["agent violated law or procedures"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s497_026 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "license agent", "remit moneys to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "commission", "prescribe remittance method by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.prohibition, "commission", "require remittance more often than once monthly", ["agent meets volume and noncomputerized criteria"], [], "more often than once monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 3⟩, [⟨.effect, "criteria", "agent issues $12,500 or less yearly", [], [], "", "$12,500 or less", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 4⟩, [⟨.effect, "criteria", "agent does not use computerized system", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s497_032 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "commission", "require attestation of loss and fee submission", ["licenses, tags, or permits lost"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "commission", "charge fee exceeding original or duplicate cost", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_036 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "license holder", "consent to inspection of license and wildlife", [], [], "", "", "by commission employee or enforcement officer", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "license holder", "consent to inspection of license and wildlife", [], [], "", "", "by landowner or agent", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s497_041 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.definition, "hunt", "meaning given in ORS 496.004", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "wildlife", "meaning given in ORS 496.004", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "applicant", "attest to firearm eligibility statement", [], [], "prior to issuance", "", "", [], ""⟩,
        ⟨.duty, "commission", "include felon firearm disqualification statement in application", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s497_061 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Commission", "charge listed fee schedule fees", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "fee schedule", "sets license, tag, and permit prices", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s497_071 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.purpose, "Legislative Assembly", "state wildlife resource augmentation objectives", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Legislative Assembly", "provide adequate revenue for game populations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "expend revenues to achieve management objectives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.purpose, "State Fish and Wildlife Commission", "habitat management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.purpose, "State Fish and Wildlife Commission", "predator control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.purpose, "State Fish and Wildlife Commission", "replenishment of fish and game populations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.purpose, "State Fish and Wildlife Commission", "reduction of anadromous bag limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.purpose, "State Fish and Wildlife Commission", "adjustment of seasons and deadlines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.purpose, "State Fish and Wildlife Commission", "supplemental wildlife feeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.purpose, "State Fish and Wildlife Commission", "protection of game mammals and birds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 7⟩, [⟨.purpose, "State Fish and Wildlife Commission", "enforcement of herd depletion closings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 8⟩, [⟨.purpose, "State Fish and Wildlife Commission", "expansion of road and access closures", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s497_075 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.prohibition, "person", "angle, hunt, trap without valid licenses", [], ["subsections (2), (3), and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.exemption, "person under 12", "need angling or shellfish license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person under 12", "possess valid annual youth combined tag", ["angles for salmon, steelhead, sturgeon, halibut"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.exemption, "resident person", "need license angling on owned land", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "resident person", "possess valid annual combined angling tag", ["angles for salmon, steelhead, sturgeon, halibut"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.exemption, "resident person", "need license angling on family land", ["person resides on land"], [], "", "", "", [], ""⟩,
        ⟨.duty, "resident person", "possess valid annual combined angling tag", ["angles for salmon, steelhead, sturgeon, halibut"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 5⟩, [⟨.exemption, "person", "need license to take crayfish, clams", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 7⟩, [⟨.exemption, "person under 12", "need hunting license", [], ["species requiring tag or permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 8⟩, [⟨.exemption, "resident person", "need hunting license on residential land", [], ["species requiring tag or permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 9⟩, [⟨.exemption, "valid trapping license holder", "need hunting license to take predators", [], [], "", "", "authorized seasons or predators", [], ""⟩], true⟩,
    ⟨⟨x12, "3/d", some 10⟩, [⟨.exemption, "person", "need hunting license under ORS 498.012", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 11⟩, [], true⟩,
    ⟨⟨x12, "4/a", some 12⟩, [⟨.exemption, "resident person", "need trapping license on residential land", [], ["species requiring tag or permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 13⟩, [⟨.exemption, "person under 12", "need trapping license", [], ["species requiring tag or permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c", some 14⟩, [⟨.exemption, "person", "need trapping license for unprotected wildlife", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s497_079 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "authorize unlicensed fishing on two days", [], [], "", "up to 4 times yearly", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_102 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "issue specified hunting licenses and permits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fees under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual hunting license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual hunting license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual senior hunting license", ["age 70+", "5 years resident"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident disabled veteran hunting license", ["written proof of 25% disability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 5⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident uniformed services hunting license", ["resident member of uniformed services"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/f", some 6⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident private hunting preserve permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/g", some 7⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident private hunting preserve permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/h", some 8⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident three-day bird hunting license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 9⟩, [⟨.effect, "hunting preserve permits", "in lieu of required hunting licenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s497_104 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "deposit license moneys per ORS 496.242", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "deposit $4 per resident combination license", [], [], "", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "deposit $4 per resident hunting license", [], [], "", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "deposit $4 per nonresident hunting license", [], [], "", "$4", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s497_112 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "issue specified hunting tags", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fees under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual elk tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual elk tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue special annual elk tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual deer tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual deer tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 6⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual black bear tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/g", some 7⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual black bear tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/h", some 8⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual mountain sheep tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/i", some 9⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual mountain sheep tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/j", some 10⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual mountain goat tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/k", some 11⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual mountain goat tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/L", some 12⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual cougar tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/m", some 13⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual cougar tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/n", some 14⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual antelope tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/o", some 15⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual antelope tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/p", some 16⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual turkey tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/q", some 17⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident youth turkey tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/r", some 18⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident youth turkey tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/s", some 19⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual turkey tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/t", some 20⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident outfitter deer tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/u", some 21⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident outfitter elk tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 23⟩, [⟨.power, "State Fish and Wildlife Commission", "auction one special tag per species", [], [], "", "1 tag annually", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a/A", some 24⟩, [⟨.permission, "State Fish and Wildlife Commission", "auction special mountain sheep tag", [], [], "", "1 tag annually", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a/B", some 25⟩, [⟨.permission, "State Fish and Wildlife Commission", "auction special antelope tag", [], [], "", "1 tag annually", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a/C", some 26⟩, [⟨.permission, "State Fish and Wildlife Commission", "auction special mountain goat tag", [], [], "", "1 tag annually", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 27⟩, [⟨.power, "State Fish and Wildlife Commission", "raffle one special tag per species", [], [], "", "1 tag annually", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b/A", some 28⟩, [⟨.permission, "State Fish and Wildlife Commission", "raffle special mountain sheep tag", [], [], "", "1 tag annually", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b/B", some 29⟩, [⟨.permission, "State Fish and Wildlife Commission", "raffle special antelope tag", [], [], "", "1 tag annually", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b/C", some 30⟩, [⟨.permission, "State Fish and Wildlife Commission", "raffle special mountain goat tag", [], [], "", "1 tag annually", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 31⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "place special tag moneys into subaccounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c/A", some 32⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "place sheep moneys in Mountain Sheep Subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c/B", some 33⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "place antelope moneys in Antelope Subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c/C", some 34⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "place goat moneys in Mountain Goat Subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 35⟩, [⟨.power, "State Fish and Wildlife Commission", "issue up to 10 elk and deer tags", [], [], "", "up to 10 each annually", "", [], ""⟩,
        ⟨.duty, "Access and Habitat Board", "include land proposal and rebate percentage", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "landowner fund percentage", "capped at 50 percent", [], [], "", "<= 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 36⟩, [⟨.effect, "subsection (1) tags", "in addition to required hunting licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 37⟩, [⟨.power, "State Fish and Wildlife Commission", "indorse weapon designation on tags", [], [], "at time of issue only", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "restrict tag holder to indorsed weapon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 38⟩, [⟨.effect, "person", "limited to one sheep and goat tag", [], ["subsection (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/a", some 40⟩, [⟨.right, "person", "eligible to obtain subsection (2) tags", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/b", some 41⟩, [⟨.right, "person", "eligible to obtain female mountain sheep tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 42⟩, [⟨.power, "State Fish and Wildlife Commission", "decide nonresident goat and sheep tags", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/a", some 43⟩, [⟨.effect, "nonresident mountain goat tags", "must be 5 to 10 percent", [], [], "", "5% to 10%", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b", some 44⟩, [⟨.effect, "nonresident mountain sheep tags", "must be 5 to 10 percent", [], [], "", "5% to 10%", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 45⟩, [⟨.power, "State Fish and Wildlife Commission", "decide number of antelope drawing tags", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "nonresident antelope drawing tags", "capped at 3 percent", [], ["fewer than 35 tags"], "", "<= 3%", "", [], ""⟩], true⟩,
    ⟨⟨x16, "9", some 46⟩, [⟨.duty, "State Fish and Wildlife Commission", "decide drawing tag numbers by rule", [], [], "annually after hearing", "", "", [], ""⟩,
        ⟨.effect, "nonresident drawing tags in class", "capped at 5 percent", [], ["fewer than 35 tags"], "", "<= 5%", "", [], ""⟩], true⟩,
    ⟨⟨x16, "10", some 47⟩, [⟨.power, "State Fish and Wildlife Commission", "issue undersubscribed tags up to quadruple fee", [], [], "", "up to 4x fee", "", [], ""⟩], true⟩,
    ⟨⟨x16, "11", some 48⟩, [⟨.power, "State Fish and Wildlife Commission", "authorize free incentive tags by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "12", some 49⟩, [⟨.duty, "State Fish and Wildlife Commission", "implement wildlife violation reporting program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49]⟩

noncomputable def c_s497_116 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "Disabled veteran and veteran", "meanings in ORS 408.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.definition, "Organization", "tax-exempt nonprofit granting veteran outdoor adventures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.definition, "Qualified veteran", "disabled veteran sponsored by an organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.power, "State Department of Fish and Wildlife", "issue free big game tags to organizations", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 6⟩, [⟨.prohibition, "State Department of Fish and Wildlife", "issue over 20 annual tags", [], ["subsection (4)(a)"], "", "<= 20 tags", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 7⟩, [⟨.prohibition, "State Department of Fish and Wildlife", "issue organization over 5 tags annually", [], [], "", "<= 5 tags", "", [], ""⟩,
        ⟨.prohibition, "State Department of Fish and Wildlife", "issue organization over 2 bear tags", [], [], "", "<= 2 tags", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 9⟩, [⟨.power, "State Department of Fish and Wildlife", "reallocate unrequested tags between programs", [], [], "30 days prior to season", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 10⟩, [⟨.effect, "combined bear tags", "capped at 10 annually", [], [], "", "<= 10 tags", "", [], ""⟩,
        ⟨.effect, "combined deer tags", "capped at 10 annually", [], [], "", "<= 10 tags", "", [], ""⟩,
        ⟨.effect, "combined elk tags", "capped at 10 annually", [], [], "", "<= 10 tags", "", [], ""⟩,
        ⟨.effect, "combined antelope tags", "capped at 5 annually", [], [], "", "<= 5 tags", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 11⟩, [⟨.right, "qualified veteran", "obtain at most one tag annually", [], [], "", "1 tag annually", "", [], ""⟩,
        ⟨.effect, "tag issued under section", "authorizes taking of single animal", [], [], "", "1 animal", "", [], ""⟩,
        ⟨.exemption, "qualified veteran", "need not be state resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 12⟩, [⟨.right, "qualified veteran", "hunt in any management unit", [], ["specified area closures"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 13⟩, [], true⟩,
    ⟨⟨x17, "7/a", some 14⟩, [⟨.duty, "qualified veteran", "comply with rules regarding hunting hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/b", some 15⟩, [⟨.duty, "qualified veteran", "hold valid Oregon hunting license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/c", some 16⟩, [⟨.duty, "qualified veteran", "use lawful weapon for species", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s497_121 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "issue angling and shellfish licenses, tags", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual angling license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual angling license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident seven-day angling license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue one-day angling and shellfish license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue two-day angling license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/f", some 6⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue three-day angling license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/g", some 7⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual shellfish license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/h", some 8⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual shellfish license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/i", some 9⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident three-day shellfish license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/j", some 10⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue two rod angling license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/k", some 11⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual senior angling license", ["age 70+", "5 years resident"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/L", some 12⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident disabled veteran angling license", ["written proof of 25% disability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/m", some 13⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident disabled veteran shellfish license", ["written proof of 25% disability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/n", some 14⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue resident annual combined angling tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/o", some 15⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue nonresident annual combined angling tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/p", some 16⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue youth annual combined angling tag", ["person under 18"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/q", some 17⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue renewable hatchery salmon tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/r", some 18⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue Rogue-South Coast steelhead validation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/s", some 19⟩, [⟨.permission, "State Fish and Wildlife Commission", "issue Rogue-South Coast steelhead card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 20⟩, [⟨.exemption, "holder of permanent disability license", "need resident annual angling license", ["issued before Jan 1, 2000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 21⟩, [⟨.effect, "combined angling tags and validations", "in addition to required angling licenses", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "short-term angling license holder", "need annual combined angling tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 22⟩, [⟨.duty, "State Fish and Wildlife Commission", "adopt rules for Rogue-South Coast credentials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 23⟩, [⟨.appropriation, "State Fish and Wildlife Commission", "credit moneys to Rogue-South Coast Subaccount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s497_123 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "State Fish and Wildlife Commission", "adopt rules for hatchery harvest tags", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rules of commission", "allow taking 10 hatchery salmon/steelhead", [], [], "", "10 salmon/steelhead", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_124 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.procedure, "State Fish and Wildlife Commission", "credit 75 cents to Fish Screening Subaccount", [], [], "", "$0.75", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "3", some 2⟩, [], true⟩,
    ⟨⟨x20, "4", some 3⟩, [], true⟩,
    ⟨⟨x20, "5", some 4⟩, [], true⟩,
    ⟨⟨x20, "6", some 5⟩, [], true⟩,
    ⟨⟨x20, "7", some 6⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_126 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.procedure, "State Fish and Wildlife Commission", "deposit $4 as provided in ORS 496.283", [], [], "", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.procedure, "State Fish and Wildlife Commission", "deposit $4 as provided in ORS 496.283", [], [], "", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.procedure, "State Fish and Wildlife Commission", "deposit $2 as provided in ORS 496.283", [], [], "", "$2", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.procedure, "State Fish and Wildlife Commission", "deposit $2 as provided in ORS 496.283", [], [], "", "$2", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.procedure, "State Fish and Wildlife Commission", "deposit $2 as provided in ORS 496.283", [], [], "", "$2", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 5⟩, [⟨.procedure, "State Fish and Wildlife Commission", "deposit $10 as provided in ORS 496.283", [], [], "", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 6⟩, [⟨.procedure, "State Fish and Wildlife Commission", "deposit $5 as provided in ORS 496.283", [], [], "", "$5", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_127 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "issue youth licenses to qualifying youth", ["age 12 through 17"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "youth license", "authorizes activities of specified adult licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s497_132 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1/a", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "issue resident annual combination licenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.power, "State Fish and Wildlife Commission", "issue resident senior citizen combination licenses", ["age 70+", "resided 5+ years"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.power, "State Fish and Wildlife Commission", "issue resident annual pioneer combination licenses", ["age 65+", "resided 50+ years"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "resident pioneer combination license", "equivalent to resident annual combination license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/a", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "issue resident annual sportspac licenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sportspac license", "authorizes activities under specified licenses/tags", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/a/A", some 6⟩, [], true⟩,
    ⟨⟨x23, "3/a/B", some 7⟩, [], true⟩,
    ⟨⟨x23, "3/a/C", some 8⟩, [], true⟩,
    ⟨⟨x23, "3/a/D", some 9⟩, [], true⟩,
    ⟨⟨x23, "3/a/E", some 10⟩, [], true⟩,
    ⟨⟨x23, "3/a/F", some 11⟩, [], true⟩,
    ⟨⟨x23, "3/a/G", some 12⟩, [], true⟩,
    ⟨⟨x23, "3/a/H", some 13⟩, [], true⟩,
    ⟨⟨x23, "3/a/I", some 14⟩, [], true⟩,
    ⟨⟨x23, "3/a/J", some 15⟩, [], true⟩,
    ⟨⟨x23, "3/b", some 16⟩, [⟨.duty, "holder of sportspac license", "participate in quota permit allocation process", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "holder of sportspac license", "issued general season tag if unsuccessful", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 17⟩, [], true⟩,
    ⟨⟨x23, "3/c/A", some 18⟩, [⟨.procedure, "commission", "credit $4 to subaccount in ORS 496.242", [], [], "", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c/B", some 19⟩, [⟨.procedure, "commission", "credit $4 to subaccount in ORS 496.283", [], [], "", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c/C", some 20⟩, [⟨.procedure, "commission", "credit 75 cents to Fish Screening Subaccount", [], [], "", "$0.75", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c/D", some 21⟩, [⟨.procedure, "commission", "credit 25 cents to Fish Passage Fund", [], [], "", "$0.25", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/a", some 23⟩, [⟨.power, "commission", "issue resident annual youth sportspac licenses", ["age 12 through 17"], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "youth sportspac license", "authorizes activities under specified licenses/tags", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/a/A", some 24⟩, [], true⟩,
    ⟨⟨x23, "4/a/B", some 25⟩, [], true⟩,
    ⟨⟨x23, "4/a/C", some 26⟩, [], true⟩,
    ⟨⟨x23, "4/a/D", some 27⟩, [], true⟩,
    ⟨⟨x23, "4/a/E", some 28⟩, [], true⟩,
    ⟨⟨x23, "4/a/F", some 29⟩, [], true⟩,
    ⟨⟨x23, "4/a/G", some 30⟩, [], true⟩,
    ⟨⟨x23, "4/a/H", some 31⟩, [], true⟩,
    ⟨⟨x23, "4/a/I", some 32⟩, [], true⟩,
    ⟨⟨x23, "4/b", some 33⟩, [⟨.duty, "holder of youth sportspac license", "participate in quota permit allocation process", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "holder of youth sportspac license", "issued general season tag if unsuccessful", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/c", some 34⟩, [], true⟩,
    ⟨⟨x23, "4/c/A", some 35⟩, [⟨.procedure, "commission", "credit $1 to subaccount in ORS 496.242", [], [], "", "$1", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/c/B", some 36⟩, [⟨.procedure, "commission", "credit $1 to subaccount in ORS 496.283", [], [], "", "$1", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/c/C", some 37⟩, [⟨.procedure, "commission", "credit 75 cents to Fish Screening Subaccount", [], [], "", "$0.75", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/c/D", some 38⟩, [⟨.procedure, "commission", "credit 25 cents to Fish Passage Fund", [], [], "", "$0.25", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38]⟩

noncomputable def c_s497_134 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "provide means for voluntary contributions", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Fish and Wildlife Commission", "seek voluntary contributions via specified means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "provide voluntary contributions via electronic system", ["electronic licensing system implemented"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Fish and Wildlife Commission", "expend voluntary contributions only under ORS 496.450", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s497_136 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.appropriation, "State Department of Fish/Wildlife", "use designated fee increases for recreational fishing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_138 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.procedure, "State Fish and Wildlife Commission", "credit 25 cents to Fish Passage Fund", [], [], "", "$0.25", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "2", some 1⟩, [], true⟩,
    ⟨⟨x26, "3", some 2⟩, [], true⟩,
    ⟨⟨x26, "4", some 3⟩, [], true⟩,
    ⟨⟨x26, "5", some 4⟩, [], true⟩,
    ⟨⟨x26, "6", some 5⟩, [], true⟩,
    ⟨⟨x26, "7", some 6⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_139 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.establishment, "State Treasury", "establishes Fish Passage Fund", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Treasury", "credit interest earned to Fish Passage Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Department of Fish/Wildlife", "continuously appropriates fund for fish passage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_141 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.establishment, "State Department of Fish/Wildlife", "creates Fish Passage Restoration Subaccount", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Department of Fish/Wildlife", "pay ORS 543.765 (15) fees into subaccount", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Fish/Wildlife", "solicit and accept additional subaccount moneys", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Department of Fish/Wildlife", "credit interest earned to subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "State Department of Fish/Wildlife", "fund priority fish passage restoration projects", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Fish/Wildlife", "give priority to specified inventory projects", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Department of Fish/Wildlife", "fund culvert or state-owned structure projects", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Department of Fish/Wildlife", "expend over 6 percent on staffing costs", [], [], "", "6 percent", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s497_142 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "issue fur-bearer licenses upon application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x29, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x29, "2", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "issue fur-bearer annual tags upon application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 6⟩, [⟨.effect, "fur-bearer annual tags", "are in addition to required licenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_146 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Commission", "prescribe and administer trapper education program", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Fish and Wildlife Commission", "include instruction on specified subjects", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "cooperate and enter into agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.prohibition, "any person", "trap mammals without trapper education certificate", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "issue certificate automatically to certain prior licensees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.exemption, "owner or lessee of land", "certificate not required to trap on land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.exemption, "any person or agent", "take damaging mammals on owned/leased lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 4⟩, [⟨.definition, "mammals with commercial fur value", "badger, beaver, bobcat, coyote, foxes, and others", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s497_151 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1/a", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "issue resident annual migratory waterfowl stamp", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.power, "State Fish and Wildlife Commission", "issue youth migratory waterfowl stamp", ["age 12 through 17"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.effect, "migratory waterfowl stamps", "are in addition to hunting licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [⟨.exemption, "person under 12 years old", "migratory waterfowl stamp not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 5⟩, [⟨.effect, "ORS 497.016-026 and 497.036", "apply to migratory waterfowl stamps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 6⟩, [⟨.permission, "nonresident 18 or older", "purchase resident migratory waterfowl stamps", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "nonresident 18 or older", "resident stamp does not authorize nonresident hunting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_153 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1/a", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "issue resident annual upland bird stamp", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.power, "State Fish and Wildlife Commission", "issue youth upland bird stamp", ["age 12 through 17"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 3⟩, [⟨.effect, "upland bird stamps", "are in addition to hunting licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 4⟩, [⟨.exemption, "person under 12 years old", "upland bird stamp not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 5⟩, [⟨.effect, "ORS 497.016-026 and 497.036", "apply to upland bird stamps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 6⟩, [⟨.permission, "nonresident 18 or older", "purchase resident upland bird stamps", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "nonresident 18 or older", "resident stamp does not authorize nonresident hunting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_156 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "issue nonresident annual bird-waterfowl stamp", ["nonresident 18 or older"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "charge applicable fee under ORS 497.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.effect, "bird-waterfowl stamp", "in addition to required hunting licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 3⟩, [⟨.exemption, "person under 12 years old", "bird-waterfowl stamp not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 4⟩, [⟨.exemption, "nonresident age 12 through 17", "stamp not required", ["holds youth waterfowl and bird stamps"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 5⟩, [⟨.exemption, "nonresident hunter on preserve", "stamp not required", ["holds private hunting preserve permit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 6⟩, [⟨.effect, "ORS 497.016-026 and 497.036", "apply to bird-waterfowl stamp", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_158 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "adopt mail or Web license renewal system", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_162 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "State Fish and Wildlife Commission", "issue free temporary bearer angling license", ["application by specified state agencies"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "applying agency", "direct use of bearer angling license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "issue free temporary bearer shellfish license", ["application by DHS for foster child"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Human Services", "direct use of bearer shellfish license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.duty, "State Fish and Wildlife Commission", "issue 30 free temporary bearer licenses", ["application by VA hospital director", "a:30 licenses"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "VA hospital director", "direct use of bearer licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.power, "State Fish and Wildlife Commission", "adopt rules for administration and enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s497_170 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "State Fish and Wildlife Commission", "furnish free permanent licenses to Columbia Indians", ["eligible under Treaty of 1855"], [], "", "", "", [], ""⟩,
        ⟨.duty, "chief authority of Columbia Indians", "furnish certified list of eligible Indians", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_218 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.prohibition, "any person", "buy fur skins or pelts without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "fur dealer", "maintain record of skin/pelt transactions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "prescribe form and content of transaction records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s497_228 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.prohibition, "any person", "propagate game birds or mammals without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "refuse license harmful to existing wildlife populations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.power, "State Fish and Wildlife Commission", "prescribe game care, transport, records rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s497_238 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.prohibition, "any person", "engage in taxidermy business without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "licensed taxidermist", "maintain record of taxidermy work performed", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "prescribe form and content of taxidermist records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s497_248 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.prohibition, "person", "operate private hunting preserve", [], ["first obtains preserve license"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "State Fish and Wildlife Commission", "issue private hunting preserve license", ["operation meets statutory requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x40, "2/a/A", some 3⟩, [⟨.effect, "preserve continuous tract", "max 640 acres west of Cascades", [], [], "", "", "west of Cascades summit", [], ""⟩], true⟩,
    ⟨⟨x40, "2/a/B", some 4⟩, [⟨.effect, "preserve continuous tract", "max 1280 acres east of Cascades", [], [], "", "", "east of Cascades summit", [], ""⟩], true⟩,
    ⟨⟨x40, "2/b", some 5⟩, [⟨.effect, "preserve location", "at least one-half mile from preserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/c", some 6⟩, [⟨.effect, "preserve location", "at least one-half mile from public area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/d", some 7⟩, [⟨.duty, "applicant", "define boundaries and post signs", [], [], "intervals 1320 feet or less", "", "", [], ""⟩,
        ⟨.duty, "applicant", "signs comply with department requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/e", some 8⟩, [⟨.effect, "applicant facilities", "hold at least 500 each species", [], [], "", "500 of each species", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/f", some 9⟩, [⟨.effect, "applicant", "not prevent adjacent public hunting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/a", some 11⟩, [⟨.power, "commission", "prescribe private preserve hunting rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 12⟩, [], true⟩,
    ⟨⟨x40, "3/b/A", some 13⟩, [⟨.duty, "commission", "allow plastic poultry leg bands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b/B", some 14⟩, [⟨.duty, "commission", "allow transportation of marked game birds", ["birds cleaned, wrapped, packaged, form"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b/C", some 15⟩, [⟨.duty, "commission", "require operator minimum permits and seals", [], [], "", "10 resident, 10 nonresident, 10 seals", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 16⟩, [⟨.prohibition, "person", "hunt on private hunting preserve", [], ["first obtains license or permit"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s497_249 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.power, "State Department of Fish and Wildlife", "revoke or refuse preserve license", ["operator fails to comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.power, "State Department of Fish and Wildlife", "issue new license after revocation", ["department satisfied of future compliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.prohibition, "State Department of Fish and Wildlife", "revoke license for first violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.duty, "State Department of Fish and Wildlife", "serve written notice before revocation", [], [], "", "", "contested case notice under 183.415", [], ""⟩], true⟩,
    ⟨⟨x41, "4/a", some 4⟩, [⟨.duty, "operator", "notify department within 30 days", [], [], "within 30 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/b", some 5⟩, [⟨.duty, "operator", "set forth reasons in notification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 6⟩, [⟨.right, "operator", "petition commission for review of determination", [], [], "conclusion of contested case", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_252 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.prohibition, "person", "propagate game or food fish commercially", [], ["licensed under fish propagation provisions", "ORS 508.700-745", "622.220"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "refuse fish propagation license", ["harmful to existing fish populations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.power, "State Fish and Wildlife Commission", "prescribe fish propagation rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 3⟩, [], true⟩,
    ⟨⟨x42, "4/a", some 4⟩, [⟨.exemption, "food fish propagators", "licensing under ORS 508.025 and 508.035", ["enclosed facilities without release"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/b", some 5⟩, [⟨.exemption, "food fish propagators", "licensing under ORS 508.025 and 508.035", ["wild harvested under fee-paid license"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 6⟩, [⟨.definition, "food fish", "meaning defined in ORS 506.011", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s497_258 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.power, "State Department of Fish and Wildlife", "issue occupational licenses and charge fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1", some 0⟩, [⟨.effect, "resident annual fur dealer license", "issued under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.effect, "resident annual taxidermist license", "issued under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.effect, "resident annual wildlife propagation license", "issued under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 3⟩, [⟨.effect, "resident annual fish propagation license", "issued under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "5", some 4⟩, [⟨.effect, "resident annual private hunting preserve license", "issued under section", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s497_268 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.duty, "occupational license holder", "consent to enforcement inspections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_298 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "person", "obtain scientific taking permit", ["desiring scientific take of wildlife"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "prescribe permit rules and conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.prohibition, "scientific taking permit holder", "violate terms or conditions of permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.definition, "scientific purposes", "study or examination of wildlife for knowledge", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s497_308 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.prohibition, "person", "remove or hold captive live wildlife", [], ["complying with wildlife laws"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.power, "State Fish and Wildlife Commission", "adopt rules for wildlife holding permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a", some 2⟩, [⟨.power, "State Fish and Wildlife Commission", "provide for holding or removal permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/b", some 3⟩, [⟨.power, "State Fish and Wildlife Commission", "prescribe species requiring holding permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/c", some 4⟩, [⟨.power, "State Fish and Wildlife Commission", "prescribe humane holding conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 5⟩, [], true⟩,
    ⟨⟨x46, "3/a", some 6⟩, [⟨.duty, "State Fish and Wildlife Commission", "strive to protect public health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/b", some 7⟩, [⟨.duty, "State Fish and Wildlife Commission", "consider holding risks and zoonotic disease", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/c", some 8⟩, [⟨.duty, "State Fish and Wildlife Commission", "consult with Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 9⟩, [⟨.prohibition, "permit holder", "violate holding permit terms or conditions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s497_312 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], true⟩,
    ⟨⟨x47, "1/a", some 1⟩, [⟨.duty, "coyote permit holder", "obtain rabies inoculations for animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/b", some 2⟩, [⟨.duty, "coyote permit holder", "animal must wear issued identification tag", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/c", some 3⟩, [⟨.duty, "coyote permit holder", "notify commission upon disposition of animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/d", some 4⟩, [⟨.prohibition, "coyote permit holder", "abandon coyote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/e", some 5⟩, [⟨.duty, "coyote permit holder", "cause coyote to be neutered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 6⟩, [⟨.effect, "coyote permit holder", "subject to dog owner liabilities", [], [], "", "", "ORS 609.135 to 609.190", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 7⟩, [⟨.duty, "coyote permit holder", "demonstrate custody or lawful disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 8⟩, [⟨.prohibition, "person", "acquire or hold coyote captive", [], ["held at Pendleton before Sept 10 1976", "scientific permit under ORS 497.298"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s497_318 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.power, "State Fish and Wildlife Commission", "revoke scientific or holding permit", ["permittee violated terms or conditions"], [], "", "", "", [], ""⟩,
        ⟨.effect, "permit revocation", "is in addition to other penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_325 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.prohibition, "person", "operate Acipenseridae hatchery", [], ["holds commission permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [⟨.effect, "sturgeon hatchery permit", "subject to conservation terms and conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 2⟩, [], true⟩,
    ⟨⟨x49, "3/a", some 3⟩, [⟨.power, "State Fish and Wildlife Commission", "specify annual permit count by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/b", some 4⟩, [⟨.power, "State Fish and Wildlife Commission", "specify allocation method by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/c", some 5⟩, [⟨.power, "State Fish and Wildlife Commission", "specify standards and criteria by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4", some 6⟩, [⟨.power, "State Fish and Wildlife Commission", "impose additional conditions on permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5/a", some 8⟩, [⟨.prohibition, "commercial sturgeon hatchery permit", "authorize wild broodstock use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5/b", some 9⟩, [⟨.duty, "commission", "annually collect commercial permit fee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "commercial permit fee payment", "satisfies fish propagation license fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9]⟩

noncomputable def c_s497_327 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.duty, "State Fish and Wildlife Commission", "give priority to 2007 permit holders", [], ["commission finds good cause"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s497_350 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.prohibition, "person under 12 years old", "hunt specified big game animals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [⟨.prohibition, "person under 14 years old", "hunt with firearm or bow", [], ["accompanied by adult", "hunting on parent land"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s497_360 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [⟨.prohibition, "person under 18 years old", "hunt wildlife", [], ["own or parent land", "has certificate", "supervised hunt"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/a", some 1⟩, [⟨.right, "certified youth", "hunt wildlife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/b", some 2⟩, [⟨.right, "youth supervised hunt participant", "hunt wildlife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 3⟩, [⟨.duty, "State Fish and Wildlife Commission", "prescribe and administer hunter safety program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "cooperate and enter into program agreements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Police and Education Departments", "cooperate with commission on training program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a", some 5⟩, [⟨.duty, "commission", "administer youth hunter mentoring program", [], [], "", "ages nine through 16", "", [], ""⟩,
        ⟨.effect, "supervised hunt participant", "limited to one lawful hunting weapon", [], [], "", "one weapon", "", [], ""⟩,
        ⟨.right, "supervised hunt participant", "hunt under mentor's license conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/b", some 6⟩, [⟨.power, "commission", "prescribe supervised hunt standards by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6]⟩

noncomputable def c_s497_400 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [], true⟩,
    ⟨⟨x53, "1", some 0⟩, [⟨.prohibition, "person", "apply for or obtain excess licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 1⟩, [⟨.prohibition, "person", "alter, borrow, loan or transfer license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 2⟩, [⟨.prohibition, "person", "knowingly make false statement on application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "4", some 3⟩, [⟨.prohibition, "person", "possess altered, loaned or falsified license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "5", some 4⟩, [⟨.prohibition, "person", "apply for or obtain license", ["unpaid civil damages or restitution due"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s497_415 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [⟨.power, "court", "order revocation of wildlife licenses", ["conviction or citation noncompliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 1⟩, [], true⟩,
    ⟨⟨x54, "2/a", some 2⟩, [⟨.effect, "wildlife law violator", "subject to license revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/b", some 3⟩, [⟨.effect, "trespass or criminal mischief violator", "subject to license revocation", ["offense while angling, taking, hunting"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/c", some 4⟩, [⟨.effect, "weapons violator", "subject to license revocation", ["offense committed while hunting"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/d", some 5⟩, [⟨.effect, "bias crime violator", "subject to license revocation", ["while hunting, taking, angling, outdoors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3", some 6⟩, [⟨.duty, "court", "seize and forward revoked licenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Fish and Wildlife Commission", "revoke licenses per court order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4", some 7⟩, [], true⟩,
    ⟨⟨x54, "4/a", some 8⟩, [⟨.duty, "State Fish and Wildlife Commission", "suspend license for out-of-state noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4/b", some 9⟩, [⟨.duty, "State Fish and Wildlife Commission", "revoke license for out-of-state conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "5/a", some 11⟩, [⟨.prohibition, "first revocation subject", "apply for license for 36 months", [], [], "36 months from order", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "5/b", some 12⟩, [⟨.prohibition, "second revocation subject", "apply for license for five years", [], [], "5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "5/c", some 13⟩, [⟨.prohibition, "third revocation subject", "apply for or obtain license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "6/a", some 15⟩, [⟨.duty, "court", "specify unpossessed licenses in order", ["violator lacked licenses to revoke"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court order subject", "apply for or possess license", [], [], "36 months from order", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "6/b", some 16⟩, [⟨.prohibition, "second order subject", "apply for license for five years", [], [], "5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "6/c", some 17⟩, [⟨.prohibition, "third order subject", "apply for or obtain license", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 15, some 16, some 17]⟩

noncomputable def c_s497_423 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [⟨.power, "court", "order revocation of outfitter licenses", ["convicted wildlife killing", "registered outfitter"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x55, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x55, "2", some 3⟩, [⟨.prohibition, "outfitter revocation subject", "apply for or obtain license", [], ["notwithstanding ORS 497.415 (5)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s497_441 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "", none⟩, [], true⟩,
    ⟨⟨x56, "1", some 0⟩, [⟨.prohibition, "person with revoked license", "engage in licensed activity", [], [], "remainder of license period", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 1⟩, [⟨.prohibition, "person with revoked license", "engage in licensed activity", [], [], "statutory prohibition period", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s497_655 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [], true⟩,
    ⟨⟨x57, "1/a", some 1⟩, [⟨.definition, "Fur-bearing mammal, hunt, wildlife", "meanings given in ORS 496.004", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/b", some 2⟩, [⟨.definition, "predatory animals", "animals in ORS 610.002, bears, cougars, wolves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/a", some 4⟩, [⟨.duty, "State Department of Fish and Wildlife", "include predatory control voluntary contribution section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/b", some 5⟩, [⟨.effect, "voluntary contribution", "does not convey hunting privilege", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/c", some 6⟩, [⟨.duty, "county", "consult with department before program development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/d", some 7⟩, [⟨.appropriation, "voluntary contributions", "deposited in Wildlife Conservation Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/a", some 9⟩, [⟨.duty, "department", "track contributions and pay county quarterly", [], [], "each quarter", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/b", some 10⟩, [⟨.duty, "department", "apportion multi-county contributions proportionately", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 9, some 10]⟩

noncomputable def c_s497_660 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "1", some 0⟩, [⟨.establishment, "Wildlife Conservation Fund", "established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to Wildlife Conservation Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Department of Fish and Wildlife", "continuously appropriated to pay counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 1⟩, [⟨.appropriation, "Wildlife Conservation Fund", "consists of voluntary contributions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s497_002, c_s497_006, c_s497_012, c_s497_014, c_s497_016, c_s497_022, c_s497_026, c_s497_032, c_s497_036, c_s497_041, c_s497_061, c_s497_071, c_s497_075, c_s497_079, c_s497_102, c_s497_104, c_s497_112, c_s497_116, c_s497_121, c_s497_123, c_s497_124, c_s497_126, c_s497_127, c_s497_132, c_s497_134, c_s497_136, c_s497_138, c_s497_139, c_s497_141, c_s497_142, c_s497_146, c_s497_151, c_s497_153, c_s497_156, c_s497_158, c_s497_162, c_s497_170, c_s497_218, c_s497_228, c_s497_238, c_s497_248, c_s497_249, c_s497_252, c_s497_258, c_s497_268, c_s497_298, c_s497_308, c_s497_312, c_s497_318, c_s497_325, c_s497_327, c_s497_350, c_s497_360, c_s497_400, c_s497_415, c_s497_423, c_s497_441, c_s497_655, c_s497_660]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s497_002, c_s497_006, c_s497_012, c_s497_014, c_s497_016, c_s497_022, c_s497_026, c_s497_032, c_s497_036, c_s497_041, c_s497_061, c_s497_071, c_s497_075, c_s497_079, c_s497_102, c_s497_104, c_s497_112, c_s497_116, c_s497_121, c_s497_123, c_s497_124, c_s497_126, c_s497_127, c_s497_132, c_s497_134, c_s497_136, c_s497_138, c_s497_139, c_s497_141, c_s497_142, c_s497_146, c_s497_151, c_s497_153, c_s497_156, c_s497_158, c_s497_162, c_s497_170, c_s497_218, c_s497_228, c_s497_238, c_s497_248].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s497_249, c_s497_252, c_s497_258, c_s497_268, c_s497_298, c_s497_308, c_s497_312, c_s497_318, c_s497_325, c_s497_327, c_s497_350, c_s497_360, c_s497_400, c_s497_415, c_s497_423, c_s497_441, c_s497_655, c_s497_660].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T497.N0
