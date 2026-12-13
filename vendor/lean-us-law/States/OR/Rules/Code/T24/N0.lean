import UsLaw.Kernel.Norm
import States.OR.Code.T24.S0

namespace States.OR.Rules.Code.T24.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T24.«s24.105»
noncomputable abbrev x1 : Sec := States.OR.Code.T24.«s24.115»
noncomputable abbrev x2 : Sec := States.OR.Code.T24.«s24.125»
noncomputable abbrev x3 : Sec := States.OR.Code.T24.«s24.129»
noncomputable abbrev x4 : Sec := States.OR.Code.T24.«s24.135»
noncomputable abbrev x5 : Sec := States.OR.Code.T24.«s24.140»
noncomputable abbrev x6 : Sec := States.OR.Code.T24.«s24.150»
noncomputable abbrev x7 : Sec := States.OR.Code.T24.«s24.155»
noncomputable abbrev x8 : Sec := States.OR.Code.T24.«s24.165»
noncomputable abbrev x9 : Sec := States.OR.Code.T24.«s24.175»
noncomputable abbrev x10 : Sec := States.OR.Code.T24.«s24.190»
noncomputable abbrev x11 : Sec := States.OR.Code.T24.«s24.260»
noncomputable abbrev x12 : Sec := States.OR.Code.T24.«s24.265»
noncomputable abbrev x13 : Sec := States.OR.Code.T24.«s24.270»
noncomputable abbrev x14 : Sec := States.OR.Code.T24.«s24.275»
noncomputable abbrev x15 : Sec := States.OR.Code.T24.«s24.280»
noncomputable abbrev x16 : Sec := States.OR.Code.T24.«s24.285»
noncomputable abbrev x17 : Sec := States.OR.Code.T24.«s24.290»
noncomputable abbrev x18 : Sec := States.OR.Code.T24.«s24.295»
noncomputable abbrev x19 : Sec := States.OR.Code.T24.«s24.300»
noncomputable abbrev x20 : Sec := States.OR.Code.T24.«s24.305»
noncomputable abbrev x21 : Sec := States.OR.Code.T24.«s24.310»
noncomputable abbrev x22 : Sec := States.OR.Code.T24.«s24.315»
noncomputable abbrev x23 : Sec := States.OR.Code.T24.«s24.320»
noncomputable abbrev x24 : Sec := States.OR.Code.T24.«s24.325»
noncomputable abbrev x25 : Sec := States.OR.Code.T24.«s24.330»
noncomputable abbrev x26 : Sec := States.OR.Code.T24.«s24.335»
noncomputable abbrev x27 : Sec := States.OR.Code.T24.«s24.350»
noncomputable abbrev x28 : Sec := States.OR.Code.T24.«s24.355»
noncomputable abbrev x29 : Sec := States.OR.Code.T24.«s24.360»
noncomputable abbrev x30 : Sec := States.OR.Code.T24.«s24.365»
noncomputable abbrev x31 : Sec := States.OR.Code.T24.«s24.370»
noncomputable abbrev x32 : Sec := States.OR.Code.T24.«s24.375»
noncomputable abbrev x33 : Sec := States.OR.Code.T24.«s24.380»
noncomputable abbrev x34 : Sec := States.OR.Code.T24.«s24.385»
noncomputable abbrev x35 : Sec := States.OR.Code.T24.«s24.390»
noncomputable abbrev x36 : Sec := States.OR.Code.T24.«s24.395»
noncomputable abbrev x37 : Sec := States.OR.Code.T24.«s24.400»
noncomputable abbrev x38 : Sec := States.OR.Code.T24.«s24.500»

