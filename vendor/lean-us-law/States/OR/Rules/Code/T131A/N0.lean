import UsLaw.Kernel.Norm
import States.OR.Code.T131A.S0

namespace States.OR.Rules.Code.T131A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T131A.«s131A.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T131A.«s131A.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T131A.«s131A.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T131A.«s131A.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T131A.«s131A.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T131A.«s131A.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T131A.«s131A.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T131A.«s131A.050»
noncomputable abbrev x8 : Sec := States.OR.Code.T131A.«s131A.055»
noncomputable abbrev x9 : Sec := States.OR.Code.T131A.«s131A.060»
noncomputable abbrev x10 : Sec := States.OR.Code.T131A.«s131A.065»
noncomputable abbrev x11 : Sec := States.OR.Code.T131A.«s131A.070»
noncomputable abbrev x12 : Sec := States.OR.Code.T131A.«s131A.075»
noncomputable abbrev x13 : Sec := States.OR.Code.T131A.«s131A.080»
noncomputable abbrev x14 : Sec := States.OR.Code.T131A.«s131A.085»
noncomputable abbrev x15 : Sec := States.OR.Code.T131A.«s131A.090»
noncomputable abbrev x16 : Sec := States.OR.Code.T131A.«s131A.100»
noncomputable abbrev x17 : Sec := States.OR.Code.T131A.«s131A.105»
noncomputable abbrev x18 : Sec := States.OR.Code.T131A.«s131A.150»
noncomputable abbrev x19 : Sec := States.OR.Code.T131A.«s131A.155»
noncomputable abbrev x20 : Sec := States.OR.Code.T131A.«s131A.160»
noncomputable abbrev x21 : Sec := States.OR.Code.T131A.«s131A.165»
noncomputable abbrev x22 : Sec := States.OR.Code.T131A.«s131A.170»
noncomputable abbrev x23 : Sec := States.OR.Code.T131A.«s131A.175»
noncomputable abbrev x24 : Sec := States.OR.Code.T131A.«s131A.180»
noncomputable abbrev x25 : Sec := States.OR.Code.T131A.«s131A.200»
noncomputable abbrev x26 : Sec := States.OR.Code.T131A.«s131A.225»
noncomputable abbrev x27 : Sec := States.OR.Code.T131A.«s131A.230»
noncomputable abbrev x28 : Sec := States.OR.Code.T131A.«s131A.235»
noncomputable abbrev x29 : Sec := States.OR.Code.T131A.«s131A.240»
noncomputable abbrev x30 : Sec := States.OR.Code.T131A.«s131A.245»
noncomputable abbrev x31 : Sec := States.OR.Code.T131A.«s131A.250»
noncomputable abbrev x32 : Sec := States.OR.Code.T131A.«s131A.255»
noncomputable abbrev x33 : Sec := States.OR.Code.T131A.«s131A.260»
noncomputable abbrev x34 : Sec := States.OR.Code.T131A.«s131A.265»
noncomputable abbrev x35 : Sec := States.OR.Code.T131A.«s131A.270»
noncomputable abbrev x36 : Sec := States.OR.Code.T131A.«s131A.275»
noncomputable abbrev x37 : Sec := States.OR.Code.T131A.«s131A.300»
noncomputable abbrev x38 : Sec := States.OR.Code.T131A.«s131A.305»
noncomputable abbrev x39 : Sec := States.OR.Code.T131A.«s131A.310»
noncomputable abbrev x40 : Sec := States.OR.Code.T131A.«s131A.315»
noncomputable abbrev x41 : Sec := States.OR.Code.T131A.«s131A.350»
noncomputable abbrev x42 : Sec := States.OR.Code.T131A.«s131A.355»
noncomputable abbrev x43 : Sec := States.OR.Code.T131A.«s131A.360»
noncomputable abbrev x44 : Sec := States.OR.Code.T131A.«s131A.365»
noncomputable abbrev x45 : Sec := States.OR.Code.T131A.«s131A.370»
noncomputable abbrev x46 : Sec := States.OR.Code.T131A.«s131A.400»
noncomputable abbrev x47 : Sec := States.OR.Code.T131A.«s131A.405»
noncomputable abbrev x48 : Sec := States.OR.Code.T131A.«s131A.410»
noncomputable abbrev x49 : Sec := States.OR.Code.T131A.«s131A.450»
noncomputable abbrev x50 : Sec := States.OR.Code.T131A.«s131A.455»
noncomputable abbrev x51 : Sec := States.OR.Code.T131A.«s131A.460»

