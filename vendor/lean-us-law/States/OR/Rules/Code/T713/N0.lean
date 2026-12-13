import UsLaw.Kernel.Norm
import States.OR.Code.T713.S0

namespace States.OR.Rules.Code.T713.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T713.«s713.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T713.«s713.016»
noncomputable abbrev x2 : Sec := States.OR.Code.T713.«s713.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T713.«s713.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T713.«s713.035»
noncomputable abbrev x5 : Sec := States.OR.Code.T713.«s713.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T713.«s713.090»
noncomputable abbrev x7 : Sec := States.OR.Code.T713.«s713.130»
noncomputable abbrev x8 : Sec := States.OR.Code.T713.«s713.140»
noncomputable abbrev x9 : Sec := States.OR.Code.T713.«s713.150»
noncomputable abbrev x10 : Sec := States.OR.Code.T713.«s713.160»
noncomputable abbrev x11 : Sec := States.OR.Code.T713.«s713.170»
noncomputable abbrev x12 : Sec := States.OR.Code.T713.«s713.190»
noncomputable abbrev x13 : Sec := States.OR.Code.T713.«s713.200»
noncomputable abbrev x14 : Sec := States.OR.Code.T713.«s713.210»
noncomputable abbrev x15 : Sec := States.OR.Code.T713.«s713.220»
noncomputable abbrev x16 : Sec := States.OR.Code.T713.«s713.230»
noncomputable abbrev x17 : Sec := States.OR.Code.T713.«s713.240»
noncomputable abbrev x18 : Sec := States.OR.Code.T713.«s713.250»
noncomputable abbrev x19 : Sec := States.OR.Code.T713.«s713.260»
noncomputable abbrev x20 : Sec := States.OR.Code.T713.«s713.270»
noncomputable abbrev x21 : Sec := States.OR.Code.T713.«s713.280»
noncomputable abbrev x22 : Sec := States.OR.Code.T713.«s713.290»
noncomputable abbrev x23 : Sec := States.OR.Code.T713.«s713.300»
noncomputable abbrev x24 : Sec := States.OR.Code.T713.«s713.990»

