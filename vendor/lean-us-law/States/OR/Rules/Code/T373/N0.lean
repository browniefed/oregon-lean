import UsLaw.Kernel.Norm
import States.OR.Code.T373.S0

namespace States.OR.Rules.Code.T373.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T373.«s373.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T373.«s373.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T373.«s373.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T373.«s373.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T373.«s373.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T373.«s373.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T373.«s373.110»
noncomputable abbrev x7 : Sec := States.OR.Code.T373.«s373.120»
noncomputable abbrev x8 : Sec := States.OR.Code.T373.«s373.130»
noncomputable abbrev x9 : Sec := States.OR.Code.T373.«s373.210»
noncomputable abbrev x10 : Sec := States.OR.Code.T373.«s373.220»
noncomputable abbrev x11 : Sec := States.OR.Code.T373.«s373.230»
noncomputable abbrev x12 : Sec := States.OR.Code.T373.«s373.240»
noncomputable abbrev x13 : Sec := States.OR.Code.T373.«s373.250»
noncomputable abbrev x14 : Sec := States.OR.Code.T373.«s373.260»
noncomputable abbrev x15 : Sec := States.OR.Code.T373.«s373.270»
noncomputable abbrev x16 : Sec := States.OR.Code.T373.«s373.280»
noncomputable abbrev x17 : Sec := States.OR.Code.T373.«s373.290»
noncomputable abbrev x18 : Sec := States.OR.Code.T373.«s373.300»
noncomputable abbrev x19 : Sec := States.OR.Code.T373.«s373.310»
noncomputable abbrev x20 : Sec := States.OR.Code.T373.«s373.320»
noncomputable abbrev x21 : Sec := States.OR.Code.T373.«s373.330»

