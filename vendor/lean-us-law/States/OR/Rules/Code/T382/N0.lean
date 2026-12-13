import UsLaw.Kernel.Norm
import States.OR.Code.T382.S0

namespace States.OR.Rules.Code.T382.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T382.«s382.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T382.«s382.205»
noncomputable abbrev x2 : Sec := States.OR.Code.T382.«s382.305»
noncomputable abbrev x3 : Sec := States.OR.Code.T382.«s382.310»
noncomputable abbrev x4 : Sec := States.OR.Code.T382.«s382.315»
noncomputable abbrev x5 : Sec := States.OR.Code.T382.«s382.325»
noncomputable abbrev x6 : Sec := States.OR.Code.T382.«s382.330»
noncomputable abbrev x7 : Sec := States.OR.Code.T382.«s382.335»
noncomputable abbrev x8 : Sec := States.OR.Code.T382.«s382.340»
noncomputable abbrev x9 : Sec := States.OR.Code.T382.«s382.345»
noncomputable abbrev x10 : Sec := States.OR.Code.T382.«s382.350»
noncomputable abbrev x11 : Sec := States.OR.Code.T382.«s382.355»
noncomputable abbrev x12 : Sec := States.OR.Code.T382.«s382.360»
noncomputable abbrev x13 : Sec := States.OR.Code.T382.«s382.365»
noncomputable abbrev x14 : Sec := States.OR.Code.T382.«s382.370»
noncomputable abbrev x15 : Sec := States.OR.Code.T382.«s382.375»
noncomputable abbrev x16 : Sec := States.OR.Code.T382.«s382.380»
noncomputable abbrev x17 : Sec := States.OR.Code.T382.«s382.385»
noncomputable abbrev x18 : Sec := States.OR.Code.T382.«s382.390»
noncomputable abbrev x19 : Sec := States.OR.Code.T382.«s382.395»
noncomputable abbrev x20 : Sec := States.OR.Code.T382.«s382.400»
noncomputable abbrev x21 : Sec := States.OR.Code.T382.«s382.405»
noncomputable abbrev x22 : Sec := States.OR.Code.T382.«s382.410»
noncomputable abbrev x23 : Sec := States.OR.Code.T382.«s382.415»
noncomputable abbrev x24 : Sec := States.OR.Code.T382.«s382.420»
noncomputable abbrev x25 : Sec := States.OR.Code.T382.«s382.425»
noncomputable abbrev x26 : Sec := States.OR.Code.T382.«s382.505»

