import UsLaw.Kernel.Norm
import States.OR.Code.T628.S0

namespace States.OR.Rules.Code.T628.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T628.«s628.210»
noncomputable abbrev x1 : Sec := States.OR.Code.T628.«s628.220»
noncomputable abbrev x2 : Sec := States.OR.Code.T628.«s628.230»
noncomputable abbrev x3 : Sec := States.OR.Code.T628.«s628.240»
noncomputable abbrev x4 : Sec := States.OR.Code.T628.«s628.250»
noncomputable abbrev x5 : Sec := States.OR.Code.T628.«s628.260»
noncomputable abbrev x6 : Sec := States.OR.Code.T628.«s628.270»
noncomputable abbrev x7 : Sec := States.OR.Code.T628.«s628.280»
noncomputable abbrev x8 : Sec := States.OR.Code.T628.«s628.290»
noncomputable abbrev x9 : Sec := States.OR.Code.T628.«s628.300»
noncomputable abbrev x10 : Sec := States.OR.Code.T628.«s628.310»
noncomputable abbrev x11 : Sec := States.OR.Code.T628.«s628.320»
noncomputable abbrev x12 : Sec := States.OR.Code.T628.«s628.330»
noncomputable abbrev x13 : Sec := States.OR.Code.T628.«s628.340»
noncomputable abbrev x14 : Sec := States.OR.Code.T628.«s628.350»
noncomputable abbrev x15 : Sec := States.OR.Code.T628.«s628.360»
noncomputable abbrev x16 : Sec := States.OR.Code.T628.«s628.370»
noncomputable abbrev x17 : Sec := States.OR.Code.T628.«s628.990»
noncomputable abbrev x18 : Sec := States.OR.Code.T628.«s628.995»

