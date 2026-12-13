import UsLaw.Kernel.Norm
import States.OR.Code.T475.S0

namespace States.OR.Rules.Code.T475.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T475.«s475.950»
noncomputable abbrev x1 : Sec := States.OR.Code.T475.«s475.955»
noncomputable abbrev x2 : Sec := States.OR.Code.T475.«s475.960»
noncomputable abbrev x3 : Sec := States.OR.Code.T475.«s475.962»
noncomputable abbrev x4 : Sec := States.OR.Code.T475.«s475.965»
noncomputable abbrev x5 : Sec := States.OR.Code.T475.«s475.967»
noncomputable abbrev x6 : Sec := States.OR.Code.T475.«s475.969»
noncomputable abbrev x7 : Sec := States.OR.Code.T475.«s475.971»
noncomputable abbrev x8 : Sec := States.OR.Code.T475.«s475.973»
noncomputable abbrev x9 : Sec := States.OR.Code.T475.«s475.975»
noncomputable abbrev x10 : Sec := States.OR.Code.T475.«s475.976»
noncomputable abbrev x11 : Sec := States.OR.Code.T475.«s475.977»
noncomputable abbrev x12 : Sec := States.OR.Code.T475.«s475.978»
noncomputable abbrev x13 : Sec := States.OR.Code.T475.«s475.979»
noncomputable abbrev x14 : Sec := States.OR.Code.T475.«s475.980»

