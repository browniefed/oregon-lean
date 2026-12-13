import UsLaw.Kernel.Norm
import States.OR.Code.T263.S0

namespace States.OR.Rules.Code.T263.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T263.«s263.210»
noncomputable abbrev x1 : Sec := States.OR.Code.T263.«s263.230»
noncomputable abbrev x2 : Sec := States.OR.Code.T263.«s263.240»
noncomputable abbrev x3 : Sec := States.OR.Code.T263.«s263.250»
noncomputable abbrev x4 : Sec := States.OR.Code.T263.«s263.260»
noncomputable abbrev x5 : Sec := States.OR.Code.T263.«s263.270»
noncomputable abbrev x6 : Sec := States.OR.Code.T263.«s263.280»
noncomputable abbrev x7 : Sec := States.OR.Code.T263.«s263.300»

noncomputable def c_s263_210 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "governing body of county", "submit ballot measure creating facilities commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.duty, "ballot measure", "specify commission name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.duty, "ballot measure", "specify number of commissioners as nine", [], [], "", "9 commissioners", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.effect, "commission", "established as municipal corporation upon voter approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s263_230 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "commission", "managed by nine-member board of directors", [], [], "", "9 commissioners", "", [], ""⟩,
        ⟨.duty, "governing body of county", "appoint commissioners assuring fair geographic representation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body of county", "remove directors for cause or at will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "board of directors", "hold annual meeting immediately after January 15", [], [], "immediately after January 15", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "elect president, vice president, treasurer, secretary", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "officers", "serve until successors are elected and qualified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "board of directors", "adopt rules for meetings and official seal", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board of directors", "decisions made by motion or resolution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of board", "constitutes quorum; sufficient for passage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.duty, "governing body of county", "appoint member for remainder of vacated term", ["vacancy occurs on board"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.power, "board of directors", "employ employees and agents and compensate them", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s263_240 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.right, "commission", "sue and be sued in own name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "commission", "acquire, improve, maintain, operate convention facilities", [], [], "", "", "within corporate limits of county", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "commission", "lease facilities to private corporations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "charge and collect rents and terminate lease", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.power, "commission", "enter into lease options, renewals, or conveyances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.power, "commission", "lease, license, or agree to use of facilities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "fix and collect rentals, fees, and charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.power, "commission", "sell, exchange, donate, convey facilities or assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 6⟩, [⟨.power, "commission", "mortgage and pledge assets, revenues, receipts", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "acquire mortgages and provide security agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 7⟩, [⟨.power, "commission", "enter into contracts, leases, and undertakings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 8⟩, [⟨.power, "commission", "adopt and amend resolutions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s263_250 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "commission", "lease or contract for use of facilities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "pledge rentals, fees, revenues to pay bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s263_260 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "commission", "issue notes, revenue bonds, general obligation bonds", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "commission", "notes and bonds issued under applicable laws", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "issue bonds only after separate elector approval", ["approved by majority of electors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "commission", "set bond maturity up to 40 years", [], [], "", "up to 40 years", "", [], ""⟩,
        ⟨.power, "commission", "make bonds payable from unpledged facility revenues", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "advance refund bonds under Oregon laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "commission", "include incidentals, reserves, interest in principal", [], [], "", "construction period plus 6 months", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s263_270 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "commission", "create special fund in bond resolution", ["commission issues revenue bonds"], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "obligate gross revenue payments to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "principal and interest on bonds", "payable only out of special fund", [], [], "", "", "", [], ""⟩,
        ⟨.right, "bond owners", "lien and charge against pledged revenue", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s263_280 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "commission", "prepare annual budget covering expenses and income", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "submit budget to county governing body", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "commission", "make expenditures only as approved", [], ["additional expenditures approved by county"], "", "", "", [], ""⟩,
        ⟨.definition, "operating expense or expenditure", "excludes contractual share of box office receipts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s263_300 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.purpose, "provisions of chapter", "liberally construed to effect purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s263_210, c_s263_230, c_s263_240, c_s263_250, c_s263_260, c_s263_270, c_s263_280, c_s263_300]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s263_210, c_s263_230, c_s263_240, c_s263_250, c_s263_260, c_s263_270, c_s263_280, c_s263_300].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T263.N0