noncomputable def c_s713_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "out-of-state banking activity", "subject to Bank Act", [], [], "", "", "conducting banking business in state", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.right, "out-of-state bank", "exercise powers of Oregon bank", ["maintains branch", "has certificate of authority"], ["home state limits", "trust business"], "", "", "", [], ""⟩,
        ⟨.prohibition, "out-of-state bank", "transact trust business in state", [], ["complies with ORS chapter 709"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s713_016 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "out-of-state bank", "conduct banking business in state", [], ["FDIC insured", "has certificate of authority"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "extranational institution", "conduct banking business in state", [], ["complies with ORS 713.025"], "", "", "", [], ""⟩,
        ⟨.exemption, "extranational institution", "complying with ORS 713.025", ["lawfully conducted business on December 31 1966"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s713_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Director", "issue certificate of authority", ["applicant complies with chapter"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s713_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "extranational institution", "deposit qualifying assets with Director", [], ["subsection (4)", "ORS 713.300"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.definition, "qualifying assets", "cash", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.definition, "qualifying assets", "US interest-bearing obligations or pledged obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.definition, "qualifying assets", "qualifying state, county, city or district bonds", ["meets population, legality, and default conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c/A", some 4⟩, [], true⟩,
    ⟨⟨x3, "1/c/B", some 5⟩, [], true⟩,
    ⟨⟨x3, "1/c/C", some 6⟩, [], true⟩,
    ⟨⟨x3, "1/d", some 7⟩, [⟨.definition, "qualifying assets", "authorized indemnifying surety bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 8⟩, [⟨.definition, "qualifying assets", "satisfactory irrevocable letter of credit from insured institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 9⟩, [⟨.definition, "qualifying assets", "combination of enumerated qualifying assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 10⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 11⟩, [⟨.effect, "market value of deposited assets", "at least five percent of office liabilities", [], [], "", "at least 5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 12⟩, [⟨.effect, "market value of deposited assets", "such other amount determined by Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 13⟩, [⟨.duty, "Director", "determine value of maintained assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 14⟩, [⟨.exemption, "insured branch office", "deposit requirements of subsection (1)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s713_035 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "managing officer of office", "immediately notify Director and main office", ["required assets deficient at close of day"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "extranational institution", "three banking days to eliminate deficiency", [], [], "within three banking days", "", "", [], ""⟩,
        ⟨.prohibition, "extranational institution", "conduct business, loan, letter, draft, bill", ["deficiency not eliminated within three days"], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "revoke certificate of authority", ["deficiency not eliminated within three days"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s713_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Director", "take possession of deposited assets in trust", ["institution insolvent, liquidating, or unable to pay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "amount for distribution to depositors", "allocated to office depositors pro rata", [], ["delivered to FDIC as receiver"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "remaining deposited assets", "available for distribution to other creditors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.definition, "depositor", "depositor as defined in ORS 711.515", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s713_090 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "out-of-state bank or extranational institution", "file sworn reports with Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "out-of-state bank or extranational institution", "pay fee; submit to examination and regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.exemption, "federal bank", "requirements of this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s713_130 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "Director", "issue certificate if name not distinguishable", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.effect, "undistinguishable name", "matches specified financial institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b/A", some 3⟩, [⟨.effect, "undistinguishable name", "matches business entities on file", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b/B", some 4⟩, [⟨.effect, "undistinguishable name", "matches reserved, registered, or assumed names", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 5⟩, [⟨.power, "Director", "refuse name undistinguishable from financial institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 7⟩, [⟨.permission, "out-of-state bank or extranational institution", "transact business under assumed business names", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 8⟩, [⟨.prohibition, "out-of-state bank or extranational institution", "transact under name determined not distinguishable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/A", some 9⟩, [], true⟩,
    ⟨⟨x7, "3/b/B", some 10⟩, [], true⟩,
    ⟨⟨x7, "3/c", some 11⟩, [⟨.effect, "designated name", "same legal effect as Oregon bank name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/d", some 12⟩, [⟨.effect, "certificate of authority", "does not abrogate unfair competition or trademarks", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s713_140 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "out-of-state bank or extranational institution", "apply to Director for certificate of authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "application", "state name in accordance with 713.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "application", "state organizing state or country", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.duty, "application", "state date of organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.duty, "application", "state period of duration if not perpetual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e", some 5⟩, [⟨.duty, "application", "state notice mailing address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/f", some 6⟩, [⟨.duty, "application", "state main office address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/g", some 7⟩, [⟨.duty, "application", "state proposed registered agent and office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/h", some 8⟩, [⟨.duty, "application", "state names and addresses of officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/i", some 9⟩, [⟨.duty, "application", "state additional information required by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 10⟩, [⟨.power, "Director", "prescribe and furnish application forms", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "officers of bank or institution", "sign application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 11⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 12⟩, [⟨.duty, "corporate applicant", "authorize as foreign corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 13⟩, [⟨.duty, "limited partnership applicant", "authorize as foreign limited partnership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/c", some 14⟩, [⟨.duty, "LLC applicant", "authorize as foreign LLC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/d", some 15⟩, [⟨.duty, "business trust applicant", "authorize as foreign business trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 16⟩, [⟨.duty, "unincorporated out-of-state bank", "register name as assumed business name", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s713_150 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "out-of-state bank or extranational institution", "submit application, $2,500 fee, and certificates", [], [], "", "$2,500", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Director", "issue and return certificate of authority", ["application conforms and fees are paid"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s713_160 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.right, "out-of-state bank or extranational institution", "conduct banking business in state", ["certificate of authority issued"], ["state suspension or revocation under 713.230"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s713_170 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "out-of-state state bank or institution", "continuously maintain registered office in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "out-of-state state bank or institution", "continuously maintain registered agent in state", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s713_190 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "registered agent", "agent for service of process, notice, demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "Director", "agent for service of process, notice, demand", ["registered agent missing, unauthorized, or withdrawn"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x12, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x12, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x12, "2/a/C", some 5⟩, [], true⟩,
    ⟨⟨x12, "2/a/D", some 6⟩, [], true⟩,
    ⟨⟨x12, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x12, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x12, "2/d", some 9⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 11⟩, [], true⟩,
    ⟨⟨x12, "3/a/A", some 12⟩, [⟨.procedure, "person initiating proceedings", "serve Director or clerk, pay $25 fee", [], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a/B", some 13⟩, [⟨.procedure, "person initiating proceedings", "transmit notice to Director and defendant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a/B/i", some 14⟩, [], true⟩,
    ⟨⟨x12, "3/a/B/ii", some 15⟩, [], true⟩,
    ⟨⟨x12, "3/b", some 16⟩, [⟨.duty, "person initiating proceedings", "file return receipt and compliance affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 17⟩, [⟨.procedure, "plaintiff or plaintiff's attorney", "mail copy directly to principal office", ["entity unauthorized at time of transaction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 18⟩, [⟨.duty, "Director", "keep record of processes, notices, demands served", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 19⟩, [⟨.effect, "section", "does not limit other lawful service methods", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s713_200 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "out-of-state bank or extranational institution", "promptly deliver Secretary of State filings to Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "out-of-state bank or extranational institution", "apply to amend certificate upon change", ["bank changes name or duration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.procedure, "out-of-state bank or extranational institution", "follow original application requirements for amendment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "amended certificate filing", "same legal effect as original certificate filing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s713_210 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.permission, "out-of-state bank or institution", "withdraw from state by applying to director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "applying bank or institution", "set forth name and jurisdiction organized under", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "applying bank or institution", "state it no longer conducts banking business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.duty, "applying bank or institution", "state it surrenders authority to conduct banking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.duty, "applying bank or institution", "revoke registered agent and authorize director service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 5⟩, [⟨.duty, "applying bank or institution", "provide mailing address for service of process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/f", some 6⟩, [⟨.duty, "applying bank or institution", "provide information to determine unpaid Bank Act fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 7⟩, [⟨.permission, "out-of-state bank or institution", "apply for withdrawal on director forms", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "corporate officers or receiver", "sign and verify application for withdrawal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 8⟩, [⟨.effect, "unauthorized bank or institution", "subject to service as if withdrawn properly", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s713_220 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "applying bank or institution", "deliver withdrawal application to director", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "file application and return copy marked Filed", ["application conforms", "all fees paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "authority to conduct banking business", "ceases when withdrawal application is filed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s713_230 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "director", "revoke certificate of authority", ["failed to file report or pay fee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "director", "revoke certificate of authority", ["failed to maintain agent, office, or authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.power, "director", "revoke certificate of authority", ["failed to submit statement of agent change"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.power, "director", "revoke certificate of authority", ["misrepresented material matter in submitted document"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [⟨.power, "director", "revoke certificate of authority", ["failed to submit amendment application"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 5⟩, [⟨.power, "director", "revoke certificate of authority", ["failed to submit merger or consolidation certificate"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s713_240 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "director", "revoke right to conduct banking business", ["cause given and not corrected"], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "mail notice of revocation to addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "bank or institution powers", "cease upon revocation of certificate", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "exercise power under revoked certificate of authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "director", "restore former rights and privileges", ["satisfied cause for revocation corrected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.permission, "bank or institution", "apply to reinstate certificate within two years", [], [], "within two years after revocation", "", "", [], ""⟩,
        ⟨.duty, "bank or institution", "pay accrued fees and $100 fee", [], [], "", "$100", "", [], ""⟩,
        ⟨.duty, "director", "file reinstatement application", ["satisfied cause corrected", "name conforms", "timely"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "director", "file reinstatement application", [], ["name conforms and filed within two years"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.effect, "reinstatement", "relates back to effective date of revocation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s713_250 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "unauthorized bank or institution", "maintain proceeding in state court", [], ["obtains certificate of authority"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "lack of certificate of authority", "does not impair contract validity or defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.penalty, "unauthorized bank or institution", "liable for unpaid fees, assessments, and penalties", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "bring proceedings to recover amounts due state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s713_260 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "resulting institution", "file certificate of merger or other evidence", [], [], "within 60 days after merger", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s713_270 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.permission, "out-of-state bank", "maintain branch resulting from bank acquisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.permission, "out-of-state bank", "maintain branch resulting from merger or conversion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.permission, "out-of-state bank", "conduct banking business or open de novo branches", ["home jurisdiction grants Oregon reciprocity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.duty, "out-of-state bank", "submit certificate of authority application to director", [], [], "when filing with home or federal regulator", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 5⟩, [⟨.duty, "out-of-state bank", "pay application fee prescribed in ORS 713.150", [], [], "at time of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 6⟩, [⟨.power, "out-of-state bank", "exercise powers authorized for Oregon banks", ["authorized to maintain branch", "u:home state laws limit powers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 7⟩, [], true⟩,
    ⟨⟨x20, "6/a", some 8⟩, [⟨.duty, "director", "notify out-of-state bank application denied", ["inconsistent with law or unsafe"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/b", some 9⟩, [⟨.prohibition, "out-of-state bank", "conduct banking business at Oregon branch", ["opening unsafe, unsound, or contrary to law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 10⟩, [⟨.power, "director", "take enforcement actions against branch", ["branch operates in violation or unsafe manner"], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "notify and consult responsible supervisory agency", ["taking enforcement action against branch"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s713_280 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "director", "deny certificate solely because laws differ", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "chapter", "does not authorize regulating internal affairs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s713_290 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.prohibition, "extranational institution", "accept deposits less than $250,000", [], ["FDIC insures deposits or exempt under federal law"], "", "$250,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s713_300 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "foreign association", "corporation organized to transact foreign savings business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.permission, "out-of-state bank, institution, association", "acquire notes, foreclose, and hold mortgaged property", [], [], "", "not exceeding 5 years", "", [], ""⟩,
        ⟨.effect, "out-of-state bank, institution, association", "mortgage activities not transacting business under chapter 60", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "out-of-state bank, institution, association", "file notice of intent with department", [], [], "before engaging in mortgage activity", "", "", [], ""⟩,
        ⟨.duty, "out-of-state bank, institution, association", "pay initial and annual $200 fee", [], [], "", "$200", "", [], ""⟩,
        ⟨.duty, "out-of-state bank, institution, association", "include principal place of business in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.exemption, "bank, institution, association with authority", "notice and fee requirements under subsection (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [⟨.exemption, "indirect participant via beneficial interest", "notice and fee requirements under subsection (3)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s713_990 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.penalty, "violator of chapter", "civil penalty up to $1,000 daily", [], [], "", "up to $1,000 per day", "", [], ""⟩,
        ⟨.procedure, "director", "assess and collect penalty under ORS 706.570", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s713_010, c_s713_016, c_s713_020, c_s713_025, c_s713_035, c_s713_045, c_s713_090, c_s713_130, c_s713_140, c_s713_150, c_s713_160, c_s713_170, c_s713_190, c_s713_200, c_s713_210, c_s713_220, c_s713_230, c_s713_240, c_s713_250, c_s713_260, c_s713_270, c_s713_280, c_s713_290, c_s713_300, c_s713_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s713_010, c_s713_016, c_s713_020, c_s713_025, c_s713_035, c_s713_045, c_s713_090, c_s713_130, c_s713_140, c_s713_150, c_s713_160, c_s713_170, c_s713_190, c_s713_200, c_s713_210, c_s713_220, c_s713_230, c_s713_240, c_s713_250, c_s713_260, c_s713_270, c_s713_280, c_s713_290, c_s713_300, c_s713_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T713.N0
