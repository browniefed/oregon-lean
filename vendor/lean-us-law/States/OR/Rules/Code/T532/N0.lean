import UsLaw.Kernel.Norm
import States.OR.Code.T532.S0

namespace States.OR.Rules.Code.T532.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T532.«s532.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T532.«s532.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T532.«s532.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T532.«s532.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T532.«s532.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T532.«s532.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T532.«s532.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T532.«s532.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T532.«s532.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T532.«s532.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T532.«s532.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T532.«s532.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T532.«s532.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T532.«s532.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T532.«s532.990»

noncomputable def c_s532_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Booming equipment", "includes boom sticks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Brand", "identifying mark on forest products or equipment", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "brand owner", "continue brands registered on October 1, 1951", [], ["brands enclosed in letter \"C\""], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Catch brand", "identifying mark on previously owned products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Forest products", "fallen tree cut form before manufacturing", [], ["peeler cores"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Highway", "street, road or thoroughfare for public use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Motor vehicle", "self-propelled vehicle or train transporting forest products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Railroad", "self-propelled vehicle or train on fixed rails", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "Waters of this state", "water bodies capable of transporting forest products", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s532_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "person putting, shipping, or booming", "impress registered mark or brand conspicuously", [], ["ORS 532.030"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "State Forester", "issue rules and regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s532_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.exemption, "person east of Cascades", "put or ship products without registered brand", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "person east of Cascades", "penalties under ORS 532.990 inapplicable", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person east of Cascades", "register and use brand in State Forester", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "registered brand east of Cascades", "ORS 532.010 to 532.140 apply to products", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s532_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "forest products and equipment", "presumed property of registered brand owner", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "forest products with catch brand", "presumed property of catch brand owner", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "multiple catch brands", "presumed property of latest catch brand owner", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s532_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "person selecting brand", "apply for registration before using", [], [], "", "", "State Forester", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "State Forester", "file statement, register brand, return copy", ["brand not identical or confusingly similar"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Forester", "give notice of refusal to register", ["brand conflicts with or resembles registered"], [], "", "", "", [], ""⟩,
        ⟨.right, "applicant", "select another brand upon notice of refusal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s532_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "person desiring catch brand", "apply for registration before using", [], [], "", "", "State Forester", [], ""⟩,
        ⟨.effect, "provisions for brand registration", "apply equally to catch brands", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Forester", "designate mark or brand as catch brand", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant for catch brand", "enclose mark in letter \"C\"", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "use letter \"C\" except for catch brand", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s532_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "certified brand registration copy", "received as evidence of registration and ownership", [], [], "", "", "courts of this state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s532_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "registered mark or brand", "assignable in law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Forester", "file assignment, enter in register, certify copy", [], [], "upon fee payment and assignment presentation", "", "", [], ""⟩,
        ⟨.effect, "assignee of brand", "becomes owner with exclusive use right", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s532_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "State Forester", "cancel registration upon petition of brand owner", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "canceled mark or brand", "open to registration by subsequent applicant", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s532_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "State Forester", "notify owners to renew log marks", [], [], "each five-year period", "", "", [], ""⟩,
        ⟨.duty, "State Forester", "give renewal certificate", [], [], "upon receipt of renewal fee", "", "", [], ""⟩,
        ⟨.effect, "renewal certificate", "gives holder exclusive right to continue use", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "owner failing to renew", "brand forfeited and removed from records", [], [], "within three months after notification", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "person", "claim or own unrenewed log mark", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to renew log mark", "deemed an abandonment of mark", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "other person", "adopt or use abandoned mark after recording", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Forester", "reissue abandoned or canceled brand for one year", [], ["previous owner or assignee"], "one year", "", "", [], ""⟩,
        ⟨.power, "State Forester", "determine entitled applicant in dispute", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s532_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "application to register brand", "fee is $20", [], [], "", "$20", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "application for assignment", "fee is $20", [], [], "", "$20", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "every other registration certificate", "fee is $20", [], [], "", "$20", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.effect, "copy of drawing", "fee is reasonable expense of preparation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.effect, "renewing brands or marks", "fee is $20", [], [], "", "$20", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s532_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.procedure, "State Forester", "pay collected fees into State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "credit fees to State Forestry Department Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "fees credited", "available for expenses under ORS 532.010-532.140", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s532_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.prohibition, "person", "put or ship unbranded forest products", [], ["permitted under ORS 532.030"], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "use unbranded booming equipment", [], ["permitted under ORS 532.030"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.prohibition, "person", "possess or control marked forest products", [], ["authorization of registered mark owner", "ORS 532.030"], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "possess unbranded products required to be branded", [], ["permitted under ORS 532.030"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.prohibition, "person", "mark forest products with false brand", [], ["permitted under ORS 532.030"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.prohibition, "person", "mark products with unregistered catch brand", [], ["permitted under ORS 532.030"], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "mark unacquired products with catch brand", [], ["permitted under ORS 532.030"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 5⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 6⟩, [⟨.exemption, "railroads", "prohibitions in subsection (1)(b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 7⟩, [⟨.exemption, "log patrol or salvage corporations", "prohibitions in subsection (1)(b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 8⟩, [⟨.effect, "branding three logs", "satisfies branding requirement on vehicle", [], [], "", "vehicle carrying over 3 logs", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s532_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "person", "counterfeit registered brand and mark products", ["intent to injure or defraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.prohibition, "person", "cut out, alter or obliterate brand", ["intent to injure or defraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.prohibition, "person", "dispose of or appropriate marked products", ["intent to injure or defraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.prohibition, "person", "buy, acquire or deal in marked products", ["intent to injure or defraud"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s532_990 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.penalty, "violator of ORS 532.130", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.penalty, "violator of ORS 532.140", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s532_010, c_s532_020, c_s532_030, c_s532_040, c_s532_050, c_s532_060, c_s532_070, c_s532_080, c_s532_090, c_s532_100, c_s532_110, c_s532_120, c_s532_130, c_s532_140, c_s532_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s532_010, c_s532_020, c_s532_030, c_s532_040, c_s532_050, c_s532_060, c_s532_070, c_s532_080, c_s532_090, c_s532_100, c_s532_110, c_s532_120, c_s532_130, c_s532_140, c_s532_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T532.N0
