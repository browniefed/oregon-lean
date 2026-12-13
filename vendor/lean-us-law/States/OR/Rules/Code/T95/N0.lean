import UsLaw.Kernel.Norm
import States.OR.Code.T95.S0

namespace States.OR.Rules.Code.T95.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T95.«s95.200»
noncomputable abbrev x1 : Sec := States.OR.Code.T95.«s95.210»
noncomputable abbrev x2 : Sec := States.OR.Code.T95.«s95.220»
noncomputable abbrev x3 : Sec := States.OR.Code.T95.«s95.230»
noncomputable abbrev x4 : Sec := States.OR.Code.T95.«s95.240»
noncomputable abbrev x5 : Sec := States.OR.Code.T95.«s95.250»
noncomputable abbrev x6 : Sec := States.OR.Code.T95.«s95.260»
noncomputable abbrev x7 : Sec := States.OR.Code.T95.«s95.270»
noncomputable abbrev x8 : Sec := States.OR.Code.T95.«s95.280»
noncomputable abbrev x9 : Sec := States.OR.Code.T95.«s95.283»
noncomputable abbrev x10 : Sec := States.OR.Code.T95.«s95.286»
noncomputable abbrev x11 : Sec := States.OR.Code.T95.«s95.290»
noncomputable abbrev x12 : Sec := States.OR.Code.T95.«s95.300»
noncomputable abbrev x13 : Sec := States.OR.Code.T95.«s95.305»
noncomputable abbrev x14 : Sec := States.OR.Code.T95.«s95.310»

