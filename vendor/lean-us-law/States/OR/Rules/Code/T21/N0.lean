import UsLaw.Kernel.Norm
import States.OR.Code.T21.S0

namespace States.OR.Rules.Code.T21.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T21.«s21.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T21.«s21.006»
noncomputable abbrev x2 : Sec := States.OR.Code.T21.«s21.007»
noncomputable abbrev x3 : Sec := States.OR.Code.T21.«s21.010»
noncomputable abbrev x4 : Sec := States.OR.Code.T21.«s21.020»
noncomputable abbrev x5 : Sec := States.OR.Code.T21.«s21.025»
noncomputable abbrev x6 : Sec := States.OR.Code.T21.«s21.100»
noncomputable abbrev x7 : Sec := States.OR.Code.T21.«s21.105»
noncomputable abbrev x8 : Sec := States.OR.Code.T21.«s21.135»
noncomputable abbrev x9 : Sec := States.OR.Code.T21.«s21.145»
noncomputable abbrev x10 : Sec := States.OR.Code.T21.«s21.155»
noncomputable abbrev x11 : Sec := States.OR.Code.T21.«s21.160»
noncomputable abbrev x12 : Sec := States.OR.Code.T21.«s21.165»
noncomputable abbrev x13 : Sec := States.OR.Code.T21.«s21.170»
noncomputable abbrev x14 : Sec := States.OR.Code.T21.«s21.175»
noncomputable abbrev x15 : Sec := States.OR.Code.T21.«s21.180»
noncomputable abbrev x16 : Sec := States.OR.Code.T21.«s21.185»
noncomputable abbrev x17 : Sec := States.OR.Code.T21.«s21.200»
noncomputable abbrev x18 : Sec := States.OR.Code.T21.«s21.205»
noncomputable abbrev x19 : Sec := States.OR.Code.T21.«s21.215»
noncomputable abbrev x20 : Sec := States.OR.Code.T21.«s21.225»
noncomputable abbrev x21 : Sec := States.OR.Code.T21.«s21.235»
noncomputable abbrev x22 : Sec := States.OR.Code.T21.«s21.245»
noncomputable abbrev x23 : Sec := States.OR.Code.T21.«s21.255»
noncomputable abbrev x24 : Sec := States.OR.Code.T21.«s21.258»
noncomputable abbrev x25 : Sec := States.OR.Code.T21.«s21.259»
noncomputable abbrev x26 : Sec := States.OR.Code.T21.«s21.300»
noncomputable abbrev x27 : Sec := States.OR.Code.T21.«s21.345»
noncomputable abbrev x28 : Sec := States.OR.Code.T21.«s21.400»
noncomputable abbrev x29 : Sec := States.OR.Code.T21.«s21.680»
noncomputable abbrev x30 : Sec := States.OR.Code.T21.«s21.682»
noncomputable abbrev x31 : Sec := States.OR.Code.T21.«s21.685»
noncomputable abbrev x32 : Sec := States.OR.Code.T21.«s21.690»
noncomputable abbrev x33 : Sec := States.OR.Code.T21.«s21.692»
noncomputable abbrev x34 : Sec := States.OR.Code.T21.«s21.695»
noncomputable abbrev x35 : Sec := States.OR.Code.T21.«s21.698»
noncomputable abbrev x36 : Sec := States.OR.Code.T21.«s21.700»