noncomputable def c_s382_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "county court", "includes board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_205 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "county court", "apply unappropriated treasury moneys for bridges", ["ORS 368.705 money expended", "emergency arises"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_305 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Multnomah County Board of Commissioners", "operate and maintain specified Willamette River bridges", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "City of Portland", "surrender possession and control of bridges", [], ["ORS 382.310 to 382.330"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.definition, "bridge", "the bridges and parts thereof", [], [], "", "", "ORS 382.305 to 382.330", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s382_310 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "Multnomah County Commissioners", "maintain, repair and operate bridges and approaches", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Multnomah County Commissioners", "contract for lighting of bridges and approaches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "Multnomah County Commissioners", "operate, maintain, repair city-owned or leased bridges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 4⟩, [⟨.power, "Multnomah County Commissioners", "employ, hire and discharge bridge workers", [], [], "", "", "at county cost and expense", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 5⟩, [⟨.power, "Multnomah County Commissioners", "make rules for bridge operation and maintenance", [], [], "", "", "subject to Portland charter police power", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 6⟩, [⟨.power, "Multnomah County Commissioners", "lease upper decks for public highway, streetcars", [], [], "", "", "Willamette River bridges in Portland", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 7⟩, [], true⟩,
    ⟨⟨x3, "4/a", some 8⟩, [⟨.power, "Multnomah County Commissioners", "establish and collect tolls", [], [], "", "", "bridges under ORS 810.010 jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 9⟩, [⟨.power, "Multnomah County Commissioners", "establish and collect tolls", [], [], "", "", "bridges operated under section and 382.305", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s382_315 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Multnomah County Commissioners", "agree with public service corporation on terms", ["county leases bridge deck", "corporation operates streetcars"], [], "", "", "", [], ""⟩,
        ⟨.effect, "compensation amount", "same as Portland charges other corporations", ["county and corporation cannot agree"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_325 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "City of Portland", "regulate traffic upon Portland-constructed bridges and approaches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "City of Portland", "lay and maintain rails and tracks", [], [], "", "", "Portland-constructed bridges and approaches", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "City of Portland", "provide for streetcars, passenger transport on bridges", [], [], "", "", "Portland-constructed bridges and approaches", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.power, "City of Portland", "contract and grant franchises for bridge use", [], [], "", "", "bridges under ORS 810.010 jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.power, "City of Portland", "contract and charge rents for bridge use", [], [], "", "", "bridges under ORS 810.010 jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.power, "City of Portland", "exercise residual powers over bridges and approaches", [], ["powers expressly conferred on Multnomah County"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s382_330 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Multnomah County Commissioners", "operate, maintain, repair Adams-Glisan Street bridge", [], [], "", "", "subject to 1912 lease", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "Multnomah County Commissioners", "lease upper deck for public highway, streetcars", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "City of Portland", "fix and receive compensation from corporation", ["no agreement prior to February 25, 1913"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s382_335 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "Board of county commissioners", "Board of County Commissioners of Multnomah County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.definition, "Construct", "repair, maintain, improve or similar words", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.definition, "Construction", "repair, maintenance, improvement, reconstruction or similar words", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s382_340 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "bridges over Willamette River and Slough", "are permanent roads including approaches and viaducts", [], [], "", "", "Portland and Multnomah County", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_345 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Multnomah County", "borrow money and issue bonds for bridges", [], [], "", "", "Willamette River and Slough", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_350 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Multnomah County Commissioners", "order bond election for bridge construction", ["10 percent electors petition filed", "debt under 6% assessed value"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Multnomah County Commissioners", "disregard petition", ["permanent road debt exceeds 6% assessed valuation"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_355 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "petitioner", "file petition with clerk; present to commissioners", [], [], "at or before next regular session", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Multnomah County Commissioners", "examine petition; order special election", ["petition conforms to ORS 382.350 and 382.370"], [], "election 30 to 40 days after order; 90 days of filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "Multnomah County Commissioners", "enter order declaring defects and refusing election", ["petition fails ORS 382.350 or 382.370"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s382_360 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.prohibition, "any person", "appeal from order under ORS 382.355(2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.right, "petitioner", "appeal ORS 382.355(3) order to circuit court", [], [], "within 10 days after entry", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "circuit court", "direct commissioners to proceed or affirm order", [], [], "", "", "no appeal from circuit court judgment", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s382_365 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "ORS 382.345 bonds", "issued only upon majority approval at election", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_370 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "bridge bond petitions, notices, ballots", "substantially conform to ORS 381.440 form", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_375 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.permission, "Multnomah County Commissioners", "hold bond elections at general election or any time", [], [], "", "", "subject to ORS 382.355(2)", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "state general and special election laws", "apply to ORS 382.335 to 382.425 elections", [], ["in conflict with ORS 382.335 to 382.425"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s382_380 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Multnomah County Commissioners", "enter journal order declaring majority vote result", ["majority of electors vote in favor"], [], "", "", "", [], ""⟩,
        ⟨.effect, "commissioners journal order", "conclusive as to regularity of proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_385 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "Multnomah County Commissioners", "submit bond question on own motion", [], [], "at general election; order at least 40 days prior", "", "", [], ""⟩,
        ⟨.duty, "Multnomah County Commissioners", "submit question in same manner as on petition", [], [], "after entering order", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_390 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Multnomah County Commissioners", "arrange to issue and sell authorized bonds", [], [], "30 days after order or contest determination", "", "", [], ""⟩,
        ⟨.power, "Multnomah County Commissioners", "arrange form, details and sale of bonds", [], [], "", "", "consistently with ORS 382.335 to 382.425", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_395 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.effect, "ORS 382.345 bonds", "denominations of $100 to $1,000", [], [], "", "$100 to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.effect, "ORS 382.345 bonds", "term not to exceed 30 years", [], [], "", "max 30 years", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.power, "Multnomah County Commissioners", "determine interest rate payable semiannually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.effect, "ORS 382.345 bonds", "have interest coupon for each payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/e", some 5⟩, [⟨.duty, "commissioners chair and county clerk", "sign bonds; printed facsimile signatures on coupons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/f", some 6⟩, [⟨.effect, "ORS 382.345 bonds", "sealed with seal of county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/g", some 7⟩, [⟨.duty, "county treasurer", "certify registration on bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/h", some 8⟩, [⟨.effect, "ORS 382.345 bonds", "issued in series and mature serially", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 9⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 10⟩, [⟨.effect, "bonds and coupons", "lithographed or printed on good bond paper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 11⟩, [⟨.effect, "bonds and coupons", "payable to bearer in legal tender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 12⟩, [⟨.duty, "county treasurer", "pay bonds upon presentation at office or NYC agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 13⟩, [⟨.power, "Multnomah County Commissioners", "determine denominations, maturity dates and interest dates", [], [], "", "", "subject to subsections (1) and (2)", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s382_400 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "county treasurer", "keep register of bonds issued or sold", [], [], "", "", "ORS 382.335 to 382.425", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_405 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Multnomah County Commissioners", "advertise bond sale in specified newspapers", [], [], "for two weeks before sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "bidder", "submit sealed bid with 5 percent certified check", [], [], "", "5% of bid", "", [], ""⟩,
        ⟨.power, "Multnomah County Commissioners", "reject any and all bids", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.prohibition, "Multnomah County Commissioners", "sell bonds below par or for non-cash", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s382_410 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "county treasurer", "deposit bond proceeds into special bridge fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Multnomah County Commissioners", "disburse proceeds only for bond issuance purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_415 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Multnomah County Commissioners", "levy annual tax sufficient to pay bonds and interest", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay principal and interest from tax proceeds", [], [], "", "", "to bearer or NYC fiscal agency", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "Multnomah County Commissioners", "apply motor license fund proceeds to bond payments", [], [], "", "", "in annual budget", [], ""⟩,
        ⟨.effect, "authorized tax levy", "reduced by motor license fund amount applied", ["motor license fund option exercised"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s382_420 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.effect, "completed bridge", "title and control vested in Multnomah County", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_425 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "Multnomah County Clerk", "is clerk of commissioners for bond proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Multnomah County Clerk", "record all bridge and bond proceedings in books", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s382_505 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "incorporated city", "erect and maintain bridges across water", [], [], "", "", "", [], ""⟩,
        ⟨.power, "incorporated city", "seek United States Government approval for bridges", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s382_005, c_s382_205, c_s382_305, c_s382_310, c_s382_315, c_s382_325, c_s382_330, c_s382_335, c_s382_340, c_s382_345, c_s382_350, c_s382_355, c_s382_360, c_s382_365, c_s382_370, c_s382_375, c_s382_380, c_s382_385, c_s382_390, c_s382_395, c_s382_400, c_s382_405, c_s382_410, c_s382_415, c_s382_420, c_s382_425, c_s382_505]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s382_005, c_s382_205, c_s382_305, c_s382_310, c_s382_315, c_s382_325, c_s382_330, c_s382_335, c_s382_340, c_s382_345, c_s382_350, c_s382_355, c_s382_360, c_s382_365, c_s382_370, c_s382_375, c_s382_380, c_s382_385, c_s382_390, c_s382_395, c_s382_400, c_s382_405, c_s382_410, c_s382_415, c_s382_420, c_s382_425, c_s382_505].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T382.N0
