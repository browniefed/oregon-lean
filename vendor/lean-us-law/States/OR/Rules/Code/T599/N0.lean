import UsLaw.Kernel.Norm
import States.OR.Code.T599.S0

namespace States.OR.Rules.Code.T599.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T599.«s599.205»
noncomputable abbrev x1 : Sec := States.OR.Code.T599.«s599.215»
noncomputable abbrev x2 : Sec := States.OR.Code.T599.«s599.235»
noncomputable abbrev x3 : Sec := States.OR.Code.T599.«s599.245»
noncomputable abbrev x4 : Sec := States.OR.Code.T599.«s599.251»
noncomputable abbrev x5 : Sec := States.OR.Code.T599.«s599.255»
noncomputable abbrev x6 : Sec := States.OR.Code.T599.«s599.265»
noncomputable abbrev x7 : Sec := States.OR.Code.T599.«s599.269»
noncomputable abbrev x8 : Sec := States.OR.Code.T599.«s599.273»
noncomputable abbrev x9 : Sec := States.OR.Code.T599.«s599.275»
noncomputable abbrev x10 : Sec := States.OR.Code.T599.«s599.285»
noncomputable abbrev x11 : Sec := States.OR.Code.T599.«s599.295»
noncomputable abbrev x12 : Sec := States.OR.Code.T599.«s599.305»
noncomputable abbrev x13 : Sec := States.OR.Code.T599.«s599.315»
noncomputable abbrev x14 : Sec := States.OR.Code.T599.«s599.335»
noncomputable abbrev x15 : Sec := States.OR.Code.T599.«s599.345»
noncomputable abbrev x16 : Sec := States.OR.Code.T599.«s599.355»
noncomputable abbrev x17 : Sec := States.OR.Code.T599.«s599.385»
noncomputable abbrev x18 : Sec := States.OR.Code.T599.«s599.395»
noncomputable abbrev x19 : Sec := States.OR.Code.T599.«s599.401»
noncomputable abbrev x20 : Sec := States.OR.Code.T599.«s599.406»
noncomputable abbrev x21 : Sec := States.OR.Code.T599.«s599.416»
noncomputable abbrev x22 : Sec := States.OR.Code.T599.«s599.421»
noncomputable abbrev x23 : Sec := States.OR.Code.T599.«s599.426»
noncomputable abbrev x24 : Sec := States.OR.Code.T599.«s599.431»
noncomputable abbrev x25 : Sec := States.OR.Code.T599.«s599.485»
noncomputable abbrev x26 : Sec := States.OR.Code.T599.«s599.490»
noncomputable abbrev x27 : Sec := States.OR.Code.T599.«s599.495»
noncomputable abbrev x28 : Sec := States.OR.Code.T599.«s599.510»
noncomputable abbrev x29 : Sec := States.OR.Code.T599.«s599.520»
noncomputable abbrev x30 : Sec := States.OR.Code.T599.«s599.530»
noncomputable abbrev x31 : Sec := States.OR.Code.T599.«s599.540»
noncomputable abbrev x32 : Sec := States.OR.Code.T599.«s599.550»
noncomputable abbrev x33 : Sec := States.OR.Code.T599.«s599.560»
noncomputable abbrev x34 : Sec := States.OR.Code.T599.«s599.610»
noncomputable abbrev x35 : Sec := States.OR.Code.T599.«s599.620»
noncomputable abbrev x36 : Sec := States.OR.Code.T599.«s599.630»
noncomputable abbrev x37 : Sec := States.OR.Code.T599.«s599.640»
noncomputable abbrev x38 : Sec := States.OR.Code.T599.«s599.991»

