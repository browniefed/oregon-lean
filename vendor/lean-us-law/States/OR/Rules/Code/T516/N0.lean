import UsLaw.Kernel.Norm
import States.OR.Code.T516.S0

namespace States.OR.Rules.Code.T516.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T516.«s516.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T516.«s516.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T516.«s516.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T516.«s516.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T516.«s516.061»
noncomputable abbrev x5 : Sec := States.OR.Code.T516.«s516.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T516.«s516.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T516.«s516.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T516.«s516.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T516.«s516.120»
noncomputable abbrev x10 : Sec := States.OR.Code.T516.«s516.130»
noncomputable abbrev x11 : Sec := States.OR.Code.T516.«s516.133»
noncomputable abbrev x12 : Sec := States.OR.Code.T516.«s516.135»

noncomputable def c_s516_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Board", "governing board of the department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Department", "State Department of Geology and Mineral Industries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Mine", "mineral-bearing properties underground, quarry, pit, well, spring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Mineral", "metallic and nonmetallic mineral products and mineral waters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Mineral industries", "enterprises developing and exploiting natural earth substances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Geologic hazard", "geologic condition potentially dangerous to life and property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Geology", "study of the earth, rocks, ores and minerals", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s516_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.establishment, "State of Oregon", "State Department of Geology and Mineral Industries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s516_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "conduct studies and surveys of geological and mineral resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "conduct continuing geological survey of Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "initiate studies and programs mitigating geologic hazards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.permission, "State Department of Geology and Mineral Industries", "conduct statewide hazard assessment and monitoring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.permission, "State Department of Geology and Mineral Industries", "conduct studies of paleoseismicity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 5⟩, [⟨.permission, "State Department of Geology and Mineral Industries", "operate state seismic network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/d", some 6⟩, [⟨.permission, "State Department of Geology and Mineral Industries", "operate state geodetic network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 7⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "study kindred scientific and economic geology questions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 8⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "cooperate with federal and other agencies", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Department of Geology and Mineral Industries", "expend funds exceeding amount appropriated", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "joint undertaking results", "made available without restrictions to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 9⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "serve as information and advisory bureau on hazards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a", some 10⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "maintain library, public education program, and database", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 11⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "maintain seismic risk website for public schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/c", some 12⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "provide review of functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/d", some 13⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "provide expert advice to government agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/e", some 14⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "operate post-hazard investigation clearinghouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/f", some 15⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "provide technical assistance to local governments on mining", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 16⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "serve as mineral information bureau and catalog deposits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 17⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "collect library of literature describing Oregon geology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 18⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "make qualitative examinations of rocks and mineral samples", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 19⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "study minerals, ores, new uses, and improved processes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 20⟩, [⟨.duty, "State Department of Geology and Mineral Industries", "establish repository for drill cores and samples", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s516_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Department of Geology", "make ore and mineral determinations", [], [], "", "", "State of Oregon", [], ""⟩,
        ⟨.duty, "Department of Geology", "mail determination results to sender", [], [], "as soon as practicable", "", "", [], ""⟩,
        ⟨.duty, "Department of Geology", "perform determination at public request", [], [], "", "", "reasonable charge", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Department of Geology", "perform geological surveys for state agencies", [], [], "", "", "at reasonable charges; if funding allows", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "Department of Geology", "collect and exhibit specimens, samples, models", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "Department of Geology", "contract with federal government for assay services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.power, "Department of Geology", "establish, equip, and operate geochemical laboratory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/a", some 5⟩, [⟨.power, "geochemical laboratory", "make determinations for state agencies", [], [], "", "", "at actual cost", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 6⟩, [⟨.power, "geochemical laboratory", "make other geochemical determinations", [], [], "", "", "reasonable charge over actual cost", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 7⟩, [⟨.power, "Department of Geology", "contract with persons or governments for surveys", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s516_061 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Department of Geology", "impose electronic permitting surcharge", [], [], "", "10.7 percent", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.power, "Department of Geology", "reduce surcharge percentage rate", [], [], "", "", "Electronic Permitting System Subaccount", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.duty, "Department of Geology", "issue order setting reduced rate", [], [], "on or before January 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [⟨.duty, "Department of Geology", "notify active account holders of reduced rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 5⟩, [⟨.effect, "reduced rate", "expires at end of biennium", [], ["extended by subsequent order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.duty, "Department of Geology", "deposit surcharge into associated fee account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Geology", "transfer surcharge moneys into Electronic Permitting Subaccount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s516_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.establishment, "General Fund", "Geology and Mineral Industries Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Geology", "pay received moneys to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit department moneys in General Fund account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Geology", "moneys continuously appropriated for lawful functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.establishment, "Geology Account", "Federal Locatable Mineral Royalties Subaccount", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "credit federal mineral royalties to subaccount", [], ["subsection (1)"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Geology", "subaccount moneys continuously appropriated for investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "State Treasurer", "invest moneys in Federal Royalties Subaccount", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "credit interest and earnings to subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.establishment, "Geology Account", "Mined Land Reclamation Program Subaccount", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Geology", "credit ORS 517.800 fees to subaccount", [], ["subsection (1)"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Geology", "subaccount moneys continuously appropriated for ORS 517.702-517.951", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.establishment, "Geology Account", "Electronic Permitting System Subaccount", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Geology", "credit ORS 516.061 moneys to subaccount", [], ["subsection (1)"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Geology", "subaccount moneys continuously appropriated for permitting system", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s516_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "governing board", "administer Department of Geology", [], [], "", "5 members", "", [], ""⟩,
        ⟨.power, "Governor", "appoint governing board members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.effect, "board member", "term is four years; serves at pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor before term expires", [], [], "", "", "", [], ""⟩,
        ⟨.right, "board member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint member for unexpired term vacancy", ["vacancy occurs"], [], "", "", "", [], ""⟩,
        ⟨.effect, "board member term", "continues until successor appointed and confirmed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.effect, "board appointments", "subject to Senate approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "board", "hold meetings four times each year", [], [], "", "4 times yearly", "", [], ""⟩,
        ⟨.power, "chairperson or majority", "call special meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [⟨.right, "board member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 6⟩, [⟨.effect, "majority of board", "constitutes quorum for transaction of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 7⟩, [⟨.duty, "board members", "be citizens representing all geographic regions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s516_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "governing board", "direct and review performance of State Geologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "governing board", "carry out policies of specified chapters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "governing board", "establish policies and approve plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.power, "governing board", "accept federal funds for statutory purposes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board", "enter into necessary contracts and agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.duty, "governing board", "review and approve department budget requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/f", some 6⟩, [⟨.power, "governing board", "adopt rules establishing contract criteria and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 7⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 8⟩, [⟨.power, "governing board", "adopt rules for administration of laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 9⟩, [⟨.power, "governing board", "receive and manage gifts, devises and legacies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s516_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Department of Geology", "prepare, print and publish reports and maps", [], [], "", "", "", [], ""⟩,
        ⟨.right, "public", "receive publications for distribution", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Geology", "charge to cover publication and distribution costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.prohibition, "anyone", "disclose economic report contents prior to publication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.duty, "Department of Geology", "convey investigation results to owner before publication", [], ["paragraph (a)"], "", "", "", [], ""⟩,
        ⟨.right, "public", "inspect investigation results prior to publication", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def c_s516_120 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.establishment, "Department of Geology", "position of State Geologist", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board", "appoint State Geologist in consultation with Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "State Geologist", "be qualified technical specialist with broad experience", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s516_130 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "State Geologist", "be covered by bond under ORS 291.011", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "State Geologist", "employ qualified persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "State Geologist", "report to governing board concerning administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "State Geologist", "promptly complete notes, charts, maps for publication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.duty, "State Geologist", "supervise work of department and perform duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s516_133 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.prohibition, "department staff member", "hold pecuniary interest in regulated industry", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department staff member", "accept compensation from regulated industry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.prohibition, "department staff member", "hold pecuniary interest in mineral operation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department staff member", "accept compensation from mineral operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.prohibition, "department staff member", "act as agent or broker for mineral interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.prohibition, "department staff member", "accept commission for mining or geology service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [⟨.prohibition, "department staff member", "investigate or report individual property for evaluation", [], ["ORS 516.100"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 6⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 7⟩, [⟨.definition, "direct pecuniary interest", "controlled mining claim, stock, royalty, partnership interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 8⟩, [⟨.definition, "direct pecuniary interest", "does not include uncontrolled mutual or retirement fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 11⟩, [⟨.effect, "section provisions", "in addition to ORS chapter 244", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 11]⟩

noncomputable def c_s516_135 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Department of Geology", "act consistent with ground water goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Department of Geology", "provide ground water quality information to repository", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s516_010, c_s516_020, c_s516_030, c_s516_035, c_s516_061, c_s516_070, c_s516_080, c_s516_090, c_s516_100, c_s516_120, c_s516_130, c_s516_133, c_s516_135]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s516_010, c_s516_020, c_s516_030, c_s516_035, c_s516_061, c_s516_070, c_s516_080, c_s516_090, c_s516_100, c_s516_120, c_s516_130, c_s516_133, c_s516_135].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T516.N0