noncomputable def c_s475_950 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.prohibition, "person", "furnish precursor without timely 3-day report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.prohibition, "person", "receive precursor without timely 10-day report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [⟨.exemption, "pharmacist or authorized person", "reporting requirements", ["furnishing upon prescription of licensed practitioner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [⟨.exemption, "practitioner", "reporting requirements", ["administering or furnishing to patients"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 6⟩, [⟨.exemption, "Board licensee", "reporting requirements", ["furnishing to pharmacy or practitioner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 7⟩, [⟨.exemption, "authorized person", "standard reporting requirements", ["complying with alternate reporting rule"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/e", some 8⟩, [⟨.exemption, "patient of practitioner", "reporting requirements", ["obtaining precursor pursuant to prescription"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/f", some 9⟩, [⟨.exemption, "person selling ephedrine", "reporting requirements", ["in compliance with ORS 475.230/973"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/g", some 10⟩, [⟨.exemption, "practitioner", "reporting requirements", ["dispensing to established professional relationship patient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/h", some 11⟩, [⟨.exemption, "person", "reporting requirements", ["obtaining precursor from related practitioner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/i", some 12⟩, [⟨.exemption, "person", "reporting requirements", ["selling or transferring non-optical isomer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 13⟩, [⟨.other, "violator", "penalized under ORS 475.965", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 14⟩, [⟨.power, "State Police or law enforcement", "inspect or require distributor sales records", [], [], "during normal business hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 15⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s475_955 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.duty, "licensee or regulated person", "report theft, loss or discrepancy", [], [], "within three days after discovery", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.other, "violator", "penalized under ORS 465.965", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s475_960 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person", "sell equipment knowing unlawful controlled substance use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475_962 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "person", "transfer equipment, solvent, reagent or precursor knowingly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.penalty, "violator", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475_965 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "person", "knowingly provide false information in required report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475_967 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "person", "possess precursor with intent to manufacture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.penalty, "violator", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s475_969 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "person", "knowingly possess phosphorus", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.exemption, "licensed manufacturer", "phosphorus possession ban", ["making match striking surfaces, flame retardants, fireworks"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x6, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x6, "2/a/C", some 5⟩, [], true⟩,
    ⟨⟨x6, "2/b", some 6⟩, [⟨.exemption, "person", "phosphorus possession ban", ["laboratory experiments in secondary school or college"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b/A", some 7⟩, [], true⟩,
    ⟨⟨x6, "2/b/B", some 8⟩, [], true⟩,
    ⟨⟨x6, "2/c", some 9⟩, [⟨.exemption, "commercial actor or agent", "phosphorus possession ban", ["regular course of lawful business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 10⟩, [⟨.exemption, "possessor", "phosphorus possession ban", ["component of commercial product"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/e", some 11⟩, [⟨.exemption, "person", "phosphorus possession ban", ["chemical compound in lawful agricultural activity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 12⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s475_971 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "person", "knowingly possess anhydrous ammonia in nonapproved container", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.exemption, "person", "anhydrous ammonia possession ban", ["DEQ cleanup under ORS 466.610"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s475_973 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1/a", some 1⟩, [⟨.prohibition, "State Board of Pharmacy", "exempt ephedrine product from controlled substance classification", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Pharmacy", "adopt rules classifying listed substances Schedule III", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Pharmacy", "modify Schedule III classification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.effect, "transaction records", "subject to inspection by Board and police", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person maintaining records", "forward records to State Police upon directive", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "Class A misdemeanor", ["failure to forward records"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.exemption, "manufacturer product", "section application", ["exempted by rule as conversion-resistant"], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Pharmacy", "issue emergency rule revoking product exemption", ["probable cause of conversion risk"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3]⟩

noncomputable def c_s475_975 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "person", "knowingly possess elemental iodine", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.exemption, "practitioner, pharmacist, or commercial handler", "elemental iodine possession ban", ["regular course of lawful business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.exemption, "person", "elemental iodine possession ban", ["chemistry experiments in accredited school or facility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x9, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x9, "2/b/C", some 6⟩, [], true⟩,
    ⟨⟨x9, "2/c", some 7⟩, [⟨.exemption, "licensed veterinarian", "elemental iodine possession ban", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 8⟩, [⟨.exemption, "hospital employee", "elemental iodine possession ban", ["regular course of hospital employment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 9⟩, [⟨.exemption, "person", "elemental iodine possession ban", ["prescription drug pursuant to valid prescription"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 10⟩, [⟨.duty, "person selling or transferring iodine", "record transfer on State Police form", [], ["subsection (4)"], "", "", "", [], ""⟩,
        ⟨.duty, "person selling or transferring iodine", "retain record three years or forward", [], [], "at least three years", "", "", [], ""⟩,
        ⟨.penalty, "violator", "Class A misdemeanor", ["failure to record, retain or forward"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 11⟩, [⟨.exemption, "licensed veterinarian", "transfer recording requirement", ["makes record under other applicable laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 12⟩, [⟨.prohibition, "person", "knowingly transfer elemental iodine to unauthorized person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 13⟩, [⟨.penalty, "violator of subsection (1)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 14⟩, [⟨.penalty, "violator of subsection (5)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s475_976 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.prohibition, "person", "knowingly possess iodine matrix", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.exemption, "prescribed person", "possessing iodine matrix under prescription", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.exemption, "livestock practitioner", "possessing iodine matrix in animal husbandry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.exemption, "person in laboratory", "possessing iodine matrix for experiments", [], [], "", "", "qualifying chemistry laboratory", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c/A", some 5⟩, [], true⟩,
    ⟨⟨x10, "2/c/B", some 6⟩, [], true⟩,
    ⟨⟨x10, "2/c/C", some 7⟩, [], true⟩,
    ⟨⟨x10, "2/d", some 8⟩, [⟨.exemption, "listed professional or business", "possessing iodine matrix in lawful business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/e", some 9⟩, [⟨.exemption, "general hospital worker", "possessing iodine matrix in regular employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 10⟩, [⟨.duty, "person transferring iodine matrix", "make and retain or send record", [], ["subsection (4)"], "retained at least three years", "", "", [], ""⟩,
        ⟨.penalty, "failing transferor", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 11⟩, [⟨.exemption, "licensed veterinarian", "making transfer record under subsection (3)", ["records transfer under other laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 12⟩, [⟨.prohibition, "person", "knowingly transfer iodine matrix to non-exempt", [], ["person listed in subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 13⟩, [⟨.penalty, "unlawful possessor", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 14⟩, [⟨.penalty, "unlawful distributor", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s475_977 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.definition, "Dispose of", "discharge, deposit, inject, spill, leak or place", [], [], "", "", "into or onto land or water", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.definition, "Methamphetamine manufacturing waste", "chemical waste or debris from methamphetamine manufacture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 4⟩, [⟨.prohibition, "person", "knowingly possess methamphetamine manufacturing waste", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 5⟩, [⟨.prohibition, "person", "knowingly dispose of methamphetamine manufacturing waste", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 6⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 7⟩, [⟨.exemption, "cleanup handler", "possessing or disposing of manufacturing waste", ["pursuant to cleanup laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 8⟩, [⟨.exemption, "reporting person", "possessing or disposing of manufacturing waste", ["notified law enforcement agency of waste"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 9⟩, [⟨.exemption, "property owner", "possessing or disposing of dumped waste", ["waste previously disposed on property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [⟨.penalty, "violator", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s475_978 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "person transferring MSM", "make and retain transfer record", [], ["transfers to exempt professionals", "under threshold"], "retained at least three years", "", "", [], ""⟩,
        ⟨.penalty, "violator", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Department of State Police", "adopt rule establishing minimum MSM amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.effect, "section", "applies only to bulk powder MSM", [], ["products containing MSM in other forms"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s475_979 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "person", "knowingly possess lithium or sodium metal", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.exemption, "lawful manufacturer", "possessing lithium or sodium metal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.exemption, "person in laboratory", "possessing metal for laboratory experiments", [], [], "", "", "qualifying secondary or higher education", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x13, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x13, "2/c", some 6⟩, [⟨.exemption, "commercial distributor or carrier", "possessing metal in lawful business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 7⟩, [⟨.exemption, "possessor of product", "possessing metal in commercial product", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 8⟩, [⟨.penalty, "unlawful possessor", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s475_980 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.right, "accused person", "affirmative defense of lawful purpose", [], [], "", "", "ORS 475.969, 475.971, 475.975(1), 475.976(1)", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s475_950, c_s475_955, c_s475_960, c_s475_962, c_s475_965, c_s475_967, c_s475_969, c_s475_971, c_s475_973, c_s475_975, c_s475_976, c_s475_977, c_s475_978, c_s475_979, c_s475_980]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s475_950, c_s475_955, c_s475_960, c_s475_962, c_s475_965, c_s475_967, c_s475_969, c_s475_971, c_s475_973, c_s475_975, c_s475_976, c_s475_977, c_s475_978, c_s475_979, c_s475_980].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T475.N1
