import UsLaw.Kernel.Norm
import States.OR.Code.T625.S0

namespace States.OR.Rules.Code.T625.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T625.«s625.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T625.«s625.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T625.«s625.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T625.«s625.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T625.«s625.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T625.«s625.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T625.«s625.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T625.«s625.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T625.«s625.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T625.«s625.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T625.«s625.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T625.«s625.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T625.«s625.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T625.«s625.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T625.«s625.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T625.«s625.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T625.«s625.180»
noncomputable abbrev x17 : Sec := States.OR.Code.T625.«s625.190»
noncomputable abbrev x18 : Sec := States.OR.Code.T625.«s625.200»
noncomputable abbrev x19 : Sec := States.OR.Code.T625.«s625.212»
noncomputable abbrev x20 : Sec := States.OR.Code.T625.«s625.215»
noncomputable abbrev x21 : Sec := States.OR.Code.T625.«s625.220»
noncomputable abbrev x22 : Sec := States.OR.Code.T625.«s625.270»
noncomputable abbrev x23 : Sec := States.OR.Code.T625.«s625.810»
noncomputable abbrev x24 : Sec := States.OR.Code.T625.«s625.990»
noncomputable abbrev x25 : Sec := States.OR.Code.T625.«s625.995»

noncomputable def c_s625_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Bakery", "place regularly preparing bakery products for outside sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Bakery product", "bread and similar goods for human food", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Container", "wrapper in which bakery products sold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Distributor", "person distributing bakery products at wholesale retail", [], ["licensed manufacturer", "retail food store"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/a", some 5⟩, [], true⟩,
    ⟨⟨x0, "5/b", some 6⟩, [], true⟩,
    ⟨⟨x0, "6", some 7⟩, [⟨.definition, "Label or labeled", "bread net weight maker and identity labeling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 8⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 9⟩, [], true⟩,
    ⟨⟨x0, "6/c", some 10⟩, [], true⟩,
    ⟨⟨x0, "6/d", some 11⟩, [], true⟩,
    ⟨⟨x0, "6/e", some 12⟩, [], true⟩,
    ⟨⟨x0, "7", some 13⟩, [⟨.definition, "Person", "individual partnership corporation association or club", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s625_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "person", "operate bakery without license", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.exemption, "nonprofit domestic kitchen bakery", "exempt from bakery license requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s625_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "applicant", "apply in writing for bakery license", [], [], "", "", "Department of Agriculture", [], ""⟩,
        ⟨.duty, "Department of Agriculture", "inspect bakery premises, equipment, plans, specifications", [], [], "after application and fees received", "", "", [], ""⟩,
        ⟨.duty, "Department of Agriculture", "approve application and issue license certificate", ["premises sanitary", "complies with ORS 625.010-625.270"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Department of Agriculture", "refuse bakery license application", ["applicant made material false statement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Department of Agriculture", "refuse bakery license application", ["premises or equipment not sanitary"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "domestic kitchen bakery", "denial solely for being in domestic kitchen", ["constructed and maintained sanitarily"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "Department of Agriculture", "refuse bakery license application", ["applicant failed to comply with laws"], [], "", "", "", [], ""⟩,
        ⟨.right, "applicant", "reasonable time up to 30 days to comply", [], [], "", "up to 30 days", "", [], ""⟩,
        ⟨.duty, "Department of Agriculture", "refuse bakery license application", ["applicant refuses or neglects to comply"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s625_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "bakery licensee", "renew bakery license annually", [], [], "annually; upon paying fee", "", "", [], ""⟩,
        ⟨.prohibition, "bakery licensee", "transfer license or apply to other location", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Department of Agriculture", "issue licenses to additional bakery users", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "additional user bakery license", "covers all licensee's operations at bakery", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Agriculture", "recognize more than one primary operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Department of Agriculture", "assess license fee to additional user", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "additional user gross sales", "independent of other users or primary operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "Department of Agriculture", "adopt rules for additional user license dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.power, "Department of Agriculture", "adopt rules determining primary and additional user responsibilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.duty, "recognized primary operator", "notify department of rental or lease termination", [], [], "upon expiration or termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.exemption, "domestic kitchen bakery", "subsections (1) to (5) inapplicable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s625_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Department of Agriculture", "cancel or suspend bakery license", ["licensee violated bakery laws or regulations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "Department of Agriculture", "cancel or suspend bakery license", ["insanitary condition not remedied within 10 days"], [], "10 days after written notice", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s625_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "operator of licensed bakery", "post license certificate conspicuously", [], [], "", "", "on licensed premises", [], ""⟩,
        ⟨.duty, "licensee", "surrender certificate promptly upon demand", ["license revoked or suspended"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.prohibition, "any person", "sell or distribute bakery product without license", [], ["retail food store", "retail fixed place"], "", "", "", [], ""⟩,
        ⟨.exemption, "person distributing own products", "distributor's license not required", ["solely products made in licensed bakery"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "applicant", "file bakery distributor license application in writing", [], [], "", "", "Department of Agriculture", [], ""⟩,
        ⟨.duty, "Department of Agriculture", "inspect distributor premises and equipment", [], [], "after application and fees received", "", "", [], ""⟩,
        ⟨.duty, "Department of Agriculture", "approve application and issue numbered license certificate", ["premises sanitary", "complies with ORS 625.010-625.270"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "Department of Agriculture", "refuse, revoke or suspend distributor license", ["violation of bakery laws or regulations"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.permission, "bakery distributor", "renew license annually", [], [], "annually; upon application and fee payment", "", "", [], ""⟩,
        ⟨.effect, "distributor's license", "not transferable and strictly personal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "distributor licensee", "post license certificate conspicuously", [], [], "", "", "principal public place of business", [], ""⟩,
        ⟨.duty, "distributor licensee", "display license statement conspicuously on vehicles", [], [], "", "", "outside of each vehicle", [], ""⟩,
        ⟨.duty, "distributor licensee", "surrender certificate promptly upon demand", ["license revoked or suspended"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "Department of Agriculture", "periodically inspect each licensed bakery", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Agriculture", "periodically inspect each licensed distributor vehicle", [], [], "", "", "transporting bakery products in state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Department of Agriculture", "prescribe reasonable sanitation requirements", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator of sanitation regulation", "punishable under ORS 625.990 and 625.995", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Agriculture", "amend, alter or repeal sanitation regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "Department of Agriculture", "exercise powers to carry out ORS 625.010-625.270", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Agriculture", "adopt, amend or repeal rules", [], [], "", "", "ORS 625.010 to 625.270", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "Department of Agriculture", "include container advertising and contents rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "Department of Agriculture", "include labeling size, form and printing rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.duty, "Department of Agriculture", "include identity, weight and quality standards", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s625_180 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "bakery or bakery distributor", "pay license fee", [], [], "", "", "doing business in state", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.power, "Department of Agriculture", "adopt fee schedule rules for distributor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.power, "Department of Agriculture", "adopt fee schedule rules for domestic kitchen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.power, "Department of Agriculture", "adopt fee schedule rules for other bakery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [⟨.power, "Department of Agriculture", "base license fee on annual gross sales", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Agriculture", "calculate fee using prior year gross sales", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Agriculture", "base fee on estimated gross sales", ["full calendar year sales unavailable"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Agriculture", "adjust prior fee to actual gross sales", ["renewal after estimated fee year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 6⟩, [⟨.prohibition, "Department of Agriculture", "charge fee higher than 2025-2026 fee", [], [], "", "", "same type and sales volume", [], ""⟩,
        ⟨.prohibition, "Department of Agriculture", "change same license fee more than annually", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s625_190 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.appropriation, "bakery fees", "deposited in Department of Agriculture Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "bakery fees", "continuously appropriated to Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_200 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "bakery", "bread loaf weight must conform to rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "bread loaf", "deemed loaf whether wrapped or sliced", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "wrapped bread loaf", "deemed package form; net weight required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.prohibition, "any person", "manufacture or sell nonconforming bread loaves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.exemption, "biscuits, buns, crackers, rolls, cakes", "section inapplicable", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seller", "sell exempt products by weight or count", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seller", "mark package with weight or count", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seller", "label package with net weight", ["package contains more than 12"], [], "", ">12", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s625_212 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.definition, "Bread", "specified breads and breads identified by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.definition, "Buns", "specified buns and buns identified by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.definition, "Enriched", "addition of vitamins, minerals and other nutrients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.definition, "Rolls", "specified rolls and rolls identified by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s625_215 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "any person", "manufacture or sell bread, rolls or buns", [], ["enriched"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "any person", "manufacture or sell bread, rolls or buns", [], ["made only with whole grain flours"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s625_220 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "seller", "conspicuously label bread loaves sold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.exemption, "bakery displaying unwrapped bread", "bread loaf labeling requirement inapplicable", ["immediately placed in bag upon purchase"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.exemption, "wholesale bakery selling to restaurant", "bread loaf labeling requirement inapplicable", ["bread consumed on premises"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.exemption, "occasional temporary bake sale", "bread loaf labeling requirement inapplicable", ["held by specified organization"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s625_270 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.prohibition, "any person", "sell, hold or bake nonconforming bread", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_810 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "ORS 616.215, 616.235, 616.250", "applicable to this chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_990 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.penalty, "violator of ORS 625.010-625.270", "Class A violation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "justice courts", "concurrent criminal jurisdiction with circuit courts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s625_995 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Department of Agriculture", "impose civil penalty for violation", [], [], "", "", "ORS 625.010 to 625.270", [], ""⟩,
        ⟨.effect, "continuing violation", "each day considered separate violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "Department of Agriculture", "adopt schedule of civil penalties by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "civil penalty", "maximum $10,000 per violation", [], [], "", "$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.procedure, "Department of Agriculture", "impose penalty under ORS 183.745", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "applicant for hearing", "file written hearing application within 10 days", [], [], "within 10 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.appropriation, "civil penalty moneys", "deposited in General Fund for Department Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s625_010, c_s625_020, c_s625_030, c_s625_040, c_s625_050, c_s625_055, c_s625_060, c_s625_070, c_s625_080, c_s625_090, c_s625_100, c_s625_110, c_s625_120, c_s625_140, c_s625_150, c_s625_160, c_s625_180, c_s625_190, c_s625_200, c_s625_212, c_s625_215, c_s625_220, c_s625_270, c_s625_810, c_s625_990, c_s625_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s625_010, c_s625_020, c_s625_030, c_s625_040, c_s625_050, c_s625_055, c_s625_060, c_s625_070, c_s625_080, c_s625_090, c_s625_100, c_s625_110, c_s625_120, c_s625_140, c_s625_150, c_s625_160, c_s625_180, c_s625_190, c_s625_200, c_s625_212, c_s625_215, c_s625_220, c_s625_270, c_s625_810, c_s625_990, c_s625_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T625.N0