noncomputable def c_s24_105 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "foreign judgment", "judgment entitled to full faith and credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "foreign judgment", "judgment, decree, or order of tribal court", [], ["other enforcement statute", "ORS 426.180"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s24_115 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.permission, "judgment creditor", "file authenticated foreign judgment with clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person filing foreign judgment", "pay filing fee of $190", [], ["otherwise provided by law"], "", "$190", "", [], ""⟩,
        ⟨.duty, "clerk", "treat foreign judgment as circuit court judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "judgment creditor", "record certified foreign judgment in lien record", [], [], "", "", "county other than original filing", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "filed foreign judgment", "has same effect as circuit court judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.effect, "filed tribal foreign judgment", "is domestic relations order under state law", ["complies with 26 USC 414(p)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s24_125 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "judgment creditor or lawyer", "file affidavit or declaration under ORCP 1E", [], [], "at time of filing foreign judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "judgment creditor", "mail notice of filing to judgment debtor", [], [], "promptly after filing foreign judgment", "", "", [], ""⟩,
        ⟨.duty, "judgment creditor", "file proof of mailing with court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.prohibition, "court or clerk", "issue enforcement process within five days", [], ["federal court judgments", "5 days elapsed"], "until five days after filing", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s24_129 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "judgment creditor", "certify filing judgment in single Oregon court", [], [], "at time of filing foreign judgment", "", "", [], ""⟩,
        ⟨.permission, "judgment creditor", "record certified copy in other county lien record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_135 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "court", "stay enforcement of foreign judgment", ["appeal pending or stay granted", "security furnished"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "court", "stay enforcement for appropriate period", ["ground to stay Oregon judgment", "security required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "person appearing in foreign judgment proceeding", "pay filing fee of $190", [], [], "", "$190", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s24_140 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "court", "include interest payable and authentication costs", [], [], "", "", "in final registered foreign judgment", [], ""⟩,
        ⟨.duty, "court", "include incidental court costs and recording costs", [], [], "", "", "in final registered foreign judgment", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_150 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "satisfaction of original foreign judgment", "operates as satisfaction in this state", [], ["costs authorized by ORS 24.140"], "", "", "", [], ""⟩,
        ⟨.duty, "judgment creditor", "provide executed satisfaction to judgment debtor", ["judgment in this state satisfied"], [], "", "", "", [], ""⟩,
        ⟨.permission, "judgment debtor", "file satisfaction in court and lien records", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_155 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.right, "judgment creditor", "bring action to enforce judgment unimpaired", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_165 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.purpose, "ORS 24.105 to 24.175", "construed to make uniform law of enacting states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_175 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.definition, "Uniform Enforcement of Foreign Judgments Act", "ORS 24.105-24.125, 24.135, and 24.155-24.175", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_190 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.definition, "foreign restraining order", "restraining order that is a foreign judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/A", some 3⟩, [⟨.definition, "restraining order", "order issued to prevent violence, contact, proximity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/A/i", some 4⟩, [], false⟩,
    ⟨⟨x10, "1/b/A/ii", some 5⟩, [], false⟩,
    ⟨⟨x10, "1/b/A/iii", some 6⟩, [], false⟩,
    ⟨⟨x10, "1/b/A/iv", some 7⟩, [], false⟩,
    ⟨⟨x10, "1/b/B", some 8⟩, [⟨.definition, "restraining order", "temporary or final civil or criminal order", [], ["civil order requires protection petition"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 10⟩, [⟨.effect, "foreign restraining order", "enforceable as Oregon order upon arrival", [], ["paragraph (b) of subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 11⟩, [⟨.effect, "foreign restraining order", "not enforceable as Oregon order", ["conditions in 2/b/A or 2/b/B met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b/A", some 12⟩, [], true⟩,
    ⟨⟨x10, "2/b/A/i", some 13⟩, [], false⟩,
    ⟨⟨x10, "2/b/A/ii", some 14⟩, [], false⟩,
    ⟨⟨x10, "2/b/B", some 15⟩, [], true⟩,
    ⟨⟨x10, "2/b/B/i", some 16⟩, [], false⟩,
    ⟨⟨x10, "2/b/B/ii", some 17⟩, [], false⟩,
    ⟨⟨x10, "2/c", some 18⟩, [⟨.effect, "issues of nonenforceability", "are affirmative defenses in enforcement action", [], ["expressly provided otherwise in order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a", some 20⟩, [⟨.permission, "person", "present foreign restraining order to county sheriff", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county sheriff", "enter verified order into LEDS and NCIC", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "entry into LEDS or NCIC", "constitutes notice to all law enforcement agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agencies", "establish procedures informing scene officers of order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "foreign restraining order", "fully enforceable in any county or tribal land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 21⟩, [⟨.power, "Department of State Police", "specify required entry information for LEDS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 22⟩, [⟨.definition, "personal service and actual notice", "includes permitted alternative service or notice forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 23⟩, [⟨.permission, "arrested person", "be released pending contempt hearing", [], [], "", "", "under ORS 135.230 to 135.290", [], ""⟩,
        ⟨.effect, "security amount for release", "is $5,000", [], ["order provides otherwise"], "", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 24⟩, [⟨.exemption, "foreign restraining order", "exempt from ORS 24.115 to 24.155", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 25⟩, [⟨.permission, "protected person or representative", "file certified order and service proof in court", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filed judgment or order", "has same effect as circuit court judgment", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "collect filing fee for filing under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 26⟩, [⟨.exemption, "state, local agency, or official", "immune from civil and criminal liability", ["good faith compliance with law"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s24_260 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "action", "proceeding or arbitration concerning foreign-money claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.definition, "bank-offered spot rate", "spot rate bank sells foreign money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.definition, "conversion date", "banking day preceding money payment, recoupment, setoff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 3⟩, [], false⟩,
    ⟨⟨x11, "3/b", some 4⟩, [], false⟩,
    ⟨⟨x11, "3/c", some 5⟩, [], false⟩,
    ⟨⟨x11, "4", some 6⟩, [⟨.definition, "distribution proceeding", "proceeding for distribution of a fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 7⟩, [⟨.definition, "foreign money", "money other than United States money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 8⟩, [⟨.definition, "foreign-money claim", "claim on obligation or loss in foreign money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 9⟩, [⟨.definition, "money", "medium of exchange or store of value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 10⟩, [⟨.definition, "money of the claim", "money determined proper under ORS 24.275", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 11⟩, [⟨.definition, "person", "individual, entity, government, or association", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10", some 12⟩, [⟨.definition, "rate of exchange", "rate money of country converted into another", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11", some 13⟩, [⟨.definition, "spot rate", "rate foreign money sold for immediate availability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "12", some 14⟩, [⟨.definition, "state", "state, DC, Puerto Rico, or US territory", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s24_265 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "ORS 24.260 to 24.335", "apply only to foreign-money claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "ORS 24.260 to 24.335", "apply even if other state law applies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s24_270 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "parties", "vary application of ORS 24.260-24.335 by agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "parties to transaction", "agree upon money used in transaction", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "stating price in foreign money", "does not require use for other aspects", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s24_275 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "parties' agreed money", "proper money of payment claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.effect, "regularly used money", "proper money of claim", [], ["parties agreed otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.effect, "money used in trade", "proper money of claim", [], ["parties agreed otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.effect, "claimant's loss money", "proper money of claim", [], ["parties agreed otherwise"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s24_280 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.procedure, "court or arbitrator", "determine amount on conversion date", ["foreign money measured by other money"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "pre-default exchange rate", "applies only to payments within 30 days", ["measured at pre-default rate", "foreign money"], [], "", "within 30 days", "", [], ""⟩,
        ⟨.procedure, "court or arbitrator", "convert at spot rate on conversion date", ["payment made over 30 days post-default"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.effect, "monetary claim", "neither usurious nor unconscionable", ["debtor money must equal foreign money"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court or arbitrator", "amend judgment or award on party motion", ["delay makes payment not equal agreed amount"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s24_285 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.permission, "person", "assert claim in specified foreign money", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "claimant", "make claim in United States dollars", ["foreign-money claim not asserted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.permission, "opposing party", "allege and prove claim in different money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.permission, "person", "assert defense setoff recoupment or counterclaim", [], [], "", "", "in any money", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.effect, "determination of proper money", "question of law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s24_290 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "court or arbitrator", "state judgment in money of claim", [], ["costs disbursements and attorney fees"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "judgment or award", "payable in foreign money or US dollars", [], ["payment through court under ORS 18.235"], "", "", "", [], ""⟩,
        ⟨.duty, "debtor", "pay in United States dollars", ["payment made pursuant to ORS 18.235"], [], "", "", "", [], ""⟩,
        ⟨.duty, "judgment debtor", "file affidavit or certificate of exchange rate", [], [], "simultaneously with court payment", "", "", [], ""⟩,
        ⟨.exemption, "affected court officials", "no liability for acting per affidavit amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "court or arbitrator", "enter costs disbursements fees in US dollars", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.duty, "judgment creditor", "credit payment at spot rate on conversion", ["payment made in United States dollars"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.duty, "court or arbitrator", "net claims and specify exchange rates", [], [], "", "", "action with claim and cross-claim", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 5⟩, [], true⟩,
    ⟨⟨x17, "6/a", some 6⟩, [⟨.procedure, "judgment or award", "include names of creditor attorney and debtor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 7⟩, [⟨.procedure, "judgment or award", "include foreign amount type and country", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/c", some 8⟩, [⟨.procedure, "judgment or award", "include prejudgment interest amount or accrual information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/d", some 9⟩, [⟨.procedure, "judgment or award", "include post-judgment interest accrual information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/e", some 10⟩, [⟨.procedure, "judgment or award", "include periodic arrearages payments and accrual dates", ["judgment accrued on periodic basis"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/f", some 11⟩, [⟨.procedure, "judgment or award", "include statement of debtor option to pay", [], ["parties agreed otherwise under ORS 24.270"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/g", some 12⟩, [⟨.procedure, "judgment or award", "include statement that court payment requires dollars", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/h", some 13⟩, [⟨.procedure, "judgment or award", "include costs disbursements and fees in dollars", [], ["amounts determined later under ORCP 68 C"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/i", some 14⟩, [⟨.procedure, "judgment or award", "include terms of agreement varying statutory effect", ["parties agreed to vary statutes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 15⟩, [⟨.duty, "court or arbitrator", "enter judgment per measured amount or dollars", ["ORS 24.280 (1) or (2) contract claim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 16⟩, [⟨.duty, "clerk of circuit court", "enter judgment and note judgment lien", [], [], "", "", "circuit court", [], ""⟩,
        ⟨.effect, "foreign-money judgment", "same force as other circuit court judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9", some 17⟩, [⟨.permission, "judgment debtor", "discharge judgment or award by payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10", some 18⟩, [⟨.duty, "party seeking enforcement", "file good faith affidavit or certificate", [], [], "with each request or application", "", "", [], ""⟩,
        ⟨.exemption, "affected court officials", "no liability for acting per affidavit amount", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "affidavit computation", "remains in effect for 60 days", [], [], "", "60 days", "", [], ""⟩,
        ⟨.permission, "enforcing party", "recompute by filing additional affidavit", [], [], "before expiration of 60 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s24_295 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "initiation date spot rate", "governs foreign money exchanges in distribution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "foreign-money claimant", "assert claim in foreign money and dollars", [], [], "", "", "distribution proceeding", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_300 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.effect, "prejudgment interest and rate", "governed by substantive conflict of laws rules", [], ["subsection (2) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "court or arbitrator", "adjust interest for settlement failure or delay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.effect, "judgment or award", "bears Oregon judgment interest rate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s24_305 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "court", "enter enforcing judgment per ORS 24.290", ["enforcing recognized foreign-money judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.permission, "party", "enter foreign judgment in register", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.effect, "satisfaction of foreign judgment", "operates as satisfaction of state judgment", [], ["costs authorized by ORS 24.140"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.duty, "court", "enforce sister-state dollar judgment in dollars", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s24_310 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "computations under section", "apply only to limited statutory purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "party or court", "ascertain dollar value per subsections (3)-(4)", [], [], "", "", "enforcement of provisional remedies", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "party seeking process", "compute dollars at preceding day spot rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.duty, "party seeking process", "file good faith affidavit or certificate", [], [], "with request or application", "", "", [], ""⟩,
        ⟨.exemption, "affected court officials", "no liability for acting per affidavit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s24_315 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "obligation or loss", "treated as expressed in new substituted currency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "court or arbitrator", "amend judgment or award on party motion", ["currency substitution occurs after judgment"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s24_320 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "principles of law and equity", "supplement ORS 24.260 to 24.335", [], ["displaced by particular provisions"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_325 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.purpose, "court", "construe provisions to promote statutory uniformity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_330 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "invalid provision or application", "does not affect valid provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_335 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.definition, "ORS 24.260 to 24.335", "Uniform Foreign-Money Claims Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_350 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.definition, "foreign country", "government other than United States", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.definition, "foreign country", "government other than US state or territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.definition, "foreign country", "government not subject to Full Faith Credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 4⟩, [⟨.definition, "foreign-country judgment", "judgment of foreign country court", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s24_355 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.effect, "ORS 24.350 to 24.400", "apply to money judgment", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.effect, "ORS 24.350 to 24.400", "apply to final conclusive enforceable judgment", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 4⟩, [⟨.exemption, "tax judgment", "ORS 24.350 to 24.400 inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 5⟩, [⟨.exemption, "fine or penalty judgment", "ORS 24.350 to 24.400 inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 6⟩, [⟨.exemption, "domestic relations judgment", "ORS 24.350 to 24.400 inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 7⟩, [⟨.duty, "party seeking recognition", "establish applicability of ORS 24.350-24.400", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s24_360 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "court of this state", "recognize applicable foreign-country judgment", [], ["subsections (2) and (3) apply"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.prohibition, "court of this state", "recognize judgment lacking impartial tribunals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.prohibition, "court of this state", "recognize judgment lacking personal jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.prohibition, "court of this state", "recognize judgment lacking subject matter jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 5⟩, [], true⟩,
    ⟨⟨x29, "3/a", some 6⟩, [⟨.permission, "court of this state", "refuse recognition if insufficient notice given", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b", some 7⟩, [⟨.permission, "court of this state", "refuse recognition if obtained by fraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/c", some 8⟩, [⟨.permission, "court of this state", "refuse recognition if repugnant to public policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/d", some 9⟩, [⟨.permission, "court of this state", "refuse recognition if conflicting with other judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/e", some 10⟩, [⟨.permission, "court of this state", "refuse recognition if contrary to dispute agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/f", some 11⟩, [⟨.permission, "court of this state", "refuse recognition if forum seriously inconvenient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/g", some 12⟩, [⟨.permission, "court of this state", "refuse recognition if rendering court integrity doubtful", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/h", some 13⟩, [⟨.permission, "court of this state", "refuse recognition if proceeding lacked due process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 14⟩, [⟨.duty, "party resisting recognition", "establish ground for nonrecognition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s24_365 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.prohibition, "court", "refuse recognition if defendant served personally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.prohibition, "court", "refuse recognition if defendant appeared voluntarily", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.prohibition, "court", "refuse recognition if defendant agreed to jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [⟨.prohibition, "court", "refuse recognition if defendant domiciled in country", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/e", some 5⟩, [⟨.prohibition, "court", "refuse recognition if claim arose from office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/f", some 6⟩, [⟨.prohibition, "court", "refuse recognition if claim arose from vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 7⟩, [⟨.power, "courts of this state", "recognize additional personal jurisdiction bases", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s24_370 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.procedure, "party", "raise recognition by filing action", [], [], "", "", "original matter", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.permission, "party", "raise recognition by counterclaim cross-claim defense", [], [], "", "", "pending action", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s24_375 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], true⟩,
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "recognized foreign-country judgment", "conclusive as sister state judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.effect, "recognized foreign-country judgment", "enforceable as Oregon judgment", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s24_380 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "court", "stay proceedings pending appeal of foreign judgment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_385 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "party", "commence action within earlier of effectiveness or 15y", [], [], "", "15 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_390 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.purpose, "court", "consider need to promote statutory uniformity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_395 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.effect, "ORS 24.350 to 24.400", "do not prevent recognition under comity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_400 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.definition, "ORS 24.350 to 24.400", "Uniform Foreign-Country Money Judgments Recognition Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24_500 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], true⟩,
    ⟨⟨x38, "1/a", some 1⟩, [⟨.definition, "gender-affirming treatment", "prescribed treatment for sex-gender incongruence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b", some 2⟩, [⟨.definition, "reproductive health", "reproductive processes functions and systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/c", some 3⟩, [⟨.definition, "reproductive health care", "health care and medical services for reproduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 4⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 5⟩, [⟨.effect, "out-of-state action law", "contrary to Oregon public policy", ["action for receiving covered care"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 6⟩, [⟨.effect, "out-of-state action law", "contrary to Oregon public policy", ["action for providing covered care"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 7⟩, [⟨.effect, "out-of-state action law", "contrary to Oregon public policy", ["action for aiding covered care"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 8⟩, [⟨.prohibition, "person", "request subpoena related to permitted health care", [], ["declaration of qualifying tort contract action"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/a", some 9⟩, [⟨.procedure, "person requesting subpoena", "declare out-of-state patient action exists", [], ["permitted health care subpoena ban"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 10⟩, [⟨.procedure, "person requesting subpoena", "declare out-of-state contract action exists", [], ["permitted health care subpoena ban"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s24_105, c_s24_115, c_s24_125, c_s24_129, c_s24_135, c_s24_140, c_s24_150, c_s24_155, c_s24_165, c_s24_175, c_s24_190, c_s24_260, c_s24_265, c_s24_270, c_s24_275, c_s24_280, c_s24_285, c_s24_290, c_s24_295, c_s24_300, c_s24_305, c_s24_310, c_s24_315, c_s24_320, c_s24_325, c_s24_330, c_s24_335, c_s24_350, c_s24_355, c_s24_360, c_s24_365, c_s24_370, c_s24_375, c_s24_380, c_s24_385, c_s24_390, c_s24_395, c_s24_400, c_s24_500]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s24_105, c_s24_115, c_s24_125, c_s24_129, c_s24_135, c_s24_140, c_s24_150, c_s24_155, c_s24_165, c_s24_175, c_s24_190, c_s24_260, c_s24_265, c_s24_270, c_s24_275, c_s24_280, c_s24_285, c_s24_290, c_s24_295, c_s24_300, c_s24_305, c_s24_310, c_s24_315, c_s24_320, c_s24_325, c_s24_330, c_s24_335, c_s24_350, c_s24_355, c_s24_360, c_s24_365, c_s24_370, c_s24_375, c_s24_380, c_s24_385, c_s24_390, c_s24_395, c_s24_400, c_s24_500].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T24.N0
