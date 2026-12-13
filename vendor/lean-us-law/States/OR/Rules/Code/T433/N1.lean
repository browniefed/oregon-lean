import UsLaw.Kernel.Norm
import States.OR.Code.T433.S0

namespace States.OR.Rules.Code.T433.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T433.«s433.770»
noncomputable abbrev x1 : Sec := States.OR.Code.T433.«s433.800»
noncomputable abbrev x2 : Sec := States.OR.Code.T433.«s433.805»
noncomputable abbrev x3 : Sec := States.OR.Code.T433.«s433.810»
noncomputable abbrev x4 : Sec := States.OR.Code.T433.«s433.815»
noncomputable abbrev x5 : Sec := States.OR.Code.T433.«s433.817»
noncomputable abbrev x6 : Sec := States.OR.Code.T433.«s433.820»
noncomputable abbrev x7 : Sec := States.OR.Code.T433.«s433.825»
noncomputable abbrev x8 : Sec := States.OR.Code.T433.«s433.830»
noncomputable abbrev x9 : Sec := States.OR.Code.T433.«s433.835»
noncomputable abbrev x10 : Sec := States.OR.Code.T433.«s433.840»
noncomputable abbrev x11 : Sec := States.OR.Code.T433.«s433.845»
noncomputable abbrev x12 : Sec := States.OR.Code.T433.«s433.847»
noncomputable abbrev x13 : Sec := States.OR.Code.T433.«s433.850»
noncomputable abbrev x14 : Sec := States.OR.Code.T433.«s433.855»
noncomputable abbrev x15 : Sec := States.OR.Code.T433.«s433.860»
noncomputable abbrev x16 : Sec := States.OR.Code.T433.«s433.870»
noncomputable abbrev x17 : Sec := States.OR.Code.T433.«s433.875»
noncomputable abbrev x18 : Sec := States.OR.Code.T433.«s433.990»
noncomputable abbrev x19 : Sec := States.OR.Code.T433.«s433.992»

