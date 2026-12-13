import UsLaw.Kernel.Norm
import States.OR.Code.T273.S0

namespace States.OR.Rules.Code.T273.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T273.«s273.805»
noncomputable abbrev x1 : Sec := States.OR.Code.T273.«s273.815»
noncomputable abbrev x2 : Sec := States.OR.Code.T273.«s273.820»
noncomputable abbrev x3 : Sec := States.OR.Code.T273.«s273.825»
noncomputable abbrev x4 : Sec := States.OR.Code.T273.«s273.830»
noncomputable abbrev x5 : Sec := States.OR.Code.T273.«s273.835»
noncomputable abbrev x6 : Sec := States.OR.Code.T273.«s273.840»
noncomputable abbrev x7 : Sec := States.OR.Code.T273.«s273.850»
noncomputable abbrev x8 : Sec := States.OR.Code.T273.«s273.855»
noncomputable abbrev x9 : Sec := States.OR.Code.T273.«s273.860»
noncomputable abbrev x10 : Sec := States.OR.Code.T273.«s273.865»
noncomputable abbrev x11 : Sec := States.OR.Code.T273.«s273.870»
noncomputable abbrev x12 : Sec := States.OR.Code.T273.«s273.875»
noncomputable abbrev x13 : Sec := States.OR.Code.T273.«s273.880»
noncomputable abbrev x14 : Sec := States.OR.Code.T273.«s273.885»
noncomputable abbrev x15 : Sec := States.OR.Code.T273.«s273.890»
noncomputable abbrev x16 : Sec := States.OR.Code.T273.«s273.900»
noncomputable abbrev x17 : Sec := States.OR.Code.T273.«s273.902»
noncomputable abbrev x18 : Sec := States.OR.Code.T273.«s273.903»
noncomputable abbrev x19 : Sec := States.OR.Code.T273.«s273.905»
noncomputable abbrev x20 : Sec := States.OR.Code.T273.«s273.910»
noncomputable abbrev x21 : Sec := States.OR.Code.T273.«s273.915»
noncomputable abbrev x22 : Sec := States.OR.Code.T273.«s273.920»
noncomputable abbrev x23 : Sec := States.OR.Code.T273.«s273.990»
noncomputable abbrev x24 : Sec := States.OR.Code.T273.«s273.992»
noncomputable abbrev x25 : Sec := States.OR.Code.T273.«s273.994»