noncomputable def c_s373_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "Department of Transportation", "select and designate city routing streets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "Department of Transportation", "erect and maintain road signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.power, "Department of Transportation", "alter or change routing through city", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s373_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Department of Transportation", "notify mayor by letter of action", [], ["ORS 374.329"], "before acquiring relocating or abandoning", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "Department of Transportation", "hold public hearing at city hall", ["remonstrances received within 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.duty, "Department of Transportation", "provide written notice to mayor", [], [], "at least 10 days before hearing", "", "", [], ""⟩,
        ⟨.right, "persons favoring or opposing action", "opportunity to be heard at hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s373_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "Department of Transportation", "complete jurisdiction curb to curb", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "city", "responsibility for remainder of street", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.right, "city", "grant privilege to open street surface", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "repair damage promptly at city expense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.right, "city", "exclusive right to grant franchises", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "utilize storm sewers without charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "public utility franchise obligations", "not relieved by state jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s373_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Department of Transportation", "construct reconstruct pave improve streets", ["highway link designated for state traffic"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "repair and maintain designated routing streets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.prohibition, "Department of Transportation", "change or establish grade without consent", [], ["consent of city governing body"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s373_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Department of Transportation", "close intersecting street by formal agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "municipal authorities", "comply with ordinances before formal agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "Department of Transportation", "find closing necessary by resolution", [], [], "before closing street", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s373_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.right, "property interest holder", "cause of action against state for damages", ["property abutting damaged by street closing"], [], "", "within 300 feet of intersection", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "plaintiff", "commence action in circuit court", [], [], "", "", "county where property is situated", [], ""⟩,
        ⟨.right, "party to action", "appeal circuit court judgment to Court of Appeals", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person claiming property interest", "join as party plaintiff or intervene", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "trial circuit court", "apportion awarded compensation in general judgment", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "trial circuit court", "apportion award by eminent domain distribution rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.effect, "state and municipality liability", "terminates wholly upon payment into court", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "plaintiff", "cause of action barred", [], ["commenced within six months of closing"], "within six months", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s373_110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "county governing body", "establish and maintain connecting road in city", ["necessary to connect county road and highway"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.procedure, "county governing body", "establish connecting road by petition or resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "county governing body", "acquire private property in city by eminent domain", ["established by petition or resolution"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s373_120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "county governing body", "construct and pave connecting streets through cities", [], [], "", "population under 2,500", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_130 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "county", "use city street portions as bridge approaches", ["county constructs bridge across stream in city"], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "exclusive control, improvement and maintenance of used street", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_210 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "city under 100,000 population", "improve roads or streets at general fund expense", [], [], "", "population under 100,000; at least 1 of 1-4 holds", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.other, "roads or streets", "parts of general road or highway system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.other, "roads or streets", "directly connect with roads or highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.other, "roads or streets", "afford outlet to adjoining roads or highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.other, "roads or streets", "provide most accessible or traveled route beyond city", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s373_220 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "city governing body", "declare improvement and cost portions by ordinance", ["deemed advisable by majority or initiative vote"], ["proportion fixed by initiative measure"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_230 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "charter or ordinance provisions", "govern road and street construction and improvement", [], ["general fund paying portion of cost"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_240 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.definition, "general road fund of city", "county road tax money and other city money", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay road tax money to city", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_250 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "city", "use road fund for county roads and streets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.permission, "city", "use road fund for roads outside city leading directly", [], [], "", "city population under 100,000", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.permission, "city", "use road fund jointly with county", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s373_260 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.power, "county governing body and city authorities", "agree on road work and right of way", [], [], "", "", "within city limits", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.power, "county governing body and city authorities", "=", [], [], "", "", "outside city under 100,000 leading directly", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [⟨.duty, "parties to agreement", "agree upon contribution proportions and methods", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s373_270 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.other, "county governing body", "deems surrender necessary, expedient or best interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.other, "city governing body", "deems acquisition necessary, expedient or best interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 4⟩, [⟨.procedure, "county governing body", "initiate transfer by posting notice in three places", [], [], "", "", "one place within city limits", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 5⟩, [⟨.procedure, "county governing body", "initiate transfer by publishing notice for four weeks", [], [], "once a week for 4 weeks", "", "newspaper in county", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 6⟩, [⟨.duty, "county governing body", "notice state hearing time, place, and road description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 7⟩, [⟨.duty, "county governing body", "hear matter, consider objections, determine surrender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 8⟩, [], true⟩,
    ⟨⟨x15, "5/a", some 9⟩, [⟨.duty, "county governing body", "order surrender and offer transfer to city", ["determines to surrender and initiates action"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/b", some 10⟩, [⟨.power, "city", "accept county surrender offer by municipal legislation", [], [], "within specified time", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 11⟩, [], true⟩,
    ⟨⟨x15, "6/a", some 12⟩, [⟨.power, "city", "initiate surrender request by municipal legislation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/b", some 13⟩, [⟨.power, "county governing body", "surrender road by order meeting city limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 14⟩, [], true⟩,
    ⟨⟨x15, "7/a", some 15⟩, [⟨.effect, "county jurisdiction over road", "ceases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7/b", some 16⟩, [⟨.effect, "full jurisdiction over road", "vests in city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7/c", some 17⟩, [⟨.power, "city", "exercise street jurisdiction over transferred road", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 18⟩, [⟨.effect, "section provisions", "apply to all county roads regardless of acquisition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s373_280 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "assessment for improving county road", "not invalid if owner permitted or county surrendered", ["city believed road was street", "jurisdiction acquired"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_290 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "city of Amity", "exclusive control and jurisdiction over roads and highways", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "county roads and highways in Amity", "are streets subject to street burdens", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county court of Yamhill County", "no jurisdiction over Amity roads and highways", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_300 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "city of Monmouth", "exclusive jurisdiction and control over Monmouth Avenue portion", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Monmouth Avenue portion", "is street subject to street burdens", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county court of Polk County", "no jurisdiction over Monmouth Avenue portion", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_310 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.power, "city of Myrtle Point", "jurisdiction over First Street county road portions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.power, "city of Myrtle Point", "jurisdiction over Spruce Street county road portions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.power, "city of Myrtle Point", "jurisdiction over extended First Street portions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.power, "city of Myrtle Point", "jurisdiction over Railroad Avenue county road portions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 5⟩, [⟨.power, "city of Myrtle Point", "jurisdiction over road portions as city streets", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s373_320 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "roads under county court in Salem", "are streets of city", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city of Salem", "exclusive control and jurisdiction over city roads", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Marion and Polk county courts", "exercise jurisdiction over city roads", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s373_330 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "road funds", "State Highway Fund moneys allocated to Multnomah County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.definition, "road funds", "motor vehicle fuel taxes imposed by Multnomah County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [⟨.power, "city of Gresham", "exclusive control and jurisdiction over county roads", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "county roads in Gresham", "are city streets subject to street burdens", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Multnomah County", "exercise control or jurisdiction over Gresham roads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.duty, "Multnomah County and Gresham", "enter agreement distributing total road funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Multnomah County and Gresham", "= | notify Transportation Commission and Legislative Counsel", [], [], "when agreement reached", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s373_010, c_s373_015, c_s373_020, c_s373_030, c_s373_050, c_s373_060, c_s373_110, c_s373_120, c_s373_130, c_s373_210, c_s373_220, c_s373_230, c_s373_240, c_s373_250, c_s373_260, c_s373_270, c_s373_280, c_s373_290, c_s373_300, c_s373_310, c_s373_320, c_s373_330]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s373_010, c_s373_015, c_s373_020, c_s373_030, c_s373_050, c_s373_060, c_s373_110, c_s373_120, c_s373_130, c_s373_210, c_s373_220, c_s373_230, c_s373_240, c_s373_250, c_s373_260, c_s373_270, c_s373_280, c_s373_290, c_s373_300, c_s373_310, c_s373_320, c_s373_330].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T373.N0
