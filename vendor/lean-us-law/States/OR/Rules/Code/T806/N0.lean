import UsLaw.Kernel.Norm
import States.OR.Code.T806.S0

namespace States.OR.Rules.Code.T806.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T806.«s806.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T806.«s806.011»
noncomputable abbrev x2 : Sec := States.OR.Code.T806.«s806.012»
noncomputable abbrev x3 : Sec := States.OR.Code.T806.«s806.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T806.«s806.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T806.«s806.050»
noncomputable abbrev x6 : Sec := States.OR.Code.T806.«s806.055»
noncomputable abbrev x7 : Sec := States.OR.Code.T806.«s806.060»
noncomputable abbrev x8 : Sec := States.OR.Code.T806.«s806.070»
noncomputable abbrev x9 : Sec := States.OR.Code.T806.«s806.075»
noncomputable abbrev x10 : Sec := States.OR.Code.T806.«s806.080»
noncomputable abbrev x11 : Sec := States.OR.Code.T806.«s806.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T806.«s806.140»
noncomputable abbrev x13 : Sec := States.OR.Code.T806.«s806.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T806.«s806.170»
noncomputable abbrev x15 : Sec := States.OR.Code.T806.«s806.180»
noncomputable abbrev x16 : Sec := States.OR.Code.T806.«s806.190»
noncomputable abbrev x17 : Sec := States.OR.Code.T806.«s806.195»
noncomputable abbrev x18 : Sec := States.OR.Code.T806.«s806.200»
noncomputable abbrev x19 : Sec := States.OR.Code.T806.«s806.210»
noncomputable abbrev x20 : Sec := States.OR.Code.T806.«s806.230»
noncomputable abbrev x21 : Sec := States.OR.Code.T806.«s806.240»
noncomputable abbrev x22 : Sec := States.OR.Code.T806.«s806.245»
noncomputable abbrev x23 : Sec := States.OR.Code.T806.«s806.270»
noncomputable abbrev x24 : Sec := States.OR.Code.T806.«s806.280»
noncomputable abbrev x25 : Sec := States.OR.Code.T806.«s806.290»
noncomputable abbrev x26 : Sec := States.OR.Code.T806.«s806.300»