noncomputable def c_s433_770 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "district attorney", "maintain equitable action to enjoin permit violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "enforcement cases or appeals", "given preference on court docket", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s433_800 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Adrenal crisis", "sudden severe worsening of adrenal insufficiency symptoms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Adrenal insufficiency", "hormonal disorder from underproducing adrenal glands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Allergen", "substance evoking adverse response in sensitive individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "Allergic response", "medical condition caused by exposure to allergen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "Hypoglycemia", "condition of low blood sugar producing symptoms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.definition, "Nurse practitioner", "nurse practitioner licensed under ORS chapter 678", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.definition, "Other treatment", "oral administration of food containing glucose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.definition, "Other treatment has failed", "hypoglycemic symptoms worsened or student becomes unresponsive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.definition, "Physician", "physician licensed under ORS chapter 677", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 9⟩, [⟨.definition, "Physician associate", "physician associate licensed under ORS 677.505-525", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s433_805 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.purpose, "Legislative Assembly", "authorize lifesaving emergency treatment by individuals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s433_810 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "adopt rules necessary for administration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "include input from education and health organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Oregon Health Authority", "develop or approve training protocols and provide upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s433_815 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "physician PA or nurse practitioner", "conduct allergic response training curricula", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "assigned health care professional or EMS", "conduct allergic response training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "allergic response training curricula", "include recognition of systemic allergic response symptoms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "allergic response training curricula", "include familiarity with common eliciting factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "allergic response training curricula", "include proper epinephrine injection administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.duty, "allergic response training curricula", "include necessary follow-up treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 5⟩, [⟨.duty, "physician PA nurse practitioner or nurse", "conduct hypoglycemia training curricula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 6⟩, [⟨.duty, "hypoglycemia training curricula", "include recognition of hypoglycemia symptoms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 7⟩, [⟨.duty, "hypoglycemia training curricula", "include familiarity with common inducing factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 8⟩, [⟨.duty, "hypoglycemia training curricula", "include proper glucagon injection administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 9⟩, [⟨.duty, "hypoglycemia training curricula", "include necessary follow-up treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 10⟩, [⟨.duty, "physician PA nurse practitioner or nurse", "conduct adrenal insufficiency training curricula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 11⟩, [⟨.duty, "adrenal insufficiency training curricula", "include general information and dangers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 12⟩, [⟨.duty, "adrenal insufficiency training curricula", "include recognition of adrenal crisis symptoms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 13⟩, [⟨.duty, "adrenal insufficiency training curricula", "include types of available medications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d", some 14⟩, [⟨.duty, "adrenal insufficiency training curricula", "include proper administration of medications", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s433_817 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.permission, "public health authority or approved entity", "conduct allergic response training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "training curricula under this section", "include recognition of systemic allergic response symptoms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "training curricula under this section", "include familiarity with common eliciting factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "training curricula under this section", "include proper injection administration of epinephrine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "training curricula under this section", "include necessary follow-up treatment", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s433_820 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "person eligible for training", "be 18 years of age or older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "person eligible for training", "have occupational or volunteer contact with others", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s433_825 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1/a", some 1⟩, [⟨.right, "trained person", "receive prescription for premeasured epinephrine", [], [], "", "", "severe allergic responses", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.permission, "employing entity", "acquire, possess, and provide premeasured epinephrine", [], [], "", "", "", [], ""⟩,
        ⟨.power, "licensed health care professional", "prescribe premeasured epinephrine to employing entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.permission, "trained person", "acquire, possess, administer prescribed epinephrine", ["emergency", "health professional not immediately available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 6⟩, [⟨.permission, "trained person", "receive, possess, and administer glucagon", ["emergency severe hypoglycemia", "health professional unavailable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 7⟩, [⟨.permission, "trained person", "receive, possess, and administer adrenal medication", ["emergency adrenal crisis", "health professional unavailable"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 6, some 7]⟩

noncomputable def c_s433_830 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.exemption, "trained person", "immune from civil cause of action", ["good faith emergency treatment", "wanton misconduct excepted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.exemption, "institution, facility, agency, organization", "immune from civil cause of action", ["good faith emergency treatment", "wanton misconduct excepted"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s433_835 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "cigar bar", "business selling cigars on-site under 323.500", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "cigar bar", "business with humidor on premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.definition, "cigar bar", "business permitting only cigar smoking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.definition, "cigar bar", "business operating under full sales license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/e", some 5⟩, [⟨.definition, "cigar bar", "business prohibiting and posting notice against minors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/f", some 6⟩, [⟨.definition, "cigar bar", "business not offering video lottery games", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/g", some 7⟩, [⟨.definition, "cigar bar", "business with maximum seating capacity 40", [], [], "", "40 persons", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/h", some 8⟩, [⟨.definition, "cigar bar", "business with code-compliant smoke ventilation system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/i", some 9⟩, [⟨.definition, "cigar bar", "business requiring employee secondhand smoke agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 10⟩, [⟨.definition, "enclosed area", "space between floor and ceiling enclosed on 3+ sides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 11⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 12⟩, [⟨.definition, "inhalant", "substance deliverable into respiratory system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 13⟩, [⟨.definition, "inhalant", "substance inhaled to deliver into respiratory system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c/A", some 15⟩, [⟨.definition, "inhalant", "substance not FDA-approved for therapeutic purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c/B", some 16⟩, [⟨.definition, "inhalant", "substance not marketed solely for approved purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/a", some 18⟩, [⟨.definition, "place of employment", "enclosed area under control of employer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 19⟩, [⟨.definition, "place of employment", "excludes private residence without day care facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 20⟩, [⟨.definition, "public place", "enclosed area open to the public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 21⟩, [⟨.definition, "smoke shop", "business certified with Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 22⟩, [⟨.definition, "smoking instrument", "instrument used to smoke inhalants", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s433_840 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.purpose, "people of Oregon", "reduce exposure to secondhand inhalant toxins", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s433_845 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.prohibition, "person", "smoke, aerosolize, vaporize inhalant or carry lighted instrument", [], ["ORS 433.850"], "", "", "public place or employment place", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.prohibition, "person", "smoke, aerosolize, vaporize, or carry lighted instrument", [], [], "", "", "within 10 feet of entrances", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.prohibition, "person", "smoke, aerosolize, vaporize, or carry lighted instrument", [], [], "", "", "within 10 feet of exits", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.prohibition, "person", "smoke, aerosolize, vaporize, or carry lighted instrument", [], [], "", "", "within 10 feet of opening windows", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [⟨.prohibition, "person", "smoke, aerosolize, vaporize, or carry lighted instrument", [], [], "", "", "within 10 feet of ventilation intakes", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 6⟩, [⟨.prohibition, "person", "smoke, aerosolize, vaporize, or carry lighted instrument", [], [], "", "", "room jurors required to use", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s433_847 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "adopt certification system rules for smoke shops", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "prohibit non-tobacco inhalants in smoke shops", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a/A", some 3⟩, [⟨.duty, "Oregon Health Authority", "issue certification to qualifying off-premises tobacco business", [], [], "", "at least 75 percent gross revenues", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/B", some 4⟩, [⟨.duty, "Oregon Health Authority", "issue certification if prohibiting persons under 21", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/C", some 5⟩, [⟨.duty, "Oregon Health Authority", "issue certification if no lottery, gaming, betting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/D", some 6⟩, [], true⟩,
    ⟨⟨x12, "2/a/D/i", some 7⟩, [⟨.duty, "Oregon Health Authority", "issue certification if no on-premises food or beverage sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/D/ii", some 8⟩, [⟨.duty, "Oregon Health Authority", "issue certification if no on-premises alcohol consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/E", some 9⟩, [⟨.duty, "Oregon Health Authority", "issue certification if stand-alone business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/F", some 10⟩, [⟨.duty, "Oregon Health Authority", "issue certification if maximum seating capacity four", [], [], "", "4 persons", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/G", some 11⟩, [⟨.duty, "Oregon Health Authority", "issue certification if smoking limited to retail samples", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 12⟩, [], true⟩,
    ⟨⟨x12, "2/b/A", some 13⟩, [⟨.duty, "Oregon Health Authority", "issue certification if qualifying as of 2008-12-31", [], [], "December 31, 2008", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b/B/i", some 15⟩, [⟨.duty, "Oregon Health Authority", "issue certification if stand-alone on 2008-12-31", [], [], "December 31, 2008", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b/B/ii", some 16⟩, [⟨.duty, "Oregon Health Authority", "issue certification if ventilated on 2008-12-31", [], [], "December 31, 2008", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c/A", some 18⟩, [⟨.duty, "Oregon Health Authority", "issue certification if certified by 2012-12-31", [], [], "on or before December 31, 2012", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c/B", some 19⟩, [⟨.duty, "Oregon Health Authority", "issue certification if cigarette sales 75% gross", [], [], "", "at least 75 percent", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c/C", some 20⟩, [], true⟩,
    ⟨⟨x12, "2/c/C/i", some 21⟩, [⟨.duty, "Oregon Health Authority", "issue certification if no on-premises alcohol sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c/C/ii", some 22⟩, [⟨.duty, "Oregon Health Authority", "issue certification if no on-premises alcohol consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c/D", some 23⟩, [⟨.duty, "Oregon Health Authority", "issue certification if prohibiting persons under 21", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 24⟩, [], true⟩,
    ⟨⟨x12, "3/a/A", some 26⟩, [⟨.duty, "certified smoke shop", "demonstrate compliance with (2)(a)(A) to (D)", [], [], "every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a/B/i", some 28⟩, [⟨.duty, "certified smoke shop", "demonstrate stand-alone business status", [], [], "every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a/B/ii", some 29⟩, [⟨.duty, "certified smoke shop", "demonstrate compliant ventilation system", [], [], "every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 30⟩, [⟨.duty, "certified smoke shop", "allow cigarette smoking only if 75% gross revenues", [], [], "every five years", "75 percent", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 31⟩, [], true⟩,
    ⟨⟨x12, "4/a", some 32⟩, [⟨.duty, "certified smoke shop", "demonstrate compliance with former ORS 433.835", [], [], "every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 33⟩, [⟨.duty, "certified smoke shop", "allow cigarette smoking only if 75% gross revenues", [], [], "every five years", "75 percent", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c", some 34⟩, [], true⟩,
    ⟨⟨x12, "4/c/A", some 35⟩, [⟨.duty, "certified smoke shop", "demonstrate no on-premises alcohol sales", [], [], "every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c/B", some 36⟩, [⟨.duty, "certified smoke shop", "demonstrate no on-premises alcohol consumption", [], [], "every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/d", some 37⟩, [⟨.duty, "certified smoke shop", "demonstrate prohibition of persons under 21", [], [], "every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 38⟩, [⟨.power, "owner of certified smoke shop", "transfer certification with smoke shop ownership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 39⟩, [], true⟩,
    ⟨⟨x12, "6/a/A", some 41⟩, [⟨.right, "certified smoke shop", "continue certification in location under 3,500 sq ft", [], [], "", "no more than 3,500 square feet", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/a/B", some 42⟩, [⟨.right, "certified smoke shop", "continue certification in location within 110% prior space", [], [], "", "no more than 110 percent", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b", some 43⟩, [], true⟩,
    ⟨⟨x12, "6/b/A", some 44⟩, [⟨.duty, "certified smoke shop", "meet requirements of (2)(a)(A) to (D)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b/B/i", some 46⟩, [⟨.duty, "certified smoke shop", "be stand-alone business at new location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b/B/ii", some 47⟩, [⟨.duty, "certified smoke shop", "have compliant ventilation at new location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b/C", some 48⟩, [⟨.duty, "certified smoke shop", "limit cigarette smoking to 75% gross revenue threshold", [], [], "", "at least 75 percent", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 49⟩, [], true⟩,
    ⟨⟨x12, "7/a/A", some 51⟩, [⟨.right, "certified smoke shop", "continue certification in location under 3,500 sq ft", [], [], "", "no more than 3,500 square feet", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/a/B", some 52⟩, [⟨.right, "certified smoke shop", "continue certification in location within 110% prior space", [], [], "", "no more than 110 percent", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b", some 53⟩, [], true⟩,
    ⟨⟨x12, "7/b/A", some 54⟩, [⟨.duty, "certified smoke shop", "meet former ORS 433.835 requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b/B", some 55⟩, [⟨.duty, "certified smoke shop", "limit cigarette smoking to 75% gross revenue threshold", [], [], "", "at least 75 percent", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b/C", some 56⟩, [], true⟩,
    ⟨⟨x12, "7/b/C/i", some 57⟩, [⟨.duty, "certified smoke shop", "not sell or offer alcoholic beverages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b/C/ii", some 58⟩, [⟨.duty, "certified smoke shop", "not allow alcohol consumption on premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b/D", some 59⟩, [⟨.duty, "certified smoke shop", "prohibit persons under 21 on premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 60⟩, [⟨.duty, "Oregon Health Authority", "require agreement to unannounced inspections for certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9/a", some 62⟩, [⟨.power, "Oregon Health Authority", "revoke, deny, or refuse to renew certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9/b", some 63⟩, [⟨.prohibition, "Oregon Health Authority", "reissue revoked or denied grandfathered certification", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 41, some 42, some 43, some 44, some 46, some 47, some 48, some 49, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 62, some 63]⟩

noncomputable def c_s433_850 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "employer", "provide inhalant smoke-free place of employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.prohibition, "employer", "allow employees to smoke, aerosolize, vaporize inhalants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 4⟩, [⟨.power, "hotel or motel operator", "permit smoking in up to 25% rooms", [], [], "", "up to 25 percent", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 5⟩, [⟨.permission, "person", "smoke noncommercial tobacco for traditional ceremonies", [], [], "", "", "designated ceremonial spaces", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 6⟩, [⟨.permission, "person", "smoke tobacco products in smoke shop", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 7⟩, [⟨.permission, "person", "smoke cigars in qualifying cigar bar", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e", some 8⟩, [⟨.permission, "performer", "smoke non-tobacco or vaporize non-nicotine substance", ["scripted production", "integral part of production"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e/A", some 9⟩, [], false⟩,
    ⟨⟨x13, "2/e/B", some 10⟩, [], false⟩,
    ⟨⟨x13, "2/f", some 11⟩, [], false⟩,
    ⟨⟨x13, "3", some 12⟩, [⟨.duty, "employer", "post signs providing notice of Act provisions", [], ["places described in subsection (2)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s433_855 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "Oregon Health Authority", "adopt rules to implement Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "Oregon Health Authority", "ensure compliance with Act and rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.power, "Oregon Health Authority", "impose civil penalty for Act violations", [], [], "", "not to exceed $500 per day", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c/A", some 4⟩, [⟨.appropriation, "State Treasury", "credit nicotine penalty to Tobacco Use Reduction Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c/B", some 5⟩, [⟨.appropriation, "State Treasury", "credit non-nicotine penalty to Oregon Health Authority Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 6⟩, [⟨.prohibition, "Oregon Health Authority", "require changes in ventilation or barriers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 7⟩, [⟨.duty, "Oregon Health Authority", "check compliance during regular inspections", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "respond to complaints in other places", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "take appropriate action upon repeated complaints", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 8⟩, [⟨.duty, "participating county", "enforce provisions of Act", [], [], "", "", "", [], ""⟩,
        ⟨.power, "participating county", "exercise authority enforcement power under Act", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s433_860 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "OHA or local authority", "sue in circuit court to enjoin repeated violations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s433_870 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.other, "Act provisions", "apply in addition to other smoking laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s433_875 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.other, "ORS 433.835 to 433.875", "cited as Oregon Indoor Clean Air Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s433_990 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "ORS 433.004, 433.008, 433.255, 433.260, 433.715", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.penalty, "violator", "Class C felony", [], [], "", "", "ORS 433.010", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "ORS 433.035", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.penalty, "violator", "Class D violation", [], [], "", "", "ORS 433.131", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.penalty, "violator", "Class A violation", [], [], "", "", "ORS 433.850", [], ""⟩,
        ⟨.penalty, "single employer", "fines capped at $4,000 per 30 days", [], [], "", "not to exceed $4,000; 30-day period", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [⟨.penalty, "violator", "Class B violation", [], [], "", "", "ORS 433.345, 433.365", [], ""⟩,
        ⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "order under ORS 433.350", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 6⟩, [⟨.penalty, "event organizer", "specific fine violation up to $10,000", [], [], "", "fine of not more than $10,000", "ORS 433.745", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s433_992 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.penalty, "violator", "punishable upon conviction under ORS 431.990", [], [], "", "", "ORS 433.329", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s433_770, c_s433_800, c_s433_805, c_s433_810, c_s433_815, c_s433_817, c_s433_820, c_s433_825, c_s433_830, c_s433_835, c_s433_840, c_s433_845, c_s433_847, c_s433_850, c_s433_855, c_s433_860, c_s433_870, c_s433_875, c_s433_990, c_s433_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s433_770, c_s433_800, c_s433_805, c_s433_810, c_s433_815, c_s433_817, c_s433_820, c_s433_825, c_s433_830, c_s433_835, c_s433_840, c_s433_845, c_s433_847, c_s433_850, c_s433_855, c_s433_860, c_s433_870, c_s433_875, c_s433_990, c_s433_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T433.N1