noncomputable def c_s21_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Supreme Court, Appeals, Tax, Circuit", "transfer collected fees to State Court Administrator", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21_006 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "State Court Administrator", "transfer 8.85% of collected fees monthly", [], [], "", "8.85 percent", "to State Court Technology Fund", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21_007 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.purpose, "Legislative Assembly", "fund specified programs via biennial appropriations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "fund county domestic relations mediation services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "fund county law library operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "fund PSU and UO dispute programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.purpose, "Legislative Assembly", "fund civil legal services clinics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.purpose, "Legislative Assembly", "fund Agriculture Department mediation programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.purpose, "Legislative Assembly", "fund appellate settlement program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 6⟩, [⟨.purpose, "Legislative Assembly", "fund Office of Children's Advocate", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s21_010 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "appellant or petitioner", "pay $391 filing fee", [], [], "", "$391", "Supreme Court or Court of Appeals", [], ""⟩,
        ⟨.duty, "respondent or appearing person", "pay $391 filing fee upon appearance", [], [], "", "$391", "", [], ""⟩,
        ⟨.right, "party entitled to costs", "recover paid filing fee from opponent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.exemption, "parties in specified appeals", "filing and appearance fees not assessed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "court", "assess fees in violation/ordinance appeals", [], [], "", "", "not in state crime appeals", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.effect, "contempt proceeding appeal fees", "assessed only if seeking remedial sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.effect, "filing and appearance fees", "apply to Supreme Court original jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s21_020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "State Court Administrator", "collect $1 fee for affixing seal", [], [], "", "$1", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Chief Justice", "establish fees for records and services", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Chief Justice", "exceed 25 cents per page paper", [], ["records requiring additional services"], "", "25 cents per page", "", [], ""⟩,
        ⟨.effect, "fees for additional services", "subject to ORS 192.324", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s21_025 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "filing and responding party", "pay $53 motion fee", [], [], "", "$53", "motion to dismiss by respondent", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "filing and responding party", "pay $53 motion fee", [], [], "", "$53", "motion to determine jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "filing and responding party", "pay $53 motion fee", [], [], "", "$53", "motion for continuance", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.duty, "filing and responding party", "pay $53 motion fee", [], [], "", "$53", "motion for extension of time", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 5⟩, [⟨.exemption, "public bodies", "exempt from motion fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s21_100 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "circuit court", "file document only if fee paid", [], ["fee waiver or deferral granted"], "", "", "", [], ""⟩,
        ⟨.effect, "filing fees", "not refundable under any circumstances", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filing fees", "exclusive fee collected for filing", [], ["otherwise specifically provided by statute"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21_105 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "party filing circuit pleading", "cite filing fee statute in caption", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party filing circuit pleading", "indicate amount in controversy or estate", [], [], "", "", "actions under ORS 21.160-21.180", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "party filing amended pleading", "note increased amount in caption", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "collect difference in filing fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "court", "order payment of unpaid filing fees", ["party failed to comply"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s21_135 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "circuit court", "collect $281 filing fee", [], ["specific fee provided by law"], "", "$281", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.effect, "$281 filing fee", "applies to equitable actions", [], [], "", "$281", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.effect, "$281 filing fee", "applies to violation conviction appeals", [], [], "", "$281", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.effect, "$281 filing fee", "applies to interpleader actions", [], [], "", "$281", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 5⟩, [⟨.effect, "$281 filing fee", "applies to trust actions", [], [], "", "$281", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/e", some 6⟩, [⟨.effect, "$281 filing fee", "applies to agency judicial review", [], [], "", "$281", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/f", some 7⟩, [⟨.effect, "$281 filing fee", "applies to declaratory judgment actions", [], [], "", "$281", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/g", some 8⟩, [⟨.effect, "$281 filing fee", "applies to unclassified civil actions", [], [], "", "$281", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 10⟩, [⟨.duty, "circuit court", "collect $263 adoption filing fee", [], ["readoptions under ORS 109.385"], "", "$263", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 11⟩, [⟨.duty, "circuit court", "charge one fee for concurrent adoptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 12⟩, [⟨.duty, "circuit court", "collect $56 remedial contempt filing fee", [], [], "", "$56", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 13⟩, [], true⟩,
    ⟨⟨x8, "5/a", some 14⟩, [⟨.exemption, "expunction proceedings", "exempt from standard filing fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/b", some 15⟩, [⟨.exemption, "sex offender relief petitions", "exempt from standard filing fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/c", some 16⟩, [⟨.exemption, "juvenile delinquency proceedings", "exempt from standard filing fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s21_145 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "circuit court", "collect $124 filing fee", [], [], "", "$124", "name change applications", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "circuit court", "collect $124 filing fee", [], [], "", "$124", "sex change applications", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "circuit court", "collect $124 filing fee", [], [], "", "$124", "guardianship proceedings", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "circuit court", "collect $124 filing fee", [], [], "", "$124", "statutorily specified proceedings", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s21_155 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "circuit court", "collect $301 domestic relations filing fee", [], [], "", "$301", "dissolution, annulment, separation", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "circuit court", "collect $301 domestic relations filing fee", [], [], "", "$301", "parentage proceedings", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "circuit court", "collect $301 domestic relations filing fee", [], [], "", "$301", "proceedings under specified statutes", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s21_160 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "circuit court", "collect $170 filing fee", ["claimed amount $10,000 or less"], [], "", "$170", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "circuit court", "collect $283 filing fee", ["claimed $10,000 to $50,000"], [], "", "$283", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "circuit court", "collect $594 filing fee", ["claimed $50,000 to $1,000,000"], [], "", "$594", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.duty, "circuit court", "collect $884 filing fee", ["claimed $1,000,000 to $10,000,000"], [], "", "$884", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.duty, "circuit court", "collect $1,178 filing fee", ["claimed $10,000,000 or more"], [], "", "$1,178", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 6⟩, [⟨.effect, "tort and contract filing fees", "apply to foreclosure proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 7⟩, [⟨.effect, "tort and contract filing fees", "apply to specific performance proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 8⟩, [⟨.duty, "court", "collect tort and contract filing fees", [], [], "", "", "justice court appeals or transfers", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 9⟩, [⟨.effect, "amount claimed", "excludes attorney fees, costs, and disbursements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 10⟩, [⟨.effect, "amount claimed", "includes statutory or contractual penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s21_165 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "clerk of court", "collect original plaintiff fee from third-party", ["third-party defendant not yet appeared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "clerk of court", "collect original appearance fee from third-party", ["third-party defendant not yet appeared"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s21_170 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "probate court", "collect $278 petition fee", ["estate value under $50,000"], [], "", "$278", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "probate court", "collect $591 petition fee", ["estate value $50,000 to $1,000,000"], [], "", "$591", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.duty, "probate court", "collect $882 petition fee", ["estate value $1,000,000 to $10,000,000"], [], "", "$882", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.duty, "probate court", "collect $1,176 petition fee", ["estate value $10,000,000 or more"], [], "", "$1,176", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 5⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 6⟩, [⟨.duty, "probate court", "collect $35 accounting fee", ["estate value under $50,000"], [], "", "$35", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 7⟩, [⟨.duty, "probate court", "collect $298 accounting fee", ["estate value $50,000 to $1,000,000"], [], "", "$298", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 8⟩, [⟨.duty, "probate court", "collect $591 accounting fee", ["estate value $1,000,000 to $10,000,000"], [], "", "$591", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 9⟩, [⟨.duty, "probate court", "collect $1,176 accounting fee", ["estate value $10,000,000 or more"], [], "", "$1,176", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 10⟩, [⟨.effect, "wrongful death settlement", "excluded from probate estate value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 11⟩, [⟨.duty, "person appearing in probate", "pay ORS 21.135 appearance fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 12⟩, [⟨.effect, "probate filing fees", "apply to county courts exercising probate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s21_175 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "circuit court", "collect ORS 21.145 fee", [], [], "", "", "guardianship documents and appearances", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "guardianship filing fees", "apply to county courts exercising probate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s21_180 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "court", "collect $278 initial conservatorship filing fee", ["estate value under $50,000"], [], "", "$278", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "court", "collect $591 initial conservatorship filing fee", ["estate value $50,000 to $1M"], [], "", "$591", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "court", "collect $882 initial conservatorship filing fee", ["estate value $1M to $10M"], [], "", "$882", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.duty, "court", "collect $1,176 initial conservatorship filing fee", ["estate value $10M or more"], [], "", "$1,176", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 5⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 6⟩, [⟨.duty, "court", "collect $35 conservatorship accounting fee", ["estate value under $50,000"], [], "", "$35", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 7⟩, [⟨.duty, "court", "collect $298 conservatorship accounting fee", ["estate value $50,000 to $1M"], [], "", "$298", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 8⟩, [⟨.duty, "court", "collect $591 conservatorship accounting fee", ["estate value $1M to $10M"], [], "", "$591", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 9⟩, [⟨.duty, "court", "collect $1,176 conservatorship accounting fee", ["estate value $10M or more"], [], "", "$1,176", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 10⟩, [⟨.effect, "wrongful death settlement for dependents", "excluded from estate value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 11⟩, [⟨.duty, "party filing appearance", "pay ORS 21.135 filing fee", [], ["subsection (1) of this section"], "time of filing appearance", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 12⟩, [⟨.effect, "section fees", "apply to county courts exercising probate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s21_185 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.prohibition, "court", "charge specified fees for child support services", [], [], "", "", "district attorney or DCS filings", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21_200 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "filing and responding parties", "pay $111 fee for summary judgment", [], [], "", "$111", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "filing and responding parties", "pay $111 fee for JNOV motion", [], [], "", "$111", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.duty, "filing and responding parties", "pay $111 fee for new trial motion", [], [], "", "$111", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.duty, "filing and responding parties", "pay $111 fee for relief from judgment", [], [], "", "$111", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 5⟩, [⟨.duty, "filing and responding parties", "pay $111 fee for preliminary injunction", [], [], "", "$111", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 6⟩, [⟨.prohibition, "court", "collect section fees from public bodies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 7⟩, [⟨.prohibition, "court", "collect section fees for court-related arbitration/mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 8⟩, [⟨.duty, "clerk", "file motion or response only if paid", [], [], "when submitted for filing", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s21_205 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "filing and responding parties", "pay $167 motion fee for supplemental judgment", [], [], "", "$167", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.exemption, "motion under ORCP 68, 69, 71", "exempt from subsection (1) fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "filing and responding parties", "pay $56 fee for ORS 107.434 motion", [], [], "", "$56", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s21_215 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "each participating party", "pay $111 per day for settlement conference", [], [], "", "$111 per day", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "each participating party", "pay subsection (1) fee through facilitation program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "each participating party", "pay $223 per day for settlement conference", [], [], "", "$223 per day", "other civil proceedings", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "court", "collect fees in advance", [], [], "due first day of conference", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s21_225 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "trial fees", "collected in circuit court civil proceedings", [], ["ORS 125, probate, adoption, name change"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "clerk of circuit court", "collect $139 per day nonjury trial fee", [], [], "", "$139 per day", "", [], ""⟩,
        ⟨.procedure, "clerk of circuit court", "advance first day fee; collect remainder at conclusion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.duty, "clerk of circuit court", "collect $250 or $167 per day jury fee", [], [], "", "$250 or $167 per day", "", [], ""⟩,
        ⟨.procedure, "clerk of circuit court", "advance first day fee; collect remainder at conclusion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.duty, "clerk of circuit court", "collect jury trial fee from defending party", ["plaintiff waives jury", "defendant desires jury"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 5⟩, [⟨.effect, "unpaid first-day jury fee case", "tried by court without jury", [], ["court otherwise orders"], "", "", "", [], ""⟩,
        ⟨.duty, "clerk", "tax total jury fee against losing party", ["unpaid jury case tried by jury"], [], "", "", "", [], ""⟩,
        ⟨.effect, "jury trial fee", "monetary obligation payable to court", [], [], "", "", "", [], ""⟩,
        ⟨.power, "clerk", "include jury trial fee in judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 6⟩, [⟨.duty, "clerk", "collect trial or jury fee from asserting party", [], [], "", "", "counterclaim tried on separate day", [], ""⟩,
        ⟨.duty, "clerk", "collect jury fee from defending party", [], [], "", "", "counterclaim; assertor waives and defender desires", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 7⟩, [⟨.effect, "trial fees", "include trial reporting but not transcript preparation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 8⟩, [⟨.right, "prevailing party", "tax and collect paid trial fees as costs", [], ["subsection (3)(c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 9⟩, [⟨.duty, "court", "order refund of paid trial fee", ["no trial", "motion within 15 days"], [], "within 15 days of judgment", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s21_235 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "circuit court", "collect $18 fee for judgment transcript", [], [], "", "$18", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "circuit court", "collect $18 fee for satisfaction document", [], [], "", "$18", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "circuit court", "collect $18 fee for notice of restitution", [], [], "", "$18", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.duty, "circuit court", "collect $18 fee for statutorily subject service", [], [], "", "$18", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 5⟩, [⟨.duty, "circuit court", "collect $47 fee for execution or garnishment", [], [], "", "$47", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s21_245 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "State Court Administrator", "prescribe and charge reasonable court form prices", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Court Administrator", "remit form fees to Court Forms Revolving Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.prohibition, "State Court Administrator", "charge for protective order forms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s21_255 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.establishment, "General Fund", "creates Court Forms Revolving Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Judicial Department", "moneys continuously appropriated for court forms", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21_258 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "circuit court", "collect fees established by Chief Justice", [], ["fee provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.prohibition, "Chief Justice", "establish fee for record location or inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s21_259 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "court", "collect specified fees from state, county, city", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21_300 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "sheriff", "collect $45 or $25 service fee", [], [], "", "$45 or $25", "", [], ""⟩,
        ⟨.prohibition, "sheriff", "charge service fee to state with appointed counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "sheriff", "collect $80 plus necessary expenses for seizure/sale", [], [], "", "$80", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "sheriff", "collect $50 fee for deed or conveyance", [], [], "", "$50", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.duty, "sheriff", "collect $3 per folio for necessary copies", [], [], "", "$3 per folio", "", [], ""⟩,
        ⟨.prohibition, "sheriff", "charge for copies not made by sheriff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 5⟩, [⟨.permission, "process server", "charge agreed fee for service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 6⟩, [⟨.power, "county", "retain service fees if party not found", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 7⟩, [⟨.prohibition, "sheriff", "collect mileage or commission for service", [], [], "", "", "", [], ""⟩,
        ⟨.power, "sheriff", "bill additional fee up to $45 for travel", ["travel exceeds 75 miles round trip"], [], "", "up to $45", "", [], ""⟩,
        ⟨.procedure, "sheriff", "measure mileage from service location to circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 8⟩, [⟨.right, "party", "recover process service costs under ORS 20.115", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 9⟩, [⟨.prohibition, "sheriff", "collect fee for foreign or ORS 107.095(1)(c) order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 10⟩, [], true⟩,
    ⟨⟨x26, "7/a", some 11⟩, [⟨.definition, "Folio", "100 words, counting two figures as one word", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "portion of a folio", "deemed a folio", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7/b", some 12⟩, [⟨.definition, "Foreign restraining order", "restraining order that is a foreign judgment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s21_345 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1/a", some 1⟩, [⟨.prohibition, "transcriber", "charge more than $4.25 per page", [], [], "", "up to $4.25 per page", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.power, "Judicial Department", "periodically increase maximum transcript fee based on CPI", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Judicial Department", "round adjusted maximum fee to nearest quarter dollar", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "increased transcript fee", "effective July 1 following election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x27, "1/c/A", some 4⟩, [⟨.prohibition, "transcriber", "charge additional fee for required electronic copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c/B", some 5⟩, [⟨.prohibition, "transcriber", "charge additional fee for paper copy to unrepresented", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c/C", some 6⟩, [⟨.prohibition, "transcriber", "charge additional fee for paper copy filed with court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 7⟩, [⟨.power, "reporter employed by party", "charge agreed transcript fees on appeal", [], ["subsection (3) of this section"], "", "", "", [], ""⟩,
        ⟨.procedure, "reporter and parties", "agree to fees before proceeding begins", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reporter", "charge share of agreed fees to joining parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 8⟩, [⟨.prohibition, "reporter", "charge public body fees exceeding subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 9⟩, [⟨.duty, "reporter", "prepare transcript pages as specified by court rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 10⟩, [⟨.duty, "party requesting transcript", "pay transcript fees forthwith", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.effect, "party-requested transcript fees", "taxable as disbursements in the case", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "pay court-requested transcript fees from available funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 11⟩, [⟨.duty, "party", "pay subsection (1) fees to court clerk", ["court personnel prepares transcript from audio"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 12⟩, [⟨.definition, "transcript", "meaning given in ORS 19.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s21_400 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "court", "fix referee fees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "parties", "agree in writing upon different referee rate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21_680 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.other, "ORS 21.680 to 21.698", "definitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.definition, "Applicant", "person applying for fee waiver or deferral", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.definition, "Court administrator", "State Court Administrator for appellate/tax courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.definition, "Court administrator", "trial court administrator in circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.definition, "Court administrator", "clerk of the court in other courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 5⟩, [⟨.definition, "Judge", "specified chief, appellate, circuit, tax, justice judges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 6⟩, [⟨.definition, "Obligor", "person whose fees or costs were deferred", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s21_682 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "judge", "waive or defer court fees and costs", ["party unable to pay"], [], "", "", "", [], ""⟩,
        ⟨.effect, "waiver or deferral for adult in custody", "subject to ORS 30.642 to 30.650", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "presiding judge", "delegate fee waiver/deferral authority in writing", [], [], "", "", "", [], ""⟩,
        ⟨.right, "applicant", "seek judge review of administrator waiver decision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court administrator", "forward fee waiver application to appropriate judge", ["applicant requests review"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.prohibition, "court", "delay or refuse order/judgment for unpaid deferred fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.power, "Chief Justice", "order standards and practices for fee waiver/deferral", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s21_685 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "court administrator", "provide party with fee waiver/deferral application", ["upon request of a party"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court administrator", "include notice that judgment may be entered", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court administrator", "charge fee for providing or filing application", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21_690 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "court", "include money award for waived fees in judgment", ["person with waiver prevails"], [], "", "", "", [], ""⟩,
        ⟨.effect, "money award for waived fees", "in favor of state or county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judgment debtor", "pay money award amount to court administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.effect, "state", "liable for waived fees only upon money award", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s21_692 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.effect, "deferred fees and costs", "monetary obligation of obligor to state/county", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "render judgment for unpaid deferred fees and costs", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "money award in limited judgment", "limited only to unpaid fees and costs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court administrator", "sign judgment for deferred fees on court's behalf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.power, "court", "render judgment for unpaid fees without further notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.right, "obligor", "move under ORCP 71 for relief from judgment", ["changed financial circumstances"], [], "within one year after judgment entered", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s21_695 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "Supreme Court or Court of Appeals", "waive or defer transcript expense on appeal", ["inability to pay", "prima facie reversible error"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x34, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x34, "2", some 3⟩, [⟨.duty, "Supreme Court or Court of Appeals", "authorize preparation of only necessary transcript portions", ["court waives or defers transcript expense"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "pay unpaid transcript costs from appropriated funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 4⟩, [⟨.power, "court", "enter judgment for unpaid deferred transcript expense", ["part remains unpaid at conclusion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 5⟩, [⟨.duty, "court", "include money award to State Court Administrator", ["costs awarded to obligor and costs paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 6⟩, [⟨.effect, "transcript waiver/deferral for adult in custody", "subject to ORS 30.642 to 30.650", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s21_698 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "court", "keep waiver/deferral information confidential", [], ["subsection (2) of this section"], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "use waiver information for non-eligibility purposes", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.permission, "court", "introduce information in eligibility proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.permission, "court", "introduce information in false information proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 4⟩, [⟨.permission, "court or Department of Revenue", "use information to collect delinquent amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/d", some 5⟩, [⟨.permission, "court", "release information pursuant to false information subpoena", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s21_700 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.effect, "deferred fee judgments", "bear no interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "trial court administrator", "note deferred fees paid in full in docket", ["deferred fees paid in full"], [], "", "", "", [], ""⟩,
        ⟨.effect, "notation in register or docket", "constitutes satisfaction of judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.duty, "State Court Administrator", "note deferred fees paid in full in register", ["deferred fees paid in full"], [], "", "", "", [], ""⟩,
        ⟨.effect, "notation in register", "constitutes satisfaction of judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.permission, "party", "file certified copy of notation with court", [], [], "", "", "where judgment filed", [], ""⟩,
        ⟨.duty, "trial court administrator or county clerk", "enter certified copy in docket or record", ["certified copy filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 4⟩, [⟨.prohibition, "court administrators", "compromise, settle or adjust deferred fee judgments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s21_005, c_s21_006, c_s21_007, c_s21_010, c_s21_020, c_s21_025, c_s21_100, c_s21_105, c_s21_135, c_s21_145, c_s21_155, c_s21_160, c_s21_165, c_s21_170, c_s21_175, c_s21_180, c_s21_185, c_s21_200, c_s21_205, c_s21_215, c_s21_225, c_s21_235, c_s21_245, c_s21_255, c_s21_258, c_s21_259, c_s21_300, c_s21_345, c_s21_400, c_s21_680, c_s21_682, c_s21_685, c_s21_690, c_s21_692, c_s21_695, c_s21_698, c_s21_700]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s21_005, c_s21_006, c_s21_007, c_s21_010, c_s21_020, c_s21_025, c_s21_100, c_s21_105, c_s21_135, c_s21_145, c_s21_155, c_s21_160, c_s21_165, c_s21_170, c_s21_175, c_s21_180, c_s21_185, c_s21_200, c_s21_205, c_s21_215, c_s21_225, c_s21_235, c_s21_245, c_s21_255, c_s21_258, c_s21_259, c_s21_300, c_s21_345, c_s21_400, c_s21_680, c_s21_682, c_s21_685, c_s21_690, c_s21_692, c_s21_695, c_s21_698, c_s21_700].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T21.N0
