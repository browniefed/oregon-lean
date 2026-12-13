import UsLaw.Kernel.Norm
import States.OR.Code.T87.S0

namespace States.OR.Rules.Code.T87.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T87.«s87.603»
noncomputable abbrev x1 : Sec := States.OR.Code.T87.«s87.607»
noncomputable abbrev x2 : Sec := States.OR.Code.T87.«s87.613»
noncomputable abbrev x3 : Sec := States.OR.Code.T87.«s87.617»
noncomputable abbrev x4 : Sec := States.OR.Code.T87.«s87.623»
noncomputable abbrev x5 : Sec := States.OR.Code.T87.«s87.627»
noncomputable abbrev x6 : Sec := States.OR.Code.T87.«s87.633»
noncomputable abbrev x7 : Sec := States.OR.Code.T87.«s87.685»
noncomputable abbrev x8 : Sec := States.OR.Code.T87.«s87.686»
noncomputable abbrev x9 : Sec := States.OR.Code.T87.«s87.687»
noncomputable abbrev x10 : Sec := States.OR.Code.T87.«s87.689»
noncomputable abbrev x11 : Sec := States.OR.Code.T87.«s87.691»
noncomputable abbrev x12 : Sec := States.OR.Code.T87.«s87.693»
noncomputable abbrev x13 : Sec := States.OR.Code.T87.«s87.694»
noncomputable abbrev x14 : Sec := States.OR.Code.T87.«s87.695»
noncomputable abbrev x15 : Sec := States.OR.Code.T87.«s87.700»
noncomputable abbrev x16 : Sec := States.OR.Code.T87.«s87.705»
noncomputable abbrev x17 : Sec := States.OR.Code.T87.«s87.710»
noncomputable abbrev x18 : Sec := States.OR.Code.T87.«s87.715»
noncomputable abbrev x19 : Sec := States.OR.Code.T87.«s87.725»
noncomputable abbrev x20 : Sec := States.OR.Code.T87.«s87.730»
noncomputable abbrev x21 : Sec := States.OR.Code.T87.«s87.735»
noncomputable abbrev x22 : Sec := States.OR.Code.T87.«s87.736»
noncomputable abbrev x23 : Sec := States.OR.Code.T87.«s87.750»
noncomputable abbrev x24 : Sec := States.OR.Code.T87.«s87.755»
noncomputable abbrev x25 : Sec := States.OR.Code.T87.«s87.762»
noncomputable abbrev x26 : Sec := States.OR.Code.T87.«s87.767»
noncomputable abbrev x27 : Sec := States.OR.Code.T87.«s87.772»
noncomputable abbrev x28 : Sec := States.OR.Code.T87.«s87.777»
noncomputable abbrev x29 : Sec := States.OR.Code.T87.«s87.806»
noncomputable abbrev x30 : Sec := States.OR.Code.T87.«s87.811»
noncomputable abbrev x31 : Sec := States.OR.Code.T87.«s87.816»
noncomputable abbrev x32 : Sec := States.OR.Code.T87.«s87.821»
noncomputable abbrev x33 : Sec := States.OR.Code.T87.«s87.826»
noncomputable abbrev x34 : Sec := States.OR.Code.T87.«s87.831»
noncomputable abbrev x35 : Sec := States.OR.Code.T87.«s87.855»
noncomputable abbrev x36 : Sec := States.OR.Code.T87.«s87.860»
noncomputable abbrev x37 : Sec := States.OR.Code.T87.«s87.865»
noncomputable abbrev x38 : Sec := States.OR.Code.T87.«s87.870»
noncomputable abbrev x39 : Sec := States.OR.Code.T87.«s87.872»
noncomputable abbrev x40 : Sec := States.OR.Code.T87.«s87.876»
noncomputable abbrev x41 : Sec := States.OR.Code.T87.«s87.910»
noncomputable abbrev x42 : Sec := States.OR.Code.T87.«s87.920»
noncomputable abbrev x43 : Sec := States.OR.Code.T87.«s87.930»