noncomputable def c_s131A_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "all persons known to have an interest", "person filing notice of interest before seizure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "all persons known to have an interest", "person whose custody property is seized from", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.definition, "all persons known to have an interest", "person with ascertainable affected interest in property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.definition, "attorney fees", "meaning given in ORCP 68 A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 5⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 6⟩, [⟨.definition, "financial institution", "financial institution or trust company under 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 7⟩, [⟨.definition, "financial institution", "consumer finance company under ORS chapter 725", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 8⟩, [⟨.definition, "financial institution", "mortgage banker, broker, servicing company or mortgage company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d", some 9⟩, [⟨.definition, "financial institution", "federal officer, agency, department or instrumentality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/A", some 10⟩, [⟨.definition, "financial institution", "Secretary of Housing and Urban Development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/B", some 11⟩, [⟨.definition, "financial institution", "Federal Housing Administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/C", some 12⟩, [⟨.definition, "financial institution", "United States Department of Veterans Affairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/D", some 13⟩, [⟨.definition, "financial institution", "Rural Development and Farm Service Agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/E", some 14⟩, [⟨.definition, "financial institution", "Federal National Mortgage Association", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/F", some 15⟩, [⟨.definition, "financial institution", "Government National Mortgage Administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/G", some 16⟩, [⟨.definition, "financial institution", "Federal Home Loan Mortgage Corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/H", some 17⟩, [⟨.definition, "financial institution", "Federal Agricultural Mortgage Corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d/I", some 18⟩, [⟨.definition, "financial institution", "Small Business Administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e", some 19⟩, [⟨.definition, "financial institution", "agency, department or instrumentality of state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e/A", some 20⟩, [⟨.definition, "financial institution", "Housing and Community Services Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e/B", some 21⟩, [⟨.definition, "financial institution", "Department of Veterans' Affairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e/C", some 22⟩, [⟨.definition, "financial institution", "Public Employees Retirement System", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/f", some 23⟩, [⟨.definition, "financial institution", "local government agency or special government body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/g", some 24⟩, [⟨.definition, "financial institution", "insurer as defined in ORS 731.106", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/h", some 25⟩, [⟨.definition, "financial institution", "private mortgage insurance company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/i", some 26⟩, [⟨.definition, "financial institution", "pension plan, fund or retirement plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/j", some 27⟩, [⟨.definition, "financial institution", "broker-dealer or investment adviser under 59.015", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 28⟩, [⟨.definition, "forfeiting agency", "public body seeking forfeiture under chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 29⟩, [⟨.definition, "forfeiture counsel", "attorney designated to represent forfeiting agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 30⟩, [⟨.definition, "forfeiture proceeds", "property, earnings or sale amounts forfeited", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 31⟩, [⟨.definition, "instrumentality", "meaning given in ORS 131.550", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 32⟩, [⟨.definition, "law enforcement agency", "agency employing police or prosecuting criminal cases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 33⟩, [⟨.definition, "motor vehicle with a hidden compartment", "modified vehicle with concealed compartment for crimes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 34⟩, [⟨.definition, "police officer", "meaning given in ORS 133.525", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 35⟩, [⟨.definition, "proceeds of prohibited conduct", "property derived directly or indirectly from conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 36⟩, [], true⟩,
    ⟨⟨x0, "12/a", some 37⟩, [⟨.definition, "prohibited conduct", "crimes under drug statutes ORS chapter 475", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12/b", some 38⟩, [⟨.definition, "prohibited conduct", "crimes under ORS 475C provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12/c", some 39⟩, [⟨.definition, "prohibited conduct", "violation or attempt of ORS 475C.229", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12/d", some 40⟩, [⟨.definition, "prohibited conduct", "violation of human trafficking/prostitution statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12/e", some 41⟩, [⟨.definition, "prohibited conduct", "crimes providing for civil forfeiture under law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 42⟩, [⟨.definition, "property", "any interest in anything of value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 43⟩, [⟨.definition, "public body", "meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 44⟩, [⟨.definition, "seizing agency", "law enforcement agency seizing property for forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 45⟩, [⟨.definition, "weapon", "instrument of combat or designed to injure", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45]⟩

noncomputable def c_s131A_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "prohibited conduct facilitates acquisition of forfeitable property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "transactions involving forfeitable property escape taxation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "governments responding to conduct require additional resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.purpose, "Legislative Assembly", "forfeit proceeds and make forfeiture laws uniform", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 5⟩, [⟨.effect, "provisions of chapter", "sole exclusive law governing civil forfeiture", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "provisions of chapter", "supersedes local charter provisions, ordinances and regulations", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "forfeitures under chapter", "subject to Oregon Constitution Article XV Section 10", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.effect, "provisions of chapter", "applicable throughout state", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city or county electors or governing body", "enact inconsistent charter, ordinance or regulation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city or county governing body", "enforce inconsistent charter, ordinance or regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [⟨.permission, "city or county", "enact civil forfeiture ordinances", ["conduct constitutes crime", "property constitutes proceeds", "subject to chapter procedures"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 8⟩, [], true⟩,
    ⟨⟨x1, "4/b", some 9⟩, [], true⟩,
    ⟨⟨x1, "4/c", some 10⟩, [], true⟩,
    ⟨⟨x1, "5", some 11⟩, [⟨.effect, "provisions of chapter", "do not impair rights under ORS 166.715-166.735", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "provisions of chapter", "remedial not punitive; supplemental to other remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s131A_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "forfeited property right title and interest", "vests in forfeiting agency upon conduct", [], [], "", "", "subject to chapter", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s131A_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "controlled substances in prohibited conduct", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "materials products equipment used in conduct", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "property used as container", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.effect, "conveyances transporting property or facilitating conduct", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 8⟩, [⟨.effect, "books, records, computers, data facilitating conduct", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 9⟩, [⟨.effect, "moneys, instruments, accounts, proceeds facilitating conduct", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 10⟩, [⟨.effect, "real property used to facilitate conduct", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 11⟩, [⟨.effect, "weapons used or available in conduct", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 12⟩, [⟨.effect, "property intended to commit inchoate crimes", "subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 5, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s131A_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.exemption, "property seized solely by consensual vehicle search", "not subject to forfeiture", [], ["written multilingual notice of rights provided before consent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "seizing officer", "include notice of right to refuse consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "seizing officer", "include notice refusal cannot be used adversely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "seizing officer", "include notice items found may be seized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.definition, "multilingual", "provides information in at least English and Spanish", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s131A_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "seizing agency", "disable hidden compartment on lawfully seized vehicle", [], ["vehicle forfeited and retained or cost exceeds value"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.power, "seizing agency", "retain forfeited motor vehicle for law enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.effect, "seizing agency", "exempt from disabling if cost exceeds value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [⟨.duty, "seizing agency", "deduct disabling cost from value before distribution", ["vehicle forfeited and retained for law enforcement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [⟨.duty, "seizing agency", "sell for scrap or salvage; ensure buyer disables", ["vehicle forfeited, not retained, cost exceeds value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.duty, "seizing agency", "deduct disabling cost from proceeds of sale", ["vehicle with hidden compartment forfeited and sold"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s131A_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.prohibition, "seizing agency", "seize under $15000 solely because cash", [], [], "", "under $15000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s131A_050 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.exemption, "property seized for forfeiture", "not subject to replevin, attachment, or return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "court", "forfeit unconstitutionally seized property on untainted evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.procedure, "seizing agency", "constructively seize non-real property by affixing/recording", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "seizing agency", "seize real property solely by recording notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.effect, "possessory lien", "remains in effect and enforceable after seizure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s131A_055 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "police officer", "promptly inventory seized property upon seizure", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "police officer", "contain estimated value in inventory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "officer", "deliver receipt to possessor or person controlling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.duty, "officer", "include inventory in receipt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.duty, "officer", "include identity of seizing agency in receipt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.duty, "officer", "include agency address and phone in receipt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.duty, "seizing agency", "amend inventory if substantially incorrect", [], [], "before commencing forfeiture action", "", "", [], ""⟩,
        ⟨.procedure, "seizing agency", "clearly indicate changes in amended inventory", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seizing agency", "serve inventory and amendments with summons complaint", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seizing agency", "serve amended inventory on previously served persons", ["amendment occurs after commencement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 6⟩, [⟨.duty, "officer", "affix receipt to constructively seized personal property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "officer", "promptly file receipt in agency public records", ["property removed and premises unoccupied"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s131A_060 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "police officer", "seize property pursuant to court order", [], [], "", "", "", [], ""⟩,
        ⟨.power, "forfeiture counsel or seizing agency", "apply for ex parte seizure order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "judge", "issue seizure order upon probable cause finding", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "applicant", "support application with affidavits establishing probable cause", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "make seizure order as part of warrant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "court", "specify manner of seizing intangible property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "person having custody of property", "deliver property to officer per order", [], ["ORS 131A.080 (3)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s131A_065 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "police officer", "seize property without court order", ["probable cause and warrant not constitutionally required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "police officer", "seize property without court order", ["valid stop, arrest, or search and probable cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.power, "police officer", "seize property without court order", ["property dangerous to health or safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.power, "police officer", "seize property without court order", ["owner consents to seizure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 5⟩, [⟨.effect, "cash, weapons, instruments near drugs or instrumentalities", "establishes probable cause of forfeitable status", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s131A_070 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "custodian of property", "deliver property to police officer", ["presented court order or officer has probable cause"], ["ORS 131A.080 (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.exemption, "person delivering property under order or direction", "not liable to any person or for contamination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_075 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "seizure and forfeiture proceedings", "do not prevent or delay financial institution suit", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "financial institution", "proceed with suit despite seizure or forfeiture action", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "consolidate financial institution suit with forfeiture action", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person conducting sale with notice of action", "distribute sale proceeds in specified priority", ["property sold before conclusion of forfeiture"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.procedure, "person conducting sale", "pay sale expenses first", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.procedure, "person conducting sale", "reimburse agency hidden compartment disabling cost second", ["motor vehicle with hidden compartment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.procedure, "person conducting sale", "pay secured obligations of financial institution and lienholders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 6⟩, [⟨.procedure, "person conducting sale", "remit remaining proceeds to agency or court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 7⟩, [⟨.exemption, "person distributing sale proceeds under subsection (1)", "not liable to any person claiming interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7]⟩

noncomputable def c_s131A_080 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "forfeiting agency", "care for seized property to preserve value", [], [], "pending final disposition; subject to criminal proceeding", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "forfeiting agency", "transfer seized property to another authorized agency", [], ["diminishes rights or violates Art XV Sec 10(13)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.permission, "forfeiting agency", "leave financial institution accounts in account pending decision", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "transact on account until disposition", [], ["court order", "deposit or reinvestment of payments"], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "disburse value accrual as provided under 131A.090", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.permission, "seizing agency", "agree with claimant for towing and storage reimbursement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s131A_085 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "forfeiting agency", "apply for order allowing sale lease rental operation", [], [], "pending final disposition; subject to criminal proceeding", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "conduct sale lease rental commercially reasonably", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "forfeiting agency", "materially reduce property value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.procedure, "court", "require prior notice and opportunity to be heard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.procedure, "court", "require consent of record security interest holders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [⟨.duty, "forfeiting agency", "hold proceeds in forfeiture trust account", [], ["otherwise ordered by court"], "", "", "", [], ""⟩,
        ⟨.effect, "record security interests", "attach to proceeds in order of priority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s131A_090 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "seizing or forfeiting agency", "deposit seized money in forfeiture trust account", [], ["currency with collector value"], "immediately", "", "", [], ""⟩,
        ⟨.permission, "seizing or forfeiting agency", "retain cash as evidence in criminal proceeding", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seizing or forfeiting agency", "deposit retained cash in trust account", [], [], "immediately when no longer needed as evidence", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "seizing or forfeiting agency", "disburse account to person seized from", ["proceedings abandoned or forfeiture judgment not entered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "forfeiting agency", "disburse account to parties in priority order", ["competing established claims equal or exceed account"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.duty, "forfeiting agency", "retain remaining balance for statutory distribution", ["forfeiture judgment entered and balance exceeds claims"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s131A_100 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.permission, "person with property interest", "file application for order to show cause", [], [], "within 15 days of notice or knowledge", "", "", [], ""⟩,
        ⟨.duty, "applicant", "serve copy of application on forfeiture counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "court", "determine whether probable cause exists on hearing date", [], [], "at show cause hearing", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "release property", ["court finds probable cause does not exist"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_105 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "seizing agency", "decide whether to seek forfeiture", [], [], "not more than 30 days after seizure", "", "", [], ""⟩,
        ⟨.duty, "seizing agency", "pay towing and storage costs; release property", ["agency elects not to seek forfeiture"], [], "", "", "", [], ""⟩,
        ⟨.duty, "seizing agency", "cause possessory chattel liens to be discharged", ["agency elects not to seek forfeiture"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "seizing agency", "not liable for disabled hidden compartment diminution", ["property is motor vehicle with hidden compartment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.permission, "seizing agency", "release property to other person", ["agency mails notice to known interested persons"], [], "", "", "", [], ""⟩,
        ⟨.duty, "seizing agency", "specify recipient, time, and place in notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_150 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "forfeiting agency", "include inventory copy with amendments in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.duty, "forfeiting agency", "include name of person seized from", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.duty, "forfeiting agency", "include seizing agency contact information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.duty, "forfeiting agency", "include office for further information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.duty, "forfeiting agency", "include specified statement of notice to claimant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 9⟩, [⟨.permission, "police officer", "serve forfeiture notice at seizure time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 10⟩, [⟨.duty, "forfeiting agency", "issue forfeiture notice", ["notice not served under subsection 2"], [], "not more than 15 days after seizure", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 11⟩, [⟨.duty, "forfeiting agency", "make reasonable efforts to serve interested persons", [], ["subsections 5 and 6"], "", "", "", [], ""⟩,
        ⟨.procedure, "forfeiting agency", "serve under ORCP 7 D with claim information", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "forfeiting agency", "publish notice in newspaper", ["cash or fair market value $1000 or less"], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "publish notice in newspaper", ["value exceeds $1000"], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "provide notice and inventory copy to counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 12⟩, [⟨.permission, "forfeiting agency", "combine forfeiture notices in single publication", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "forfeiting agency", "include single statement of common matters", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "include separate inventory copy and person's identity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 13⟩, [⟨.exemption, "forfeiting agency", "need not serve notice on receipt recipient", ["conditions in 6/a to 6/c met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6/a", some 14⟩, [], true⟩,
    ⟨⟨x18, "6/b", some 15⟩, [], true⟩,
    ⟨⟨x18, "6/c", some 16⟩, [], true⟩,
    ⟨⟨x18, "7", some 17⟩, [⟨.permission, "seizing agency", "serve notice by certified mail", ["inventory amended under ORS 131A.055 (3)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s131A_155 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.permission, "forfeiting agency", "record forfeiture notice in lien record", [], [], "", "", "County Clerk Lien Record", [], ""⟩,
        ⟨.duty, "forfeiting agency", "include legal description, address, and counsel details", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "recorded notice", "constitutes notice of agency rights to transferees", [], [], "from time of recording", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.procedure, "forfeiting agency", "format forfeiture notice substantially as prescribed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "_1", some 2⟩, [], false⟩,
    ⟨⟨x19, "_1/1", some 3⟩, [], false⟩,
    ⟨⟨x19, "_1/2", some 4⟩, [], false⟩,
    ⟨⟨x19, "3", some 5⟩, [⟨.effect, "recorded forfeiture notice", "expires 30 days after filing", [], ["another notice recorded within 30 days"], "", "", "", [], ""⟩,
        ⟨.effect, "subsequent notice", "remains in effect for 30 days", ["recorded within 30-day period"], [], "", "", "", [], ""⟩,
        ⟨.permission, "forfeiting agency", "continue recording notices until final real property disposition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s131A_160 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.prohibition, "forfeiting agency", "transfer proceedings to federal government", [], ["state court makes required affirmative findings"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "state court finding", "permits transfer if activity interstate and complex", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "state court finding", "permits transfer if forfeitable only under federal law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.effect, "state court finding", "permits transfer if state forfeiture unduly burdensome", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s131A_165 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "claimant", "file claim with forfeiture counsel", [], ["subsection 2"], "within 21 days after notice service", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "claimant", "file claim with forfeiture counsel", ["notice served by publication"], [], "within 21 days after last publication", "", "", [], ""⟩,
        ⟨.prohibition, "court or agency", "grant extensions for filing claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [⟨.duty, "claimant", "sign claim under penalty of perjury with name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [⟨.duty, "claimant", "include address for future mailings in claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 5⟩, [⟨.duty, "claimant", "include statement of property interest in claim", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s131A_170 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.permission, "person claiming property interest", "file petition for expedited hearing", [], [], "within 15 days after notice service", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "petitioner", "include claim in petition", ["claim not previously filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.procedure, "petitioner", "indicate whether seeking determination of affirmative defenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.procedure, "petitioner", "indicate whether seeking custody restoration order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.procedure, "petitioner", "indicate whether seeking appointment of receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 5⟩, [⟨.duty, "petitioner", "serve petition copy on all interested persons", [], [], "", "", "ORCP 7 D", [], ""⟩,
        ⟨.exemption, "petitioner", "service by publication not required before hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 6⟩, [⟨.duty, "court", "hold hearing on petition", [], [], "within 15 days after service on all", "", "", [], ""⟩,
        ⟨.effect, "hearing scope", "limited to deciding relief sought in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 7⟩, [⟨.power, "court", "order return of property to claimant", ["property probably available and petitioner may prevail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 8⟩, [⟨.permission, "petitioner", "file new petition upon newly discovered evidence", ["petition was denied"], [], "before trial in forfeiture action", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "serve new petition as provided in 131A.230", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 9⟩, [⟨.power, "parties", "stipulate to entry of custody restoration order", [], [], "at any time", "", "", [], ""⟩,
        ⟨.duty, "court", "comply with ORS 131A.180 (1) requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s131A_175 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "court", "consider evidence relating to affirmative defenses", [], [], "", "", "expedited hearing under ORS 131A.170", [], ""⟩,
        ⟨.duty, "court", "make determination on asserted affirmative defenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "court", "order custody of seized property returned", ["petitioner proves defense"], ["agency shows prejudice regarding other claimants"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "court", "continue matter for further forfeiture proceedings", ["petitioner fails to prove affirmative defense"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s131A_180 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "court", "prohibit petitioner from using property unlawfully", [], [], "", "", "order restoring custody", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "court", "require petitioner to service and maintain property", [], [], "", "", "order restoring custody", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "court", "require petitioner to report location and deliver", [], [], "", "", "order restoring custody", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 4⟩, [⟨.power, "court", "include other appropriate requirements in order", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "seizing agency", "not liable for disabled hidden compartment diminution", ["property is motor vehicle with hidden compartment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 5⟩, [⟨.effect, "custody restoration order", "enforceable by contempt, delivery order, fees, remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s131A_200 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.effect, "ex parte forfeiture judgment", "authorized only if property is personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.effect, "ex parte forfeiture judgment", "authorized only if no other known non-wrongdoer interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.effect, "ex parte forfeiture judgment", "authorized only if timely claim not filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 4⟩, [⟨.permission, "forfeiting agency", "petition circuit court for ex parte judgment", [], [], "after claim filing period has expired", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "state subsection 1 requirements are met", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "attach affidavit of service or efforts and publication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 5⟩, [⟨.duty, "court", "enter judgment forfeiting property identified in petition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s131A_225 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.permission, "forfeiting agency", "bring civil in rem forfeiture action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "forfeiting agency", "bring civil forfeiture action", ["property is real property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "forfeiting agency", "bring civil forfeiture action", ["property is manufactured dwelling"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "forfeiting agency", "bring civil forfeiture action", ["property is floating home"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.duty, "forfeiting agency", "bring civil forfeiture action", ["claim made under ORS 131A.165"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [⟨.duty, "forfeiting agency", "bring civil forfeiture action", ["non-wrongdoer known to have interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 6⟩, [⟨.duty, "forfeiture counsel", "commence forfeiture action", ["claim made under ORS 131A.165"], [], "not more than 15 days after claim", "", "", [], ""⟩,
        ⟨.duty, "forfeiture counsel", "commence forfeiture action", [], ["claim made under ORS 131A.165"], "within 30 days after seizure", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 7⟩, [⟨.duty, "forfeiture counsel", "commence action where real property situated", ["property is real property"], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiture counsel", "commence action where property seized or conduct occurred", [], ["property is real property"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 8⟩, [⟨.procedure, "forfeiture counsel", "commence forfeiture action by filing complaint", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiture counsel", "attach inventory copy to complaint", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "forfeiture counsel", "allege probable cause or court order in complaint", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "forfeiture counsel", "amend complaint to allege criminal conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 9⟩, [⟨.prohibition, "claimant", "file dismissal motion based solely on conviction lack", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "claimant", "file dismissal motion based on acquittal or dismissal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 10⟩, [⟨.effect, "Oregon Rules of Civil Procedure", "govern forfeiture actions", [], ["conflict with this chapter"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s131A_230 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "forfeiting agency", "serve summons and complaint on interested persons", [], [], "upon commencement of forfeiture action", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "publish notice of action under ORCP 7 D", [], ["notice previously published under 131A.150 (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "substitute service under ORCP 7 D(4)", "establishes jurisdiction over registered owner or operator", ["property is vehicle and personal service impracticable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "forfeiting agency", "record notice of seizure in public offices", ["property is manufactured dwelling or floating home"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s131A_235 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "person claiming property interest", "file responsive pleading under ORCP", [], ["as provided by ORS 131A.240"], "", "", "", [], ""⟩,
        ⟨.duty, "person claiming property interest", "attach claim to responsive pleading", ["claim not previously filed under ORS 131A.165"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s131A_240 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.permission, "financial institution", "respond to complaint with affidavit establishing interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.permission, "transferee or conveyor of real property", "respond to complaint by filing affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.procedure, "affiant", "establish lack of intent to defeat forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.procedure, "affiant", "establish lack of knowledge of proceeds or instrumentality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.procedure, "affiant", "establish claimant did not acquiesce in conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 5⟩, [⟨.duty, "affiant", "file affidavit within 30 days of service", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "affiant", "failure to timely file constitutes default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 8⟩, [⟨.permission, "forfeiting agency", "file objections to affidavit assertions", [], [], "within 20 days after affidavit filing", "", "", [], ""⟩,
        ⟨.permission, "affiant", "file responding supplemental affidavit", [], [], "within 5 days after objections filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 11⟩, [⟨.effect, "interest of affiant", "conclusively established for all purposes", ["agency does not timely file objections"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 8, some 11]⟩

noncomputable def c_s131A_245 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "court", "determine if genuine issue of fact exists", ["forfeiting agency files objections"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.effect, "interest of claimant", "conclusively established for chapter purposes", ["no genuine issue of fact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.effect, "transferor, conveyor or successor", "considered a financial institution under chapter", ["no genuine issue of fact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 4⟩, [⟨.duty, "court", "order agency pay costs and attorney fees", ["no genuine issue of fact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 5⟩, [⟨.duty, "financial institution or successor", "file responsive pleading under ORS 131A.235", ["genuine issue of material fact"], [], "within 15 days", "", "", [], ""⟩,
        ⟨.power, "court", "order claimant pay agency attorney fees", ["claimant affidavit determined frivolous"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s131A_250 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "court", "foreclose security interests, liens, vendor interests", ["responsive pleading or affidavit filed", "legal or equitable basis exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "claimant", "not prevented from obtaining deficiency", [], ["deficiency from disabling hidden compartment"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_255 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "forfeiting agency", "prove prohibited conduct conviction and connection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.effect, "property", "proceeds of crime of conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.effect, "property", "instrumentality of crime of conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [⟨.effect, "property", "proceeds of similar crimes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/d", some 4⟩, [⟨.effect, "property", "instrumentality of similar crimes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 5⟩, [⟨.permission, "forfeiting agency", "seek forfeiture of convicted claimant's property", ["property meets subsection (1) requirements"], [], "", "", "", [], ""⟩,
        ⟨.permission, "forfeiting agency", "seek forfeiture from non-convicted claimant", ["elements in (2)(a)-(2)(c) proved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 6⟩, [⟨.effect, "element", "another person convicted of prohibited conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 7⟩, [⟨.effect, "element", "property meets subsection (1) requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x32, "2/c/A", some 9⟩, [⟨.effect, "element", "claimant intended to defeat forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/c/B", some 10⟩, [⟨.effect, "element", "claimant knew property was proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/c/C", some 11⟩, [⟨.effect, "element", "claimant acquiesced in prohibited conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 12⟩, [⟨.duty, "forfeiting agency", "prove elements by preponderance of evidence", ["personal property to be forfeited"], ["subsection (5)"], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "prove elements by clear and convincing", ["real property to be forfeited"], ["subsection (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 13⟩, [⟨.effect, "claimant", "considered to have acquiesced", ["knew conduct and failed reasonable action"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 14⟩, [⟨.duty, "person claiming property", "prove property not proceeds or instrumentality", ["cash, weapons found near controlled substances"], [], "", "", "preponderance of evidence", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s131A_260 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.permission, "claimant", "plead seizure violated ORS 131A.025", [], [], "", "", "affirmative defense", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.permission, "claimant", "plead controlled substance for personal use", ["action against real property instrumentality"], [], "", "", "affirmative defense", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.duty, "court", "enter judgment for claimant", ["claimant proves defense by preponderance"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s131A_265 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "court", "stay forfeiture action on motion", ["good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.power, "court", "stay action upon filing criminal charges", ["motion of counsel, DA, or defendant"], [], "", "", "", [], ""⟩,
        ⟨.effect, "stay", "remains in effect until criminal resolution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "motion for stay by defendant", "constitutes waiver of double jeopardy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.permission, "court", "consolidate stayed action with criminal proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.permission, "any party", "file motion to lift stay", ["good cause no longer exists"], [], "at any time", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s131A_270 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.permission, "court", "consolidate action with related action", ["motion by any party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "court", "consolidate action with related criminal proceeding", ["motion by state, body, or defendant"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "forfeiture immediately follows criminal resolution; same trier", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "objection or severance motion by defendant", "constitutes waiver of double jeopardy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_275 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.permission, "claimant alleged of prohibited conduct", "file special motion for release", ["pleading filed", "no crime within 90 days"], [], "within 90 days", "", "", [], ""⟩,
        ⟨.duty, "court", "grant motion for release of property", [], ["good cause shown by forfeiting agency"], "", "", "", [], ""⟩,
        ⟨.effect, "release of property", "does not affect continuing forfeiture action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.prohibition, "claimant", "move for property held as evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_300 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "court", "recite basis for judgment", [], [], "", "", "judgment forfeiting property", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.permission, "forfeiting agency", "transfer good and sufficient title", [], [], "after entry of judgment", "", "", [], ""⟩,
        ⟨.effect, "title transferred by agency", "recognized by all courts and bodies", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "public body issuing evidence of title", "civil or criminal liability", ["issued pursuant to forfeiture judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.duty, "forfeiting agency", "warrant title against constitutional defect", ["real property forfeited under judgment"], [], "", "limited to purchase price", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 3⟩, [⟨.power, "forfeiting agency", "apply for writ of assistance", [], [], "", "", "circuit court judge", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s131A_305 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.effect, "title to forfeited property", "passes to agency free of encumbrances", ["judgment entered against all claimants"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "seizing agency", "pay towing and storage costs; discharge liens", ["forfeiture ordered without foreclosing interests"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "enter judgment forfeiting property to agency", ["forfeiture ordered without foreclosing interests"], [], "", "", "", [], ""⟩,
        ⟨.effect, "claimants or financial institutions interests", "reduced pro rata by disabling cost", ["motor vehicle with hidden compartment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.effect, "valid unextinguished interests", "remain in effect", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s131A_310 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "court or agency", "return property immediately to claimant", ["judgment entered for claimant"], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.effect, "security interests, liens, other interests", "remain in effect as though unseized", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "seizing agency", "pay towing and storage costs; discharge liens", [], [], "upon return of property to owner", "", "", [], ""⟩,
        ⟨.duty, "court", "award costs, disbursements, attorney fees", [], [], "", "", "paid by forfeiting agency", [], ""⟩,
        ⟨.exemption, "seizing agency", "liability for diminution in vehicle value", ["resulting from disabling hidden compartment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "seizing agency", "pay towing and storage costs; discharge liens", ["judgment for claimant but interests foreclosed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "require property sold by authorized sale", ["judgment for claimant but interests foreclosed"], [], "", "", "", [], ""⟩,
        ⟨.effect, "property", "sold subject to unforeclosed interests", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "require proceeds applied under (2)(a)-(2)(d)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.duty, "court or seller", "use proceeds to pay sale costs", [], [], "", "", "first priority", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [⟨.duty, "court or seller", "reimburse agency for disabling compartment", [], [], "", "", "second priority", [], ""⟩], true⟩,
    ⟨⟨x39, "2/c", some 4⟩, [⟨.duty, "court or seller", "satisfy foreclosed liens, security interests, contracts", [], [], "", "", "third priority", [], ""⟩], true⟩,
    ⟨⟨x39, "2/d", some 7⟩, [⟨.duty, "court or seller", "pay remaining amounts to claimant", [], [], "", "", "final priority", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7]⟩

noncomputable def c_s131A_315 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.duty, "court", "enter default judgment of forfeiture", ["person files no claim or pleading"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.duty, "court", "enter default judgment of forfeiture", ["person filed pleading but defaulted thereafter"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 3⟩, [⟨.duty, "forfeiting agency", "file affidavit showing probable cause", [], [], "", "", "condition for default judgment", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s131A_350 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [], true⟩,
    ⟨⟨x41, "1", some 0⟩, [⟨.permission, "forfeiting agency", "transfer forfeited property to law enforcement", [], ["otherwise provided by agreement or chapter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.permission, "forfeiting agency", "sell forfeited property; pay expenses", [], ["otherwise provided by agreement or chapter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.permission, "forfeiting agency", "retain forfeited property", [], ["otherwise provided by agreement or chapter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.permission, "forfeiting agency", "destroy forfeited firearms or controlled substances", ["written authorization from district attorney"], ["otherwise provided by agreement or chapter"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s131A_355 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.duty, "forfeiting agency", "distribute forfeiture proceeds equitably", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "forfeiting agency", "distribute proceeds pursuant to intergovernmental agreement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "intergovernmental agreement", "provide distribution violating Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s131A_360 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.effect, "section", "applies only to non-state forfeiting agency", [], [], "", "", "ORS 131A.005(12)(a)-(c) proceeds", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.duty, "non-county forfeiting agency", "enter agreement with county for proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.duty, "forfeiting agency", "pay investigation, prosecution, storage costs first", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "forfeiting agency", "pay ordinary maintenance and operation expenditures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 3⟩, [], true⟩,
    ⟨⟨x43, "4/a", some 4⟩, [⟨.duty, "forfeiting agency", "deduct 5 percent for Illegal Drug Cleanup", [], [], "", "5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4/b", some 5⟩, [⟨.duty, "forfeiting agency", "deduct 2.5 percent for Asset Forfeiture", [], [], "", "2.5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4/c", some 6⟩, [⟨.duty, "forfeiting agency", "deduct 20 percent for Criminal Justice Commission", [], [], "", "20 percent", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4/d", some 7⟩, [⟨.duty, "forfeiting agency", "deduct 10 percent for Early Learning Care", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4/e", some 8⟩, [⟨.duty, "forfeiting agency", "deduct 10 percent for public safety scholarships", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x43, "5", some 9⟩, [⟨.duty, "forfeiting agency", "pay county amounts required by agreement", [], [], "after costs and subsection (4) deductions", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6", some 10⟩, [⟨.permission, "forfeiting agency", "use remaining proceeds only for specified purposes", [], ["subsections (6)(a)-(6)(g) only"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/a", some 11⟩, [⟨.effect, "permitted use", "equipment for controlled substances enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/b", some 12⟩, [⟨.effect, "permitted use", "currency for undercover law enforcement operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/c", some 13⟩, [⟨.effect, "permitted use", "drug awareness and education in schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/d", some 14⟩, [⟨.effect, "permitted use", "expenses of joint narcotic operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/e", some 15⟩, [⟨.effect, "permitted use", "district attorney drug prosecution expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/f", some 16⟩, [⟨.effect, "permitted use", "drug treatment and supporting programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "6/g", some 17⟩, [⟨.effect, "permitted use", "CASA Volunteer Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "7", some 18⟩, [⟨.power, "forfeiting agency", "donate seized manufacturing equipment to school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "8", some 19⟩, [⟨.duty, "forfeiting agency", "sell property needed to make distributions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "forfeiting agency", "make subsection (4) distributions quarterly", [], [], "within 20 days of quarter end", "", "", [], ""⟩,
        ⟨.effect, "distributions paid within period", "accrue no interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s131A_365 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.effect, "section provisions", "apply only to state civil forfeiture proceeds", [], [], "", "", "prohibited conduct in ORS 131A.005(12)", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.duty, "forfeiting agency", "pay costs of seizing and forfeiting agencies", [], [], "after judgment of forfeiture", "", "", [], ""⟩,
        ⟨.prohibition, "forfeiting agency", "pay ordinary maintenance and operation expenditures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "deposit amounts paid Justice in Criminal Justice Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "deposit amounts paid State Police in Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [], true⟩,
    ⟨⟨x44, "3/a", some 3⟩, [⟨.duty, "forfeiting agency", "deposit 10 percent into Illegal Drug Cleanup", [], [], "after paying costs under subsection 2", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/b", some 4⟩, [⟨.duty, "forfeiting agency", "deposit 3 percent in Oversight Account", [], [], "after paying costs under subsection 2", "3 percent, up to $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/c", some 5⟩, [⟨.duty, "forfeiting agency", "deposit 20 percent in Criminal Justice Account", [], [], "after paying costs under subsection 2", "20 percent", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/d", some 6⟩, [⟨.duty, "forfeiting agency", "deposit 10 percent in Early Learning Fund", [], [], "after paying costs under subsection 2", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/e", some 7⟩, [⟨.duty, "forfeiting agency", "deposit 10 percent for public safety scholarships", [], [], "after paying costs under subsection 2", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4", some 8⟩, [⟨.duty, "forfeiting agency", "pay equitable portion to participating agency", ["intergovernmental or law enforcement agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5", some 9⟩, [], true⟩,
    ⟨⟨x44, "5/a", some 10⟩, [], true⟩,
    ⟨⟨x44, "5/a/A", some 11⟩, [⟨.duty, "forfeiting agency", "deposit 100 percent in Criminal Justice Account", ["only Justice participated", "first $200,000"], [], "", "100% of first $200,000", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/a/B", some 12⟩, [⟨.duty, "forfeiting agency", "deposit 75 percent Justice, 25 Special Account", ["only Justice participated", "next $200,000"], [], "", "75% Justice, 25% Special", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/a/C", some 13⟩, [⟨.duty, "forfeiting agency", "deposit 50 percent Justice, 50 Special Account", ["only Justice participated", "next $200,000"], [], "", "50% Justice, 50% Special", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/a/D", some 14⟩, [⟨.duty, "forfeiting agency", "deposit 25 percent Justice, 75 Special Account", ["only Justice participated", "next $200,000"], [], "", "25% Justice, 75% Special", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/a/E", some 15⟩, [⟨.duty, "forfeiting agency", "deposit 100 percent in Special Account", ["only Justice participated", "additional sums"], [], "", "100% of additional sums", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b", some 16⟩, [], true⟩,
    ⟨⟨x44, "5/b/A", some 17⟩, [⟨.duty, "forfeiting agency", "deposit 100 percent in State Police Account", ["only State Police participated", "first $600,000"], [], "", "100% of first $600,000", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b/B", some 18⟩, [⟨.duty, "forfeiting agency", "deposit 75 percent Police, 25 Special Account", ["only State Police participated", "next $300,000"], [], "", "75% Police, 25% Special", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b/C", some 19⟩, [⟨.duty, "forfeiting agency", "deposit 50 percent Police, 50 Special Account", ["only State Police participated", "next $200,000"], [], "", "50% Police, 50% Special", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b/D", some 20⟩, [⟨.duty, "forfeiting agency", "deposit 25 percent Police, 75 Special Account", ["only State Police participated", "next $200,000"], [], "", "25% Police, 75% Special", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b/E", some 21⟩, [⟨.duty, "forfeiting agency", "deposit 100 percent in Special Account", ["only State Police participated", "additional sums"], [], "", "100% of additional sums", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 22⟩, [], true⟩,
    ⟨⟨x44, "6/a", some 23⟩, [⟨.purpose, "forfeiture proceeds", "purchase controlled substance enforcement equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6/b", some 24⟩, [⟨.purpose, "forfeiture proceeds", "provide currency for undercover operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6/c", some 25⟩, [⟨.purpose, "forfeiture proceeds", "fund middle and high school drug programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6/d", some 26⟩, [⟨.purpose, "forfeiture proceeds", "pay joint narcotic operations expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7", some 27⟩, [⟨.duty, "forfeiting agency", "sell property needed to make distributions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "forfeiting agency", "distribute under subsection 3 quarterly", [], [], "within 20 days after quarter", "", "", [], ""⟩,
        ⟨.effect, "quarterly distributions", "no interest accrues if timely paid", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s131A_370 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.establishment, "State Treasury", "establishes Special Crime and Forfeiture Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in account", "continuously appropriated to Department of Justice", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "moneys in account", "used only for ORS 131A.365(6) purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s131A_400 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.power, "district attorney", "act as forfeiture counsel in forfeiture proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.permission, "prosecuting attorney or forfeiture counsel", "participate in settlement negotiations", ["related criminal proceedings exist", "defendant initiates"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_405 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.exemption, "seizing and forfeiting agencies and counsel", "immune from civil and criminal liability", ["reasonable suspicion property subject to forfeiture"], [], "", "", "", [], ""⟩,
        ⟨.effect, "seizure order under ORS 131A.060", "constitutes finding of reasonable suspicion", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "statutory immunity", "extends to officers, employees and agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.effect, "section", "does not affect constitutional liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_410 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.power, "public body", "defend and indemnify officer, employee or agent", ["claim under section 10(14) Article XV"], ["malfeasance or willful neglect"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.duty, "recipient", "pay civil penalty into Criminal Injuries Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s131A_450 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.duty, "forfeiting agencies", "maintain written documentation of seizures and dispositions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/a", some 2⟩, [⟨.duty, "forfeiture counsel", "electronically report seizure to Oversight Committee", [], [], "as soon as practicable after seizure", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/b", some 3⟩, [⟨.duty, "forfeiture counsel", "electronically report judgment and distributions to Committee", [], [], "as soon as practicable after judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 4⟩, [⟨.duty, "law enforcement agencies", "supply requested information to forfeiture counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4", some 5⟩, [⟨.duty, "public bodies", "submit annual electronic report to Committee", [], [], "by January 31 of following year", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5", some 6⟩, [⟨.power, "Asset Forfeiture Oversight Advisory Committee", "require additional information in electronic reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "6", some 7⟩, [⟨.duty, "Asset Forfeiture Oversight Advisory Committee", "develop and provide electronic reporting forms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s131A_455 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.establishment, "State", "creates Asset Forfeiture Oversight Advisory Committee", [], [], "", "10 members", "", [], ""⟩], true⟩,
    ⟨⟨x50, "1/a", some 1⟩, [⟨.power, "legislative leaders", "appoint four legislative members to committee", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x50, "1/b", some 2⟩, [⟨.power, "Governor", "appoint three members to committee", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x50, "1/c", some 3⟩, [⟨.power, "Attorney General", "appoint three members to committee", [], [], "", "3 members", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 4⟩, [⟨.effect, "legislative members", "two-year terms", [], [], "", "2 years", "", [], ""⟩,
        ⟨.effect, "other members", "four-year terms", [], [], "", "4 years", "", [], ""⟩,
        ⟨.right, "committee members", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointing official", "appoint replacement for member vacancy", [], [], "", "", "", [], ""⟩,
        ⟨.power, "appointing official", "remove appointed member at any time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/a", some 6⟩, [⟨.power, "committee members", "select chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/b", some 7⟩, [⟨.power, "chairperson", "determine meeting times and places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4", some 8⟩, [⟨.right, "legislative members", "compensation and expense reimbursement under ORS 171.072", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5", some 9⟩, [], true⟩,
    ⟨⟨x50, "5/a", some 10⟩, [⟨.duty, "committee", "submit annual forfeiture report", [], [], "annually on or before April 30", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/b", some 11⟩, [⟨.duty, "committee", "review and modify required reporting forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/c", some 12⟩, [⟨.power, "committee", "make recommendations to increase forfeiture efficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/d", some 13⟩, [⟨.power, "committee", "make recommendations for additional legislation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/e", some 14⟩, [⟨.power, "committee", "conduct necessary studies and activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "6", some 15⟩, [⟨.duty, "executive director of CJC", "provide committee with staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "7", some 16⟩, [⟨.definition, "forfeiture counsel", "includes forfeiture counsel under ORS 131.550", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s131A_460 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.establishment, "State Treasury", "establishes Asset Forfeiture Oversight Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [], true⟩,
    ⟨⟨x51, "2/a", some 2⟩, [⟨.appropriation, "account", "consists of moneys received under forfeiture statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/b", some 3⟩, [⟨.appropriation, "account", "consists of other appropriated moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 4⟩, [⟨.power, "State Treasurer", "invest and reinvest account moneys", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "interest earned", "credited to account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "4", some 5⟩, [⟨.appropriation, "account moneys", "continuously appropriated to Criminal Justice Commission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s131A_005, c_s131A_010, c_s131A_015, c_s131A_020, c_s131A_025, c_s131A_030, c_s131A_035, c_s131A_050, c_s131A_055, c_s131A_060, c_s131A_065, c_s131A_070, c_s131A_075, c_s131A_080, c_s131A_085, c_s131A_090, c_s131A_100, c_s131A_105, c_s131A_150, c_s131A_155, c_s131A_160, c_s131A_165, c_s131A_170, c_s131A_175, c_s131A_180, c_s131A_200, c_s131A_225, c_s131A_230, c_s131A_235, c_s131A_240, c_s131A_245, c_s131A_250, c_s131A_255, c_s131A_260, c_s131A_265, c_s131A_270, c_s131A_275, c_s131A_300, c_s131A_305, c_s131A_310, c_s131A_315, c_s131A_350, c_s131A_355, c_s131A_360, c_s131A_365, c_s131A_370, c_s131A_400, c_s131A_405, c_s131A_410, c_s131A_450, c_s131A_455, c_s131A_460]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s131A_005, c_s131A_010, c_s131A_015, c_s131A_020, c_s131A_025, c_s131A_030, c_s131A_035, c_s131A_050, c_s131A_055, c_s131A_060, c_s131A_065, c_s131A_070, c_s131A_075, c_s131A_080, c_s131A_085, c_s131A_090, c_s131A_100, c_s131A_105, c_s131A_150, c_s131A_155, c_s131A_160, c_s131A_165, c_s131A_170, c_s131A_175, c_s131A_180, c_s131A_200, c_s131A_225, c_s131A_230, c_s131A_235, c_s131A_240, c_s131A_245, c_s131A_250, c_s131A_255, c_s131A_260, c_s131A_265, c_s131A_270, c_s131A_275, c_s131A_300, c_s131A_305, c_s131A_310, c_s131A_315, c_s131A_350, c_s131A_355, c_s131A_360, c_s131A_365].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s131A_370, c_s131A_400, c_s131A_405, c_s131A_410, c_s131A_450, c_s131A_455, c_s131A_460].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T131A.N0
