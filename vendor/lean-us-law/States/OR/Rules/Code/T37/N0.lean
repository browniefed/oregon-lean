import UsLaw.Kernel.Norm
import States.OR.Code.T37.S0

namespace States.OR.Rules.Code.T37.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T37.«s37.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T37.«s37.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T37.«s37.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T37.«s37.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T37.«s37.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T37.«s37.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T37.«s37.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T37.«s37.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T37.«s37.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T37.«s37.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T37.«s37.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T37.«s37.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T37.«s37.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T37.«s37.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T37.«s37.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T37.«s37.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T37.«s37.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T37.«s37.180»
noncomputable abbrev x18 : Sec := States.OR.Code.T37.«s37.190»
noncomputable abbrev x19 : Sec := States.OR.Code.T37.«s37.200»
noncomputable abbrev x20 : Sec := States.OR.Code.T37.«s37.210»
noncomputable abbrev x21 : Sec := States.OR.Code.T37.«s37.220»
noncomputable abbrev x22 : Sec := States.OR.Code.T37.«s37.230»
noncomputable abbrev x23 : Sec := States.OR.Code.T37.«s37.240»
noncomputable abbrev x24 : Sec := States.OR.Code.T37.«s37.250»
noncomputable abbrev x25 : Sec := States.OR.Code.T37.«s37.260»
noncomputable abbrev x26 : Sec := States.OR.Code.T37.«s37.270»
noncomputable abbrev x27 : Sec := States.OR.Code.T37.«s37.280»
noncomputable abbrev x28 : Sec := States.OR.Code.T37.«s37.290»
noncomputable abbrev x29 : Sec := States.OR.Code.T37.«s37.300»
noncomputable abbrev x30 : Sec := States.OR.Code.T37.«s37.310»
noncomputable abbrev x31 : Sec := States.OR.Code.T37.«s37.320»
noncomputable abbrev x32 : Sec := States.OR.Code.T37.«s37.330»
noncomputable abbrev x33 : Sec := States.OR.Code.T37.«s37.340»
noncomputable abbrev x34 : Sec := States.OR.Code.T37.«s37.350»
noncomputable abbrev x35 : Sec := States.OR.Code.T37.«s37.360»
noncomputable abbrev x36 : Sec := States.OR.Code.T37.«s37.370»
noncomputable abbrev x37 : Sec := States.OR.Code.T37.«s37.380»
noncomputable abbrev x38 : Sec := States.OR.Code.T37.«s37.390»
noncomputable abbrev x39 : Sec := States.OR.Code.T37.«s37.400»
noncomputable abbrev x40 : Sec := States.OR.Code.T37.«s37.410»

