import UsLaw.Kernel.Norm
import States.OR.Code.T783.S0

namespace States.OR.Rules.Code.T783.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T783.«s783.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T783.«s783.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T783.«s783.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T783.«s783.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T783.«s783.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T783.«s783.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T783.«s783.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T783.«s783.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T783.«s783.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T783.«s783.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T783.«s783.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T783.«s783.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T783.«s783.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T783.«s783.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T783.«s783.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T783.«s783.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T783.«s783.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T783.«s783.310»
noncomputable abbrev x18 : Sec := States.OR.Code.T783.«s783.320»
noncomputable abbrev x19 : Sec := States.OR.Code.T783.«s783.330»
noncomputable abbrev x20 : Sec := States.OR.Code.T783.«s783.340»
noncomputable abbrev x21 : Sec := States.OR.Code.T783.«s783.350»
noncomputable abbrev x22 : Sec := States.OR.Code.T783.«s783.360»
noncomputable abbrev x23 : Sec := States.OR.Code.T783.«s783.400»
noncomputable abbrev x24 : Sec := States.OR.Code.T783.«s783.510»
noncomputable abbrev x25 : Sec := States.OR.Code.T783.«s783.520»
noncomputable abbrev x26 : Sec := States.OR.Code.T783.«s783.530»
noncomputable abbrev x27 : Sec := States.OR.Code.T783.«s783.550»
noncomputable abbrev x28 : Sec := States.OR.Code.T783.«s783.560»
noncomputable abbrev x29 : Sec := States.OR.Code.T783.«s783.570»
noncomputable abbrev x30 : Sec := States.OR.Code.T783.«s783.580»
noncomputable abbrev x31 : Sec := States.OR.Code.T783.«s783.590»
noncomputable abbrev x32 : Sec := States.OR.Code.T783.«s783.610»
noncomputable abbrev x33 : Sec := States.OR.Code.T783.«s783.620»
noncomputable abbrev x34 : Sec := States.OR.Code.T783.«s783.625»
noncomputable abbrev x35 : Sec := States.OR.Code.T783.«s783.630»
noncomputable abbrev x36 : Sec := States.OR.Code.T783.«s783.635»
noncomputable abbrev x37 : Sec := States.OR.Code.T783.«s783.636»
noncomputable abbrev x38 : Sec := States.OR.Code.T783.«s783.637»
noncomputable abbrev x39 : Sec := States.OR.Code.T783.«s783.638»
noncomputable abbrev x40 : Sec := States.OR.Code.T783.«s783.640»
noncomputable abbrev x41 : Sec := States.OR.Code.T783.«s783.990»
noncomputable abbrev x42 : Sec := States.OR.Code.T783.«s783.992»

