import UsLaw.Kernel.Norm
import States.OR.Code.T399.S0

namespace States.OR.Rules.Code.T399.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T399.«s399.015»
noncomputable abbrev x1 : Sec := States.OR.Code.T399.«s399.025»
noncomputable abbrev x2 : Sec := States.OR.Code.T399.«s399.035»
noncomputable abbrev x3 : Sec := States.OR.Code.T399.«s399.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T399.«s399.055»
noncomputable abbrev x5 : Sec := States.OR.Code.T399.«s399.065»
noncomputable abbrev x6 : Sec := States.OR.Code.T399.«s399.075»
noncomputable abbrev x7 : Sec := States.OR.Code.T399.«s399.085»
noncomputable abbrev x8 : Sec := States.OR.Code.T399.«s399.105»
noncomputable abbrev x9 : Sec := States.OR.Code.T399.«s399.115»
noncomputable abbrev x10 : Sec := States.OR.Code.T399.«s399.125»
noncomputable abbrev x11 : Sec := States.OR.Code.T399.«s399.135»
noncomputable abbrev x12 : Sec := States.OR.Code.T399.«s399.145»
noncomputable abbrev x13 : Sec := States.OR.Code.T399.«s399.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T399.«s399.155»
noncomputable abbrev x15 : Sec := States.OR.Code.T399.«s399.205»
noncomputable abbrev x16 : Sec := States.OR.Code.T399.«s399.210»
noncomputable abbrev x17 : Sec := States.OR.Code.T399.«s399.215»
noncomputable abbrev x18 : Sec := States.OR.Code.T399.«s399.225»
noncomputable abbrev x19 : Sec := States.OR.Code.T399.«s399.238»
noncomputable abbrev x20 : Sec := States.OR.Code.T399.«s399.240»
noncomputable abbrev x21 : Sec := States.OR.Code.T399.«s399.242»
noncomputable abbrev x22 : Sec := States.OR.Code.T399.«s399.245»
noncomputable abbrev x23 : Sec := States.OR.Code.T399.«s399.255»
noncomputable abbrev x24 : Sec := States.OR.Code.T399.«s399.265»
noncomputable abbrev x25 : Sec := States.OR.Code.T399.«s399.275»
noncomputable abbrev x26 : Sec := States.OR.Code.T399.«s399.280»
noncomputable abbrev x27 : Sec := States.OR.Code.T399.«s399.295»
noncomputable abbrev x28 : Sec := States.OR.Code.T399.«s399.300»
noncomputable abbrev x29 : Sec := States.OR.Code.T399.«s399.405»
noncomputable abbrev x30 : Sec := States.OR.Code.T399.«s399.410»
noncomputable abbrev x31 : Sec := States.OR.Code.T399.«s399.415»
noncomputable abbrev x32 : Sec := States.OR.Code.T399.«s399.420»
noncomputable abbrev x33 : Sec := States.OR.Code.T399.«s399.425»
noncomputable abbrev x34 : Sec := States.OR.Code.T399.«s399.430»
noncomputable abbrev x35 : Sec := States.OR.Code.T399.«s399.435»
noncomputable abbrev x36 : Sec := States.OR.Code.T399.«s399.440»
noncomputable abbrev x37 : Sec := States.OR.Code.T399.«s399.445»
noncomputable abbrev x38 : Sec := States.OR.Code.T399.«s399.450»
noncomputable abbrev x39 : Sec := States.OR.Code.T399.«s399.456»
noncomputable abbrev x40 : Sec := States.OR.Code.T399.«s399.460»
noncomputable abbrev x41 : Sec := States.OR.Code.T399.«s399.505»
noncomputable abbrev x42 : Sec := States.OR.Code.T399.«s399.510»
noncomputable abbrev x43 : Sec := States.OR.Code.T399.«s399.515»
noncomputable abbrev x44 : Sec := States.OR.Code.T399.«s399.520»
noncomputable abbrev x45 : Sec := States.OR.Code.T399.«s399.525»
noncomputable abbrev x46 : Sec := States.OR.Code.T399.«s399.530»
noncomputable abbrev x47 : Sec := States.OR.Code.T399.«s399.990»

