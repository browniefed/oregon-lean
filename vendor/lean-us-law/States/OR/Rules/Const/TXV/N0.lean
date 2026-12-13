import UsLaw.Kernel.Norm
import States.OR.Const.TXV.S0

namespace States.OR.Rules.Const.TXV.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXV.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXV.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TXV.«s2»
noncomputable abbrev x3 : Sec := States.OR.Const.TXV.«s3»
noncomputable abbrev x4 : Sec := States.OR.Const.TXV.«s4»
noncomputable abbrev x5 : Sec := States.OR.Const.TXV.«s4a»
noncomputable abbrev x6 : Sec := States.OR.Const.TXV.«s4b»
noncomputable abbrev x7 : Sec := States.OR.Const.TXV.«s4c»
noncomputable abbrev x8 : Sec := States.OR.Const.TXV.«s4f»
noncomputable abbrev x9 : Sec := States.OR.Const.TXV.«s5»
noncomputable abbrev x10 : Sec := States.OR.Const.TXV.«s5a»
noncomputable abbrev x11 : Sec := States.OR.Const.TXV.«s6»
noncomputable abbrev x12 : Sec := States.OR.Const.TXV.«s7»
noncomputable abbrev x13 : Sec := States.OR.Const.TXV.«s8»
noncomputable abbrev x14 : Sec := States.OR.Const.TXV.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "officers", "hold office until successors qualify", [], ["legislators", "defeated incumbents"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "defeated incumbent", "hold office only until term ends", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointee filling vacancy", "serve only until election contest determined", ["election contest pending when term ends"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.other, "people of Oregon", "short title Oregon Property Protection Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.purpose, "people of Oregon", "declare presumption of innocence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.purpose, "people of Oregon", "declare conviction generally required for forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.purpose, "people of Oregon", "declare proportional value of forfeited property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.purpose, "people of Oregon", "declare forfeited proceeds used for treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.prohibition, "State and political subdivisions", "enter civil forfeiture judgment without conviction", [], ["as provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a", some 7⟩, [⟨.effect, "property", "subject to forfeiture as crime proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 8⟩, [⟨.effect, "property", "subject to forfeiture as instrumental", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 9⟩, [⟨.effect, "property", "subject to forfeiture as similar proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 10⟩, [⟨.effect, "property", "subject to forfeiture as similar instrumental", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 11⟩, [⟨.procedure, "forfeiting agency", "give written notice of similar crimes", [], [], "at time of seizure notice", "", "", [], ""⟩,
        ⟨.right, "claimant", "opportunity to challenge seizure and forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 12⟩, [⟨.permission, "court", "forfeit property without conviction of claimant", ["claimant consents or agency proves elements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/a", some 13⟩, [⟨.effect, "property", "forfeitable if claimant intended defeat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/b", some 14⟩, [⟨.effect, "property", "forfeitable if claimant knew criminal nature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/c", some 15⟩, [⟨.effect, "property", "forfeitable if claimant acquiesced", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "acquiesced in criminal conduct", "knew and failed to take action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 16⟩, [⟨.procedure, "forfeiting agency", "prove personal property forfeiture by preponderance", [], ["paragraph (b)"], "", "", "", [], ""⟩,
        ⟨.procedure, "forfeiting agency", "prove real property forfeiture clear convincing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b", some 18⟩, [⟨.duty, "claimant", "prove items not proceeds by preponderance", ["items found near controlled substances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 19⟩, [⟨.prohibition, "court", "enter excessive non-proportional forfeiture value", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "property", "any interest in anything of value", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person", "voluntarily give judgment of forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 20⟩, [⟨.exemption, "financial institution", "demonstrated interest not subject to forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 21⟩, [⟨.permission, "court", "allow forfeiture without criminal conviction", ["unclaimed property or contraband"], [], "", "", "", [], ""⟩,
        ⟨.definition, "contraband", "unlawfully produced obtained or possessed property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 22⟩, [⟨.exemption, "abused neglected abandoned animals", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 23⟩, [⟨.exemption, "temporary seizures or Governor remission", "not affected by this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 24⟩, [⟨.procedure, "forfeiting agency", "conduct sale in commercially reasonable manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12/a", some 25⟩, [⟨.appropriation, "forfeited property", "satisfy foreclosed liens and contracts first", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12/b", some 26⟩, [⟨.appropriation, "forfeited property", "pay actual reasonable forfeiture expenses second", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12/c", some 27⟩, [⟨.appropriation, "forfeited property", "apply to drug treatment third", [], ["unless otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 28⟩, [⟨.prohibition, "State or agency", "transfer forfeiture proceeding to federal government", [], ["court makes affirmative findings"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13/a", some 29⟩, [⟨.effect, "transfer justified", "activity is interstate and sufficiently complex", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13/b", some 30⟩, [⟨.effect, "transfer justified", "property forfeitable only under federal law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13/c", some 31⟩, [⟨.effect, "transfer justified", "state law pursuit unduly burdens agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14", some 32⟩, [⟨.penalty, "person acting under color of law", "civil penalty treble value diverted", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "judicial officer", "judicial immunity not impaired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15", some 33⟩, [⟨.duty, "forfeiting agencies", "report property seized or forfeited", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "asset forfeiture oversight committee", "generate annual report to public", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "asset forfeiture oversight committee", "make recommendations for fair proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16", some 34⟩, [⟨.effect, "unconstitutional provision", "severable from remaining parts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Legislative Assembly", "declare duration of office by law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "undeclared office", "held during pleasure of appointing authority", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "create office with tenure exceeding four years", [], [], "", "max 4 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "person elected or appointed", "take oaths before entering duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "any person", "lotteries and sale of lottery tickets", [], ["subsections (2), (3), (4), (8), (9)"], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "prevent lotteries by penal laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Legislative Assembly", "provide for charitable raffles, bingo, or lotto", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "charitable, fraternal or religious organization", "organization defined by law for charitable purposes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "regulations", "define eligible organizations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "regulations", "prescribe frequency, prize limits, odds statement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "vest regulatory authority in state agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.establishment, "State of Oregon", "State Lottery Commission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Lottery Commission", "establish and operate State Lottery", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "net lottery proceeds", "used for jobs, education, and environment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a", some 4⟩, [⟨.duty, "Governor", "appoint five members of Commission", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Senate", "confirm Commission members", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Commission members", "serve at pleasure of Governor", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Commissioners", "include law enforcement officer and CPA", [], [], "", "min 5 years law enforcement", "", [], ""⟩,
        ⟨.power, "State Lottery Commission", "promulgate rules for procedures and operations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "rules and statutes", "insure integrity, security, honesty, and fairness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 5⟩, [⟨.duty, "Governor", "appoint Director confirmed by Senate", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director", "serve at pleasure of Governor; manage Commission", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "appoint up to four Assistant Directors", [], [], "", "max 4 Assistant Directors", "", [], ""⟩,
        ⟨.duty, "one Assistant Director", "be responsible for security division", [], [], "", "min 5 years law enforcement", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/c", some 6⟩, [⟨.duty, "Director", "implement and operate State Lottery under rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Lottery", "operate authorized game procedures", [], ["parimutuel racing", "social games", "bingo", "lotto"], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Lottery", "dispense coins or currency from terminals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/d", some 7⟩, [⟨.establishment, "General Fund", "Oregon State Lottery Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon State Lottery Fund", "continuously appropriated for Commission and Lottery", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Lottery", "operate as self-supporting agency", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "make appropriations, loans, or transfers to Lottery", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Lottery", "pay prizes and expenses from revenues", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Lottery", "turn over net proceeds to fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "net proceeds of State Lottery", "deposit 18% into education stability fund", [], [], "effective July 1, 2003", "18 percent", "", [], ""⟩,
        ⟨.appropriation, "earnings on education stability fund", "finance public education in Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "invest education stability fund moneys", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "appropriate other moneys to education fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "appropriate amounts to pay lottery bonds", [], [], "before other lottery appropriations", "", "", [], ""⟩,
        ⟨.duty, "State Lottery", "return at least 84% revenues to public", [], [], "", "min 84 percent", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 8⟩, [⟨.prohibition, "State of Oregon", "education fund exceed 5% prior revenues", [], [], "", "max 5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 9⟩, [⟨.prohibition, "State of Oregon", "deposit additional proceeds into education fund", ["amount exceeds 5 percent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/b", some 10⟩, [⟨.duty, "State of Oregon", "deposit 15% net proceeds into matching fund", ["amount exceeds 5 percent"], [], "", "15 percent", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 11⟩, [], true⟩,
    ⟨⟨x4, "6/a", some 12⟩, [⟨.appropriation, "Legislative Assembly", "appropriate principal of education stability fund", ["three-fifths vote", "specified economic triggers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/A", some 13⟩, [], true⟩,
    ⟨⟨x4, "6/a/B", some 14⟩, [], true⟩,
    ⟨⟨x4, "6/a/C", some 15⟩, [], true⟩,
    ⟨⟨x4, "6/b", some 16⟩, [⟨.appropriation, "Legislative Assembly", "appropriate principal of education stability fund", ["three-fifths vote", "Governor declares emergency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 17⟩, [⟨.power, "Legislative Assembly", "prescribe procedures and identify forecast persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 18⟩, [⟨.appropriation, "Legislative Assembly", "deposit 15% net proceeds into parks fund", [], [], "effective July 1, 1999", "15 percent", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "distribute 50% to parks subaccount", [], [], "", "50 percent", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "distribute 50% to natural resources subaccount", [], [], "", "50 percent", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "limit expenditures from parks fund or subaccounts", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "appropriate other moneys to parks fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9", some 19⟩, [⟨.prohibition, "State of Oregon", "more than one State Lottery operation", [], [], "", "max 1", "", [], ""⟩], true⟩,
    ⟨⟨x4, "10", some 20⟩, [⟨.prohibition, "Legislative Assembly", "authorize casinos in Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "prohibit casinos from operation in Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s4a : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Legislative Assembly", "appropriate all parks subaccount moneys in biennium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x5, "2", some 5⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 6⟩, [⟨.appropriation, "parks subaccount moneys", "maintain and operate state parks and recreation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 7⟩, [⟨.appropriation, "parks subaccount moneys", "acquire real property for state parks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 8⟩, [⟨.appropriation, "parks subaccount moneys", "provide grants to regional or local governments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 9⟩, [⟨.duty, "Legislative Assembly", "appropriate at least 12% for local grants", [], [], "", "at least 12 percent", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "appropriate at least 25% for local grants", ["net proceeds increase over 50 percent"], [], "", "at least 25 percent", "", [], ""⟩,
        ⟨.procedure, "single state agency", "administer local and regional grants", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pay agency administrative costs from grant portion", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s4b : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Legislative Assembly", "appropriate natural resources subaccount moneys", [], [], "", "", "biennially for listed uses", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "protect and improve water quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "secure protection for native wildlife habitats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "restore and maintain native wildlife habitats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.purpose, "Legislative Assembly", "maintain diversity of plants and ecosystems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/e", some 5⟩, [⟨.purpose, "Legislative Assembly", "involve people in voluntary ecological actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/f", some 6⟩, [⟨.purpose, "Legislative Assembly", "remedy limiting conditions of habitats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 7⟩, [⟨.duty, "Legislative Assembly", "appropriate at least 65% to agency", [], [], "", ">= 65%", "", [], ""⟩,
        ⟨.duty, "state agency", "distribute moneys as grants to non-agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "appropriate at least 70% to agency", ["net proceeds increase > 50%"], [], "", ">= 70%", "", [], ""⟩,
        ⟨.duty, "state agency", "distribute 70% moneys as grants", ["net proceeds increase > 50%"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 8⟩, [⟨.purpose, "grant recipient", "acquire land or water interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 9⟩, [⟨.purpose, "grant recipient", "carry out fish and wildlife projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 10⟩, [⟨.purpose, "grant recipient", "carry out natural watershed restoration projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 11⟩, [⟨.purpose, "grant recipient", "carry out assessments and technical activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 12⟩, [⟨.duty, "Legislative Assembly", "appropriate remaining natural resources subaccount portion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 13⟩, [⟨.purpose, "state", "develop or update conservation plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 14⟩, [⟨.purpose, "state or local entities", "develop regional or local plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 15⟩, [⟨.purpose, "state", "develop plans regarding invasive species", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/d", some 16⟩, [⟨.purpose, "local programs", "support local watershed project delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/e", some 17⟩, [⟨.purpose, "state agency", "pay administration costs of subsection (2)", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state agency", "pay administration costs from grant moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/f", some 18⟩, [⟨.purpose, "state", "enforce wildlife and habitat laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s4c : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "Secretary of State", "regularly audit agencies receiving fund moneys", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Secretary of State", "audit costs paid from fund", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "pay audit costs from grant portions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Secretary of State", "submit audit in biennial legislative report", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiving agency", "submit biennial performance report to legislature", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4f : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.appropriation, "Legislative Assembly", "deposit 1.5% lottery proceeds into fund", [], [], "effective July 1, 2017", "1.5%", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "appropriate other moneys to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "veterans' services fund", "used only for veterans' services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.purpose, "veterans' services fund", "reintegration employment tuition housing health assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.purpose, "veterans' services fund", "benefits assistance for veterans or dependents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.purpose, "veterans' services fund", "funding services by veterans' service officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.definition, "veteran", "Oregon resident who served US Armed Forces", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.right, "married woman", "property not subject to husband's debts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "pass laws registering wife's separate property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5a : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.purpose, "Oregon and political subdivisions", "policy that marriage is man and woman", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "Legislative Assembly", "reduce county below 400 square miles", [], [], "", "< 400 sq mi", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "establish county below size or population", [], [], "", "< 400 sq mi; < 1200 pop", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "State officers or legislators", "receive fees or represent state claimants", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.right, "higher ed or school employee", "eligible to serve in Legislative Assembly", [], [], "", "", "", [], ""⟩,
        ⟨.right, "legislator", "serve as higher ed or school employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.right, "judge", "employed by National Guard or university", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Legislative Assembly", "provide elective office becomes vacant", ["elected to other office >90 days prior"], [], "", "", "", [], ""⟩,
        ⟨.effect, "elected person", "considered elected as of election date", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s2, c_s3, c_s4, c_s4a, c_s4b, c_s4c, c_s4f, c_s5, c_s5a, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s2, c_s3, c_s4, c_s4a, c_s4b, c_s4c, c_s4f, c_s5, c_s5a, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXV.N0