noncomputable def c_s87_603 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Ambulance", "meaning given in ORS 682.025", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Ambulance services", "transportation and medical or emergency care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Governmental unit", "state, county, city, municipal corporation, agency", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s87_607 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.right, "ambulance service provider", "lien upon amount payable under contract", ["individual receives services and has contract"], [], "", "", "", [], ""⟩,
        ⟨.permission, "party obligated", "pay sum due directly to provider", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "direct payment", "constitutes full release to amount of payment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_613 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.procedure, "ambulance service provider", "file notice of lien with county", [], [], "within 15 days after services", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.procedure, "ambulance service provider", "serve certified copy on insurer/contractor", [], [], "prior to judgment, settlement, or compromise", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s87_617 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "ambulance service provider", "include true statement of demand in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "ambulance service provider", "include name of individual receiving services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "ambulance service provider", "include itemized statement of services provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "ambulance service provider", "state amount claimed is bona fide debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.duty, "ambulance service provider", "state date payment is due", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s87_623 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "recording officer of county", "record notices in statutory lien docket", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_627 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "insurer or contractor", "liable for amount claimed in notice", ["pays individual without paying lien claimant"], ["subsection (2) of this section"], "", "", "", [], ""⟩,
        ⟨.right, "lien claimant", "cause of action against insurer or contractor", [], [], "for 180 days after payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.exemption, "insurer or contractor", "not liable for amount claimed", ["paid earlier claim prior to notice receipt"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "lien claimant", "no cause of action against insurer/contractor", ["insurer paid earlier claim before notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s87_633 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.permission, "lien claimant", "foreclose lien by circuit court suit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_685 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "Default", "failure to timely perform agreement obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.definition, "Last known address", "address provided in agreement or subsequent notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.definition, "Occupant", "person entitled to use individual storage space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.definition, "Owner", "owner, operator, lessor, agent, or manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.definition, "Personal property", "movable property not affixed to land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.definition, "Rental agreement", "written agreement or lease for storage space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/a", some 7⟩, [⟨.definition, "Self-service storage facility", "real property rented for individual storage space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b", some 8⟩, [], true⟩,
    ⟨⟨x7, "7/b/A", some 9⟩, [⟨.exemption, "warehouse issuing document of title", "not a self-service storage facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b/B", some 10⟩, [⟨.exemption, "residential property", "not a self-service storage facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 11⟩, [⟨.definition, "Verified mail", "mailing method providing evidence of mailing", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s87_686 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "rental agreement", "state whether owner holds insurance policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "rental agreement", "describe nature of insurance coverage", ["owner holds insurance policy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "rental agreement", "state occupant property is not protected", ["owner does not hold insurance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "occupant", "initial applicable statement", [], [], "at time of signing rental agreement", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s87_687 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.right, "storage facility owner", "lien upon personal property in storage space", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "storage facility owner", "retain property until charges are paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "lien created by section", "attaches when property is stored", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.effect, "lien created by section", "priority over other encumbrances", [], ["lien or interest perfected prior to attachment"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s87_689 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "owner", "foreclose lien upon occupant's default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "owner", "notify occupant before foreclosure by sale", [], [], "", "", "occupant's last known address", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 3⟩, [⟨.duty, "owner", "include itemized claim statement in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 4⟩, [⟨.duty, "owner", "include identification of storage space in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 5⟩, [⟨.duty, "owner", "state denial of access to property", ["rental agreement allows owner to deny access"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/d", some 6⟩, [⟨.duty, "owner", "demand payment within specified time", [], [], "not earlier than 30 days after default", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/e", some 7⟩, [⟨.duty, "owner", "include conspicuous statement regarding impending sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/f", some 8⟩, [⟨.duty, "owner", "include owner contact information in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 9⟩, [⟨.effect, "notice under section", "presumed delivered upon proper mailing or emailing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s87_691 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.permission, "facility owner", "dispose of property at sole discretion", ["notice expired", "property value $1,000 or less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "facility owner", "publish sale advertisement weekly for two weeks", ["notice expired", "property value over $1,000"], [], "", "", "newspaper in city or county", [], ""⟩,
        ⟨.duty, "facility owner", "post advertisement in six conspicuous places", ["no newspaper of general circulation"], [], "", "at least 6 places; in neighborhood", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.duty, "facility owner", "include facility address, space number, occupant name", [], [], "", "", "in advertisement", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.duty, "facility owner", "include time, place, and manner of sale", [], [], "", "", "in advertisement", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.prohibition, "facility owner", "sell property earlier than 15 days", [], [], "15 days after first advertisement", "", "", [], ""⟩,
        ⟨.duty, "facility owner", "conform sale to terms in advertisement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.permission, "facility owner", "conduct lien sale without license", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "facility owner", "offer property on public auction website", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility owner", "complete sale at facility or closest place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a", some 7⟩, [⟨.permission, "facility owner", "dispose of property at sole discretion", ["no bids received at public sale"], [], "", "", "", [], ""⟩,
        ⟨.permission, "facility owner", "satisfy lien and expenses from proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility owner", "hold balance for delivery on demand", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility owner", "presume abandoned and report to Treasurer", ["balance unclaimed for two years"], [], "within two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/b", some 8⟩, [⟨.prohibition, "owner, employee, affiliate, or relative", "acquire property subject to disposal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/a", some 10⟩, [⟨.permission, "facility owner", "have vehicle, watercraft, trailer towed away", ["rent unpaid 60+ days", "notice sent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/a/A", some 11⟩, [], true⟩,
    ⟨⟨x11, "6/a/B", some 12⟩, [], true⟩,
    ⟨⟨x11, "6/b", some 13⟩, [⟨.exemption, "facility owner", "not liable for damage after tower possession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/c", some 14⟩, [⟨.effect, "tower", "has lien on removed property", [], [], "", "", "ORS 98.812", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 15⟩, [⟨.right, "occupant", "redeem property by paying lien and expenses", [], [], "before sale or disposition", "", "", [], ""⟩,
        ⟨.duty, "facility owner", "return property upon receiving payment", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "facility owner", "no liability with respect to property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 16⟩, [⟨.permission, "facility owner", "satisfy lien from sale proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility owner", "hold balance for delivery on demand", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility owner", "presume abandoned and report to Treasurer", ["balance unclaimed for two years"], [], "within two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 17⟩, [⟨.effect, "good faith purchaser", "takes property free of all lien rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s87_693 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "ORS 87.687", "sole statute creating self-service storage lien", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.permission, "facility owner", "proceed as parking facility owner", ["motor vehicle stored", "upon default"], [], "", "", "ORS 98.810 to 98.818", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s87_694 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.permission, "facility owner", "charge reasonable late fee for rent", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility owner", "specify fee amount and date in agreement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "facility owner", "charge fee once per month of default", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "late fee", "reasonable if not exceeding maximum", [], [], "", "greater of $20 or 20 percent", "", [], ""⟩,
        ⟨.permission, "facility owner", "charge fee in addition to others", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_695 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.definition, "Oregon Self-Service Storage Facility Act", "ORS 87.685 to 87.695", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_700 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.definition, "Agricultural produce", "horticultural, viticultural, nut, dairy, meat products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.definition, "Agricultural producer", "grower or producer of agricultural produce", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.definition, "Meat animal", "meaning provided in ORS 603.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.definition, "Person", "individual or recognized legal or business entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.definition, "Purchaser", "excludes member cooperatives under ORS 60 or 62", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.definition, "Security interest", "meaning given in ORS 71.2010 (2)(jj)", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s87_705 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.right, "agricultural producer", "lien for contract price or reasonable value", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien", "attaches to purchaser inventory and proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien", "attaches to third-party accounts receivable", ["produce consists of meat animals"], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien", "attaches on date physical possession transferred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.exemption, "agricultural producer", "need not file notice to perfect lien", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agricultural producer", "file notice under ORS 87.710 or 87.242", ["to extend lien"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.effect, "lien", "subject to ORS 79A.3200 (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.effect, "waiver agreement", "void as contrary to public policy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s87_710 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "lien under ORS 87.705", "expires 45 days after payment due", [], ["lien extended"], "", "", "", [], ""⟩,
        ⟨.effect, "lien under ORS 87.705", "expires 225 days after payment due", ["lien extended"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "agricultural producer", "extend lien by filing notice", [], [], "", "", "Secretary of State or ORS 87.242", [], ""⟩,
        ⟨.procedure, "agricultural producer", "file notice within 45 days after due", [], [], "within 45 days after due", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.duty, "agricultural producer", "state demand deducting credits and offsets", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.duty, "agricultural producer", "state purchaser name charging with lien", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.duty, "agricultural producer", "describe delivered produce", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [⟨.duty, "agricultural producer", "state claim is bona fide existing debt", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x17, "2/e", some 6⟩, [⟨.duty, "agricultural producer", "state date final payment originally due", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x17, "2/f", some 7⟩, [⟨.power, "Secretary of State", "require other information in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 8⟩, [⟨.duty, "agricultural producer", "send notice to secured parties by mail", ["notice of lien filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 9⟩, [⟨.duty, "agricultural producer", "send notice within 20 days after filing", [], [], "within 20 days after filing", "", "", [], ""⟩,
        ⟨.effect, "lien under ORS 87.705", "subordinate to unnotified perfected security interest", ["notice not sent within required time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 10⟩, [], true⟩,
    ⟨⟨x17, "5/a", some 11⟩, [⟨.effect, "final payment", "due on date specified in contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 12⟩, [⟨.effect, "final payment", "due two business days after delivery", ["no contract or payment date specified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 13⟩, [⟨.procedure, "period for act", "extended to end of next business day", ["last day Saturday or legal holiday"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s87_715 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "class of lien", "prior to other liens and security interests", [], ["tax liens", "ORS 87.146(1)(c), 87.710(4)"], "", "", "", [], ""⟩,
        ⟨.effect, "all liens of class", "equal priority and payable pro rata", [], ["ORS 87.710 (4)"], "", "", "", [], ""⟩,
        ⟨.effect, "recovery", "unequal pro rata recovery permitted for meat", [], [], "", "", "accounts receivable lien", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_725 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.procedure, "lien under ORS 87.705", "foreclosed as provided for liens generally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "court", "allow filing costs and attorney fees", ["entering judgment for plaintiff"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s87_730 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "lien under ORS 87.705", "expires unless foreclosure suit timely brought", [], [], "45 days or 225 days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_735 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "agricultural producer", "file certificate of lien discharge", ["full payment received", "notice previously filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "Secretary of State", "enter certificate in financing statement index", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.penalty, "agricultural producer", "liable for $100 plus actual damages", ["fails to file certificate in 10 days"], [], "within 10 days of request", "$100", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s87_736 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Secretary of State", "prescribe form of notices and certificates", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "include filings in financing statement index", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "maintain notices and certificates as public records", [], [], "period established by secretary", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "Secretary of State", "establish nonrefundable fees for filing and copies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s87_750 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "Agricultural producer", "grower or producer of grain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.definition, "Grain", "wheat, corn, seeds, and departmental grain standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.definition, "Inventory", "grain purchased or received from agricultural producers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.definition, "Person", "individual, corporation, or other legal entity", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s87_755 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.right, "agricultural producer", "lien on purchaser inventory and proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "lien", "attaches on date physical possession transferred", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien", "attaches upon physical delivery to purchaser", ["grain delivered to third party first"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.effect, "class of lien", "prior to other liens and security interests", [], ["ORS 87.146 (1)(c), 87.762 (4)"], "", "", "", [], ""⟩,
        ⟨.effect, "all liens of class", "equal priority and payable pro rata", [], ["ORS 87.762 (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 5⟩, [⟨.exemption, "agricultural producer", "need not file notice to perfect lien", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agricultural producer", "file notice under ORS 87.762 or 87.242", ["to extend lien"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 6⟩, [⟨.effect, "lien", "subject to ORS 79A.3200 (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 7⟩, [⟨.effect, "lien", "discharged as to inventory sold to third-party", [], [], "", "", "", [], ""⟩,
        ⟨.right, "agricultural producer", "retains lien on sale proceeds and inventory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 8⟩, [⟨.effect, "waiver agreement", "void as contrary to public policy", [], [], "", "", "", [], ""⟩,
        ⟨.power, "agricultural producer", "waive right to file notice", ["purchaser is association member belongs to"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s87_762 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "lien under ORS 87.755", "expires 180 days after attaching", [], ["lien extended"], "", "", "", [], ""⟩,
        ⟨.effect, "lien under ORS 87.755", "expires 18 months after attaching", ["lien extended"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "agricultural producer", "extend lien by filing notice", [], [], "", "", "Secretary of State or ORS 87.242", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.duty, "agricultural producer", "state demand deducting credits and offsets", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.duty, "agricultural producer", "state name of grain purchaser", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.duty, "agricultural producer", "describe grain delivered or transferred", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 5⟩, [⟨.duty, "agricultural producer", "state claim is bona fide existing debt", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x25, "2/e", some 6⟩, [⟨.duty, "agricultural producer", "state date payment originally due", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x25, "2/f", some 7⟩, [⟨.power, "Secretary of State", "require other information in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 8⟩, [⟨.duty, "agricultural producer", "send notice to secured parties by mail", ["notice of lien filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 9⟩, [⟨.duty, "agricultural producer", "send notice within 20 days after filing", [], [], "within 20 days after filing", "", "", [], ""⟩,
        ⟨.effect, "lien under ORS 87.755", "subordinate to unnotified perfected security interest", ["notice not sent within required time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 10⟩, [⟨.procedure, "period for act", "extended to end of next business day", ["last day Saturday or legal holiday"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s87_767 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "Secretary of State", "prescribe form of notices", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "include notice in financing statement index", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "maintain notices as public records", [], [], "period established by secretary", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "Secretary of State", "establish nonrefundable fees for filing and copies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s87_772 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "lien under ORS 87.755(1)", "expires unless foreclosure suit timely brought", [], [], "180 days or 18 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.procedure, "lien under ORS 87.755(1)", "foreclosed as provided for liens generally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "court", "allow filing costs and attorney fees", ["entering judgment for plaintiff"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s87_777 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "agricultural producer", "file certificate declaring payment and discharge", ["lien filed", "full payment received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "Secretary of State", "enter certificate in financing statement index", [], [], "upon receiving certificate", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "agricultural producer", "liable for $100 and actual damages", ["fails to file certificate in 10 days"], [], "", "$100 damages", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s87_806 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "filer", "file federal lien notices under these sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "filer", "file real property federal lien notices", [], [], "", "", "recorder of conveyances or county clerk", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "filer", "file personal property federal lien notices", [], [], "after October 15, 1983", "", "office of Secretary of State", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s87_811 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.right, "certified federal lien notice", "entitled to be filed without further attestation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_816 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "mark, hold, index notice like financing statement", [], [], "", "", "notice presented to Secretary", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.duty, "filing officer", "indorse, file alphabetically or enter in index", [], [], "", "", "notice presented to other officer", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 4⟩, [⟨.duty, "Secretary of State", "mark, hold, index like termination statement", [], [], "", "", "certificate of release presented", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 5⟩, [⟨.duty, "Secretary of State", "hold, mark, index like collateral release", [], [], "", "", "certificate of discharge or subordination", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 6⟩, [⟨.duty, "Secretary of State", "mark, hold, index like financing amendment", [], [], "", "", "certificate of nonattachment presented", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 7⟩, [⟨.duty, "filing officer", "attach to original notice and index", [], [], "", "", "refiled notice or certificate presented", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 10⟩, [⟨.duty, "filing officer", "issue certificate of filings naming person", [], [], "upon request", "", "", [], ""⟩,
        ⟨.duty, "filing officer", "show UCC financing statements on certificate", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "prescribe uniform certificate fee by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "prescribe additional fee for nonstandard requests", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "filing officer", "furnish copy of federal lien notice", [], [], "upon request", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 11⟩, [⟨.effect, "notice or refiling of federal lien", "effective for 10 years from assessment", [], [], "", "10 years", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5/a", some 12⟩, [⟨.duty, "filer", "state date tax was assessed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5/b", some 13⟩, [⟨.duty, "filer", "state effective period is under federal law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s87_821 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.procedure, "Secretary of State", "prescribe filing and indexing fee by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filing and indexing fee", "nonrefundable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.permission, "filing officer", "collect fee at filing or deferred billing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s87_826 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.purpose, "ORS 87.806 to 87.831", "make uniform federal lien registration law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_831 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.other, "ORS 87.806 to 87.831", "cited as Uniform Federal Lien Registration Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_855 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "employer", "pay required contributions to benefit plan", [], [], "", "", "", [], ""⟩,
        ⟨.right, "affected employee", "lien on earnings and business property", ["employer fails to pay contributions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.effect, "employee benefit plan lien", "priority over subsequent liens and unrecorded liens", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "employee benefit plan lien", "does not have priority over labor liens", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s87_860 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "lien claimant or representative", "file notice of claim and deliver copy", [], [], "within 60 days of delinquency", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "recording officer", "file and index notice of claim", [], [], "", "", "Index of Employe Benefit Plan Liens", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s87_865 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.permission, "lien claimant", "enforce lien by circuit court suit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.permission, "lien claimants", "join in same foreclosure suit", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "consolidate separate suits; award costs and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.effect, "benefit plan lien", "extinguished unless complaint filed within 6 months", [], [], "", "6 months", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s87_870 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.definition, "customer, mold, and molder", "definitions in ORS 98.470", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_872 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.right, "molder", "lien on retained mold for balance due", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "molder", "retain possession of mold until paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "molder", "serve notice of lien to customer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.duty, "molder", "state lien claimed for work performed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [⟨.duty, "molder", "demand payment within 60 days after service", [], [], "", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 4⟩, [⟨.permission, "molder", "sell mold at public sale", ["not paid within 60 days"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s87_876 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "molder", "notify customer of sale by registered mail", [], [], "before selling mold", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.duty, "molder", "include intention to sell in 30 days", [], [], "", "30 days", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.duty, "molder", "include description of mold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 3⟩, [⟨.duty, "molder", "include time and place of sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/d", some 4⟩, [⟨.duty, "molder", "include itemized statement for amount due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 5⟩, [⟨.duty, "molder", "publish notice in newspaper of general circulation", ["notice returned as undeliverable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 6⟩, [⟨.duty, "molder", "pay excess proceeds to lienholder, customer, General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 7⟩, [⟨.prohibition, "molder", "sell mold in violation of federal rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s87_910 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.right, "lien claimant", "add filing fees to claim amount", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_920 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.prohibition, "unauthorized recorded document", "create lien, affect title, or give notice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s87_930 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.duty, "Secretary of State", "furnish list of financing statement filers", [], [], "upon request", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1", some 0⟩, [⟨.duty, "Secretary of State", "include secured party name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.duty, "Secretary of State", "include filing number and date of filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.duty, "Secretary of State", "include other necessary or proper information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s87_603, c_s87_607, c_s87_613, c_s87_617, c_s87_623, c_s87_627, c_s87_633, c_s87_685, c_s87_686, c_s87_687, c_s87_689, c_s87_691, c_s87_693, c_s87_694, c_s87_695, c_s87_700, c_s87_705, c_s87_710, c_s87_715, c_s87_725, c_s87_730, c_s87_735, c_s87_736, c_s87_750, c_s87_755, c_s87_762, c_s87_767, c_s87_772, c_s87_777, c_s87_806, c_s87_811, c_s87_816, c_s87_821, c_s87_826, c_s87_831, c_s87_855, c_s87_860, c_s87_865, c_s87_870, c_s87_872, c_s87_876, c_s87_910, c_s87_920, c_s87_930]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s87_603, c_s87_607, c_s87_613, c_s87_617, c_s87_623, c_s87_627, c_s87_633, c_s87_685, c_s87_686, c_s87_687, c_s87_689, c_s87_691, c_s87_693, c_s87_694, c_s87_695, c_s87_700, c_s87_705, c_s87_710, c_s87_715, c_s87_725, c_s87_730, c_s87_735, c_s87_736, c_s87_750, c_s87_755, c_s87_762, c_s87_767, c_s87_772, c_s87_777, c_s87_806, c_s87_811, c_s87_816, c_s87_821, c_s87_826, c_s87_831, c_s87_855, c_s87_860, c_s87_865, c_s87_870, c_s87_872, c_s87_876, c_s87_910, c_s87_920, c_s87_930].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T87.N1