noncomputable def c_s783_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "boat or vessel", "subject to lien for unpaid wages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.effect, "boat or vessel", "subject to lien for labor or materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.effect, "boat or vessel", "subject to lien for stores and supplies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.effect, "boat or vessel", "subject to lien for insurance premiums", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 5⟩, [⟨.effect, "boat or vessel", "subject to lien for launchways constructed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 6⟩, [⟨.effect, "boat or vessel", "subject to lien for wharfage anchorage towage", [], [], "", "", "within this state", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.effect, "boat or vessel", "subject to lien for breach or damages", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s783_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "classes of claims", "priority in order enumerated in ORS 783.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "liens under ORS 783.010", "precedence over all other claims", [], ["subsections 2/a to 2/c"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.effect, "Ship Mortgage Act claims", "precedence over ORS 783.010 liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.effect, "ORS chapter 79A security interests", "precedence over ORS 783.010 liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.effect, "ORS chapter 830 security interests", "precedence over ORS 783.010 liens", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s783_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "person with demand", "commence action against boat by name", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "person commencing action", "file verified complaint with circuit court clerk", [], [], "", "", "county where boat lies", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "circuit court clerk", "issue warrant commanding sheriff to seize boat", [], [], "whenever complaint is filed", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.procedure, "circuit court", "proceed against boat as if against debtor", [], [], "upon return of warrant", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.permission, "master owner agent or consignee", "appear and answer complaint for boat", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.permission, "plaintiff", "take default judgment as in civil action", ["master owner agent does not appear"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "proceed as in other actions", ["issue of fact joined"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "sheriff", "discharge boat tackle apparel and furniture", ["undertaking entered before final judgment"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "court", "return deposit or balance to depositor", ["judgment for defendant or balance remains"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "court", "order sheriff to sell boat and tackle", ["judgment rendered against boat"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "court", "render judgment and execution upon undertaking", ["undertaking given and judgment for plaintiff"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "officer making sale", "execute bill of sale to purchaser", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "boat or vessel", "discharged from all previous liens and claims", [], [], "", "", "in hands of purchaser", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.permission, "other lien claimant", "commence action and serve notice", [], [], "after execution sale before surplus paid", "", "", [], ""⟩,
        ⟨.prohibition, "sheriff", "pay over surplus to owner", [], [], "while action is pending", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "court or sheriff", "pay prior class before subsequent class", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court or sheriff", "apportion money ratably if insufficient for class", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "court or judge", "modify sale order to appurtenances or share", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "purchaser of fractional share", "hold share jointly with other owners", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.procedure, "claimant", "commence action against boat within one year", [], [], "within one year of accrual", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_310 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "tortfeasor and employer", "liable in damages for injured property", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "damages", "lien on watercraft", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_320 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "owner of boat or vessel", "liable for damages caused ashore", ["negligence or misconduct of vessel personnel"], [], "", "", "", [], ""⟩,
        ⟨.right, "injured person", "recover damages in circuit court action", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_330 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.permission, "injured person", "cause attachment to issue against vessel", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court clerk", "issue writ of attachment directing vessel seizure", ["written motion and sufficient undertaking filed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_340 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "sheriff", "redeliver attached vessel to owner or master", ["approved undertaking delivered to sheriff"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_350 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.procedure, "plaintiff", "serve summons and complaint upon master", ["owner is nonresident of Oregon"], [], "", "", "", [], ""⟩,
        ⟨.duty, "nonresident owner", "appear and answer within standard time", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment", "only order of sale or against obligors", ["owner is nonresident"], [], "", "", "", [], ""⟩,
        ⟨.effect, "defects in defendant names", "do not affect validity of proceedings", ["vessel belongs to nonresidents"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_360 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "attachment under ORS 783.330", "priority over mortgage and nonmaritime liens", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_400 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "Dry dock", "graving dock or floating dry dock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.definition, "Floating dry dock", "vessel or structure flooded and drained", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.definition, "Fouling communities", "matrix of attached and mobile species", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c/A", some 4⟩, [], true⟩,
    ⟨⟨x23, "1/c/B", some 5⟩, [], true⟩,
    ⟨⟨x23, "1/d", some 6⟩, [⟨.definition, "Fouling organisms", "species that attach to ship hull", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e", some 7⟩, [⟨.definition, "Graving dock", "paved excavation in ground", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/f", some 8⟩, [⟨.definition, "Hazardous materials", "materials including asbestos PCBs oil fuel paint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/g", some 9⟩, [⟨.definition, "Ocean shore", "meaning given in ORS 390.605", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/h", some 10⟩, [⟨.definition, "Ship", "vessel over 200 gross tons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/i", some 11⟩, [⟨.definition, "Shipbreaking", "process of dismantling ship for scrap", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/j", some 12⟩, [⟨.definition, "Shipwreck", "ship stranded or destroyed ashore or rocks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/k", some 13⟩, [⟨.definition, "Waters of this state", "meaning given in ORS 196.800", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 14⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 15⟩, [⟨.duty, "person", "perform shipbreaking activities only in dry dock", [], [], "", "", "State of Oregon", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 16⟩, [⟨.prohibition, "person", "allow hazardous materials or fouling into waters", [], [], "", "", "State of Oregon", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 17⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 18⟩, [⟨.permission, "person", "dismantle shipwreck in waters of state", ["DSL determines moving to dock impracticable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 19⟩, [⟨.permission, "person", "partially dismantle ship for repair", [], [], "", "", "waters of this state", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 20⟩, [⟨.exemption, "flat-bottomed non-self-propelled barge", "subsection (2) does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 21⟩, [⟨.other, "this section", "does not relieve compliance with other laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s783_510 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "any person", "entice or attempt seaman to desert", [], [], "", "", "Oregon waters or concurrent jurisdiction", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_520 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "any person", "knowingly harbor or secrete any seaman", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_530 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.prohibition, "any person", "demand or receive remuneration for furnishing employment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_550 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.prohibition, "person not in official capacity", "board nonpassenger vessel without officer consent", [], [], "", "", "Willamette or Columbia River", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_560 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.prohibition, "officer", "arrest or imprison seaman for debt", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "officer", "execute arrest process for debt on seaman", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_570 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "mayor and common council", "appoint enforcement officer", [], [], "", "", "Portland and Astoria", [], ""⟩,
        ⟨.power, "appointed officer", "exercise powers of peace officer and arrest", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointed officer", "perform enforcement duties enjoined by council", [], [], "", "", "", [], ""⟩,
        ⟨.right, "appointed officer", "receive compensation provided by ordinance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_580 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "tugboat towing for hire", "common carrier for towing vessels", [], [], "", "", "waters of this state", [], ""⟩,
        ⟨.prohibition, "master or owner of tug", "refuse to tow or discriminate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "master or owner of tug", "tow vessels in order announced ready", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "towing in or out of bar", "may take precedence over inside towing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_590 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "operator of steamboat", "construct smokestacks with hinges lowering to pilothouse", [], [], "", "", "Willamette River above Portland", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_610 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.prohibition, "any person", "moor to hang on or damage buoy", [], [], "", "", "navigable waters of this state", [], ""⟩,
        ⟨.prohibition, "any person", "cut down remove or destroy beacon", [], [], "", "", "erected on land by Coast Guard", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_620 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.prohibition, "person", "discharge vessel ballast into navigable waters", [], ["ORS 783.635"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s783_625 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.definition, "Ballast water", "water used to manipulate vessel stability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.definition, "Cargo vessel", "commercial ship of 300 gross tons", [], ["tank vessel or commercial fishing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.definition, "Coastal exchange", "exchanging ballast water 50 nm from land", [], [], "", "depth at least 200 meters", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.definition, "Department", "Department of Environmental Quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 4⟩, [⟨.definition, "Empty ballast tank", "ballast tank discharged with residual remaining", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 5⟩, [⟨.definition, "Oil", "petroleum-related products listed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "7", some 6⟩, [⟨.definition, "Open sea exchange", "replacement of ballast water 200 nm offshore", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "8", some 7⟩, [⟨.definition, "Passenger vessel", "ship carrying passengers for compensation", [], [], "", "300 gross tons or more", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9", some 8⟩, [⟨.definition, "Sediment", "matter that settles out of ballast", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "10", some 9⟩, [⟨.definition, "Ship", "any boat ship barge or floating craft", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "11", some 10⟩, [⟨.definition, "Tank vessel", "ship constructed or adapted for bulk oil", [], ["packages fuel stores spill response"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "11/a", some 11⟩, [], true⟩,
    ⟨⟨x34, "11/b", some 12⟩, [], true⟩,
    ⟨⟨x34, "11/c", some 13⟩, [], true⟩,
    ⟨⟨x34, "12", some 14⟩, [⟨.definition, "Trip", "destination travel and return to origin", [], [], "", "", "waters of this state", [], ""⟩], true⟩,
    ⟨⟨x34, "13", some 15⟩, [⟨.definition, "Vessel", "tank vessel cargo vessel or passenger vessel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "14", some 16⟩, [⟨.definition, "Voyage", "transit by vessel destined for Oregon port", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "15", some 17⟩, [⟨.definition, "Waters of this state", "natural waterways in this state", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s783_630 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.effect, "ORS 783.625 to 783.640", "apply to vessels carrying voyage ballast water", [], ["subsections 1/a to 1/f"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.exemption, "vessel discharging at origination location", "ORS 783.625 to 783.640 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.exemption, "vessel not discharging ballast in state", "ORS 783.625 to 783.640 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 3⟩, [⟨.exemption, "vessel traversing only internal waters", "ORS 783.625 to 783.640 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/d", some 4⟩, [⟨.exemption, "vessel traversing only territorial sea", "ORS 783.625 to 783.640 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/e", some 5⟩, [⟨.exemption, "vessel discharging ballast from 40N to 50N", "ORS 783.625 to 783.640 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/f", some 6⟩, [⟨.exemption, "vessel discharging treated ballast water", "ORS 783.625 to 783.640 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 7⟩, [⟨.prohibition, "vessel owner or operator", "discharge oil or noxious liquid substances", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "vessel owner or operator", "discharge contaminated ballast in accordance with laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 8⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 9⟩, [⟨.exemption, "owner or operator in charge", "open sea or coastal exchange not required", ["exchange threatens safety or stability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 10⟩, [⟨.duty, "owner or operator in charge", "comply with reporting requirements under 783.640", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s783_635 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.prohibition, "any person", "discharge ballast water in state waters", [], ["authorized by this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [], true⟩,
    ⟨⟨x36, "2/a", some 2⟩, [⟨.permission, "owner or operator of vessel", "discharge ballast water in state waters", ["prior open sea or coastal exchange"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a/A", some 3⟩, [⟨.definition, "flow-through exchange", "exchanging ocean water at triple tank capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a/B", some 4⟩, [⟨.definition, "empty and refill exchange", "pumping tank empty then refilling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 5⟩, [⟨.permission, "owner or operator of vessel", "discharge ballast water without exchange", ["safety threat or failure", "necessary amount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b/A/i", some 7⟩, [], true⟩,
    ⟨⟨x36, "2/b/A/ii", some 8⟩, [], true⟩,
    ⟨⟨x36, "2/b/B", some 9⟩, [], true⟩,
    ⟨⟨x36, "2/c", some 10⟩, [⟨.permission, "owner or operator of vessel", "discharge ballast water in state waters", ["consistent with commission standards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 11⟩, [⟨.duty, "owner or operator of vessel", "report under ORS 783.640", ["discharging under subsection (2)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/a", some 13⟩, [⟨.power, "Environmental Quality Commission", "adopt ballast water standards and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/a/A", some 14⟩, [⟨.duty, "Environmental Quality Commission", "consider feasible treatment technology in standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/a/B", some 15⟩, [⟨.duty, "Environmental Quality Commission", "define high-risk ballast water; emergency procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/a/C", some 16⟩, [⟨.duty, "Environmental Quality Commission", "adopt procedures for subsection (2)(b) exemptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/a/D", some 17⟩, [⟨.duty, "Environmental Quality Commission", "adopt procedures for empty ballast tanks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/b", some 18⟩, [⟨.duty, "Environmental Quality Commission", "adopt rules consistent with CA and WA", [], [], "", "", "to extent practicable", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s783_636 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "Department of Environmental Quality", "collect $88 fee per regulated trip", [], [], "", "$88", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "Department of Environmental Quality", "pay collected fees into Ballast Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.power, "Environmental Quality Commission", "adopt fee payment procedures by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s783_637 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Department of Environmental Quality", "assess $25 late charge", ["fee unpaid by due date", "a:$25"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "Department of Environmental Quality", "assess additional $25 late charge", ["fee unpaid 45 days after due", "a:$25"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.power, "Department of Environmental Quality", "waive late charges upon good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 3⟩, [⟨.duty, "Department of Environmental Quality", "pay collected late charges into Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s783_638 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.establishment, "State Treasury", "Ballast Water Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "credit interest to Ballast Water Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/a", some 1⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated to monitor regulated vessels", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/b", some 2⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated to screen reported information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/c", some 3⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated to inspect and sample", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/d", some 4⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated for policy development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/e", some 5⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated for interagency coordination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/f", some 6⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated to respond to emergencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x39, "1/g/A", some 8⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated for best practices outreach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/g/B", some 9⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated for rule standards outreach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 10⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 11⟩, [⟨.appropriation, "Ballast Water Fund", "consists of fees under ORS 783.636", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 12⟩, [⟨.appropriation, "Ballast Water Fund", "consists of late charges collected", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s783_640 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.duty, "owners or operators of vessels", "report ballast info to department", [], [], "at least 24 hours prior; i:voyages greater than 24 hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.duty, "owners or operators of vessels", "report ballast info to department", [], [], "prior to departure; i:voyages less than 24 hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 3⟩, [⟨.permission, "Department of Environmental Quality", "work with associations and clearinghouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 4⟩, [], true⟩,
    ⟨⟨x40, "3/a", some 5⟩, [⟨.power, "Department of Environmental Quality", "verify compliance relying on tests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 6⟩, [⟨.power, "Department of Environmental Quality", "board and inspect vessels and sample", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s783_990 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.penalty, "violator", "Class B misdemeanor", [], [], "", "", "ORS 783.510, 783.520 or 783.610", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "ORS 783.530, 783.550 or 783.580", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.penalty, "officer violating ORS 783.560", "Class D violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.penalty, "violator", "Class A violation", [], [], "", "", "ORS 783.590 and bridge damage", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 4⟩, [⟨.penalty, "violator of ORS 783.620", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s783_992 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.power, "Director of DEQ", "impose civil penalty under ORS 468.140", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s783_010, c_s783_020, c_s783_030, c_s783_040, c_s783_050, c_s783_060, c_s783_070, c_s783_080, c_s783_090, c_s783_100, c_s783_110, c_s783_120, c_s783_130, c_s783_140, c_s783_150, c_s783_160, c_s783_170, c_s783_310, c_s783_320, c_s783_330, c_s783_340, c_s783_350, c_s783_360, c_s783_400, c_s783_510, c_s783_520, c_s783_530, c_s783_550, c_s783_560, c_s783_570, c_s783_580, c_s783_590, c_s783_610, c_s783_620, c_s783_625, c_s783_630, c_s783_635, c_s783_636, c_s783_637, c_s783_638, c_s783_640, c_s783_990, c_s783_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s783_010, c_s783_020, c_s783_030, c_s783_040, c_s783_050, c_s783_060, c_s783_070, c_s783_080, c_s783_090, c_s783_100, c_s783_110, c_s783_120, c_s783_130, c_s783_140, c_s783_150, c_s783_160, c_s783_170, c_s783_310, c_s783_320, c_s783_330, c_s783_340, c_s783_350, c_s783_360, c_s783_400, c_s783_510, c_s783_520, c_s783_530, c_s783_550, c_s783_560, c_s783_570, c_s783_580, c_s783_590, c_s783_610, c_s783_620, c_s783_625, c_s783_630, c_s783_635, c_s783_636, c_s783_637, c_s783_638, c_s783_640, c_s783_990, c_s783_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T783.N0