noncomputable def c_s273_805 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "common school grazing lands", "department-controlled state lands suitable for animal grazing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.purpose, "Legislature", "not limit department's existing land management authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s273_815 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.power, "Department of State Lands", "protect grazing lands from fire and pests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.power, "Department of State Lands", "lease common school grazing lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.power, "Department of State Lands", "loan Common School Fund moneys to lessees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.power, "Department of State Lands", "reseed or reforest grazing lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.power, "Department of State Lands", "require performance bonds or undertakings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 6⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 7⟩, [⟨.effect, "grazing lease term", "initial 20 years with 20-year renewal", [], ["lessee in default", "failed plan compliance"], "", "20 years", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 8⟩, [], true⟩,
    ⟨⟨x1, "2/b/A", some 9⟩, [⟨.duty, "Department of State Lands", "give lease preference to current lessees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/B", some 10⟩, [⟨.duty, "Department of State Lands", "give lease preference to livestock-business landowners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 11⟩, [], true⟩,
    ⟨⟨x1, "2/c/A", some 12⟩, [⟨.power, "Department of State Lands", "terminate lease upon material default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c/B", some 13⟩, [⟨.power, "Department of State Lands", "terminate lease for failure to comply plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 14⟩, [⟨.prohibition, "Department of State Lands", "terminate lease without lessee consent", [], ["paragraph (c) applies"], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Lands", "pay compensation for damages if terminated", ["consent cannot be obtained"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s273_820 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Department of State Lands", "exchange common school grazing lands", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of State Lands", "exchange land before title validated by AG", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lands received in exchange", "have same status as exchanged lands", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_825 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.permission, "lessee of common grazing land", "purchase land under subsection (2)", ["classified for sale", "qualified individual resident adjacent fee owner"], [], "", "", "", [], ""⟩,
        ⟨.definition, "adjacent", "boundaries common or intersecting at common point", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "applicant", "apply to purchase under department rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Lands", "determine applicant qualification under subsection (1)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Lands", "appraise land", ["applicant qualifies"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Lands", "fix price for land", ["applicant qualifies"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "sale of land", "ORS 270.020 273.225-273.241 and 273.275 exempt", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "pay at least 10% purchase price", [], [], "at time of purchase", ">=10%", "", [], ""⟩,
        ⟨.duty, "applicant", "pay remainder in up to 10 installments", [], [], "within 10 years", "10 installments", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "department", "promptly notify lessee by mail", ["other person applies"], [], "", "", "", [], ""⟩,
        ⟨.permission, "lessee", "make written application to purchase", [], [], "<=90 days after notice mailed", "", "", [], ""⟩,
        ⟨.duty, "department", "proceed under subsection (2)", ["lessee qualifies under subsection (1)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "sell land under other applicable law", ["lessee not qualified or timely"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s273_830 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "Elliott State Research Forest", "state forest formerly Elliott State Forest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "State Land Board", "manage, control and protect research forest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.power, "Department of State Lands", "adopt rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.power, "Department of State Lands", "adopt policies and plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 5⟩, [⟨.power, "Department of State Lands", "enter into intergovernmental agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d", some 6⟩, [⟨.power, "Department of State Lands", "convene advisory committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.power, "Director of Department of State Lands", "procure goods and services for forest", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "director procurement authority", "not subject to Public Contracting Code", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s273_835 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "Elliott State Research Forest", "lands determined by State Land Board resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "State Land Board", "sell lands in forest", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Land Board", "approve expansion or exchange furthering purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 3⟩, [⟨.effect, "forest lands exchange", "allowed only if consolidating forest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 4⟩, [⟨.effect, "forest lands exchange", "allowed only for approximately equal value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.duty, "board", "notify and allow consultation by county", ["county-owned or ORS 530.010-530.040 lands"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "provide county adequate compensation for exchange", ["county-owned or ORS 530.010-530.040 lands"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [⟨.duty, "board", "consummate expansion or exchange by conveyance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 7⟩, [], true⟩,
    ⟨⟨x5, "6/a", some 8⟩, [⟨.duty, "board", "establish forest lands by resolution", [], [], "after expansion or exchange", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/b", some 9⟩, [⟨.effect, "acquired lands", "become part of forest on resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s273_840 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.establishment, "Elliott State Research Forest Account", "State Treasury account outside General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "account interest", "credited to account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.definition, "account", "consists of all deposited moneys", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "invest moneys under ORS 293.701-293.857", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of State Lands", "continuously appropriated moneys for forest provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "Department of State Lands", "deposit forest-generated moneys into account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.power, "Department of State Lands", "receive gifts and donations for forest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.power, "Department of State Lands", "apply for, accept, and utilize grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.duty, "Department of State Lands", "deposit gifts and grants into account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Lands", "expend received moneys only for specified purposes", [], ["no purpose specified"], "", "", "", [], ""⟩,
        ⟨.permission, "Department of State Lands", "use unspecified moneys for forest enhancement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.duty, "Department of State Lands", "keep record of account deposits and withdrawals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s273_850 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "State of Oregon", "quitclaim rights in designated lands to county", [], [], "", "", "Clatsop County Astoria boundaries", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "subsection (1)", "applies to pre-1963 fill possessed under color", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.exemption, "submerged or submersible land", "ORS 273.850 to 273.890 inapplicable", ["remained submerged on May 28 1963"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.effect, "designated lands", "not under State Land Board jurisdiction", [], [], "on or after January 1 1970", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s273_855 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "ORS 273.850 (1) and (2)", "apply only when county delivers quitclaim deed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.purpose, "executed deed", "evidences quitclaim and confers no rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.prohibition, "Board of County Commissioners of Clatsop County", "execute deed before appeal time expires", [], ["ORS 273.870 (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 7⟩, [⟨.duty, "applicant", "pay county treasurer $10 per acre", [], [], "before deed executed", "$10 per acre", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 10⟩, [⟨.duty, "county treasurer", "remit received moneys to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit moneys in Common School Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 3, some 4, some 7, some 10]⟩

noncomputable def c_s273_860 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "applicant", "pay $25 filing fee", [], [], "at application filing", "$25", "", [], ""⟩,
        ⟨.appropriation, "county treasurer", "make fees available for board expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county board", "require additional fee exceeding $25", ["investigation necessary", "prior to deed execution"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_865 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.procedure, "applicant", "apply for deed under ORS 273.855 (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "applicant", "include legal description and fill time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "applicant", "include names and addresses of occupants or claimants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.duty, "applicant", "include evidence of paid ad valorem taxes", [], ["governmental entity"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.duty, "applicant", "include evidence of adverse-possession-level title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 5⟩, [⟨.power, "Board of County Commissioners of Clatsop County", "investigate correctness of application facts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 6⟩, [⟨.prohibition, "Board of County Commissioners of Clatsop County", "accept applications after December 31 1971", [], [], "after December 31 1971", "", "", [], ""⟩,
        ⟨.effect, "proceedings on timely applications", "unaffected by application cutoff deadline", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s273_870 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Board of County Commissioners of Clatsop County", "publish public notice of application weekly four weeks", [], [], "prior to consideration", "", "", [], ""⟩,
        ⟨.duty, "Board of County Commissioners of Clatsop County", "send written notice to Department of State Lands", [], [], "<=5 days after first publication", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Board of County Commissioners of Clatsop County", "execute and deliver deed to applicant", ["no timely protest", "application conforms"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "Board of County Commissioners of Clatsop County", "hold hearing on protest before findings", ["protest received within time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.duty, "Board of County Commissioners of Clatsop County", "hold hearing on multiple applications", ["two or more applications for same lands"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s273_875 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "Board of County Commissioners of Clatsop County", "serve written findings on applicant", [], [], "<=10 days after rendered", "", "", [], ""⟩,
        ⟨.right, "applicant", "request rehearing on insufficient evidence", [], [], "<=30 days after findings receipt", "", "", [], ""⟩,
        ⟨.duty, "county board", "give notice under ORS 273.870", ["rehearing granted"], [], "", "", "", [], ""⟩,
        ⟨.effect, "county board findings", "final subject only to judicial review", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_880 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "circuit court for county", "exercise judicial review over board actions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "file review petition", [], [], "<=60 days after board findings final", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "serve petition copies on board and parties", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county board", "no responsive pleading required", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "permit other interested persons to intervene", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "county board", "transmit proceeding record to court", [], [], "<=30 days after petition service", "", "", [], ""⟩,
        ⟨.power, "court", "tax additional costs for refusing record limitation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "require or permit record corrections or additions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.power, "court", "order additional evidence taken before county board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county board", "modify findings and decision on additional evidence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county board", "file additional evidence and modifications with court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.procedure, "court", "conduct nonjury review confined to record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "hear oral argument and receive briefs on request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.power, "court", "affirm, reverse, set aside, or remand decision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "enter judgment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "make special findings of fact and conclusions", ["decision reversed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.right, "party", "appeal circuit court judgment to Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s273_885 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "State of Oregon", "question title of possessing person before 1973", [], [], "before January 1 1973", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "question title during pending application or review", ["application pending or judicial review available"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_890 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "ORS 273.850 to 273.890", "does not affect private proprietary controversies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.prohibition, "State of Oregon", "refund or cancel taxes on ownership ground", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s273_900 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "State of Oregon", "confirms title to certain tide lands", ["purchased in good faith", "<=320 acres"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_902 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "State of Oregon", "grants and confirms title to settled swamp lands", ["patent or final proof obtained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "Department of State Lands", "execute quitclaim deed without charge", ["application with federal patent or final proof"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s273_903 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.prohibition, "Department of State Lands", "question title to certain swamp lands", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of State Lands", "sell unsurveyed swamp lands or perfected entries", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "swamp lands", "lands classified as swamp under ORS 273.251", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_905 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "State of Oregon", "confirms pre-1891 state land deeds", ["paid to commissioners", "not procured fraudulently"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_910 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "State of Oregon", "deems after-acquired title vested in good-faith purchasers", ["state deeds issued prior to May 21 1917"], [], "", "", "", [], ""⟩,
        ⟨.right, "State of Oregon", "proceed at any time to set aside fraudulent deed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "does not prejudice adverse claimants to public land", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_915 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "State of Oregon", "releases pre-1947 right of way claims", [], [], "", "", "deeds executed before July 5 1947", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_920 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "State of Oregon", "validates mineral leases executed before August 9 1961", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_990 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.penalty, "violator of ORS 273.231", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s273_992 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.penalty, "violator of listed sections", "civil penalty up to $1,000 daily", [], [], "", "max $1,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.procedure, "Director of Department", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.other, "ORS 273.992", "additional to other penalties or sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.appropriation, "Common School Fund", "receive recovered civil penalties for department expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s273_994 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "Director of Department", "adopt civil penalty schedule by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.duty, "director", "consider violator's corrective action history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.duty, "director", "consider prior violations of land authorizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.duty, "director", "consider threat to public health or fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 5⟩, [⟨.duty, "director", "consider other relevant and consistent factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 6⟩, [⟨.power, "director", "remit or mitigate penalty under proper terms", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "consider violator's economic condition on request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s273_805, c_s273_815, c_s273_820, c_s273_825, c_s273_830, c_s273_835, c_s273_840, c_s273_850, c_s273_855, c_s273_860, c_s273_865, c_s273_870, c_s273_875, c_s273_880, c_s273_885, c_s273_890, c_s273_900, c_s273_902, c_s273_903, c_s273_905, c_s273_910, c_s273_915, c_s273_920, c_s273_990, c_s273_992, c_s273_994]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s273_805, c_s273_815, c_s273_820, c_s273_825, c_s273_830, c_s273_835, c_s273_840, c_s273_850, c_s273_855, c_s273_860, c_s273_865, c_s273_870, c_s273_875, c_s273_880, c_s273_885, c_s273_890, c_s273_900, c_s273_902, c_s273_903, c_s273_905, c_s273_910, c_s273_915, c_s273_920, c_s273_990, c_s273_992, c_s273_994].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T273.N1