noncomputable def c_s599_205 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Dairy cattle", "recognized bovine breeds used primarily for milk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Department", "State Department of Agriculture of Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Director", "director of the department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Licensee", "person licensed to operate livestock auction market", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Livestock", "horses, mules, asses, cattle, sheep, swine, goats, poultry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Livestock auction market", "public consign-and-sale livestock business", [], ["breed/nonprofit associations, 4-H, fairs, owner premises"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Meat dealer", "person licensed to slaughter meat food animals", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s599_215 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "any person", "operate livestock auction market without valid license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "any person", "interfere with veterinarian performing chapter duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.prohibition, "licensee or managing agent", "operate market where sanitary conditions not met", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.prohibition, "licensee", "sell or offer unexamined, untested, untreated livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.prohibition, "person other than meat dealer", "remove immediate-slaughter animal from market zone", [], ["transported directly out of state"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.prohibition, "meat dealer", "fail to slaughter removed animal within 8 days", [], [], "within 8 days of removal", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s599_235 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "market operator", "pay $100 annual license fee", [], [], "on or before June 30 annually", "$100", "", [], ""⟩,
        ⟨.duty, "market operator", "obtain separate license for each facility location", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "fees continuously appropriated for chapter administration", [], ["fees under ORS 599.269"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "license fee prorated", "fee is $25 per remaining quarter", ["application made after September 30"], [], "", "$25 per quarter", "", [], ""⟩,
        ⟨.definition, "license year", "period July 1 to June 30 next following", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "refund license fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "licensee", "post names and addresses of owners conspicuously", [], [], "", "", "main business office", [], ""⟩,
        ⟨.duty, "licensee", "post livestock auction market operator's license conspicuously", [], [], "", "", "main business office", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s599_245 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "licensee", "maintain approved bond filed with department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "renew bond whenever license is renewed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bond", "conditioned on paying legal claims of sellers/buyers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "surety", "be corporate surety licensed in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.prohibition, "surety", "cancel bond without 60 days written notice", [], [], "60 days after notice received", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "department", "determine bond amount by schedule after hearing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "require financial statement or other information from applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.effect, "licensee complying with Packers and Stockyards Act", "deemed in compliance with section bonding requirements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "stop market operations immediately", ["federal bond canceled or terminated"], [], "", "", "", [], ""⟩,
        ⟨.effect, "license of market operator", "deemed suspended and surrendered to department", ["federal bond canceled until another obtained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [⟨.effect, "multiple claimants", "share pro rata in bond proceeds", [], ["priority of State and department claims"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s599_251 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "department", "give reasonable notice to file claims", ["licensee defaults on bond condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "department", "fix reasonable time for filing claims", ["licensee defaults on bond condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "department", "investigate filed claims and verify circumstances and good faith", ["licensee defaults on bond condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.power, "department", "settle claims with surety without legal action", ["claimants approve"], [], "", "", "", [], ""⟩,
        ⟨.effect, "settlement", "final between surety and claimants", [], ["appealed to circuit court within 30 days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.duty, "department", "file declaratory judgment action in circuit court", ["claimant or surety disagrees with findings"], [], "", "", "", [], ""⟩,
        ⟨.effect, "court order", "final between surety and claimants", [], ["appealed as prescribed by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s599_255 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "department", "revoke, suspend, or refuse license", ["noncompliance with chapter or regulations"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_265 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.definition, "market zone", "contiguous property owned or controlled used for market", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "any person", "handle and sell entering livestock through market facilities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "any person", "comply with chapter and regulations for entering livestock", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s599_269 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "brand inspector", "be present prior to public cattle auction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "pay difference between collected inspection fees and $50", ["24-hour fees do not total $50"], [], "", "up to $50 per 24 hours", "", [], ""⟩,
        ⟨.effect, "section", "applies to associations, fairs, or other groups", [], ["sales by Future Farmer or 4-H groups"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_273 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "questioned livestock", "subject to ORS 604.056", ["ownership or possession question arises on premises"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_275 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "market operator", "retain dairy cattle and hogs in segregated pens", [], ["steers, spayed females, slaughter dairy cattle"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_285 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "licensee", "floor pens and alleyways with impervious material", [], [], "", "", "dairy cattle and hog pens", [], ""⟩,
        ⟨.duty, "licensee", "slope or construct pens and alleys for drainage", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "construct pens, alleyways, fences, racks, troughs sanitarily", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "clean and disinfect pens, alleyways, and equipment", [], [], "after each sale or as prescribed", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_295 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "licensee", "provide impervious quarantine pens with efficient drainage", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "use quarantine pens for infected animals and detention only", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "construct and maintain pens under department regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "placement in quarantine pen", "does not entitle owner to indemnity", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subsection (1)", "does not affect indemnity otherwise provided by law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s599_305 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "licensee", "provide pens with chutes and facilities for handling", [], [], "", "", "in accordance with department regulations", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_315 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "department", "require testing, treating, and examining of livestock", [], [], "", "", "at or through livestock auction markets", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_335 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "licensee", "employ veterinarian to perform required tests and examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "assistant state veterinarian", "direct and control market sanitary practices", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assistant state veterinarian", "notify licensee in writing of insanitary conditions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "take steps to revoke market license", ["improper conditions not corrected in time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "department", "furnish qualified person to make market examinations", ["licensee unable to procure veterinarian"], [], "", "", "", [], ""⟩,
        ⟨.duty, "qualified person", "contact assistant or deputy state veterinarian", ["animal shows abnormality or ill health", "t:at once"], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "reimburse department for actual examination expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "detain animals in quarantine pens until released", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.power, "department", "disqualify veterinarian from official market functions", ["veterinarian not discharging duties", "notice and hearing"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s599_345 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "licensee", "provide for weighing to be done by weighmaster", ["licensee maintains and operates weighing facilities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "licensee or weighmaster", "execute scale tickets in triplicate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee or weighmaster", "issue scale ticket copy to buyer and seller", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s599_355 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "licensee", "keep accurate record of consignment dates received and sold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "licensee", "keep record of name and address of buyer/seller", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "licensee", "keep record of number and species received and sold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.duty, "licensee", "keep record of marks and brands from brand inspector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [⟨.duty, "licensee", "make sales, warranty, and price records available", [], [], "", "", "for inspection by department or interested persons", [], ""⟩,
        ⟨.duty, "licensee", "deliver copy of records and net proceeds", [], [], "", "", "to buyer and seller or authorized agent", [], ""⟩,
        ⟨.duty, "licensee", "keep preceding 12 months sales records accessible", [], [], "accessible during business hours", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s599_385 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "department", "summarily quarantine livestock or premises", ["operator violates chapter or regulations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "department", "apply to county circuit court for court order", ["operator violates chapter or regulations"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s599_395 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "authorize federal agency as its agent", ["more effectively administered by joint action"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.effect, "federal authorized veterinary officers", "have power of deputy state veterinarian", ["engaged under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.effect, "federal agents and employees", "have power of department employees", ["engaged under subsection (1)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s599_401 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.prohibition, "person", "operate livestock auction market without license", [], [], "", "", "within this state", [], ""⟩,
        ⟨.effect, "livestock auction market license", "is personal to holder and nontransferable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.permission, "licensee", "move auction market facility location", ["prior written application approved by department"], [], "", "", "within boundaries of trade area served", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.duty, "department", "notify applicant of decision by certified mail", [], [], "within 30 days of application receipt", "", "", [], ""⟩,
        ⟨.effect, "application", "deemed approved", ["department fails to act within 30 days"], [], "", "", "", [], ""⟩,
        ⟨.right, "applicant", "request hearing on move application", ["application denied"], [], "during current year or renewal", "", "", [], ""⟩,
        ⟨.duty, "department", "hold hearing on suitability and adequacy", ["hearing requested"], [], "within 30 days thereafter", "", "", [], ""⟩,
        ⟨.effect, "ORS 599.421 and 599.426", "applicable if move hearing is held", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 4⟩, [⟨.duty, "department", "treat application as new license application", ["move results in substantial extension"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "consider application", ["requirements for new license not met"], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "establish criteria by rule for substantial extension", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s599_406 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.duty, "applicant", "furnish required names and addresses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "permit listing fewer persons by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.duty, "applicant", "furnish exact location and legal description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.duty, "applicant", "furnish financial statement as department requires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.duty, "applicant", "furnish pictures, plans, specifications and completion dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/e", some 5⟩, [⟨.duty, "applicant", "furnish anticipated livestock source, type, quantity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/f", some 6⟩, [⟨.duty, "applicant", "furnish boundaries, proposed services, benefits statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/g", some 7⟩, [⟨.duty, "applicant", "furnish further information required or helpful", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 9⟩, [⟨.effect, "livestock auction market license", "expires on next succeeding June 30", [], ["paragraph (d) of this subsection"], "", "", "", [], ""⟩,
        ⟨.power, "department", "receive, consider, grant renewal application", [], [], "quarter preceding June 30", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 10⟩, [⟨.duty, "applicant", "file renewal application with required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 11⟩, [⟨.effect, "license", "remains in effect beyond expiration date", ["timely renewal application filed with fee"], [], "", "", "", [], ""⟩,
        ⟨.effect, "department authority under ORS 599.255", "not limited by this paragraph", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 12⟩, [⟨.duty, "department", "consider ORS 599.421 (1) matters and compliance", [], [], "", "", "consideration of renewal license", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 13⟩, [⟨.duty, "applicant", "pay fee required by ORS 599.235", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "pay application processing fee of $1,000", [], ["ORS 599.421 (2) and (3)"], "", "$1,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s599_416 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "establish time, date, place for hearing", [], [], "upon receipt of application and fees", "", "", [], ""⟩,
        ⟨.procedure, "department", "hold hearing within 30 days", [], [], "not later than 30 days", "", "", [], ""⟩,
        ⟨.procedure, "department", "hold hearing in trade area or Salem", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.duty, "department", "publish hearing notice in trade area newspaper", [], [], "at least 10 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.duty, "department", "forward hearing notice to known interested persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.duty, "record of hearing", "contain proof of publication and notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s599_421 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "State Department of Agriculture", "consider ability to qualify under federal Act", [], [], "", "", "consideration of application", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "State Department of Agriculture", "consider hearing evidence and application data", [], [], "", "", "consideration of application", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "State Department of Agriculture", "consider existing services and industry impact", [], [], "", "", "consideration of application", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.duty, "State Department of Agriculture", "consider prior experience and continuous service ability", [], [], "", "", "consideration of application", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 5⟩, [⟨.procedure, "applicant", "submit modified application on ownership change", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "application under subsection (2)", "exempt from ORS 599.406 (3) processing fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [⟨.exemption, "application for reissuance of license", "exempt from ORS 599.406 (3) processing fee", ["within one year of valid expiration"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s599_426 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "issue license", ["department determines application should be granted"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "forward written denial order by certified mail", ["application denied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.right, "applicant", "file request for reconsideration", [], [], "within 30 days of denial order", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.power, "department", "grant application, modify, affirm or order rehearing", ["reconsideration request filed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "render notice of action to applicant", [], [], "within 30 days of receiving data", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s599_431 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "State Department of Agriculture", "grant renewal of license without hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "hold hearing pursuant to ORS 599.416", ["public interest, board request, or denial"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_485 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.definition, "stockyards", "place operated for compensation receiving livestock", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_490 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "State Department of Agriculture", "require testing, treating, examining of livestock", [], [], "", "", "at or through stockyard", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_495 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.power, "State Department of Agriculture", "agree to assume authority over stockyards", [], [], "", "", "cooperative agreement with federal government", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.power, "State Department of Agriculture", "agree to carry out disease eradication programs", [], [], "", "", "cooperative agreement with federal government", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [⟨.power, "State Department of Agriculture", "contract with federal agencies to receive funds", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Department of Agriculture", "federal funds continuously appropriated", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s599_510 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.prohibition, "person", "agree or attempt to prevent competitive bidding", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_520 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.prohibition, "person", "make by-bids or fraudulent bids", [], [], "", "", "at livestock auction sale", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.prohibition, "person", "conspire for fraudulent bid or false statement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "owner or agent false statement", "presumed made with intent to deceive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.permission, "owner or consignor", "announce minimum or reserve bid", [], [], "", "", "at public auction", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s599_530 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.prohibition, "person", "include purebred animal not for bona fide sale", [], [], "", "", "at public auction or sale", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_540 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "owner, consignor, agent or auctioneer", "publicly state reason for withdrawing animal", [], [], "prior to commencement of sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.definition, "purebred livestock", "animals registered or eligible in breed associations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s599_550 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.prohibition, "person", "sell or offer unmilked dairy cow", [], [], "", "", "at public auction", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_560 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.duty, "person selling dairy cows in milk", "file affidavits of two freeholders", [], [], "", "", "with auctioneer of public auction", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_610 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.permission, "person", "apply for temporary horse sale license", ["sale does not exceed one day"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.duty, "department", "issue license", ["approved application received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.duty, "department", "issue license", ["bond, letter of credit, deposit filed"], [], "", "at least $25,000", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 4⟩, [⟨.duty, "department", "issue license", ["license fee paid"], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/d", some 5⟩, [⟨.duty, "department", "issue license", ["statutory and rule requirements complied with"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 6⟩, [⟨.duty, "applicant", "submit separate application, fee and security", [], [], "", "", "each day horses sold", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 7⟩, [⟨.exemption, "specified associations, groups, fairs, owners, licensees", "temporary horse sale license not required", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s599_620 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.exemption, "person licensed under ORS 599.610", "exempt from provisions of this chapter", [], ["ORS 599.245"], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "promulgate regulations for temporary horse sales", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "consider specified factors in rulemaking or enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "3", some 2⟩, [], true⟩,
    ⟨⟨x35, "4", some 3⟩, [], true⟩,
    ⟨⟨x35, "5", some 4⟩, [], true⟩,
    ⟨⟨x35, "6", some 5⟩, [], true⟩,
    ⟨⟨x35, "7", some 6⟩, [], true⟩,
    ⟨⟨x35, "8", some 7⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s599_630 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "State Department of Agriculture", "revoke, suspend, refuse temporary horse license", ["failure to comply with requirements"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_640 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.prohibition, "person", "violate ORS 599.610, 599.620 or regulations", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "conduct public horse auction without temporary license", [], ["livestock auction market or stockyard licensee"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s599_991 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.penalty, "violator of chapter", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s599_205, c_s599_215, c_s599_235, c_s599_245, c_s599_251, c_s599_255, c_s599_265, c_s599_269, c_s599_273, c_s599_275, c_s599_285, c_s599_295, c_s599_305, c_s599_315, c_s599_335, c_s599_345, c_s599_355, c_s599_385, c_s599_395, c_s599_401, c_s599_406, c_s599_416, c_s599_421, c_s599_426, c_s599_431, c_s599_485, c_s599_490, c_s599_495, c_s599_510, c_s599_520, c_s599_530, c_s599_540, c_s599_550, c_s599_560, c_s599_610, c_s599_620, c_s599_630, c_s599_640, c_s599_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s599_205, c_s599_215, c_s599_235, c_s599_245, c_s599_251, c_s599_255, c_s599_265, c_s599_269, c_s599_273, c_s599_275, c_s599_285, c_s599_295, c_s599_305, c_s599_315, c_s599_335, c_s599_345, c_s599_355, c_s599_385, c_s599_395, c_s599_401, c_s599_406, c_s599_416, c_s599_421, c_s599_426, c_s599_431, c_s599_485, c_s599_490, c_s599_495, c_s599_510, c_s599_520, c_s599_530, c_s599_540, c_s599_550, c_s599_560, c_s599_610, c_s599_620, c_s599_630, c_s599_640, c_s599_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T599.N0
