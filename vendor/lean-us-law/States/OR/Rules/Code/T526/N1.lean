import UsLaw.Kernel.Norm
import States.OR.Code.T526.S0

namespace States.OR.Rules.Code.T526.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T526.«s526.765»
noncomputable abbrev x1 : Sec := States.OR.Code.T526.«s526.770»
noncomputable abbrev x2 : Sec := States.OR.Code.T526.«s526.775»
noncomputable abbrev x3 : Sec := States.OR.Code.T526.«s526.780»
noncomputable abbrev x4 : Sec := States.OR.Code.T526.«s526.783»
noncomputable abbrev x5 : Sec := States.OR.Code.T526.«s526.786»
noncomputable abbrev x6 : Sec := States.OR.Code.T526.«s526.789»
noncomputable abbrev x7 : Sec := States.OR.Code.T526.«s526.801»
noncomputable abbrev x8 : Sec := States.OR.Code.T526.«s526.806»
noncomputable abbrev x9 : Sec := States.OR.Code.T526.«s526.811»
noncomputable abbrev x10 : Sec := States.OR.Code.T526.«s526.816»
noncomputable abbrev x11 : Sec := States.OR.Code.T526.«s526.821»
noncomputable abbrev x12 : Sec := States.OR.Code.T526.«s526.826»
noncomputable abbrev x13 : Sec := States.OR.Code.T526.«s526.831»
noncomputable abbrev x14 : Sec := States.OR.Code.T526.«s526.900»
noncomputable abbrev x15 : Sec := States.OR.Code.T526.«s526.905»
noncomputable abbrev x16 : Sec := States.OR.Code.T526.«s526.990»
noncomputable abbrev x17 : Sec := States.OR.Code.T526.«s526.991»
noncomputable abbrev x18 : Sec := States.OR.Code.T526.«s526.992»