noncomputable def c_s95_200 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "affiliate", "person owning 20 percent voting securities", [], ["fiduciary without sole discretion", "debt pledge"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 4⟩, [⟨.definition, "affiliate", "organization 20 percent debtor-owned or held", [], ["fiduciary without sole discretion", "debt pledge"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/A", some 5⟩, [], true⟩,
    ⟨⟨x0, "1/b/B", some 6⟩, [], true⟩,
    ⟨⟨x0, "1/c", some 7⟩, [⟨.definition, "affiliate", "person debtor operates or controls", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 8⟩, [⟨.definition, "affiliate", "person operating debtor or controlling debtor assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 9⟩, [⟨.definition, "asset", "property of debtor", [], ["valid lien", "exempt", "non-debtor entirety"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 10⟩, [], true⟩,
    ⟨⟨x0, "2/b", some 11⟩, [], true⟩,
    ⟨⟨x0, "2/c", some 12⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 14⟩, [⟨.definition, "claim", "right to payment whether liquidated, contingent, disputed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 15⟩, [⟨.effect, "claim for relief", "does not have meaning of claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 16⟩, [⟨.definition, "creditor", "person that has a claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 17⟩, [⟨.definition, "debt", "liability on a claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 18⟩, [⟨.definition, "debtor", "person that is liable on a claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 19⟩, [⟨.definition, "electronic", "relating to electrical, digital or similar technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 20⟩, [], true⟩,
    ⟨⟨x0, "8/a", some 21⟩, [⟨.definition, "insider", "relative, partner, partnership, or controlled corporation", ["debtor is individual"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/a/A", some 22⟩, [], true⟩,
    ⟨⟨x0, "8/a/B", some 23⟩, [], true⟩,
    ⟨⟨x0, "8/a/C", some 24⟩, [], true⟩,
    ⟨⟨x0, "8/a/D", some 25⟩, [], true⟩,
    ⟨⟨x0, "8/b", some 26⟩, [⟨.definition, "insider", "director, officer, controlling person, partnership, relative", ["debtor is corporation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/b/A", some 27⟩, [], true⟩,
    ⟨⟨x0, "8/b/B", some 28⟩, [], true⟩,
    ⟨⟨x0, "8/b/C", some 29⟩, [], true⟩,
    ⟨⟨x0, "8/b/D", some 30⟩, [], true⟩,
    ⟨⟨x0, "8/b/E", some 31⟩, [], true⟩,
    ⟨⟨x0, "8/b/F", some 32⟩, [], true⟩,
    ⟨⟨x0, "8/c", some 33⟩, [⟨.definition, "insider", "general partner, relative, partnership, controlling person", ["debtor is partnership"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/c/A", some 34⟩, [], true⟩,
    ⟨⟨x0, "8/c/B", some 35⟩, [], true⟩,
    ⟨⟨x0, "8/c/C", some 36⟩, [], true⟩,
    ⟨⟨x0, "8/c/D", some 37⟩, [], true⟩,
    ⟨⟨x0, "8/c/E", some 38⟩, [], true⟩,
    ⟨⟨x0, "8/d", some 39⟩, [⟨.definition, "insider", "member, manager, or controlling person", ["debtor is LLC or business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/d/A", some 40⟩, [], true⟩,
    ⟨⟨x0, "8/d/B", some 41⟩, [], true⟩,
    ⟨⟨x0, "8/e", some 42⟩, [⟨.definition, "insider", "affiliate or insider of affiliate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/f", some 43⟩, [⟨.definition, "insider", "managing agent of debtor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 44⟩, [⟨.definition, "lien", "charge or interest in property securing debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 45⟩, [⟨.definition, "organization", "person other than an individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 46⟩, [⟨.definition, "person", "individual, organization, government, trust, or commercial entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 47⟩, [⟨.definition, "property", "anything that may be subject of ownership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 48⟩, [⟨.definition, "record", "information inscribed or retrievably stored", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 49⟩, [⟨.definition, "relative", "individual related within third degree, or spouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 50⟩, [⟨.definition, "sign", "authenticate or adopt record with symbol", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a", some 51⟩, [], true⟩,
    ⟨⟨x0, "15/b", some 52⟩, [], true⟩,
    ⟨⟨x0, "16", some 53⟩, [⟨.definition, "transfer", "every mode of disposing of an asset", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 54⟩, [⟨.definition, "valid lien", "lien effective against subsequent judicial lien", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54]⟩

noncomputable def c_s95_210 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "debtor", "insolvent if debts exceed assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "debtor", "rebuttably presumed insolvent", ["generally not paying debts as due"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "assets", "exclude fraudulently transferred, concealed, voidable property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.effect, "debts", "exclude obligations secured by non-asset property", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s95_220 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "value", "given if property exchanged or debt satisfied", [], ["unperformed nonbusiness support promise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "person", "gives reasonably equivalent value", ["regularly conducted, noncollusive foreclosure sale"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "transfer", "made for present value", ["exchange intended and substantially contemporaneous"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s95_230 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.effect, "transfer or obligation", "voidable as to creditor", ["debtor had actual fraudulent intent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.effect, "transfer or obligation", "voidable as to creditor", ["no reasonably equivalent value", "unreasonably small assets or debt beyond ability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x3, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x3, "2", some 5⟩, [⟨.procedure, "court", "may consider enumerated factors for intent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x3, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x3, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x3, "2/d", some 9⟩, [], true⟩,
    ⟨⟨x3, "2/e", some 10⟩, [], true⟩,
    ⟨⟨x3, "2/f", some 11⟩, [], true⟩,
    ⟨⟨x3, "2/g", some 12⟩, [], true⟩,
    ⟨⟨x3, "2/h", some 13⟩, [], true⟩,
    ⟨⟨x3, "2/i", some 14⟩, [], true⟩,
    ⟨⟨x3, "2/j", some 15⟩, [], true⟩,
    ⟨⟨x3, "2/k", some 16⟩, [], true⟩,
    ⟨⟨x3, "3", some 17⟩, [⟨.duty, "creditor", "prove claim elements by preponderance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s95_240 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "transfer or obligation", "voidable as to present creditor", ["no equivalent value", "debtor insolvent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "transfer", "voidable as to present creditor", ["insider antecedent debt", "debtor insolvent", "insider knowledge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "creditor", "prove claim elements by preponderance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s95_250 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.effect, "real property transfer", "made when perfected against good-faith purchaser", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.effect, "non-real property transfer", "made when perfected against contract creditor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.effect, "unperfected transfer", "deemed made immediately before action commenced", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.effect, "non-recordable transfer", "made when effective between parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.effect, "transfer", "not made until debtor acquires rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [], true⟩,
    ⟨⟨x5, "5/a", some 7⟩, [⟨.effect, "oral obligation", "incurred when effective between parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 8⟩, [⟨.effect, "record obligation", "incurred when signed record delivered", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s95_260 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.right, "creditor", "avoid transfer or obligation", [], ["limitations in ORS 95.270"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.right, "creditor", "obtain attachment or provisional remedy", [], ["limitations in ORS 95.270"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x6, "1/c/A", some 4⟩, [⟨.power, "court", "issue injunction against further disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c/B", some 5⟩, [⟨.power, "court", "appoint receiver for transferred asset or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c/C", some 6⟩, [⟨.power, "court", "grant other necessary relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 7⟩, [⟨.power, "creditor", "levy execution on transferred asset", ["judgment obtained", "court orders"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s95_270 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.exemption, "transfer or obligation", "not voidable under ORS 95.230(1)(a)", ["taken in good faith and equivalent value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.right, "creditor", "recover judgment for asset value or claim", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/A", some 3⟩, [⟨.effect, "judgment", "may be entered against first transferee or beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/B", some 4⟩, [⟨.effect, "judgment", "may be entered against subsequent transferee", [], ["good-faith transferee for value or successors"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/B/i", some 5⟩, [], true⟩,
    ⟨⟨x7, "2/a/B/ii", some 6⟩, [], true⟩,
    ⟨⟨x7, "2/b", some 7⟩, [⟨.effect, "recovery under ORS 95.260", "available only against designated persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 8⟩, [⟨.effect, "judgment based on value", "equal to value of asset at transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 9⟩, [⟨.right, "good-faith transferee or obligee", "retain lien, enforce obligation, or reduce liability", [], [], "", "extent of value given", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 10⟩, [], true⟩,
    ⟨⟨x7, "4/b", some 11⟩, [], true⟩,
    ⟨⟨x7, "4/c", some 12⟩, [], true⟩,
    ⟨⟨x7, "5", some 13⟩, [], true⟩,
    ⟨⟨x7, "5/a", some 14⟩, [⟨.exemption, "transfer", "not voidable", ["default termination of lease pursuant to terms"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 15⟩, [⟨.exemption, "transfer", "not voidable", ["enforcement of security interest under ORS 79A"], ["acceptance of collateral in satisfaction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 16⟩, [], true⟩,
    ⟨⟨x7, "6/a", some 17⟩, [⟨.exemption, "transfer", "not voidable under ORS 95.240(2)", ["insider gave new post-transfer value"], ["secured by unavoidable lien"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/b", some 18⟩, [⟨.exemption, "transfer", "not voidable under ORS 95.240(2)", ["ordinary course of business affairs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/c", some 19⟩, [⟨.exemption, "transfer", "not voidable under ORS 95.240(2)", ["good-faith effort to rehabilitate debtor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 20⟩, [], true⟩,
    ⟨⟨x7, "7/a", some 21⟩, [⟨.duty, "invoking party", "prove applicability of subsections (1), (4), (5), (6)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b", some 22⟩, [⟨.duty, "creditor", "prove elements of subsection (2) or (3)", [], ["paragraphs (c) and (d)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/c", some 23⟩, [⟨.duty, "transferee", "prove applicability of good-faith defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/d", some 24⟩, [⟨.duty, "party seeking adjustment", "prove adjustment under subsection (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 25⟩, [⟨.effect, "standard of proof", "preponderance of the evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s95_280 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "claim under ORS 95.230(1)(a)", "extinguished", [], ["action brought within four years", "action brought within one year of discovery"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "claim under ORS 95.230(1)(b) or 95.240(1)", "extinguished", [], ["action brought within four years"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "claim under ORS 95.240(2)", "extinguished", [], ["action brought within one year"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s95_283 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "claim under ORS 95.200 to 95.310", "governed by law of debtor's jurisdiction", [], [], "at transfer or obligation", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.effect, "individual debtor", "located at principal residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.effect, "organization debtor with one place", "located at place of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.effect, "organization debtor with multiple places", "located at chief executive office", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s95_286 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "series organization and protected series", "is a separate person", [], [], "", "", "ORS 95.200 to 95.310", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.definition, "protected series", "arrangement with characteristics in paragraph (b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.definition, "series organization", "organization having specified series characteristics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b/A", some 4⟩, [⟨.effect, "organization organic record", "provides for series and identifying records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b/B", some 5⟩, [⟨.effect, "debt of protected series", "enforceable against series property only", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b/C", some 6⟩, [⟨.effect, "debt of organization", "enforceable against organization property only", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s95_290 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "principles of law and equity", "supplement provisions of ORS 95.200-95.310", [], ["displaced by ORS 95.200 to 95.310"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s95_300 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.purpose, "ORS 95.200 to 95.310", "make uniform law among enacting states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s95_305 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "ORS 95.200 to 95.310", "supersedes E-SIGN Act", [], ["15 USC 7001(c)", "electronic notices in 7003(b)"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s95_310 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "ORS 95.200 to 95.310", "cited as Uniform Voidable Transactions Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s95_200, c_s95_210, c_s95_220, c_s95_230, c_s95_240, c_s95_250, c_s95_260, c_s95_270, c_s95_280, c_s95_283, c_s95_286, c_s95_290, c_s95_300, c_s95_305, c_s95_310]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s95_200, c_s95_210, c_s95_220, c_s95_230, c_s95_240, c_s95_250, c_s95_260, c_s95_270, c_s95_280, c_s95_283, c_s95_286, c_s95_290, c_s95_300, c_s95_305, c_s95_310].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T95.N0