noncomputable def c_s806_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.prohibition, "person", "operate motor vehicle without required insurance", [], [], "", "", "highway or public premises", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.exemption, "insured driver", "policy complies with ORS 806.080", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.exemption, "person or owner", "satisfactory proof provided to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.effect, "exemptions", "established under ORS 806.020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 5⟩, [⟨.penalty, "violator involved in accident", "driving privileges suspended under ORS 809.417", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 6⟩, [⟨.duty, "convicted violator", "make future responsibility filings under ORS 806.230", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.duty, "convicted person", "file and maintain proof of responsibility", [], [], "period of one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 8⟩, [⟨.penalty, "offense of driving uninsured", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s806_011 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "driver", "carry proof of compliance in vehicle", [], ["exempt from compliance"], "", "", "operating in state", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "electronic proof display", "does not constitute consent to access device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "failure to show proof", "reasonable grounds to believe violation occurred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.right, "registered owner", "black out address on proof", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "registered owner", "black out other information on proof", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s806_012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person", "operate vehicle without current proof of compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Department of Transportation", "determine proof of compliance by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.exemption, "operating person", "vehicle exempt under ORS 806.020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.exemption, "operating person", "police officer verifies proof through LEDS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.duty, "court", "dismiss charge upon timely proof delivery", [], [], "prior to appearance date", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 6⟩, [⟨.penalty, "offense", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s806_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "antique vehicle owner or operator", "financial responsibility requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.exemption, "farm trailer owner or operator", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.exemption, "farm tractor owner or operator", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.exemption, "implement of husbandry owner", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.exemption, "special interest vehicle owner", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [⟨.exemption, "snowmobile or ATV owner", "=", [], ["designated ATV highway access route"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 6⟩, [⟨.exemption, "motor vehicle owner or operator", "=", [], [], "", "", "not operated on highway or premises", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 7⟩, [⟨.exemption, "motor assisted scooter owner", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 8⟩, [⟨.exemption, "EPAMD owner or operator", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s806_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "eligible judgment", "be final without pending appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "eligible judgment", "be rendered by competent court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "eligible judgment", "be for subsection (4) damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [], true⟩,
    ⟨⟨x4, "4/a", some 4⟩, [⟨.definition, "damages", "damages for bodily injury or death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 5⟩, [⟨.definition, "damages", "damages for property injury or destruction", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s806_050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.prohibition, "person", "forge or sign unauthorized proof of compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.prohibition, "person", "file knowingly unauthorized or forged proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.prohibition, "person", "knowingly certify falsely to liability insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 4⟩, [⟨.effect, "insurer denial of coverage", "prima facie evidence of false certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [⟨.penalty, "convicted person", "imprisonment for at least 3 days", [], [], "", "minimum 3 consecutive days", "", [], ""⟩,
        ⟨.prohibition, "court", "suspend execution of punishment or sentence probation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 6⟩, [⟨.duty, "convicted person", "make future responsibility filings under ORS 806.230", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 7⟩, [⟨.penalty, "falsification of financial responsibility", "Class B misdemeanor", [], ["subsection (1)(c)"], "", "", "", [], ""⟩,
        ⟨.penalty, "violation of subsection (1)(c)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s806_055 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "person", "knowingly give false insurance info to police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.penalty, "violator of section", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s806_060 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "person", "respond in damages and establish ability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "person", "respond in damages under ORS 806.070 schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.procedure, "person", "obtain compliant motor vehicle liability policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.procedure, "person", "become self-insured under ORS 806.130", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s806_070 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "insurance policy under ORS 806.080", "cover minimum required payments under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "self-insured person", "agree to pay according to schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.effect, "payment schedule", "is minimum payment of judgment", [], [], "", "", "ORS 809.130 and 809.415", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 5⟩, [⟨.effect, "payment schedule", "amounts to $25,000 for bodily injury", [], [], "", "$25,000 per person", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 6⟩, [⟨.effect, "payment schedule", "amounts to $50,000 for multiple injuries", [], [], "", "$50,000 per accident", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 7⟩, [⟨.effect, "payment schedule", "amounts to $20,000 for property damage", [], [], "", "$20,000 per accident", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s806_075 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "DUII convicted person", "have insurance of $50,000 per person", [], [], "", "$50,000", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "DUII convicted person", "have insurance of $100,000 per accident", [], [], "", "$100,000", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "DUII convicted person", "have insurance of $10,000 property damage", [], [], "", "$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.duty, "DUII convicted person", "maintain future responsibility filings for three years", [], [], "three years from first filing", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s806_080 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "motor vehicle liability policy", "designate all covered motor vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "motor vehicle liability policy", "insure named insured and consensual users", [], ["ORS 742.450 exclusions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.duty, "motor vehicle liability policy", "provide minimum coverage under ORS 806.070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 4⟩, [⟨.effect, "insurance requirements", "fulfillable by policies of multiple carriers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s806_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "applicant for self-insurance", "obtain certificate under ORS 806.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x11, "1/b/A", some 3⟩, [⟨.duty, "applicant for self-insurance", "establish ability to discharge judgments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/B", some 4⟩, [⟨.duty, "applicant for self-insurance", "qualify and act under Oregon law", [], ["paragraph (A)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 5⟩, [⟨.duty, "applicant for self-insurance", "agree to provide required statutory coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 6⟩, [⟨.duty, "applicant for self-insurance", "have over 25 registered vehicles", [], [], "", "over 25 vehicles", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 8⟩, [⟨.effect, "self-insurance protection", "secondary to other available insurance", [], ["otherwise agreed"], "", "", "", [], ""⟩,
        ⟨.duty, "self-insurer", "provide minimum payments when other insurance insufficient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 9⟩, [⟨.right, "self-insurer", "recover amounts paid from customer or operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 10⟩, [⟨.exemption, "self-insurer", "provide liability coverage for unauthorized operators", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10]⟩

noncomputable def c_s806_140 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue certificate of self-insurance to qualifier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Department of Transportation", "cancel certificate of self-insurance on reasonable grounds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment unpaid after 30 days", "constitutes reasonable grounds for cancellation", [], [], "", "30 days", "", [], ""⟩,
        ⟨.procedure, "department", "give five days' notice and hearing", [], [], "before cancellation; 5 days' notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s806_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "Department of Transportation", "establish financial responsibility verification program by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Department of Transportation", "select registered vehicles for verification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "emphasize verification of ORS 806.010 violators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "emphasize verification of incorrect proof providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.power, "Department of Transportation", "emphasize verification of suspected noncompliant individuals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 5⟩, [⟨.duty, "Department of Transportation", "provide notice informing owner of selection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 6⟩, [⟨.duty, "Department of Transportation", "require owner proof within specified time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 7⟩, [⟨.duty, "Department of Transportation", "forward proof to insurer or verify", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "insurer", "notify department if proof is incorrect", [], [], "time specified by rule", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 8⟩, [⟨.exemption, "insurer and employees", "civil liability for good-faith reports", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s806_170 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "Department of Transportation", "investigate accident report financial certifications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "contact listed insurers to determine accuracy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "insurer", "notify department within 60 days if incorrect", [], [], "within 60 days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s806_180 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "person required to prove compliance", "certify proof and provide required information", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s806_190 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "property and casualty insurer", "report suspected uninsured driver in accident", [], ["ORS 811.720 or public highway"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.duty, "property and casualty insurer", "file report within 60 days", [], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [⟨.exemption, "insurance carrier and employees", "civil liability for good faith reports", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s806_195 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "specify additional insurer-submitted information by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "specify form of submitted information by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 4⟩, [⟨.duty, "Department of Transportation", "enter submitted information into computer system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 5⟩, [⟨.duty, "Department of Transportation", "make submitted information available to police officers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s806_200 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.penalty, "driver or owner", "offense of failure to make filing", ["uninsured", "30 days pass", "not exempt"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x18, "2", some 5⟩, [⟨.effect, "employer of driver", "subject to requirements and penalties", ["driver exempted under ORS 806.210"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 6⟩, [⟨.penalty, "violator", "suspension of driving privileges under ORS 809.415", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 7⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s806_210 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.exemption, "driver and owner", "requirement under ORS 806.200", ["government vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.exemption, "driver and owner", "requirement under ORS 806.200", ["vehicle lawfully parked"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.exemption, "driver and owner", "requirement under ORS 806.200", ["covered by liability insurance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.exemption, "driver and owner", "requirement under ORS 806.200", ["owner was self-insurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.exemption, "driver and owner", "requirement under ORS 806.200", ["operating under ORS chapter 825 permit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.exemption, "owner of vehicle", "requirement under ORS 806.200", ["operated without permission", "not unattended"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 6⟩, [⟨.exemption, "driver of vehicle", "requirement under ORS 806.200", ["operating employer's vehicle with permission"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s806_230 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.penalty, "convicted person", "offense of failure to file", ["convicted", "fails to file in 30 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.penalty, "violator", "suspension of driving privileges under ORS 809.415", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s806_240 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "person required to file", "file and maintain proof of compliance", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.effect, "filing", "made on date received during business hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.effect, "proof of compliance", "certificate of insurance under ORS 806.270", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.effect, "proof of compliance", "certificate of self-insurance under ORS 806.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.power, "motor vehicle owner", "make future responsibility filing for employee/family", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "endorse driving restrictions on license or permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 5⟩, [⟨.duty, "Department of Transportation", "require other proof when proof invalid", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "suspend driving privileges if other proof unfurnished", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s806_245 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "termination of filing requirement", "does not remove financial responsibility duty", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "terminate future responsibility filing requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "death of person", "terminates filing requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.effect, "passage of required time", "terminates filing requirement", [], [], "", "1 year or 3 years", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 3⟩, [⟨.duty, "Department of Transportation", "terminate filing on request for department error", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 4⟩, [⟨.duty, "Department of Transportation", "terminate filing on request for insurer error", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 5⟩, [], true⟩,
    ⟨⟨x22, "4/a", some 6⟩, [⟨.duty, "Department of Transportation", "terminate filing on request if compliant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/b", some 7⟩, [⟨.duty, "Department of Transportation", "terminate filing on request for good-faith belief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 8⟩, [], true⟩,
    ⟨⟨x22, "5/a", some 9⟩, [⟨.duty, "Department of Transportation", "terminate filing on request if compliant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/b", some 10⟩, [⟨.duty, "Department of Transportation", "terminate filing on request for good-faith belief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 11⟩, [⟨.duty, "Department of Transportation", "terminate filing when hardship permit expires", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s806_270 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "certificate of insurance", "issued by carrier in state", [], ["ORS 806.280"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "certificate of insurance", "show coverage under ORS 806.070 schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x23, "1/c/A", some 4⟩, [⟨.duty, "certificate of insurance", "show coverage for vehicles and consensual users", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c/B", some 5⟩, [⟨.duty, "certificate of insurance", "show coverage for non-owned vehicles", [], ["sub-subparagraph (A)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d", some 6⟩, [], true⟩,
    ⟨⟨x23, "1/d/A", some 7⟩, [⟨.duty, "certificate of insurance", "include effective date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d/B", some 8⟩, [⟨.duty, "certificate of insurance", "contain policy number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d/C", some 9⟩, [⟨.duty, "certificate of insurance", "describe covered vehicles", [], ["issued for all operated vehicles"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e", some 10⟩, [⟨.duty, "certificate of insurance", "provide for 10 days cancellation notice", [], ["ORS 806.290"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 11⟩, [⟨.duty, "certificate of insurance", "cover all registered or operated vehicles", [], ["stored vehicles with plates surrendered"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 12⟩, [⟨.power, "Department of Transportation", "presume certificate covers all required vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 13⟩, [⟨.effect, "insurance requirements", "fulfillable by policies of multiple carriers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s806_280 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "Department of Transportation", "accept certificate from unauthorized insurer", [], ["surplus lines or risk retention"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s806_290 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "prior certified insurance policy", "terminated upon filing of subsequent certificate", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "date of termination", "date subsequent certificate filed with department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s806_300 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.penalty, "person failing to return", "offense of failure to surrender", ["insurance canceled or other proof neglected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x26, "2", some 3⟩, [⟨.power, "Department of Transportation", "request peace officer secure license or registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 4⟩, [⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s806_010, c_s806_011, c_s806_012, c_s806_020, c_s806_040, c_s806_050, c_s806_055, c_s806_060, c_s806_070, c_s806_075, c_s806_080, c_s806_130, c_s806_140, c_s806_150, c_s806_170, c_s806_180, c_s806_190, c_s806_195, c_s806_200, c_s806_210, c_s806_230, c_s806_240, c_s806_245, c_s806_270, c_s806_280, c_s806_290, c_s806_300]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s806_010, c_s806_011, c_s806_012, c_s806_020, c_s806_040, c_s806_050, c_s806_055, c_s806_060, c_s806_070, c_s806_075, c_s806_080, c_s806_130, c_s806_140, c_s806_150, c_s806_170, c_s806_180, c_s806_190, c_s806_195, c_s806_200, c_s806_210, c_s806_230, c_s806_240, c_s806_245, c_s806_270, c_s806_280, c_s806_290, c_s806_300].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T806.N0