noncomputable def c_s628_210 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Clean, healthful and sanitary", "free of insects, rodents, contamination, odors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Person", "specified entities operating or owning locker plant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Refrigerated locker", "separate compartment in refrigerated locker plant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Refrigerated locker plant", "establishment offering compartments for frozen food storage", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s628_220 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "any person", "own or operate locker plant without license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "maintain license conspicuously displayed in plant", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_230 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "applicant", "apply in writing for locker plant license", [], [], "", "", "Department of Agriculture", [], ""⟩,
        ⟨.effect, "locker plant license", "not transferable to person or other address", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "locker plant license", "issued for fiscal year or rule period", [], [], "July 1 to June 30", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_240 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "applicant for locker plant license", "pay license fee to Department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Agriculture", "adopt rules establishing locker plant fee", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Agriculture", "charge fee higher than 2025-2026 fee", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Agriculture", "change locker plant fee more than annually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "locker plant license fee", "one-half established fee", ["issued January 1 to June 30"], [], "", "one-half fee", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.appropriation, "locker plant fees", "deposited in Department of Agriculture Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "locker plant fees", "continuously appropriated to Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s628_250 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Department of Agriculture", "refuse, revoke or suspend locker license", ["violation of locker laws or rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Department of Agriculture", "refuse, revoke or suspend locker license", ["locker plant structure not properly maintained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "Department of Agriculture", "refuse, revoke or suspend locker license", ["locker plant fixtures not cleanly maintained"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s628_260 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Department of Agriculture", "furnish applicant two copies of locker law", [], [], "", "2 copies", "", [], ""⟩,
        ⟨.duty, "licensee", "post one copy conspicuously in plant", [], [], "", "1 copy", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_270 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "define communicable diseases spread through food handling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "person with communicable disease", "work in locker plant or handle food", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "Department of Agriculture", "require employee health certificate from accredited provider", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "municipal health certificate", "sufficient under this section", ["adequate examination under municipal ordinance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "Oregon Health Authority", "revoke health certificate if holder has disease", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "revoke employee health certificate", ["employee refuses physical examination"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Agriculture", "revoke locker plant license", ["employee refuses exam and remains employed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s628_280 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "Department of Agriculture", "cause periodic inspection of licensed locker plants", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "locker plant operator", "maintain locker plant sanitarily at all times", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_290 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "refrigerated locker plant", "maintain sanitary washroom with hot/cold water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "refrigerated locker plant", "equip safety lights assuring easy exit", ["below 30F and public accessible"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public", "regulate safety light switches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "refrigerated locker plant", "equip distress signal marked for patrons", ["below 12F and public accessible"], [], "", "", "", [], ""⟩,
        ⟨.permission, "refrigerated locker plant", "locate distress signal outside locker plant", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "refrigerated locker plant", "allow public access", [], ["attendant within signal hearing distance"], "", "", "", [], ""⟩,
        ⟨.effect, "distress signal", "perform continuously until arrested by second operation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "distress signal", "produce distinctive sound distinguishable by attendant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "operator or employee", "test distress signal daily", ["public has access to room"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.exemption, "refrigerated room", "subsection 3 distress signal requirements", ["convenient marked extension telephone inside"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "refrigerated locker plant", "maintain doors openable from inside/outside freely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.duty, "refrigerated locker plant", "adequately cover and guard dangerous machinery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s628_300 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "refrigeration system", "maintain chill room at 36F +/-4F", [], [], "", "36 degrees F", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "refrigeration system", "maintain locker room temperature at/below 12F", ["operating on July 5, 1947"], [], "", "12 degrees F", "", [], ""⟩,
        ⟨.duty, "refrigeration system", "maintain locker room temperature at/below 5F", ["construction begun after July 5, 1947"], [], "", "5 degrees F", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.exemption, "refrigeration system", "subsection 1 temperatures during defrosting/emergencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [⟨.duty, "refrigerated locker plant", "maintain accurate direct reading chill-room thermometer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "refrigerated locker plant", "maintain self-registering thermometer in locker rooms", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person in charge", "sign and preserve records for one year", [], [], "at least one year", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "inspect and test temperature-recording equipment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s628_310 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "operator of refrigerated locker", "use only nontoxic ink or harmless substance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_320 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.right, "operator or person in charge", "inspect food before placement in locker", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "store unwrapped unlabeled items outside lockers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_330 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "operator or owner", "tag and chill fresh carcass meats 24h", [], [], "at least 24 hours", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_340 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "locker plant", "handle fish protecting other foods from odor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "any person", "store fish/game conforming to laws/regulations", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "owners, operators or managers", "liability for tenant violations of game laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_350 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "State Department of Agriculture", "make and enforce rules under ORS 628.210-628.370", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_360 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "locker plant owners and operators", "not deemed warehousemen", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "issued receipts", "not deemed negotiable warehouse receipts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_370 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "justice courts", "concurrent jurisdiction with circuit court", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "institute prosecutions by information, indictment, or complaint", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_990 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.penalty, "violator of ORS 628.210-628.370", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s628_995 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "impose civil penalty for statutory/rule violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "continuing violation", "each day considered a separate violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "adopt schedule of civil penalties by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "civil penalty", "maximum $10,000 per violation", [], [], "", "max $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.procedure, "State Department of Agriculture", "impose penalty pursuant to ORS 183.745", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "applicant for hearing", "file written application within 10 days", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.appropriation, "moneys received", "deposited in General Fund to Agriculture Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s628_210, c_s628_220, c_s628_230, c_s628_240, c_s628_250, c_s628_260, c_s628_270, c_s628_280, c_s628_290, c_s628_300, c_s628_310, c_s628_320, c_s628_330, c_s628_340, c_s628_350, c_s628_360, c_s628_370, c_s628_990, c_s628_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s628_210, c_s628_220, c_s628_230, c_s628_240, c_s628_250, c_s628_260, c_s628_270, c_s628_280, c_s628_290, c_s628_300, c_s628_310, c_s628_320, c_s628_330, c_s628_340, c_s628_350, c_s628_360, c_s628_370, c_s628_990, c_s628_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T628.N0