noncomputable def c_s526_765 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "State Forester", "file lien discharge certificate with county officer", ["full payment received or lien released"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Forester", "include owner, filing date and legal description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "county recording officer", "enter certificate in full length in lien book", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s526_770 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "landowner or timber owner", "harvest or remove products without notifying Forester", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "landowner or timber owner", "notify State Forester in written statutory form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "landowner or timber owner", "specify harvest details and purchasers in notification", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Forester", "notify landowner and purchasers of repayment obligation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landowner", "make payment to State Forester", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Forester", "deposit payment in Forest Resource Trust Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien", "becomes delinquent and foreclosable", ["payment not made within 60 days"], [], "60 days of harvest", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s526_775 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "judgment against landowner", "may be executed on any landowner property", ["contract breached", "no products subject to lien"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s526_780 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "State Forester", "enter carbon offset agreements with nonfederal landowners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.procedure, "State Forester", "ensure continuous forestland management in agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.procedure, "State Forester", "ensure offsets attributable under accounting system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.procedure, "State Forester", "negotiate offset prices at fair market value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x3, "2/d/A", some 6⟩, [⟨.procedure, "State Forester", "distribute at least 50 percent to landowner", [], [], "", "at least 50%", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d/B", some 7⟩, [⟨.procedure, "State Forester", "distribute up to 25 percent to assistance", [], [], "", "up to 25%", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d/C", some 8⟩, [⟨.procedure, "State Forester", "distribute up to 25 percent to administration", [], [], "", "up to 25%", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 9⟩, [⟨.appropriation, "State Forestry Department Account", "credit distributed carbon revenues and interest", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Forester", "expended only for assistance and administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 10⟩, [⟨.power, "person or governmental agency", "create forestry carbon offset through specified activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a", some 11⟩, [⟨.effect, "carbon offset activity", "includes afforestation or reforestation of underproducing lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 12⟩, [], true⟩,
    ⟨⟨x3, "4/b/A", some 13⟩, [⟨.effect, "carbon offset activity", "includes stand density control treatments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b/B", some 14⟩, [⟨.effect, "carbon offset activity", "includes silvicultural practices increasing stand biomass", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b/C", some 15⟩, [⟨.effect, "carbon offset activity", "includes expanded riparian buffers and leave areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b/D", some 16⟩, [⟨.effect, "carbon offset activity", "includes deferred harvest rotations past 50 years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/c", some 17⟩, [⟨.effect, "carbon offset activity", "includes other activities defined by board rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s526_783 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "State Forester", "develop forestry carbon offset accounting system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "State Forester", "use accepted carbon offset principles and standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "State Forester", "ensure accounting system consistent with board rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s526_786 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "State Board of Forestry", "develop rules on forestry carbon offsets", [], [], "", "", "nonfederal forestlands", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.duty, "State Board of Forestry", "set rules requiring increased carbon storage", [], [], "", "", "forest management activities", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.duty, "State Board of Forestry", "set rules requiring additionality", [], [], "", "", "forest management activities", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.duty, "State Board of Forestry", "set rules requiring environmental and social benefits", [], [], "", "", "forest management activities", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 6⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system accounts for CO2 debits/credits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 7⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system accounts for permanence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 8⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system provisions establish baselines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/d", some 9⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system accounts for other GHG", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/e", some 10⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system accounts for on-site practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/f", some 11⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system accounts for harvested biomass", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/g", some 12⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system accounts for benefits; bans unsustainable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/h", some 13⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system allows public access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/i", some 14⟩, [⟨.duty, "State Board of Forestry", "ensure accounting system encourages third-party verification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 15⟩, [⟨.power, "State Board of Forestry", "address verifier and registrar qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 16⟩, [⟨.duty, "State Board of Forestry", "develop rules with advisory committee", [], [], "", "at least 9 persons", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 17⟩, [⟨.duty, "State Board of Forestry", "include GHG accounting experts on committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 18⟩, [⟨.duty, "State Board of Forestry", "include conservation organization representative on committee", [], [], "", "at least 1", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/c", some 19⟩, [⟨.duty, "State Board of Forestry", "include nonindustrial private landowner on committee", [], [], "", "at least 1", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/d", some 20⟩, [⟨.duty, "State Board of Forestry", "include Department of Energy representative on committee", [], [], "", "1", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/e", some 21⟩, [⟨.duty, "State Board of Forestry", "include Department of Fish and Wildlife representative", [], [], "", "1", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/f", some 22⟩, [⟨.duty, "State Board of Forestry", "include Department of Environmental Quality representative", [], [], "", "1", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/g", some 23⟩, [⟨.duty, "State Board of Forestry", "include qualified organization representative on committee", [], [], "", "at least 1", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/h", some 24⟩, [⟨.duty, "State Board of Forestry", "include State Forestry Department representative as secretary", [], [], "", "at least 1", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s526_789 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.right, "any person or agency", "market forestry carbon offsets independently", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Board of Forestry", "prohibit offsets using different standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s526_801 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "Export", "loading unprocessed timber for foreign destination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.definition, "Person", "individual, entity, affiliate, or subcontractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.definition, "Private lands", "Oregon lands owned by a person", [], ["federal, public, or tribal trust lands"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 3⟩, [⟨.definition, "Private lands", "excludes lands held in US trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 4⟩, [⟨.definition, "Private lands", "excludes lands restricted against alienation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [⟨.definition, "Public body", "agency of Oregon or political subdivision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 6⟩, [⟨.definition, "Public lands", "lands owned by Oregon or political subdivision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 7⟩, [⟨.definition, "Unprocessed timber", "trees or roundwood not processed for end-use", [], ["subdivisions 6/a to 6/j"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/a", some 8⟩, [⟨.definition, "Unprocessed timber", "excludes certain lumber sawn four sides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/b", some 9⟩, [⟨.definition, "Unprocessed timber", "excludes cants not exceeding 12 inches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/c", some 10⟩, [⟨.definition, "Unprocessed timber", "excludes cants not exceeding 8.75 inches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/d", some 11⟩, [⟨.definition, "Unprocessed timber", "excludes chips, pulp, or pulp products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/e", some 12⟩, [⟨.definition, "Unprocessed timber", "excludes veneer or plywood", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/f", some 13⟩, [⟨.definition, "Unprocessed timber", "excludes poles, posts, or piling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/g", some 14⟩, [⟨.definition, "Unprocessed timber", "excludes shakes or shingles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/h", some 15⟩, [⟨.definition, "Unprocessed timber", "excludes pulpwood bolts 100 inches or less", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/i", some 16⟩, [⟨.definition, "Unprocessed timber", "excludes domestic pulp logs or cull logs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/j", some 17⟩, [⟨.definition, "Unprocessed timber", "excludes firewood 48 inches or less", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s526_806 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "any person", "export unprocessed timber from Oregon public lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "unprocessed timber from public lands", "prohibited from export", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.prohibition, "debarred timber purchaser", "purchase public timber from any person", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "purchaser of Western Red Cedar", "prohibition on purchasing public timber", ["domestically processed into finished products"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s526_811 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.exemption, "unprocessed timber from public lands", "export prohibitions", ["federal secretaries determine timber surplus"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s526_816 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "public timber bidder", "certify will not export unprocessed public timber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "public timber bidder", "certify timber transferees will comply with prohibitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "public timber bidder", "certify no private unprocessed timber exported", [], ["exempted by rule"], "24 months prior to bid", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s526_821 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "political subdivisions selling public timber", "establish rules implementing timber export prohibitions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s526_826 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "public agency", "debar violator from public timber purchases", [], [], "not more than 5 years", "", "", [], ""⟩,
        ⟨.prohibition, "debarred person", "take delivery of public timber purchased by another", [], [], "period of debarment", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s526_831 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "public agency", "cancel contract with timber export violator", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s526_900 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "State Forestry and Agriculture Departments", "review policies affecting landowner conservation strategies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.duty, "State Forestry and Agriculture Departments", "include statewide conservation incentive strategy in review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.duty, "State Forestry and Agriculture Departments", "include rural stewardship agreement program in review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s526_905 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "Department of Administrative Services", "coordinate adoption of forest health plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "Department of Administrative Services", "coordinate adoption of fuel accumulation plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.power, "Department of Administrative Services", "incorporate existing agency policies into plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.power, "Department of Administrative Services", "develop fuel reduction and health projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 5⟩, [⟨.power, "Department of Administrative Services", "include procedures identifying high-risk forests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 6⟩, [⟨.power, "Department of Administrative Services", "include procedures cooperating with local governments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/c", some 7⟩, [⟨.power, "Department of Administrative Services", "include procedures establishing priority areas", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s526_990 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.penalty, "violator of rule under ORS 526.041(1)", "conviction punishable as misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s526_991 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.penalty, "large commercial event organizer", "Class A misdemeanor", ["accepts value before permit issuance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.penalty, "large commercial event organizer", "Class A misdemeanor", ["recklessly allows permit violation"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s526_992 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.penalty, "willful exporter of public timber", "Class C felony; civil penalty", [], [], "", "up to greater of $500,000 or 3x gross", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.power, "administering agency", "assess civil penalty for casual violation", [], [], "", "not more than $75,000", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.power, "administering agency", "assess civil penalty for willful violation", [], [], "", "up to greater of $500,000 or 3x gross", "", [], ""⟩,
        ⟨.penalty, "willful violator of timber export laws", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.procedure, "civil penalty", "due and payable upon written notice", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "administering agency", "personally serve notice or send registered mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 5⟩, [⟨.procedure, "person incurring penalty", "apply in writing for hearing", [], [], "within 20 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 6⟩, [⟨.right, "applicant for hearing", "contested case hearing under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 7⟩, [⟨.right, "party to penalty order", "judicial review under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 8⟩, [⟨.procedure, "county clerk", "record final unpaid penalty in lien record", [], [], "10 days after order final", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 9⟩, [⟨.appropriation, "moneys recovered under section", "paid into State Forestry Department Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def all : List Coverage := [c_s526_765, c_s526_770, c_s526_775, c_s526_780, c_s526_783, c_s526_786, c_s526_789, c_s526_801, c_s526_806, c_s526_811, c_s526_816, c_s526_821, c_s526_826, c_s526_831, c_s526_900, c_s526_905, c_s526_990, c_s526_991, c_s526_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s526_765, c_s526_770, c_s526_775, c_s526_780, c_s526_783, c_s526_786, c_s526_789, c_s526_801, c_s526_806, c_s526_811, c_s526_816, c_s526_821, c_s526_826, c_s526_831, c_s526_900, c_s526_905, c_s526_990, c_s526_991, c_s526_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T526.N1
