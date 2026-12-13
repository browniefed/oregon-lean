import UsLaw.Kernel.Norm
import States.OR.Code.T435.S0

namespace States.OR.Rules.Code.T435.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T435.«s435.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T435.«s435.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T435.«s435.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T435.«s435.050»
noncomputable abbrev x4 : Sec := States.OR.Code.T435.«s435.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T435.«s435.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T435.«s435.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T435.«s435.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T435.«s435.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T435.«s435.105»
noncomputable abbrev x10 : Sec := States.OR.Code.T435.«s435.120»
noncomputable abbrev x11 : Sec := States.OR.Code.T435.«s435.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T435.«s435.190»
noncomputable abbrev x13 : Sec := States.OR.Code.T435.«s435.205»
noncomputable abbrev x14 : Sec := States.OR.Code.T435.«s435.210»
noncomputable abbrev x15 : Sec := States.OR.Code.T435.«s435.215»
noncomputable abbrev x16 : Sec := States.OR.Code.T435.«s435.225»
noncomputable abbrev x17 : Sec := States.OR.Code.T435.«s435.230»
noncomputable abbrev x18 : Sec := States.OR.Code.T435.«s435.235»
noncomputable abbrev x19 : Sec := States.OR.Code.T435.«s435.240»
noncomputable abbrev x20 : Sec := States.OR.Code.T435.«s435.245»
noncomputable abbrev x21 : Sec := States.OR.Code.T435.«s435.250»
noncomputable abbrev x22 : Sec := States.OR.Code.T435.«s435.252»
noncomputable abbrev x23 : Sec := States.OR.Code.T435.«s435.254»
noncomputable abbrev x24 : Sec := States.OR.Code.T435.«s435.256»
noncomputable abbrev x25 : Sec := States.OR.Code.T435.«s435.475»
noncomputable abbrev x26 : Sec := States.OR.Code.T435.«s435.485»
noncomputable abbrev x27 : Sec := States.OR.Code.T435.«s435.496»
noncomputable abbrev x28 : Sec := States.OR.Code.T435.«s435.990»