noncomputable def c_s399_015 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.establishment, "state", "Army National Guard as organized militia ground force", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "members of Army National Guard", "be federally recognized as such", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.establishment, "state", "Air National Guard as organized militia air force", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "members of Air National Guard", "be federally recognized as such", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_035 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "state", "Oregon Civil Defense Force as reserve force", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Governor", "maintain Civil Defense Force at cadre strength", [], [], "", "", "in time of peace", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.purpose, "Oregon Civil Defense Force", "augment or replace National Guard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.duty, "Governor", "promulgate regulations to obtain federal recognition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [], false⟩,
    ⟨⟨x2, "5/a", some 5⟩, [⟨.power, "Superintendent of State Police", "form volunteer Oregon State Police Civil Defense Force", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b", some 6⟩, [⟨.power, "sheriff of a county", "form volunteer County Civil Defense Force", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 7⟩, [⟨.duty, "volunteers", "demonstrate required experience or training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/a", some 9⟩, [⟨.exemption, "volunteers", "not considered state members, employees, or agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/a/A", some 10⟩, [], true⟩,
    ⟨⟨x2, "7/a/B", some 11⟩, [], true⟩,
    ⟨⟨x2, "7/a/C", some 12⟩, [], true⟩,
    ⟨⟨x2, "7/a/D", some 13⟩, [], true⟩,
    ⟨⟨x2, "7/b", some 14⟩, [⟨.exemption, "volunteers", "not entitled to compensation or benefits", [], ["entitled under other law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s399_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.procedure, "forces of organized militia", "organized and trained under laws and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.purpose, "state", "equality of treatment and opportunity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s399_055 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "members and units", "assemble and participate in prescribed training", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commander", "require personnel to meet for ceremonies or training", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_065 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Governor", "order organized militia into active state service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Governor", "order units or individuals into active service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "Governor", "proclaim martial law in service area", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s399_075 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1/a", some 1⟩, [⟨.power, "Adjutant General", "order organized militia into state active service", ["approved by Governor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.effect, "state active service", "may include drug interdiction activities", [], [], "", "", "", [], ""⟩,
        ⟨.establishment, "Oregon Military Department", "designated law enforcement agency for federal asset forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.right, "member in active state service", "receive at least Armed Forces grade pay", [], [], "", "Armed Forces grade pay", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.prohibition, "state", "use state funds when federal funds authorized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 6⟩, [⟨.permission, "state", "pay medical examiner Governor-approved amount", [], ["notwithstanding subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 7⟩, [⟨.permission, "state", "pay appointed judge advocate Governor-approved amount", [], ["notwithstanding subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 8⟩, [⟨.permission, "member", "consent to active state service without pay", [], ["notwithstanding subsection (2)"], "", "", "", [], ""⟩,
        ⟨.power, "Adjutant General", "pay travel, subsistence, per diem allowances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 9⟩, [⟨.permission, "member on special duty", "receive actual and necessary travel expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 10⟩, [], true⟩,
    ⟨⟨x6, "6/a", some 11⟩, [⟨.effect, "pay and allowances", "applied to military court penalties and fines", [], ["per diem, mileage, travel expenses"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/b", some 12⟩, [⟨.effect, "pay and allowances", "applied to responsible property or fund shortage", [], ["per diem, mileage, travel expenses"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/a", some 14⟩, [⟨.effect, "ordered militia member", "considered temporary military department employee", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/b", some 15⟩, [⟨.exemption, "ordered militia member", "exempt from ORS 240 and 243.650-243.809", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 16⟩, [⟨.exemption, "retired PERS member", "exempt from ORS 238.082 employment limits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "served hours", "not counted toward ORS 238.082 limits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16]⟩

noncomputable def c_s399_085 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.right, "returning militia members", "credit for federal active military service", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_105 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "state", "provide and maintain adequate militia facilities", [], ["furnished by United States"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_115 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "commanding officer or representative", "place trespassers and disturbers in arrest", [], [], "not to exceed 12 hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "commanding officer or representative", "prohibit peddling and sales within area", [], [], "", "", "facility or within one mile", [], ""⟩,
        ⟨.power, "commanding officer or representative", "prohibit all gambling within area", [], [], "", "", "facility or within one mile", [], ""⟩,
        ⟨.power, "commanding officer or representative", "abate sales, actions and gambling as nuisances", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s399_125 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "authorized officer", "give receipt describing condition of property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "possessor of military property", "deliver property immediately to authorized officer", ["Governor orders return"], [], "", "", "", [], ""⟩,
        ⟨.power, "authorized officer", "take immediate possession of undelivered property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.prohibition, "any person", "resist officer performing repossession duty", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s399_135 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.right, "organized militia", "right of way on public streets", [], ["mail carriers, fire, emergency vehicles"], "", "", "", [], ""⟩,
        ⟨.penalty, "person hindering militia", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_145 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.right, "militia member", "free passage through tolls and ferries", ["in uniform or presents duty order"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "commissioned or authorized officer", "administer oaths for military service matters", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "officer administering oath", "charge or accept fee", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_155 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "militia member", "wear unauthorized uniform or insignia", [], ["permission of commanding officer"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_205 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.right, "wronged militia member", "complain to superior commissioned officer", ["refused redress by commanding officer"], [], "", "", "", [], ""⟩,
        ⟨.duty, "superior commissioned officer", "forward complaint to Governor or Adjutant General", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_210 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.right, "federally paid militia member", "hold lucrative office or legislative seat", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_215 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.exemption, "active militia members", "exempt from jury duty", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_225 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.exemption, "ordered militia members", "not liable civilly or criminally for duty", [], [], "", "", "", [], ""⟩,
        ⟨.right, "defendant militia officer", "require plaintiff to file security for costs", [], [], "", "", "", [], ""⟩,
        ⟨.right, "defendant militia officer", "make general denial and give special matter", [], [], "", "", "", [], ""⟩,
        ⟨.right, "prevailing defendant officer", "recover costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.exemption, "militia member", "exempt from civil arrest during duty travel", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s399_238 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.definition, "service member", "militia member called to state active service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.definition, "service member", "Oregon National Guard member called under Title 10", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.definition, "service member", "Oregon National Guard member called under Title 32", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 4⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 5⟩, [⟨.right, "service member", "apply for relief from pre-service obligations", [], [], "in service or within one year", "", "", [], ""⟩,
        ⟨.power, "court or administrative body", "grant relief from obligations", [], ["ability not materially affected"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 6⟩, [⟨.right, "service member", "apply for stay of proceeding", [], [], "in service or within one year", "", "", [], ""⟩,
        ⟨.duty, "court or administrative body", "grant stay of proceeding", [], ["ability to appear not affected"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 7⟩, [⟨.prohibition, "court or administrative body", "charge or collect application fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 8⟩, [⟨.effect, "application under section", "not deemed consent to jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 9⟩, [⟨.effect, "active service period", "excluded from statute of limitations computation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s399_240 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.definition, "interest", "charges or fees associated with obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x20, "1/b/A", some 3⟩, [⟨.definition, "service member", "militia member called for 30+ days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b/B", some 4⟩, [⟨.definition, "service member", "Oregon National Guard member under Title 10", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b/C", some 5⟩, [⟨.definition, "service member", "Oregon National Guard member under Title 32", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 6⟩, [⟨.prohibition, "creditor", "charge interest exceeding six percent per year", [], ["by court order"], "", "max 6 percent", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 7⟩, [⟨.duty, "service member", "provide written notice and proof of orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 8⟩, [⟨.permission, "creditor", "apply to court for determination of effect", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order just interest rate", ["ability to pay not materially affected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 9⟩, [⟨.duty, "creditor", "recompute payment schedule to amortize balance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s399_242 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "service member", "militia member called for 30+ days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.definition, "service member", "US Armed Forces member under Title 10", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.definition, "service member", "Oregon National Guard member under Title 32", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 5⟩, [⟨.power, "service member", "terminate or suspend specified services", [], ["subsection (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a/A", some 6⟩, [], true⟩,
    ⟨⟨x21, "2/a/B", some 7⟩, [], true⟩,
    ⟨⟨x21, "2/a/C", some 8⟩, [], true⟩,
    ⟨⟨x21, "2/a/D", some 9⟩, [], true⟩,
    ⟨⟨x21, "2/a/E", some 10⟩, [], true⟩,
    ⟨⟨x21, "2/b", some 11⟩, [⟨.duty, "service member", "provide proof of active service orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b/A", some 12⟩, [], true⟩,
    ⟨⟨x21, "2/b/B", some 13⟩, [], true⟩,
    ⟨⟨x21, "3", some 14⟩, [⟨.effect, "service termination or suspension", "effective on day written notice given", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/a", some 16⟩, [⟨.power, "service member", "reinstate services on original terms", [], [], "within 90 days after service", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 17⟩, [⟨.duty, "service provider", "resume or provide substantially similar services", [], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 18⟩, [], true⟩,
    ⟨⟨x21, "5/a", some 19⟩, [⟨.exemption, "service member", "exempt from penalty, fee or cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/b", some 20⟩, [⟨.exemption, "service member", "not liable for payment after termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 21⟩, [⟨.power, "service member", "terminate commercial mobile radio services contract", [], [], "", "", "in accordance with 50 USC 535a", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s399_245 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.definition, "qualified applicant", "Oregon resident meeting listed National Guard criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x22, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x22, "2", some 6⟩, [⟨.definition, "qualified institution of higher education", "nonprofit accredited institution in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 7⟩, [⟨.definition, "scholarship", "scholarship equal in value to $800", [], [], "", "$800; max 100 annually", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s399_255 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Oregon Military Department", "contract with commission to disburse scholarships", ["funds available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.permission, "Oregon Military Department", "renew scholarship up to four undergraduate years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "scholarship recipient", "attend institution upon which application based", [], ["commission authorizes different institution"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.prohibition, "Oregon Military Department", "award scholarship for theology or divinity degree", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s399_265 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.permission, "Oregon Military Department", "award scholarship before service requirement completed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant failing service requirement", "repay scholarship amount plus interest to commission", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_275 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.definition, "eligible post-secondary institution", "meaning given term in ORS 348.180", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.definition, "surviving family member", "spouse or dependent of member killed active", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 3⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 4⟩, [⟨.power, "Oregon Military Department", "contract to disburse tuition waiver amounts", ["funds available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 5⟩, [⟨.duty, "Higher Education Coordinating Commission", "provide compilation of total waiver amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 6⟩, [⟨.duty, "Oregon Military Department", "regularly provide eligible names to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 7⟩, [⟨.right, "National Guard or family member", "receive tuition waiver up to 100 percent", [], [], "", "up to 100 percent", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/a", some 9⟩, [⟨.right, "Oregon National Guard member", "receive tuition waiver", ["satisfactory performance and progress"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/b", some 10⟩, [⟨.right, "surviving family member", "receive tuition waiver", ["pursues course satisfying usual requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/c", some 11⟩, [⟨.duty, "member or family member", "pay balance of tuition charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 12⟩, [⟨.duty, "Oregon Military Department", "give priority to prior waiver recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 13⟩, [⟨.duty, "Oregon Military Department", "apply qualifications and limitations to program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s399_280 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.prohibition, "guard member or surviving family", "receive tuition waiver", ["has a baccalaureate degree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.right, "guard member or surviving family", "obtain only one undergraduate degree", [], [], "", "one degree", "", [], ""⟩,
        ⟨.duty, "Oregon Military Department", "approve only degree-required courses", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "guard member or surviving family", "receive tuition waiver for noncredit course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "guard member or surviving family", "pay all withdrawal costs", ["voluntarily withdraws from waiver course"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.duty, "guard member with no service", "complete training before waiver eligibility", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Adjutant General", "waive training requirement for tuition waiver", ["in interests of Guard"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.duty, "guard member receiving waiver", "agree in writing to 4-year service", [], [], "", "4 years", "", [], ""⟩,
        ⟨.permission, "Oregon Military Department", "seek reimbursement if member leaves early", [], [], "during 4-year period", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 5⟩, [⟨.power, "Oregon Military Department", "establish program limitations and controls", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s399_295 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "state-sponsored life insurance program", "group life insurance program under 37 USC 707", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.duty, "Adjutant General", "allow efforts making insurance program available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.duty, "Adjutant General", "provide opportunities to purchase insurance products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 4⟩, [⟨.duty, "Adjutant General", "allow insurance representatives to brief members", [], [], "active and inactive duty training", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s399_300 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.power, "Adjutant General", "pay bonus to reenlisting Guard member", [], [], "", "at least 3 years", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.power, "Adjutant General", "pay bonus to Guard member meeting conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [⟨.procedure, "Adjutant General", "pay bonus as lump sum or installments", [], [], "not exceeding term of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 4⟩, [], true⟩,
    ⟨⟨x28, "3/a", some 5⟩, [⟨.duty, "eligible member", "agree in writing on bonus amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/b", some 6⟩, [⟨.duty, "eligible member", "agree in writing on payment schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/c", some 7⟩, [⟨.duty, "eligible member", "agree in writing on service period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/d", some 8⟩, [⟨.duty, "eligible member", "agree in writing on service type/condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/e", some 9⟩, [⟨.duty, "eligible member", "agree in writing on other Adjutant conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 10⟩, [⟨.effect, "active service period", "credited toward agreed service period", ["called into active Guard service"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 11⟩, [⟨.duty, "bonus recipient", "repay bonus amounts paid", ["fails service period or conditions"], ["subsection (6) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6/a", some 13⟩, [⟨.power, "Adjutant General", "waive repayment of bonus amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6/b", some 14⟩, [⟨.exemption, "member", "not liable to repay bonus", ["discharged as only surviving child", "parent/sibling died, captured, disabled", "misconduct or unauthorized absence not cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6/b/A/i", some 16⟩, [], true⟩,
    ⟨⟨x28, "6/b/A/ii", some 17⟩, [], true⟩,
    ⟨⟨x28, "6/b/B", some 18⟩, [], true⟩,
    ⟨⟨x28, "6/c", some 19⟩, [⟨.exemption, "member or member's estate", "not liable to repay bonus paid", ["dies or discharged combat-disabled", "not result of misconduct"], [], "", "", "", [], ""⟩,
        ⟨.right, "member or member's estate", "entitled to unpaid bonus amounts", ["dies or discharged combat-disabled", "not result of misconduct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6/c/A", some 20⟩, [], true⟩,
    ⟨⟨x28, "6/c/B", some 21⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s399_405 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "Governor", "appoint and promote commissioned officers", [], [], "", "", "upon Adjutant General recommendation", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_410 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "chapter provisions for commissioned officers", "apply to warrant officers", [], ["discharging AWOL warrant officers"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_415 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.prohibition, "unqualified person", "be appointed or promoted commissioned officer", [], ["passed prescribed physical, moral, professional exam"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.prohibition, "unsworn person", "be recognized as commissioned officer", [], ["taken and subscribed prescribed oath"], "", "", "", [], ""⟩,
        ⟨.procedure, "prospective officer", "take oath before authorized officer or notary", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s399_420 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.permission, "organized militia", "assign, transfer, or detail commissioned officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "commissioned officer", "reside within reasonable commuting distance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Adjutant General", "determine reasonable commuting distance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s399_425 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.right, "commissioned officer", "tender resignation in writing at any time", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "written resignation", "takes effect when accepted and announced", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "commissioned officer", "obtain conditional release from commander", ["desiring enlistment in other service"], [], "", "", "", [], ""⟩,
        ⟨.effect, "released officer", "considered resigned upon evidence of appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.prohibition, "officer under arrest or suspension", "resign commission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s399_430 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.effect, "officer AWOL for 60 days", "considered to have resigned", [], [], "", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.effect, "officer AWOL from annual training", "considered to have resigned", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s399_435 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "efficiency examining board", "investigate and determine commissioned officer fitness", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "efficiency examining board", "be senior in rank to officer", [], ["unavoidable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "medical examining board", "investigate and determine officer physical fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.power, "Governor", "appoint efficiency and medical examining boards", [], ["federal recognition fitness boards"], "", "", "upon Adjutant General recommendation", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s399_440 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "efficiency and medical examining boards", "exercise powers of courts of inquiry/martial", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "efficiency and medical examining boards", "follow prescribed practice and procedure", [], [], "", "", "", [], ""⟩,
        ⟨.right, "ordered officer", "appear with counsel, cross-examine, call witnesses", [], [], "", "", "", [], ""⟩,
        ⟨.right, "ordered officer", "full access to records and furnished copies", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to appear", "sufficient ground for finding of discharge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "relieve officer and issue discharge", ["board findings unfavorable and approved"], [], "", "", "", [], ""⟩,
        ⟨.permission, "Governor", "transfer officer to retired reserve", ["discharge solely from physical inability", "eligible"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_445 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "officers of organized militia", "give bonds and security required by Adjutant", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Adjutant General", "contract with surety company bonding all officers", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "state", "charge bond premiums to militia appropriations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_450 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.duty, "officer receiving public property", "remain accountable until returned or disposed of", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "officer accountability", "unaffected by resignation, discharge, or death", [], ["accounts examined and found correct"], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "relieve officers of accountability upon good cause", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_456 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.right, "appointed officer or warrant officer", "receive $170 uniform allowance", [], [], "", "$170", "circumstances in subsection (2)", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.effect, "Army commissioning program graduate", "eligible for uniform allowance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [⟨.effect, "direct appointment Guard officer/warrant officer", "eligible for uniform allowance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/c", some 4⟩, [⟨.effect, "Air Guard direct appointee officer", "eligible for uniform allowance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/d", some 5⟩, [⟨.effect, "Air Force commissioning program graduate", "eligible for uniform allowance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/e", some 6⟩, [⟨.effect, "Army Guard officer from other reserves", "eligible for uniform allowance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/f", some 7⟩, [⟨.effect, "Air Guard officer from other reserves", "eligible for uniform allowance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 8⟩, [⟨.procedure, "military department", "pay allowance upon satisfactory evidence to Adjutant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s399_460 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.permission, "officers and warrant officers", "organize Oregon National Guard Association", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon National Guard Association", "adopt and amend bylaws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_505 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.procedure, "organized militia", "enlistment and service terms prescribed by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.power, "Governor", "extend enlistment periods during declared emergencies", [], [], "not to exceed six months", "", "Oregon Civil Defense Force", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.duty, "Governor", "extend corresponding militia enlistments for same period", ["federal reserve enlistments extended"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s399_510 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.duty, "enlisted recruit", "sign contract and subscribe oath or affirmation", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "enlisted recruit", "take oath before commissioned or warrant officer", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "perjurer", "punished as provided by law", ["false oath in enlistment contract"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_515 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.duty, "organized militia", "explain military laws and code to recruits", [], [], "within 30 days of enlistment/order", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [⟨.duty, "organized militia", "explain military laws and code to units", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 3⟩, [⟨.duty, "organized militia", "make texts of military laws available", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s399_520 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.power, "appointing officer", "appoint noncommissioned officers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "military department", "terminate appointment of noncommissioned officer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_525 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.permission, "organized militia", "discharge enlisted person prior to term expiration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.right, "discharged enlisted person", "receive written discharge", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s399_530 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.permission, "organized militia", "discharge AWOL enlisted person believing non-return", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s399_990 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.penalty, "violator of ORS 399.125", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s399_015, c_s399_025, c_s399_035, c_s399_045, c_s399_055, c_s399_065, c_s399_075, c_s399_085, c_s399_105, c_s399_115, c_s399_125, c_s399_135, c_s399_145, c_s399_150, c_s399_155, c_s399_205, c_s399_210, c_s399_215, c_s399_225, c_s399_238, c_s399_240, c_s399_242, c_s399_245, c_s399_255, c_s399_265, c_s399_275, c_s399_280, c_s399_295, c_s399_300, c_s399_405, c_s399_410, c_s399_415, c_s399_420, c_s399_425, c_s399_430, c_s399_435, c_s399_440, c_s399_445, c_s399_450, c_s399_456, c_s399_460, c_s399_505, c_s399_510, c_s399_515, c_s399_520, c_s399_525, c_s399_530, c_s399_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s399_015, c_s399_025, c_s399_035, c_s399_045, c_s399_055, c_s399_065, c_s399_075, c_s399_085, c_s399_105, c_s399_115, c_s399_125, c_s399_135, c_s399_145, c_s399_150, c_s399_155, c_s399_205, c_s399_210, c_s399_215, c_s399_225, c_s399_238, c_s399_240, c_s399_242, c_s399_245, c_s399_255, c_s399_265, c_s399_275, c_s399_280, c_s399_295, c_s399_300, c_s399_405, c_s399_410, c_s399_415, c_s399_420, c_s399_425, c_s399_430, c_s399_435, c_s399_440, c_s399_445, c_s399_450, c_s399_456, c_s399_460, c_s399_505, c_s399_510, c_s399_515, c_s399_520, c_s399_525, c_s399_530, c_s399_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T399.N0
