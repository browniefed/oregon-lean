import UsLaw.Kernel.Norm
import States.OR.Code.T709.S0

namespace States.OR.Rules.Code.T709.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T709.«s709.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T709.«s709.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T709.«s709.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T709.«s709.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T709.«s709.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T709.«s709.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T709.«s709.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T709.«s709.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T709.«s709.110»
noncomputable abbrev x9 : Sec := States.OR.Code.T709.«s709.120»
noncomputable abbrev x10 : Sec := States.OR.Code.T709.«s709.130»
noncomputable abbrev x11 : Sec := States.OR.Code.T709.«s709.140»
noncomputable abbrev x12 : Sec := States.OR.Code.T709.«s709.145»
noncomputable abbrev x13 : Sec := States.OR.Code.T709.«s709.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T709.«s709.160»
noncomputable abbrev x15 : Sec := States.OR.Code.T709.«s709.170»
noncomputable abbrev x16 : Sec := States.OR.Code.T709.«s709.175»
noncomputable abbrev x17 : Sec := States.OR.Code.T709.«s709.190»
noncomputable abbrev x18 : Sec := States.OR.Code.T709.«s709.200»
noncomputable abbrev x19 : Sec := States.OR.Code.T709.«s709.210»
noncomputable abbrev x20 : Sec := States.OR.Code.T709.«s709.220»
noncomputable abbrev x21 : Sec := States.OR.Code.T709.«s709.240»
noncomputable abbrev x22 : Sec := States.OR.Code.T709.«s709.270»
noncomputable abbrev x23 : Sec := States.OR.Code.T709.«s709.280»
noncomputable abbrev x24 : Sec := States.OR.Code.T709.«s709.290»
noncomputable abbrev x25 : Sec := States.OR.Code.T709.«s709.300»
noncomputable abbrev x26 : Sec := States.OR.Code.T709.«s709.330»
noncomputable abbrev x27 : Sec := States.OR.Code.T709.«s709.335»
noncomputable abbrev x28 : Sec := States.OR.Code.T709.«s709.340»
noncomputable abbrev x29 : Sec := States.OR.Code.T709.«s709.350»
noncomputable abbrev x30 : Sec := States.OR.Code.T709.«s709.390»
noncomputable abbrev x31 : Sec := States.OR.Code.T709.«s709.400»
noncomputable abbrev x32 : Sec := States.OR.Code.T709.«s709.410»
noncomputable abbrev x33 : Sec := States.OR.Code.T709.«s709.420»
noncomputable abbrev x34 : Sec := States.OR.Code.T709.«s709.430»
noncomputable abbrev x35 : Sec := States.OR.Code.T709.«s709.440»
noncomputable abbrev x36 : Sec := States.OR.Code.T709.«s709.450»
noncomputable abbrev x37 : Sec := States.OR.Code.T709.«s709.460»
noncomputable abbrev x38 : Sec := States.OR.Code.T709.«s709.520»
noncomputable abbrev x39 : Sec := States.OR.Code.T709.«s709.525»
noncomputable abbrev x40 : Sec := States.OR.Code.T709.«s709.530»
noncomputable abbrev x41 : Sec := States.OR.Code.T709.«s709.535»
noncomputable abbrev x42 : Sec := States.OR.Code.T709.«s709.540»
noncomputable abbrev x43 : Sec := States.OR.Code.T709.«s709.600»
noncomputable abbrev x44 : Sec := States.OR.Code.T709.«s709.980»