noncomputable def c_s435_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.prohibition, "person", "manufacture or wholesale contraceptives without board license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person", "obtain contraceptive license in addition to other licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.exemption, "licensed practitioner", "exempt from contraceptive licensing prohibition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s435_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "State Board of Pharmacy", "issue wholesale licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "State Board of Pharmacy", "issue manufacturing licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.procedure, "license applicant", "submit written application on board form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "wholesaler or manufacturer", "obtain one license for each entity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "publicly or conspicuously display license for inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s435_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "State Board of Pharmacy", "issue licenses only to authorized persons", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s435_050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "State Board of Pharmacy", "issue licenses upon written application and fee", [], [], "", "fee not exceeding $300", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "license", "in effect for one year", [], [], "", "1 year", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s435_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "State Board of Pharmacy", "revoke license for violation by written notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "State Board of Pharmacy", "transmit copy of revocation to Attorney General", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "instruct sheriff to seize written license", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s435_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.right, "licensee", "appeal revocation and seizure to circuit court", [], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "licensee", "file appeal notice and sworn statement", [], [], "at time of filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "circuit court", "hear and dispose of appeal summarily", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "circuit court", "order reinstatement and restoration", ["board action without sufficient grounds"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "order seized property destroyed", ["licensee guilty and revocation justifiable"], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "carry out court destruction order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s435_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "State Board of Pharmacy", "prepare, print, and distribute licensing rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s435_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "seller", "identify manufacturer, distributor, and dates on container", [], [], "", "", "wholesale or retail", [], ""⟩,
        ⟨.duty, "manufacturer", "place expiration date on goods made post-1994", [], [], "manufactured after December 31, 1994", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "seller", "comply with OHA grade and quality standards", [], [], "", "", "wholesale or retail", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.duty, "manufacturer", "mark date of manufacture or expiration date", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "manufacturer", "place expiration date on post-1994 contraceptives", [], [], "manufactured after December 31, 1994", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s435_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "adopt standards for contraceptive and prophylactic goods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "State Board of Pharmacy", "adopt rules enforcing contraceptive provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "Oregon Health Authority", "publish brand names of complying goods", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s435_105 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "State Board of Pharmacy", "agree with health authority for condom inspections", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "inspect condom stock under board agreement", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "enforce applicable Pharmacy Board rules under agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s435_120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "board", "retain and use collected license fees", [], ["as provided in this section"], "", "", "ORS 435.010 to 435.130", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s435_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "Justice courts", "concurrent jurisdiction with circuit courts", [], [], "", "", "ORS 435.010 to 435.130 violations", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s435_190 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.definition, "Contraception", "methods preventing fertilization or uterine implantation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.definition, "Contraception", "postcoital pregnancy-prevention methods, drugs, devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.definition, "Contraception", "any other pregnancy prevention process or method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 4⟩, [⟨.definition, "Public body", "public body per 174.109 and OHSU", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 5⟩, [⟨.definition, "Reproductive health", "reproductive processes, functions and systems across life", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 6⟩, [⟨.definition, "Reproductive health care", "family planning, pregnancy, fertility, sterilization, related care", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s435_205 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "OHA and local health departments", "offer family planning and birth control services", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "OHA and local health departments", "jointly offer family planning services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of OHA", "initiate family planning discussions with interested persons", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "OHA", "furnish consultation and assistance to local departments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.permission, "health agencies", "include interviews with trained personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.permission, "health agencies", "include distribution of literature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.permission, "health agencies", "include referral to licensed health professionals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 5⟩, [⟨.permission, "health agencies", "include distribution of charts, drugs, contraceptives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 6⟩, [⟨.duty, "health agencies", "provide information in appropriate non-English language", ["significant non-English population"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [⟨.power, "local health department", "adopt fee schedule for services", ["consent of local health authority"], [], "", "", "", [], ""⟩,
        ⟨.effect, "fees", "reasonably calculated not to exceed costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 8⟩, [⟨.duty, "local health department", "collect fees per adopted schedule", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "local health department", "fee moneys usable for authorized services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s435_210 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.right, "every individual", "fundamental right to make reproductive health decisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s435_215 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.prohibition, "public body", "penalize privileges for reproductive care decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.prohibition, "public body", "affect public assistance rights for care decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 4⟩, [⟨.duty, "public reproductive care personnel", "advise individual orally and in writing of rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 5⟩, [⟨.duty, "public reproductive care personnel", "recognize reproductive decision-making as fundamental right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 6⟩, [⟨.prohibition, "public reproductive care personnel", "require reason for accepting or refusing care", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s435_225 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.permission, "officer, employee or agent", "refuse duty contrary to personal religious beliefs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "officer, employee or agent", "notify immediate supervisor in writing of refusal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "public body", "immediately arrange alternate officer, employee or agent", ["officer refuses under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.prohibition, "public body", "discipline or discriminate based on lawful refusal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s435_230 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "implement and fund reproductive health programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "health care provider", "be certified to receive OHA funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "Oregon Health Authority", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 3⟩, [⟨.power, "Oregon Health Authority", "adopt rules establishing reproductive health programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 4⟩, [⟨.power, "Oregon Health Authority", "adopt rules establishing provider certification process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 5⟩, [⟨.power, "Oregon Health Authority", "adopt rules establishing fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s435_235 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.purpose, "Legislative Assembly", "liberally construe ORS 435.205 to 435.235", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s435_240 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.prohibition, "public body or personnel", "deprive consenting individual of reproductive choices", [], ["ORS 435.225"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.prohibition, "public body or personnel", "interfere with consenting individual's reproductive choices", [], ["ORS 435.225"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.prohibition, "public body or personnel", "prohibit licensed provider from providing reproductive care", [], ["ORS 435.225"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.prohibition, "public body or personnel", "interfere with licensed provider providing reproductive care", [], ["ORS 435.225"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/e", some 5⟩, [⟨.prohibition, "public body or personnel", "impose liability or deprive rights for reproductive decisions", [], ["ORS 435.225"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/f", some 6⟩, [⟨.prohibition, "public body or personnel", "impose liability for assisting reproductive health rights", [], ["ORS 435.225", "actions otherwise violate law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 8⟩, [⟨.effect, "laws, rules, ordinances, taxes", "apply if promoting safety without unreasonable burden", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 9⟩, [⟨.exemption, "public body", "not required to provide or pay care", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9]⟩

noncomputable def c_s435_245 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.right, "any person", "bring action for injunctive relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "court", "award reasonable attorney fees to prevailing plaintiff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.effect, "ORS 30.260 to 30.300", "apply to action under this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s435_250 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "safeguard right to obtain and use contraception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "construe state laws to protect these rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s435_252 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.definition, "Care to a victim of sexual assault", "licensed medical care to sexual assault victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.definition, "Culturally competent", "sensitive to patient faith, race, ethnicity, origin", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.definition, "Emergency contraception", "FDA-approved drug or device preventing post-intercourse pregnancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.definition, "Hospital", "hospital per ORS 442.015 excluding 441.065 institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.definition, "Sexual assault", "unwanted sexual contact per ORS 163.305", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 5⟩, [], true⟩,
    ⟨⟨x22, "6/a", some 6⟩, [⟨.definition, "Victim of sexual assault", "individual stated or accompanied as victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/b", some 7⟩, [⟨.definition, "Victim of sexual assault", "individual reasonably believed by personnel as victim", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s435_254 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "hospital providing sexual assault care", "promptly provide accurate written and oral information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "hospital providing sexual assault care", "promptly orally inform victim of emergency contraception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.duty, "hospital providing sexual assault care", "provide emergency contraception immediately upon request", [], ["medically contraindicated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 5⟩, [⟨.duty, "Oregon Health Authority", "produce emergency contraception materials for hospital EDs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 6⟩, [⟨.power, "Director of OHA", "approve informational materials produced by other entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 7⟩, [], true⟩,
    ⟨⟨x23, "2/c/A", some 8⟩, [⟨.duty, "informational materials", "be written clearly and culturally competently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c/B", some 9⟩, [⟨.duty, "informational materials", "explain emergency contraception use, safety and effectiveness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c/B/i", some 10⟩, [⟨.effect, "informational materials", "state FDA-approved safe effective over-the-counter medication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c/B/ii", some 11⟩, [⟨.effect, "informational materials", "state medication is more effective sooner taken", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c/B/iii", some 12⟩, [⟨.effect, "informational materials", "state medication will not disrupt established pregnancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 13⟩, [⟨.duty, "Oregon Health Authority", "respond to complaints per ORS 441.044", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 14⟩, [⟨.duty, "Oregon Health Authority", "incorporate section requirements into hospital care rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 15⟩, [⟨.power, "Director of OHA", "adopt rules necessary to carry out section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 16⟩, [], true⟩,
    ⟨⟨x23, "6/a", some 17⟩, [⟨.effect, "information", "accurate if supported by peer-reviewed research", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/b", some 18⟩, [⟨.effect, "information", "accurate if recognized by leading professional organizations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s435_256 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Oregon Health Authority", "impose civil penalty against hospital for violations", [], [], "", "not to exceed $1,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s435_475 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.exemption, "hospital", "not required to admit patient for termination", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.exemption, "hospital", "not liable for refusal under adopted policy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "hospital", "notify person seeking admission of refusal policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "hospital without refusal policy", "admit pregnancy termination patients under equal conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.prohibition, "state or local public hospital", "adopt policy excluding pregnancy termination patients", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s435_485 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.exemption, "physician or naturopathic physician", "not required to advise or participate", ["refusal elected and advised to patient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.exemption, "hospital employee or medical staff", "not required to participate in termination", ["notifies hospital of election not to participate"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s435_496 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "person in charge of institution", "report induced pregnancy termination within 30 days", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.duty, "attending physician or naturopathic physician", "report pregnancy termination performed outside institution", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "person filing report", "report known follow-up visit and any complications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person filing report", "report source of follow-up visit information", ["not personally aware of visit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.prohibition, "person filing report", "disclose names or identities of parents", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s435_990 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "ORS 435.010 to 435.130", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.penalty, "seller of noncomplying goods", "Class C misdemeanor", [], [], "", "", "ORS 435.010 goods", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s435_010, c_s435_020, c_s435_030, c_s435_050, c_s435_060, c_s435_070, c_s435_080, c_s435_090, c_s435_100, c_s435_105, c_s435_120, c_s435_130, c_s435_190, c_s435_205, c_s435_210, c_s435_215, c_s435_225, c_s435_230, c_s435_235, c_s435_240, c_s435_245, c_s435_250, c_s435_252, c_s435_254, c_s435_256, c_s435_475, c_s435_485, c_s435_496, c_s435_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s435_010, c_s435_020, c_s435_030, c_s435_050, c_s435_060, c_s435_070, c_s435_080, c_s435_090, c_s435_100, c_s435_105, c_s435_120, c_s435_130, c_s435_190, c_s435_205, c_s435_210, c_s435_215, c_s435_225, c_s435_230, c_s435_235, c_s435_240, c_s435_245, c_s435_250, c_s435_252, c_s435_254, c_s435_256, c_s435_475, c_s435_485, c_s435_496, c_s435_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T435.N0