noncomputable def c_s37_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.other, "person citing", "cite ORS 37.020 to 37.410 as Code", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s37_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "receivership", "court appointing person to manage property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s37_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x2, "1/a/A", some 2⟩, [⟨.definition, "affiliate", "companion of an individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/B", some 3⟩, [⟨.definition, "affiliate", "lineal ancestor or descendant or companion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/C", some 4⟩, [⟨.definition, "affiliate", "companion of lineal ancestor or descendant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/D", some 5⟩, [⟨.definition, "affiliate", "sibling, relative or their companion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/E", some 6⟩, [⟨.definition, "affiliate", "individual occupying residence of individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 7⟩, [], true⟩,
    ⟨⟨x2, "1/b/A", some 8⟩, [⟨.definition, "affiliate", "controlling, controlled or commonly controlled person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b/B", some 9⟩, [⟨.definition, "affiliate", "officer, manager, employee or fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b/C", some 10⟩, [⟨.definition, "affiliate", "companion or co-occupant of individual described", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 11⟩, [⟨.definition, "companion", "spouse or domestic partner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 12⟩, [⟨.definition, "domestic relations suit", "term as defined in ORS 107.510", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 13⟩, [⟨.definition, "entity", "person other than a natural person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 14⟩, [⟨.definition, "estate", "entirety of appointed property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 15⟩, [], true⟩,
    ⟨⟨x2, "6/a", some 16⟩, [⟨.definition, "executory contract", "contract where failure breaches and excuses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 17⟩, [⟨.definition, "executory contract", "contract with unexercised option to perform", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 18⟩, [⟨.definition, "foreign action", "action in court outside this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 19⟩, [], true⟩,
    ⟨⟨x2, "8/a", some 20⟩, [⟨.definition, "insolvency", "debts exceed fair property valuation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/a/A", some 21⟩, [], true⟩,
    ⟨⟨x2, "8/a/B", some 22⟩, [], true⟩,
    ⟨⟨x2, "8/b", some 23⟩, [⟨.definition, "insolvency", "generally not paying debts when due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 24⟩, [⟨.definition, "interested person", "person with claim against owner/property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 25⟩, [⟨.definition, "lien", "charge or interest securing debt performance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 26⟩, [⟨.definition, "owner", "person over whose property receiver appointed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12", some 27⟩, [], true⟩,
    ⟨⟨x2, "12/a", some 28⟩, [⟨.definition, "party", "person named in action caption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12/b", some 29⟩, [⟨.definition, "party", "signatory to a contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "13", some 30⟩, [⟨.definition, "person", "individual, business entity or governmental entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "14", some 31⟩, [⟨.definition, "property", "all rights and interests in property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "15", some 32⟩, [⟨.definition, "receiver", "court's agent appointed to manage property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "16", some 33⟩, [⟨.definition, "receivership", "action in which receiver is appointed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "17", some 34⟩, [], true⟩,
    ⟨⟨x2, "17/a", some 35⟩, [⟨.definition, "residential property", "four or fewer units, owner-occupied", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "17/b", some 36⟩, [⟨.definition, "residential property", "real property primarily used as residential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "18", some 37⟩, [⟨.definition, "security interest", "lien created by agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19", some 38⟩, [⟨.definition, "special notice list", "notice list maintained under ORS 37.160", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "20", some 39⟩, [⟨.definition, "state agency", "term as defined in ORS 36.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "21", some 40⟩, [⟨.definition, "utility", "person providing Public Utility Commission service", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s37_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "Oregon Receivership Code", "applies to receiverships in this state", [], ["authorized agency appointment", "federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.power, "state agency or officer", "elect Receivership Code governing appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.effect, "Oregon Receivership Code", "controls over conflicting state laws", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s37_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.prohibition, "court", "appoint receiver over personal household property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.prohibition, "court", "appoint receiver over exempt execution property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.prohibition, "court", "appoint receiver over sole-benefit power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.prohibition, "court", "appoint receiver over trust property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 5⟩, [⟨.power, "court", "appoint receiver over household property", [], [], "", "", "domestic relations suit", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.power, "court", "appoint receiver over nonexempt property interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s37_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.power, "court", "appoint receiver before judgment", ["property or rents in danger"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.power, "court", "appoint receiver after judgment", ["necessary to effectuate judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.power, "court", "appoint receiver after judgment", ["preserve property or unsatisfied execution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.power, "court", "appoint receiver in fraudulent transfer action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x5, "1/e/A", some 6⟩, [⟨.power, "court", "appoint receiver over attached perishable property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e/B", some 7⟩, [⟨.power, "court", "appoint receiver over attached abandoned property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/f", some 8⟩, [⟨.power, "court", "appoint receiver after judgment to preserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/g", some 9⟩, [⟨.power, "court", "appoint receiver over dissolved/insolvent entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/h", some 10⟩, [⟨.power, "court", "appoint receiver when required by statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/i", some 11⟩, [⟨.power, "court", "appoint receiver to secure justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 12⟩, [⟨.power, "court", "consider contract appointment provision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 13⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 14⟩, [⟨.duty, "court in this state", "appoint foreign receiver over state property", ["eligible and motion filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 15⟩, [⟨.duty, "court in this state", "give effect to foreign court orders", [], ["manifestly unjust or inequitable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 16⟩, [⟨.effect, "venue", "county of receiver office or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 18⟩, [⟨.duty, "court", "reasonably describe property in appointment order", ["appointed over partial property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 19⟩, [⟨.power, "court", "appoint receiver over all property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/c", some 20⟩, [⟨.effect, "order lacking property description", "construed as over all property", [], ["property under ORS 37.050"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 21⟩, [⟨.power, "court", "condition appointment on giving of security", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s37_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "person", "serve as receiver", [], ["unauthorized entity", "moral turpitude crime", "sheriff"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x6, "2", some 4⟩, [⟨.power, "court", "require specific individual appear for entity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s37_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "prospective receiver", "disclose conflicts and affirm under oath", [], [], "before appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x7, "2", some 6⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s37_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "court", "require receiver post faithful performance bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.power, "court", "require alternative security instead of bond", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "remit accrued interest on discharge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.power, "court", "require receiver carry insurance policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 6⟩, [⟨.power, "receiver", "charge cost of security against estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 7⟩, [⟨.power, "court", "authorize receiver act before posting security", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s37_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], false⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.effect, "appointing court", "exclusive authority over receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.effect, "appointing court", "exclusive jurisdiction over estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.effect, "appointing court", "exclusive jurisdiction over estate controversies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.prohibition, "appointing court", "exercise authority over another court's property", [], ["permitted by that court"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s37_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "receiver", "collect and protect estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "receiver", "operate business in ordinary course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.power, "receiver", "incur unsecured debt in ordinary course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.power, "receiver", "assert owner's rights and claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [⟨.power, "receiver", "assert creditor claims under fraudulent transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [⟨.power, "receiver", "seek instruction from court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/g", some 7⟩, [⟨.power, "receiver", "subpoena person for examination or records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/h", some 8⟩, [⟨.power, "receiver", "engage and compensate professionals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/i", some 9⟩, [⟨.power, "receiver", "apply for ancillary receivership out-of-state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/j", some 10⟩, [⟨.power, "receiver", "incur debt outside ordinary course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/k", some 11⟩, [⟨.power, "receiver", "make improvements to estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/L", some 12⟩, [⟨.power, "receiver", "use or transfer property outside course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/m", some 13⟩, [⟨.power, "receiver", "assume executory contract of owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/n", some 14⟩, [⟨.power, "receiver", "pay compensation to receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/o", some 15⟩, [⟨.power, "receiver", "determine whether to establish claims procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/p", some 16⟩, [⟨.power, "receiver", "allow or disallow creditor claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/q", some 17⟩, [⟨.power, "receiver", "make distribution of estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/r", some 18⟩, [⟨.power, "receiver", "take other action authorized by Code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/s", some 19⟩, [⟨.power, "receiver", "take action reasonably necessary for justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 20⟩, [⟨.power, "court", "limit, expand or modify receiver's powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 21⟩, [⟨.effect, "receiver", "possesses statutory and court-conferred powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s37_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "receiver", "notify taxing and regulatory agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "receiver", "comply with applicable law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "receiver", "record appointment order and legal description", ["appointed over real property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.power, "court", "impose, limit, expand or modify duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s37_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "person", "turn over estate property on demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "court", "resolve bona fide estate property dispute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.prohibition, "receiver", "demand residential turnover without judicial approval", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "grant residential turnover approval", ["waste, destruction or good cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.permission, "creditor", "retain possessory lien property until protected", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s37_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "debtor", "pay matured debt to receiver", [], ["subject to setoff or recoupment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.prohibition, "debtor", "satisfy debt by payment to owner", ["notice of receiver appointment"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s37_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "owner", "assist and cooperate with receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "owner", "supply information to complete schedules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.duty, "owner", "deliver estate property upon receiver appointment", [], [], "upon appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.duty, "owner", "submit to examination under oath", [], [], "after appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 5⟩, [⟨.effect, "entity controlling individuals", "subject to requirements of section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s37_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "receiver", "maintain master mailing list", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiver", "make mailing list available upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "receiver", "maintain special notice list", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiver", "make special notice list available upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "receiver", "add preferred communication means to list", ["notified by person on list"], [], "", "", "", [], ""⟩,
        ⟨.permission, "person on special list", "notify receiver of communication preference", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def c_s37_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x16, "1/a/A", some 2⟩, [⟨.duty, "person giving notice", "serve notice on all specified persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/B", some 3⟩, [⟨.duty, "person giving notice", "serve notice on special notice list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/C", some 4⟩, [⟨.duty, "person giving notice", "file notice with court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/D", some 5⟩, [⟨.duty, "person giving notice", "file proof of service with court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 6⟩, [⟨.duty, "person giving notice", "notify known directly affected property owners", [], ["provision specifies recipients"], "", "", "", [], ""⟩,
        ⟨.duty, "person giving notice", "comply with paragraphs 1aB to 1aD", [], ["provision specifies recipients"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 7⟩, [⟨.duty, "person giving notice", "give required time notice or 14 days", [], [], "", "14 days", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 9⟩, [⟨.procedure, "person giving notice", "serve non-special-list persons by mail", [], ["court directs otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 10⟩, [⟨.procedure, "person giving notice", "serve special-list persons by preferred means", [], ["court orders otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 12⟩, [⟨.permission, "person", "take action without court authorization", ["notice describes action and procedure", "no objections filed"], ["ORS 37.180"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a/A", some 13⟩, [], true⟩,
    ⟨⟨x16, "4/a/B", some 14⟩, [], true⟩,
    ⟨⟨x16, "4/b", some 15⟩, [⟨.duty, "court", "hear objection and issue order", ["objection filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 16⟩, [⟨.power, "court", "require hearing on any proposed action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 17⟩, [⟨.permission, "person", "move for order authorizing action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 18⟩, [⟨.power, "court", "extend or shorten notice periods", ["good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 19⟩, [⟨.power, "court", "order notice of proposed action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 20⟩, [⟨.power, "court", "grant or deny relief without notice", ["no party harmed or prejudiced"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s37_180 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.prohibition, "receiver", "dispose of real property without order", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.prohibition, "receiver", "transfer property outside ordinary course", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.prohibition, "receiver", "sell co-owner interest without order", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.prohibition, "receiver", "assume executory contract without order", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 5⟩, [⟨.prohibition, "receiver", "incur debt outside ordinary course", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/f", some 6⟩, [⟨.prohibition, "receiver", "settle controversy affecting creditor distribution", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/g", some 7⟩, [⟨.prohibition, "receiver", "disallow claim without court order", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/h", some 8⟩, [⟨.prohibition, "receiver", "terminate receivership without court order", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 9⟩, [⟨.power, "court", "establish conditions permitting action without order", ["burden outweighs materiality of actions"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s37_190 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "receiver", "file schedule of known creditors", [], [], "within 60 days after appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "court", "excuse schedule or order subset schedule", ["unlikely material distributions to unsecured creditors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "receiver", "file true inventory of estate property", [], ["legal claims that are estate property"], "within 60 days after appointment", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s37_200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "receiver", "file monthly report with court", [], ["court orders different reporting period"], "", "", "", [], ""⟩,
        ⟨.procedure, "receiver", "file each report within 30 days", [], [], "within 30 days after period", "", "", [], ""⟩,
        ⟨.procedure, "receiver", "file initial report within 60 days", [], ["court orders different deadline"], "within 60 days after appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.duty, "receiver", "include narrative summary in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.duty, "receiver", "include cash balances in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 4⟩, [⟨.duty, "receiver", "include cash receipts and disbursements statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d", some 5⟩, [⟨.duty, "receiver", "include noncash receipts and payments statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/e", some 6⟩, [⟨.duty, "receiver", "include statement of extra-ordinary-course dispositions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/f", some 7⟩, [⟨.duty, "receiver", "include statement of accounts receivable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/g", some 8⟩, [⟨.duty, "receiver", "include statement of fees and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/h", some 9⟩, [⟨.duty, "receiver", "include tax disclosure statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/i", some 10⟩, [⟨.duty, "receiver", "include other information required by court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s37_210 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "receiver", "set deadline for submission of claims", ["notice provided to known creditors"], [], "", "", "", [], ""⟩,
        ⟨.power, "receiver", "disallow claims submitted after deadline", ["upon court order"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s37_220 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.effect, "order appointing receiver", "operates as stay of actions against owner", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.effect, "order appointing receiver", "operates as stay of judgment enforcement", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.effect, "order appointing receiver", "operates as stay of interference with property", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.effect, "order appointing receiver", "operates as stay of lien creation", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 5⟩, [⟨.effect, "order appointing receiver", "operates as stay of collection acts", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/f", some 6⟩, [⟨.effect, "order appointing receiver", "operates as stay of setoff exercise", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 7⟩, [⟨.effect, "stay under 1a, 1b, 1e", "expires automatically after six months", [], ["stay extended by court order"], "six months after appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 8⟩, [⟨.right, "person stayed", "move court for relief from stay", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "grant relief from stay", ["good cause shown"], [], "", "", "", [], ""⟩,
        ⟨.effect, "motion for relief from stay", "deemed granted if no court action", [], [], "within 60 days after filed", "", "", [], ""⟩,
        ⟨.permission, "person stayed", "move ex parte for expedited hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 9⟩, [⟨.effect, "judgment obtained after appointment", "not a lien against estate property", [], ["receivership terminated before property conveyance"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 10⟩, [], true⟩,
    ⟨⟨x21, "5/a", some 11⟩, [⟨.exemption, "foreclosure initiated by petitioner", "stay does not apply", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/b", some 12⟩, [⟨.exemption, "criminal action against owner", "stay does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/c", some 13⟩, [⟨.exemption, "domestic relations or support proceedings", "stay does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/d", some 14⟩, [⟨.exemption, "perfection of certain property interests", "stay does not apply", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "perfecting party", "file and serve notice on receiver", ["perfection requires seizure or action"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/e", some 15⟩, [⟨.exemption, "police or regulatory action", "stay does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/f", some 16⟩, [⟨.exemption, "non-money regulatory or licensure judgment", "stay does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/g", some 17⟩, [⟨.exemption, "tax liability establishment and appeal", "stay does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 18⟩, [⟨.power, "court", "void act violating stay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 19⟩, [], true⟩,
    ⟨⟨x21, "7/a", some 20⟩, [⟨.power, "court", "award damages, attorney fees and costs", ["person knowingly violates stay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7/b", some 21⟩, [⟨.power, "court", "sanction violation as civil contempt", ["person knowingly violates stay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 22⟩, [⟨.effect, "stay", "expires upon termination of receivership", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s37_230 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.prohibition, "utility", "alter, refuse or discontinue service", [], ["14 days notice given to receiver"], "", "14 days notice", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "court", "prohibit alteration or cessation of service", ["receiver furnishes adequate assurance of payment"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s37_240 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "receiver", "assume executory contract", ["upon order of court"], [], "", "", "", [], ""⟩,
        ⟨.power, "receiver", "reject executory contract", ["after giving notice"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "condition assumption or rejection on terms", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "receiver performance", "does not constitute assumption or agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "receiver", "assume executory contract in entirety", ["receiver assumes contract"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.effect, "assumption liability", "is expense of receivership", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contract rejection", "treated as pre-appointment breach", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "receiver right to possess", "terminates upon contract rejection", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "counterparty to rejected contract", "take steps to terminate contract", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "counterparty to rejected contract", "submit rejection claims within 30 days", [], [], "within 30 days after rejection", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.effect, "power to assume", "unaffected by ipso facto contract provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [], true⟩,
    ⟨⟨x23, "5/a", some 5⟩, [⟨.prohibition, "receiver", "assume contract without counterparty consent", ["applicable law excuses counterparty"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 6⟩, [⟨.prohibition, "receiver", "assume loan or financing contract", ["without counterparty consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/c", some 7⟩, [⟨.prohibition, "receiver", "assume expired executory contract", ["without counterparty consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 8⟩, [⟨.prohibition, "receiver", "assign lease without assuming it", [], ["counterparty consent obtained"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 9⟩, [], true⟩,
    ⟨⟨x23, "7/a", some 10⟩, [], true⟩,
    ⟨⟨x23, "7/a/A", some 11⟩, [⟨.permission, "purchaser, licensee or lessee", "treat rejection as termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/a/B", some 12⟩, [⟨.permission, "purchaser, licensee or lessee", "remain in possession and offset damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/b", some 13⟩, [⟨.right, "purchaser of real property", "receive conveyance deed from receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/c", some 14⟩, [⟨.prohibition, "retaining purchaser, licensee, lessee", "bring other damage claims against receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/d", some 15⟩, [⟨.effect, "terminating purchaser of real property", "has lien for paid purchase price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "8/a", some 17⟩, [⟨.effect, "unassumed executory contract", "deemed rejected", [], [], "180 days after appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "8/b", some 18⟩, [⟨.power, "court", "shorten or extend assumption period", ["good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "9", some 19⟩, [⟨.effect, "section", "does not affect anti-assignment enforceability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19]⟩

noncomputable def c_s37_250 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "receiver", "use property outside ordinary course", ["upon court order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "receiver", "transfer property outside ordinary course", ["upon court order"], [], "", "", "", [], ""⟩,
        ⟨.effect, "property transfer", "free of appointing and subordinate liens", [], ["transfer agreement provides otherwise"], "", "", "", [], ""⟩,
        ⟨.permission, "receiver", "transfer by non-public-auction means", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "prescribe standards to maximize proceeds", ["on motion by party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.effect, "extinguished lien", "attaches to transfer proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.right, "creditor holding lien", "credit bid on transferred property", ["tenders expenses and senior obligations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [⟨.effect, "transfer validity and lien extinguishment", "unaffected by order modification or reversal", [], ["court stayed order before transfer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 5⟩, [⟨.effect, "receiver", "has co-owner rights and powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 6⟩, [⟨.power, "receiver", "sell co-owner interest upon court order", ["conditions in 7a to 7c met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7/a", some 7⟩, [], true⟩,
    ⟨⟨x24, "7/b", some 8⟩, [], true⟩,
    ⟨⟨x24, "7/c", some 9⟩, [], true⟩,
    ⟨⟨x24, "8", some 10⟩, [⟨.prohibition, "receiver", "dispose of residential property", [], ["specific judicial approval granted"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "9", some 11⟩, [⟨.definition, "good faith", "honesty and reasonable commercial standards", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s37_260 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "receiver", "obtain credit in ordinary course", ["authorized to operate or manage"], [], "", "", "", [], ""⟩,
        ⟨.effect, "credit and debt expenses", "allowable as administrative expense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "receiver", "obtain credit outside ordinary course", ["upon court order"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "allow encumbering estate property for debt", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "creditor's security interest", "may be receiver's certificate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s37_270 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "receiver", "recover preservation costs from collateral", [], [], "", "", "to extent of benefit to holder", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s37_280 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "receiver", "abandon burdensome or inconsequential property", ["after giving notice"], [], "", "", "", [], ""⟩,
        ⟨.effect, "abandoned property", "no longer constitutes estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.prohibition, "receiver", "abandon property violating health-safety laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s37_290 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.prohibition, "person", "sue receiver personally", [], ["permitted by appointing court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.prohibition, "person", "sue to dispossess or interfere", [], ["permitted by appointing court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "actions by or against receiver", "are adjunct to receivership", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party", "include receivership case number in pleadings", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "refer adjunct actions to receivership judge", [], ["no jurisdiction", "efficiency not promoted"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x28, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x28, "4", some 5⟩, [⟨.duty, "other court", "transfer action to receivership court", ["receiver timely moves", "state agency consents"], [], "within 30 days after service", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 6⟩, [⟨.power, "receiver", "move for joinder or substitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6", some 7⟩, [⟨.effect, "action by or against receiver", "continues by or against successor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "7", some 8⟩, [⟨.procedure, "plaintiff", "serve process on entity's receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "8", some 9⟩, [⟨.effect, "judgment against receiver", "not a lien on receivership property", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment against receiver", "treated as allowed receivership claim", ["entered or certified copy filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "9", some 10⟩, [⟨.right, "successor receiver", "sue former receiver for estate property", [], ["person other than successor receiver"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s37_300 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.effect, "receiver", "personally liable to owner for property loss", ["caused by receiver violating court order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.effect, "receiver", "personally liable to owner for property loss", ["ORS 60.047 could not limit liability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 4⟩, [⟨.effect, "receiver", "personally liable to non-owner for loss", ["loss caused by fraud by receiver"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 5⟩, [⟨.effect, "receiver", "personally liable to non-owner for loss", ["receiver intended loss to claimant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 6⟩, [⟨.effect, "receiver", "personally liable to non-owner for loss", ["corporate officer or director would be liable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 7⟩, [⟨.exemption, "receiver", "no personal liability for court-permitted acts", [], ["subsections (1) and (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 10⟩, [⟨.right, "receiver", "defenses and immunities provided by law", [], [], "", "", "within scope of appointment", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 11⟩, [⟨.other, "this section", "does not expand environmental remediation liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 10, some 11]⟩

noncomputable def c_s37_310 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "receiver", "employ professionals to assist in duties", [], [], "after giving notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.duty, "receiver", "disclose identity and qualifications of professional", [], [], "in pre-employment notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.duty, "receiver", "disclose scope and nature of engagement", [], [], "in pre-employment notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 4⟩, [⟨.duty, "receiver", "disclose potential conflict of interest", [], [], "in pre-employment notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/d", some 5⟩, [⟨.duty, "receiver", "disclose proposed compensation", [], [], "in pre-employment notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 6⟩, [⟨.permission, "employed professional", "continue duties while objection pending", ["objection filed after notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/a", some 8⟩, [⟨.prohibition, "receiver", "employ professional with adverse interest", [], ["order of court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b", some 9⟩, [⟨.exemption, "professional", "not disqualified solely by relationship with creditor", ["relationship disclosed in notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 10⟩, [⟨.permission, "receiver", "act as attorney or accountant", ["in best interests of estate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 11⟩, [⟨.power, "receiver", "make payments to professionals for services", [], [], "after giving notice", "", "", [], ""⟩,
        ⟨.duty, "receiver", "include itemized billing statement with notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s37_320 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.permission, "interested person", "appear in receivership in person or attorney", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "interested person", "file and serve notice of appearance", ["not party to receivership", "t:before appearing"], [], "", "", "", [], ""⟩,
        ⟨.right, "creditor or interested person", "be heard on all affecting matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "notified or participating persons", "bound by receiver acts on estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.effect, "person with claim or interest", "bound by property and claims dispositions", ["actual or constructive knowledge of receivership"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.effect, "person duly notified", "bound with respect to proposed act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 4⟩, [⟨.definition, "bound", "barred from motion contesting act or order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s37_330 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "receiver", "provide initial notice stating appointment date", [], [], "within 30 days of appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.duty, "receiver", "provide notice stating court and case number", [], [], "within 30 days of appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [⟨.duty, "receiver", "provide notice stating claims deadline if known", [], [], "within 30 days of appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/d", some 4⟩, [⟨.duty, "receiver", "provide notice stating owner name and address", [], [], "within 30 days of appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/e", some 5⟩, [⟨.duty, "receiver", "provide notice stating receiver details", [], [], "within 30 days of appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/f", some 6⟩, [⟨.duty, "receiver", "provide notice stating attorney representation procedure", [], [], "within 30 days of appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/g", some 7⟩, [⟨.duty, "receiver", "provide notice stating special notice procedure", [], [], "within 30 days of appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/h", some 8⟩, [⟨.duty, "receiver", "provide notice stating special notice requirement", [], [], "within 30 days of appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 9⟩, [⟨.procedure, "receiver", "give notice by first class mail", [], ["court approves other methods"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 10⟩, [⟨.duty, "receiver", "publish notice in newspapers for two weeks", [], [], "", "at least once per week; s:counties where property located", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s37_340 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "receiver", "establish claims process by written document", ["estate sufficient for distributions"], [], "", "", "", [], ""⟩,
        ⟨.power, "receiver", "prescribe forms or specify claim information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.power, "receiver", "give notice that no claims process occurs", ["estate insufficient for distributions"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s37_350 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.prohibition, "claimant", "submit claims before process established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "claimant", "submit pre-appointment claims under this section", [], ["secured creditor claims"], "", "", "", [], ""⟩,
        ⟨.penalty, "non-submitted claim", "barred from participating in distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.procedure, "claimant", "deliver claim to receiver or agent", [], [], "within 30 days of process; u:court shortens or extends", "", "", [], ""⟩,
        ⟨.procedure, "claimant", "deliver rejection claim within 30 days", [], [], "within 30 days after rejection; u:court shortens or extends", "", "", [], ""⟩,
        ⟨.procedure, "state agency", "deliver claim to receiver or agent", [], [], "within 180 days of process; u:court shortens or extends", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [], true⟩,
    ⟨⟨x34, "4/a", some 4⟩, [⟨.duty, "claimant", "include name and address in claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/b", some 5⟩, [⟨.duty, "claimant", "set forth nature and amount of claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/c", some 6⟩, [⟨.duty, "claimant", "execute claim by claimant or agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/d", some 7⟩, [⟨.duty, "claimant", "include other information required by receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 8⟩, [⟨.prohibition, "claimant", "file claim with court", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "forward misfiled claim to receiver or agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 9⟩, [⟨.effect, "executed and submitted claim", "prima facie evidence of validity and amount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s37_360 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1/a", some 1⟩, [⟨.power, "receiver", "disallow claim upon court order", [], [], "before final report; after 21 days' notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.power, "interested person", "object to claim", [], [], "before order approving final report", "", "", [], ""⟩,
        ⟨.procedure, "objector", "mail objection and hearing notice", [], [], "at least 21 days before hearing", "", "", [], ""⟩,
        ⟨.duty, "court", "hear objection and enter order on claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [⟨.effect, "objection", "subject to mediation before adjudication", ["requested by party or ordered", "u:state claim without consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 5⟩, [⟨.power, "court", "estimate delayed contingent or unliquidated claim", ["on motion of receiver or interested person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 6⟩, [⟨.power, "court", "estimate claim from equitable breach remedy", ["on motion of receiver or interested person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 7⟩, [⟨.effect, "estimated claims", "allowed in estimated amount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s37_370 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.effect, "allowed claims", "receive distribution in specified order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.effect, "unpaid allowable costs and expenses", "first priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.effect, "duly perfected secured claims", "second priority; receive collateral proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.effect, "necessary estate administration costs and expenses", "third priority; ahead of petitioning creditor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/d", some 4⟩, [⟨.effect, "claims under 31 USC 3713", "fourth priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/e", some 5⟩, [⟨.effect, "unperfected lien claims not requiring perfection", "fifth priority; receive collateral proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/f", some 6⟩, [⟨.effect, "unperfected lien claims requiring perfection", "sixth priority; conditional proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/g", some 7⟩, [⟨.effect, "wage and employee benefit claims", "seventh priority", [], [], "earned within 180 days", "up to $12,850", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/h", some 8⟩, [⟨.effect, "consumer deposit claims of individuals", "eighth priority", [], [], "", "up to $2,850 per claimant", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x36, "1/i/A", some 10⟩, [⟨.effect, "support debt claims assigned to another", "excluded from ninth priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/i/B", some 11⟩, [⟨.effect, "support debt claims not actually support", "excluded from ninth priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/j", some 12⟩, [⟨.effect, "pre-appointment accrued state tax claims", "tenth priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/k", some 13⟩, [⟨.effect, "other unsecured claims", "eleventh priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/L", some 14⟩, [⟨.effect, "interests of owner", "last priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 15⟩, [⟨.effect, "undersecured or avoided lien creditor", "unsecured claim in amount of deficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 16⟩, [⟨.effect, "claimants", "receive distributions on pro rata basis", [], ["subsection (1)(b) and (d)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 17⟩, [⟨.duty, "receiver", "pay residue to owner", ["all claims paid in full"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s37_380 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.effect, "after-acquired property", "subject to allowed secured claim", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s37_390 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "receiver in state action", "apply to out-of-state court for appointment", ["upon court order"], [], "", "", "", [], ""⟩,
        ⟨.power, "receiver in state action", "move ex parte for expedited hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.power, "foreign receiver or party", "move for receiver appointment in this state", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court of this state", "act on motion under ORS 37.060 (3)", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ancillary receiver in this state", "subject to Oregon receiver statutory requirements", [], ["expressly exempted by court"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s37_400 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "court", "remove receiver", ["resigns, fails to serve, or good cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "court", "appoint successor receiver", ["further administration of estate required"], [], "", "", "", [], ""⟩,
        ⟨.effect, "successor receiver", "immediately takes possession and assumes duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.duty, "court", "order discharge of replaced receiver", ["replaced receiver fully accounted and reported", "t:after notice and hearing"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s37_410 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "receiver", "move for order discharging receiver", ["all property distributed or good cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [], true⟩,
    ⟨⟨x40, "2/a", some 2⟩, [⟨.duty, "receiver", "attach list of received property to motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/b", some 3⟩, [⟨.duty, "receiver", "attach list of disbursements to motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/c", some 4⟩, [⟨.duty, "receiver", "attach list of dispositions to motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/d", some 5⟩, [⟨.duty, "receiver", "attach list of distributions to motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/e", some 6⟩, [⟨.duty, "receiver", "attach request for fee approval to motion", ["not filed separately"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/f", some 7⟩, [⟨.duty, "receiver", "attach other information required by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 8⟩, [⟨.duty, "court", "discharge receiver", ["approves final report and accounting"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "issue order exonerating receiver bond or security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 9⟩, [], true⟩,
    ⟨⟨x40, "4/a", some 10⟩, [⟨.effect, "receiver discharge", "releases receiver from further code duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/b", some 11⟩, [⟨.effect, "receiver discharge", "releases receiver and agents from further liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5", some 12⟩, [⟨.power, "court", "discharge receiver and terminate administration", ["on motion or own motion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "6", some 13⟩, [⟨.power, "court", "assess receiver fees and sanctions", ["appointment wrongfully procured or bad faith"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def all : List Coverage := [c_s37_010, c_s37_020, c_s37_030, c_s37_040, c_s37_050, c_s37_060, c_s37_070, c_s37_080, c_s37_090, c_s37_100, c_s37_110, c_s37_120, c_s37_130, c_s37_140, c_s37_150, c_s37_160, c_s37_170, c_s37_180, c_s37_190, c_s37_200, c_s37_210, c_s37_220, c_s37_230, c_s37_240, c_s37_250, c_s37_260, c_s37_270, c_s37_280, c_s37_290, c_s37_300, c_s37_310, c_s37_320, c_s37_330, c_s37_340, c_s37_350, c_s37_360, c_s37_370, c_s37_380, c_s37_390, c_s37_400, c_s37_410]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s37_010, c_s37_020, c_s37_030, c_s37_040, c_s37_050, c_s37_060, c_s37_070, c_s37_080, c_s37_090, c_s37_100, c_s37_110, c_s37_120, c_s37_130, c_s37_140, c_s37_150, c_s37_160, c_s37_170, c_s37_180, c_s37_190, c_s37_200, c_s37_210, c_s37_220, c_s37_230, c_s37_240, c_s37_250, c_s37_260, c_s37_270, c_s37_280, c_s37_290, c_s37_300, c_s37_310, c_s37_320, c_s37_330, c_s37_340, c_s37_350].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s37_360, c_s37_370, c_s37_380, c_s37_390, c_s37_400, c_s37_410].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T37.N0