noncomputable def c_s709_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.prohibition, "company", "transact trust business without certificate of authority", [], ["ORS 709.030(4)", "subsection 4"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.procedure, "company", "file written application with director", [], [], "", "", "to procure certificate of authority", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.effect, "application", "must contain name of company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.effect, "application", "must contain state or country of organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.effect, "application", "must contain date of incorporation or organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 5⟩, [⟨.effect, "application", "must contain duration period if not perpetual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/e", some 6⟩, [⟨.effect, "application", "must contain mailing address for notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/f", some 7⟩, [⟨.effect, "application", "must contain principal office address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/g", some 8⟩, [⟨.effect, "application", "must contain proposed registered office and agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/h", some 9⟩, [⟨.effect, "application", "must contain background, experience, and qualification statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/i", some 10⟩, [⟨.effect, "application", "must contain names and addresses of executives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/j", some 11⟩, [⟨.effect, "application", "must contain additional information required by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/k", some 12⟩, [⟨.effect, "application", "must contain verified signature of chief executive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/L", some 13⟩, [⟨.effect, "application", "must include authenticated status certificate within 60 days", [], [], "within 60 days of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/m", some 14⟩, [⟨.effect, "application", "must include authenticated foreign corporation certificate or application", [], [], "within 60 days of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/n", some 15⟩, [⟨.effect, "application", "must include $2,500 application fee", [], ["item A", "item B"], "", "$2,500 fee", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/n/A", some 16⟩, [⟨.exemption, "applicant", "exempt from fee if applying under 707", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/n/B", some 17⟩, [⟨.exemption, "applicant", "exempt from fee if director reduces/waives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 18⟩, [⟨.duty, "Director of Department of Consumer and Business Services", "direct applicant to make security deposit", ["application conforms", "applicant qualified"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Department of Consumer and Business Services", "issue and send certificate of authority", ["security deposit made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 19⟩, [⟨.exemption, "company", "procurement requirement inapplicable", ["federal preemption", "bank transacting October 4, 1997"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s709_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.permission, "Oregon trust company", "be organized as limited liability company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.definition, "Articles of incorporation", "articles of organization defined in ORS 63.001", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.definition, "Bylaws", "operating agreement defined in ORS 63.001", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.definition, "Certificate of incorporation", "certificate of organization issued to trust company", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.definition, "Corporation", "limited liability company under ORS 63.001", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 6⟩, [⟨.definition, "Director, directors or board of directors", "trust company manager or managers", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "2/f", some 7⟩, [⟨.definition, "Dividends", "distributions defined in ORS 63.001", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "2/g", some 8⟩, [⟨.definition, "Incorporator", "trust company organizer under ORS 63.001", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "2/h", some 9⟩, [⟨.definition, "Share or stock", "membership interest defined in ORS 63.001", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "2/i", some 10⟩, [⟨.definition, "Stockholder, stockholders, shareholder or shareholders", "trust company member or members", [], [], "", "", "Bank Act", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 11⟩, [⟨.duty, "Oregon trust company LLC", "organize under authority of Director", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS chapter 63", "governs trust company LLC operation and existence", [], ["subsection (4)", "conflicts with Bank Act"], "", "", "", [], ""⟩,
        ⟨.effect, "Bank Act", "controls over ORS chapter 63", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 13⟩, [], true⟩,
    ⟨⟨x1, "4/a/A", some 14⟩, [⟨.duty, "Oregon trust company LLC", "state existence is perpetual in articles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a/B", some 15⟩, [⟨.duty, "Oregon trust company LLC", "provide management by at least five managers", [], [], "", "at least 5 managers", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 16⟩, [⟨.duty, "Oregon trust company LLC", "be managed exclusively by board of managers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "board of managers", "has rights, powers, duties of directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/c", some 17⟩, [⟨.effect, "membership interests", "are freely transferable without consent", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "transferee of membership interest", "becomes member with all member rights", [], [], "immediately upon transfer completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/d", some 18⟩, [⟨.exemption, "Oregon trust company LLC", "ORS 63.621 (2) to (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 19⟩, [⟨.duty, "Oregon trust company LLC", "require in articles liquidation conforms with Bank Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 20⟩, [⟨.duty, "Oregon trust company LLC", "have officers described in ORS 707.700", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board of managers", "elect officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 21⟩, [⟨.duty, "Oregon trust company LLC", "have written operating agreement consistent with Bank Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 22⟩, [⟨.permission, "persons", "act as organizers of trust company LLC", [], [], "", "not fewer than 5", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s709_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person not a trust company", "transact trust business in state", [], ["subsection (4)"], "", "", "", [], ""⟩,
        ⟨.duty, "person transacting trust business", "obtain Director approval if required", [], ["subsection (4)", "ORS 709.005"], "", "", "", [], ""⟩,
        ⟨.duty, "person transacting trust business", "deposit required security with director", [], ["subsection (4)", "ORS 709.005"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.procedure, "person depositing security", "deposit cash or marketable interest-bearing securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.procedure, "person depositing security", "deposit approved surety bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.procedure, "person depositing security", "deposit irrevocable letter of credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.procedure, "person depositing security", "deposit combination of permitted security types", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.effect, "required deposit", "is $50,000", ["trust assets under $1 million"], [], "", "$50,000", "", [], ""⟩,
        ⟨.effect, "required deposit", "is $100,000", ["trust assets $1M to $1.5M"], [], "", "$100,000", "", [], ""⟩,
        ⟨.effect, "required deposit", "increases $25,000 per $500,000 over $1.5M", [], ["total exceeds $1 million"], "", "+$25,000 per $500,000; max $1M", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [⟨.duty, "Director", "hold deposited securities as trustee for beneficiaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 7⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 8⟩, [⟨.exemption, "person", "not required to be trust company", ["does not regularly transact trust business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 9⟩, [⟨.exemption, "person", "not required to be trust company", ["acts authorizedly as trust company agent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 10⟩, [⟨.exemption, "person", "not required to be trust company", ["attorney rendering customary attorney service"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/d", some 11⟩, [⟨.exemption, "person", "not required to be trust company", ["acts as trustee under deed of trust"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/e", some 12⟩, [⟨.exemption, "person", "not required to be trust company", ["licensed broker rendering customary broker service"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/f", some 13⟩, [⟨.exemption, "person", "not required to be trust company", ["licensed escrow agent rendering customary service"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/g", some 14⟩, [⟨.exemption, "person", "not required to be trust company", ["exempted from subsection (1) by rule"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s709_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.procedure, "trust company", "deposit only specified classes of securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.procedure, "trust company", "deposit US obligations or faith-pledged obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "trust company", "deposit qualifying state or municipal bonds", [], [], "", "population at least 2,000 or 25,000", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.effect, "eligible state or municipal bonds", "must comply with constitution and laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.effect, "eligible state or municipal bonds", "must be general obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.effect, "eligible state or municipal bonds", "must have no default in five years", [], [], "5 years preceding deposit", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.procedure, "trust company", "deposit qualifying real estate first lien obligations", [], [], "", "obligation not exceeding 50 percent", "", [], ""⟩,
        ⟨.duty, "trust company", "file required appraisal, title evidence, and insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s709_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "authorized trust company", "deposit guaranteed notes, bonds, or participation certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.procedure, "authorized trust company", "deposit notes or bonds guaranteed by mortgage insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.procedure, "authorized trust company", "deposit authorized mortgage participation certificates", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s709_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "ORS 709.030 deposit", "primarily liable for fiduciary malfeasance", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "creditor", "reach deposit for non-malfeasance debt", [], ["malfeasance liability has been discharged"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.right, "person suffering loss", "recover loss from ORS 709.030 deposit", ["breach of trust committed to company"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Director", "charge reasonable amount for deposit expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.power, "Director", "apply accrued interest or earnings to charges", ["trust company fails to pay charges"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "Director", "report nonpayment to Attorney General", ["trust company fails to pay charges"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "institute action against trust company", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s709_110 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "trust company", "deposit required title documents with notes/bonds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Director", "require title documents when partial issue deposited", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "require trustee certificate that documents are deposited", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_120 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Director", "require immediate substitution of deposited securities", ["market value depreciated below required amount"], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "permit substitution of securities upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.right, "depositing trust company", "owns all interest, income, or dividends", [], [], "", "", "", [], ""⟩,
        ⟨.right, "depositing trust company", "receive and retain interest, income, or dividends", ["trust company is solvent"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s709_130 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "appointing court", "require indemnity bond from trust company", ["single account exceeds equity"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_140 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "State of Oregon", "liable for return of deposited funds/securities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_145 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.permission, "trust company", "invest capital in ORS 709.040 securities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.permission, "trust company", "act as fiscal or transfer agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.permission, "trust company", "receive and disburse money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.permission, "trust company", "transfer, register, countersign evidences of indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.permission, "trust company", "authenticate and certify bonds and certificates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.permission, "trust company", "act as attorney-in-fact or agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 5⟩, [⟨.permission, "trust company", "lease, hold, purchase, and convey real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 6⟩, [⟨.permission, "trust company", "receive deposits of property and loan trust funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [⟨.permission, "trust company", "act as trustee; execute municipal/corporate trusts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 8⟩, [⟨.permission, "trust company", "be appointed and act as fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 9⟩, [⟨.permission, "trust company", "accept and execute lawful trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 10⟩, [⟨.permission, "trust company", "rent safe deposit receptacles; receive safekeeping property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 11⟩, [⟨.permission, "trust company", "purchase, invest in, and sell debt evidences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 12⟩, [⟨.permission, "trust company", "discount and negotiate notes, drafts, debt evidences", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "trust company", "accept future drafts and issue letters of credit", [], [], "not exceeding one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10", some 13⟩, [⟨.power, "trust company", "exercise other Bank Act powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s709_160 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.prohibition, "trust company", "advertise legal advice, furnish advice, or practice law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.penalty, "violating trust company", "ineligible for judicial fiduciary appointment for year", [], [], "one year", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s709_170 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.definition, "Common trust fund", "fund for collective investment of fiduciary moneys", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "two or more trust companies", "affiliated if same IRC 1504 group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "trust company", "establish common trust funds", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "trust company", "invest lawful funds in common trust fund", [], ["prohibited by instrument, judgment, order", "cofiduciary consents"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Director", "adopt rules governing common trust funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trust company", "comply with Director common trust fund rules", [], ["qualified national bank"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.exemption, "trust company", "court accounting for common trust funds", [], ["ordered by court"], "", "", "", [], ""⟩,
        ⟨.right, "trust company", "obtain common trust fund settlement upon application", [], [], "", "", "circuit court of principal office", [], ""⟩], true⟩,
    ⟨⟨x15, "4/a", some 4⟩, [⟨.duty, "circuit court", "order notice by three successive weekly publications", [], [], "first at least 20 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 5⟩, [⟨.duty, "circuit court", "order notice mailed to known participating beneficiaries", [], [], "at least 14 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/c", some 6⟩, [⟨.power, "circuit court", "order further notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s709_175 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.prohibition, "trust company", "invest trust funds in affiliate-related property", [], ["ORS 709.220", "subsection (2)", "instrument or court authorizes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.prohibition, "trust company", "invest in trust company, directors, officers, employees", [], ["ORS 709.220", "subsection (2)", "instrument or court authorizes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.prohibition, "trust company", "invest in affiliated individuals", [], ["ORS 709.220", "subsection (2)", "instrument or court authorizes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.prohibition, "trust company", "invest in organizations where company/personnel hold interest", [], ["ORS 709.220", "subsection (2)", "instrument or court authorizes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.prohibition, "trust company", "invest in affiliates or affiliates' personnel", [], ["ORS 709.220", "subsection (2)", "instrument or court authorizes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.prohibition, "trust company", "invest with individuals where company has interest", [], ["ORS 709.220", "subsection (2)", "instrument or court authorizes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 6⟩, [⟨.prohibition, "trust company", "invest with organizations where company has interest", [], ["ORS 709.220", "subsection (2)", "instrument or court authorizes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 7⟩, [⟨.exemption, "trust company", "investment in investment company advised by company/affiliate", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "trust company", "receive reasonable fees for investment services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 8⟩, [⟨.effect, "companies", "affiliated if members of IRC 1504 group", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s709_190 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "banking institution and non-Oregon institution", "establish separate trust department in office", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "banking institution and non-Oregon institution", "maintain separate trust books and accounts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "banking institution and non-Oregon institution", "segregate trust department property from other property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "banking institution and non-Oregon institution", "show ownership of all trust property in books", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.permission, "trust department", "hold account security certificates separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.permission, "trust department", "hold same class security certificates in bulk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trust department", "certify in writing held securities upon demand", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "trust department", "subject to specified regulator rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b/A", some 4⟩, [⟨.effect, "banking institution", "subject to Director rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b/B", some 5⟩, [⟨.effect, "out-of-state bank", "subject to appropriate state supervisor rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b/C", some 6⟩, [⟨.effect, "extranational institution", "subject to country supervising official rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b/D", some 7⟩, [⟨.effect, "national bank", "subject to Comptroller of the Currency rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 8⟩, [⟨.duty, "banking institution and non-Oregon institution", "keep and retain records for regulatory reporting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "banking institution and non-Oregon institution", "contain full information relative to each account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 9⟩, [⟨.duty, "banking institution", "retain trust records for three years after termination", [], [], "three years from termination", "", "", [], ""⟩,
        ⟨.duty, "non-Oregon institution or federal bank", "retain trust records per organizing jurisdiction law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "non-Oregon institution or federal bank", "retain trust records for three years", ["jurisdiction specifies no retention period"], [], "three years", "", "", [], ""⟩,
        ⟨.duty, "non-Oregon institution or federal bank", "make records available for examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 10⟩, [⟨.power, "Comptroller or federal supervisor", "examine federal bank records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 11⟩, [⟨.power, "state supervisor", "examine out-of-state bank and trust records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c", some 12⟩, [⟨.power, "country supervising official", "examine extranational institution records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s709_200 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.permission, "trust company", "take authorized trust property in own/nominee name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.permission, "trust company", "execute satisfaction or transfer in own name", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s709_210 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.exemption, "trust company", "not required to disclose fiduciary capacity or terms", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person dealing with company", "inquire into fiduciary capacity or trust terms", [], ["specified in ORS 709.270"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_220 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "trust company", "hold trust funds uninvested longer than reasonable", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trust company", "carry trust funds in separate account", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "trust company, bank, institution", "use trust funds in business conduct", [], ["deposited under paragraph (1) conditions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.procedure, "trust company, bank, institution", "set aside eligible bonds or securities", ["funds deposited in own department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.procedure, "trust company, bank, institution", "set aside surety bond", ["funds deposited in own department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.procedure, "trust company, bank, institution", "set aside irrevocable letter of credit", ["funds deposited in own department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.procedure, "trust company, bank, institution", "set aside combination of securities, letters, bond", ["funds deposited in own department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 5⟩, [⟨.duty, "surety company", "be authorized in state and director-approved", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "principal and issuer", "indemnify trust fund owners against loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 6⟩, [⟨.effect, "security deposit", "equal trust funds portion uninsured by US", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 7⟩, [⟨.right, "trust fund owners", "lien on securities or right on bond", ["trust company, bank, or institution fails"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s709_240 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.exemption, "trust company", "no oath, indemnity bond or security required", [], ["required by ORS 709.030 and 709.130"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_270 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "trust company", "keep private trust communications and writings inviolate", [], ["otherwise provided in section"], "", "", "", [], ""⟩,
        ⟨.prohibition, "creditor or stockholder", "disclosure or knowledge of trust communications", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "officers, manager, attorney", "know of private trust communication or writing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "require disclosure of trust communication or writing", [], [], "", "", "pending suit touching trust", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_280 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.prohibition, "trust company", "make loan to director, officer, employee, affiliate", [], ["specifically authorized by trust terms"], "", "", "", [], ""⟩,
        ⟨.prohibition, "trust company", "permit director, officer, employee, affiliate debt", [], ["specifically authorized by trust terms"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.prohibition, "officer, director, employee", "knowingly violate section or aid violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.exemption, "trust company", "may maintain time or demand affiliate deposits", ["affiliate complies with ORS 709.220"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s709_290 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Director of DCBS", "initiate proceedings to close delayed trust", ["examination reveals unreasonable delay"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_300 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.permission, "qualified national bank", "transact trust business under federal law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public officials", "perform Bank Act acts for national banks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.power, "qualified national bank", "act in any fiduciary capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.power, "qualified national bank", "use word trust in corporate name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.power, "qualified national bank", "advertise authority in fiduciary capacities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s709_330 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.effect, "purchasing corporation", "succeeds unencumbered to selling corporation's relations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "sale or transfer", "does not effect renunciation of letters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "successor fiduciary", "file and serve notice of change", ["fiduciary change requires court approval"], [], "within 90 days after effective change", "", "", [], ""⟩,
        ⟨.permission, "successor fiduciary", "serve notice under ORCP 9 or publish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.right, "beneficiary or interested person", "apply to court for change or relief", [], [], "within 90 days after notice service", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s709_335 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.permission, "trust company", "conduct transactions and verify digital signatures", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_340 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "trust company quitting business", "furnish evidence of release from obligations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "examine quitting trust company", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "revoke certificate and return deposited securities", ["satisfied all obligations are discharged"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_350 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "liquidation court", "handle appointment of successor trustee", ["company enters liquidation or receivership"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "liquidation court", "order interested persons to appoint or show", [], [], "upon petition filing", "", "", [], ""⟩,
        ⟨.effect, "court order", "may be general in terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "liquidation court", "appoint successor trustee", ["interested persons fail to appoint"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.effect, "successor trustee", "succeeds to rights, powers, obligations", [], ["pre-transfer management claims"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.procedure, "liquidation court", "publish order copy in general newspaper", [], [], "weekly for 4 successive weeks", "", "", [], ""⟩,
        ⟨.procedure, "liquidation court", "publish in Oregon newspaper of general circulation", ["no county paper or outside court"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "liquidation court", "proof of publication made like summons proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 5⟩, [⟨.effect, "court", "acquires full jurisdiction upon filing and publishing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "liquidation court", "require director to mail order copy", [], [], "", "", "last-known address", [], ""⟩,
        ⟨.effect, "mailing failure or nonreceipt", "does not affect jurisdiction or order validity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 6⟩, [⟨.exemption, "minors or incompetents", "appearance by guardian ad litem not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8", some 7⟩, [⟨.effect, "subsections (2) to (6)", "apply to Oregon-organized trust companies", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "other trust company proceedings", "governed by laws of initiating jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "director or interested person", "participate in out-of-state liquidation proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "successor trustee", "succeeds to rights, powers, obligations", [], ["pre-transfer management claims"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s709_390 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "Director of DCBS", "file verified petition in circuit court", ["trust company discontinues trust business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.procedure, "Director of DCBS", "state company is closing, dissolving, or liquidating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.procedure, "Director of DCBS", "request determination of claims against deposit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 3⟩, [⟨.duty, "Director of DCBS", "file verified petition in liquidation court", ["liquidation commenced in other court"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s709_400 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "court", "order claimants to start circuit court action", [], [], "within 6 months after order date", "", "", [], ""⟩,
        ⟨.effect, "unfiled claim", "barred", ["not filed within 6 months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.procedure, "court", "publish order in county newspaper", [], [], "weekly for 4 to 12 weeks", "", "", [], ""⟩,
        ⟨.procedure, "court", "publish order in Oregon general circulation newspaper", ["no newspaper published in county"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court clerk", "proof of publication filed like summons proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.effect, "court", "exclusive jurisdiction over securities and claimants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.duty, "court", "require director to mail order copy", [], [], "", "", "last-known address", [], ""⟩,
        ⟨.effect, "mailing failure or nonreceipt", "does not affect jurisdiction or validity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 4⟩, [⟨.exemption, "minors or incompetents", "appearance by guardian ad litem not necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6", some 5⟩, [⟨.effect, "subsections (1) to (4)", "apply to Oregon-organized trust companies", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "other proceedings", "governed by law of petitioning jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "publish notice in Oregon general circulation newspaper", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "mail order copy to Oregon trustors, beneficiaries", [], [], "", "", "last-known address", [], ""⟩,
        ⟨.effect, "mailing failure or nonreceipt", "does not affect jurisdiction or validity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s709_410 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "petition filing by director", "terminates right to do trust business", [], ["as necessary to wind up trusts"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_420 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.effect, "Director of DCBS", "necessary party defendant in claim actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.prohibition, "claimant", "action begun unless summons served within deadline", [], [], "within 60 days after order deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.effect, "deposit claim actions", "preference on Oregon trial and appellate calendars", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s709_430 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.prohibition, "Director of DCBS", "release deposit before final judgments", ["claims begun within 6 months"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "order payment before final judgments", ["claims begun within 6 months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "court", "pay established claims from deposit", ["actions finally determined"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "distribute deposit pro rata among claimants", ["deposit insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.duty, "court", "enter judgment paying balance to company", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s709_440 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "unpaid charges and expenses of director", "first and prior lien on deposit", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court or director", "pay director's charges before deposit released", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_450 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "court", "order director to sell deposited securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.procedure, "Director of DCBS", "pay unpaid charges and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.procedure, "Director of DCBS", "pay established claims against deposit", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s709_460 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.exemption, "merger or consolidation", "ORS 709.390 to 709.450 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "Director of DCBS", "return excess combined security deposit", [], [], "immediately upon merger completion", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s709_520 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "Oregon trust company", "convert into out-of-state trust company", ["prior supervisory approval"], [], "", "", "", [], ""⟩,
        ⟨.effect, "Oregon charter", "terminates upon conversion completion", [], ["purposes specified in ORS 711.190"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "Director of DCBS", "grant Oregon charter to converting trust company", ["meets Bank Act organization standards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.procedure, "out-of-state trust company", "file corporate compliance certificate signed by CEO", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.procedure, "out-of-state trust company", "file stockholder-approved articles of incorporation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s709_525 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.power, "Oregon trust company", "merge or have shares acquired", ["permitted by supervisory jurisdiction laws"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon trust company", "follow procedures in ORS 711.130 to 711.145", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_530 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.effect, "ORS 711.190, 711.197, 711.199", "applicable to merging or converting trust company", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_535 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.power, "Oregon trust company", "sell assets or transfer liabilities", ["outside ordinary course", "director approval"], [], "", "", "", [], ""⟩,
        ⟨.duty, "parties", "document transfer with acquisition agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors of each party", "approve acquisition transaction agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "Oregon trust company", "send acquisition notice to stockholders", [], [], "within 30 days after board approval", "", "", [], ""⟩,
        ⟨.effect, "acquisition transaction", "requires two-thirds stockholder approval per class", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.duty, "Director of DCBS", "approve acquisition transaction", ["criteria 3/a through 3/d met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/a", some 3⟩, [⟨.effect, "transaction", "conforms with Bank Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/b", some 4⟩, [⟨.effect, "transaction", "not detrimental to safety and soundness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/c", some 5⟩, [⟨.effect, "transaction", "not contrary to public interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/d", some 6⟩, [⟨.effect, "transaction", "permitted by out-of-state supervisory authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 7⟩, [⟨.duty, "Director of DCBS", "state objections in writing and allow cure", ["director disapproves transaction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 8⟩, [⟨.right, "party to agreement", "appeal director's decision", [], [], "", "", "ORS 183.415 to 183.500", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s709_540 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.right, "stockholder of Oregon trust company", "rights granted under ORS 711.175, 711.180, 711.185", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s709_600 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.effect, "pre-Bank Act trust corporations", "subject to DCBS Director and ORS 706-716", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.permission, "Corporation Commissioner", "retain copies of articles and filings", ["corporation carries on non-trust business"], [], "", "", "", [], ""⟩,
        ⟨.effect, "such corporations", "subject to ORS chapter 60", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s709_980 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.penalty, "violator", "civil penalty up to $2,500 per offense", [], [], "", "max $2,500", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.duty, "State Treasurer", "deposit forfeited money into specified fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.procedure, "director", "recover penalty as in ORS 706.980", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s709_005, c_s709_015, c_s709_030, c_s709_040, c_s709_050, c_s709_060, c_s709_070, c_s709_080, c_s709_110, c_s709_120, c_s709_130, c_s709_140, c_s709_145, c_s709_150, c_s709_160, c_s709_170, c_s709_175, c_s709_190, c_s709_200, c_s709_210, c_s709_220, c_s709_240, c_s709_270, c_s709_280, c_s709_290, c_s709_300, c_s709_330, c_s709_335, c_s709_340, c_s709_350, c_s709_390, c_s709_400, c_s709_410, c_s709_420, c_s709_430, c_s709_440, c_s709_450, c_s709_460, c_s709_520, c_s709_525, c_s709_530, c_s709_535, c_s709_540, c_s709_600, c_s709_980]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s709_005, c_s709_015, c_s709_030, c_s709_040, c_s709_050, c_s709_060, c_s709_070, c_s709_080, c_s709_110, c_s709_120, c_s709_130, c_s709_140, c_s709_145, c_s709_150, c_s709_160, c_s709_170, c_s709_175, c_s709_190, c_s709_200, c_s709_210, c_s709_220, c_s709_240, c_s709_270, c_s709_280, c_s709_290, c_s709_300, c_s709_330, c_s709_335, c_s709_340, c_s709_350, c_s709_390, c_s709_400, c_s709_410, c_s709_420, c_s709_430, c_s709_440, c_s709_450, c_s709_460, c_s709_520, c_s709_525, c_s709_530, c_s709_535, c_s709_540, c_s709_600, c_s709_980].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T709.N0
