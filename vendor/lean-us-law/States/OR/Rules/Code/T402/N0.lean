import UsLaw.Kernel.Norm
import States.OR.Code.T402.S0

namespace States.OR.Rules.Code.T402.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T402.«s402.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T402.«s402.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T402.«s402.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T402.«s402.100»
noncomputable abbrev x4 : Sec := States.OR.Code.T402.«s402.105»
noncomputable abbrev x5 : Sec := States.OR.Code.T402.«s402.200»
noncomputable abbrev x6 : Sec := States.OR.Code.T402.«s402.205»
noncomputable abbrev x7 : Sec := States.OR.Code.T402.«s402.210»
noncomputable abbrev x8 : Sec := States.OR.Code.T402.«s402.215»
noncomputable abbrev x9 : Sec := States.OR.Code.T402.«s402.220»
noncomputable abbrev x10 : Sec := States.OR.Code.T402.«s402.225»
noncomputable abbrev x11 : Sec := States.OR.Code.T402.«s402.230»
noncomputable abbrev x12 : Sec := States.OR.Code.T402.«s402.235»
noncomputable abbrev x13 : Sec := States.OR.Code.T402.«s402.240»
noncomputable abbrev x14 : Sec := States.OR.Code.T402.«s402.250»
noncomputable abbrev x15 : Sec := States.OR.Code.T402.«s402.255»

noncomputable def c_s402_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "state, counties and cities", "enter into cooperative assistance agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s402_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Governor and local executives", "request and utilize departments' services and supplies", [], [], "", "", "carrying out ORS chapter 401", [], ""⟩,
        ⟨.power, "local government officers and personnel", "cooperate with and extend services and facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s402_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "state", "reimburse local government for compensation and expenses", ["employees serving at direction of Governor or OEM"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s402_100 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "ORS 402.105", "cited as Emergency Management Assistance Compact", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s402_105 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Governor", "participate in Emergency Management Assistance Compact", [], [], "", "", "State of Oregon", [], ""⟩], true⟩,
    ⟨⟨x4, "A", some 0⟩, [⟨.effect, "compact", "operative upon enactment by two states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "A/1", some 1⟩, [⟨.duty, "party states", "review hazards analyses and potential emergencies", [], [], "", "", "interstate cooperation", [], ""⟩], true⟩,
    ⟨⟨x4, "A/2", some 2⟩, [⟨.duty, "party states", "review emergency plans and develop mechanism plan", [], [], "", "", "interstate cooperation", [], ""⟩], true⟩,
    ⟨⟨x4, "A/3", some 3⟩, [⟨.duty, "party states", "develop interstate procedures to resolve gaps", [], [], "", "", "interstate cooperation", [], ""⟩], true⟩,
    ⟨⟨x4, "A/4", some 4⟩, [⟨.duty, "party states", "assist in warning border-adjacent communities", [], [], "", "", "interstate cooperation", [], ""⟩], true⟩,
    ⟨⟨x4, "A/5", some 5⟩, [⟨.duty, "party states", "protect delivery of critical lifeline resources", [], [], "", "", "interstate cooperation", [], ""⟩], true⟩,
    ⟨⟨x4, "A/6", some 6⟩, [⟨.duty, "party states", "inventory and set resource loan procedures", [], [], "", "", "interstate cooperation", [], ""⟩], true⟩,
    ⟨⟨x4, "A/7", some 7⟩, [⟨.duty, "party states", "provide for temporary suspension of statutes", [], [], "", "", "to extent authorized", [], ""⟩], true⟩,
    ⟨⟨x4, "B", some 8⟩, [⟨.procedure, "authorized representative", "request assistance from another party state", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authorized representative", "confirm verbal request in writing", [], [], "within 30 days of request", "", "", [], ""⟩,
        ⟨.power, "party state", "withdraw from compact by repealing statute", [], [], "effective 30 days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "B/1", some 9⟩, [⟨.procedure, "requesting state", "provide emergency service function description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "B/2", some 10⟩, [⟨.procedure, "requesting state", "provide needed personnel, equipment and time estimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "B/3", some 11⟩, [⟨.procedure, "requesting state", "provide staging location, time and contact point", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "C", some 12⟩, [⟨.duty, "state emergency officials", "consult frequently and exchange information", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "requested party state", "provide and make available resources covered", [], ["to provide reasonable state protection"], "", "", "", [], ""⟩,
        ⟨.right, "emergency forces", "receive same powers, duties, rights, privileges", [], ["arrest power unless authorized"], "", "", "", [], ""⟩,
        ⟨.effect, "emergency forces", "under operational control of receiving state", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "emergency terms activation", "conditioned on emergency declaration or exercises", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "person with skill permit", "deemed licensed by requesting state", [], ["limitations prescribed by Governor"], "", "", "", [], ""⟩,
        ⟨.effect, "officers and employees", "considered agents of requesting state", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "party state or personnel", "not liable for good-faith aid acts", [], ["misconduct, gross negligence, recklessness"], "", "", "", [], ""⟩,
        ⟨.permission, "party state", "enter into supplementary agreements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party state", "pay compensation and death benefits", [], [], "", "", "own state terms", [], ""⟩,
        ⟨.right, "rendering party state", "reimbursement for loss, damage, expenses", [], ["state assumes loss or donates"], "", "", "", [], ""⟩,
        ⟨.duty, "party states", "work out and maintain evacuation plans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "evacuee origin state", "reimburse receiving state as agreed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "evacuee origin state", "assume repatriation support after emergency terminates", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party states", "deposit authenticated compact copies with states, FEMA", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "National Guard", "use unauthorized military force outside state", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s402_200 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "state resources should be available quickly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "intrastate mutual assistance agreement is appropriate", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s402_205 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.definition, "Event", "incident overwhelming participant resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.definition, "Local government", "meaning given in ORS 174.116", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.definition, "Participant", "government participating in assistance agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.definition, "Requesting participant", "participant requesting assistance from other participants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.definition, "Resources", "employees, services, equipment and supplies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.definition, "Responding participant", "participant responding with resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.definition, "State government", "meaning given in ORS 174.111", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 7⟩, [⟨.definition, "Tribal government", "meaning given in ORS 401.305", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s402_210 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.establishment, "Oregon Resource Coordination Assistance Agreement", "creates intrastate mutual assistance agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.effect, "state and local governments", "participants in agreement", [], ["except as provided in subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.power, "local government", "opt out by resolution or ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.effect, "local government opt-out", "effective upon receipt of resolution copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 6⟩, [⟨.exemption, "tribal government", "not participant in agreement", [], ["opts in under subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 7⟩, [⟨.power, "tribal government", "opt in by adopting resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 8⟩, [⟨.effect, "tribal government opt-in", "effective upon receipt of resolution copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 9⟩, [], true⟩,
    ⟨⟨x7, "4/a", some 10⟩, [⟨.purpose, "agreement", "streamlines assistance requests during event", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 11⟩, [⟨.purpose, "agreement", "streamlines temporary resource acquisition for training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 12⟩, [], true⟩,
    ⟨⟨x7, "5/a", some 13⟩, [⟨.exemption, "agreement", "does not require providing resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 14⟩, [⟨.exemption, "agreement", "does not preclude other agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/c", some 15⟩, [⟨.exemption, "agreement", "does not affect other agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 16⟩, [], true⟩,
    ⟨⟨x7, "6/a", some 17⟩, [⟨.duty, "Oregon Department of Emergency Management", "develop assistance guidelines and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/b", some 18⟩, [⟨.duty, "Oregon Department of Emergency Management", "develop recordkeeping requirements for participants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/c", some 19⟩, [⟨.duty, "Oregon Department of Emergency Management", "develop other necessary implementation procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s402_215 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.permission, "participant", "request assistance to respond to event", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.permission, "participant", "request assistance for training or drills", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.procedure, "participant", "request through presiding officer or designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.procedure, "requesting participant", "request assistance orally or in writing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "responding participant", "document oral request response in writing", [], [], "within 30 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.permission, "responding participant", "terminate response at any time", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s402_220 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.permission, "responding participant", "withhold resources for self-protection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "responding resources", "under direct command of requesting participant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.duty, "employees", "use responding participant standard operating procedures", [], ["directed otherwise by requesting participant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.duty, "responding resources", "use responding participant standard operating procedures", [], ["directed otherwise by requesting participant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 5⟩, [⟨.effect, "employees", "remain employees under responding participant command", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s402_225 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "employee with skill credential", "considered licensed in requesting jurisdiction", [], ["limitations prescribed by governing body"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s402_230 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.purpose, "intrastate mutual assistance agreement", "provide nonreimbursable assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.permission, "responding participant", "request reimbursement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "requesting participant", "reimburse responding participant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.procedure, "participants", "agree to reimbursement in writing", [], [], "prior to provision of resources", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.effect, "reimbursement responsibility", "sole responsibility of involved participants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.duty, "involved participants", "make effort to resolve reimbursement dispute", [], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.permission, "either participant", "submit unresolved dispute to arbitration", [], [], "after 90 days from notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s402_235 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.right, "injured employee", "receive regular responding participant benefits", ["injured providing requested assistance"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s402_240 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "assistance by employee", "governmental function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "employees of responding participant", "agents of requesting participant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "requesting participant", "defend and indemnify responding employee", [], [], "", "", "same extent as own employees", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s402_250 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "Governor", "participate in compact on Oregon's behalf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "_1", some 1⟩, [], true⟩,
    ⟨⟨x14, "_1/1", some 2⟩, [⟨.establishment, "signatories", "establish Western Regional Emergency Management Advisory Committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/2", some 3⟩, [⟨.effect, "W-REMAC", "guided by Terms of Reference-Annex A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_1", some 4⟩, [], true⟩,
    ⟨⟨x14, "_1/_1/1", some 5⟩, [⟨.permission, "signatory authorities", "seek advice, cooperation or assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_1/2", some 6⟩, [⟨.effect, "arrangement", "does not derogate from applicable laws", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "signatory authorities", "request appropriate alleviation of laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_1/3", some 7⟩, [⟨.duty, "each signatory", "facilitate movement of emergency resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_1/4", some 8⟩, [⟨.duty, "each signatory", "provide emergency health and social services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_1/5", some 9⟩, [⟨.duty, "each signatory", "avoid levying taxes, tariffs, or fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_1/6", some 10⟩, [⟨.duty, "providing signatories", "ensure charges do not exceed domestic costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_1/7", some 11⟩, [⟨.duty, "signatories", "exchange plans and promote local compatibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_1/8", some 12⟩, [⟨.duty, "signatory conducting exercise", "provide other signatories opportunity to participate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2", some 13⟩, [⟨.effect, "licensed person", "deemed licensed by requesting signatory", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rendering person or entity", "considered agent of requesting signatory", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "rendering person or entity", "not liable for good faith acts", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "good faith", "excludes willful misconduct, gross negligence, recklessness", [], [], "", "", "", [], ""⟩,
        ⟨.power, "signatory", "enter into supplementary agreements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each signatory", "pay domestic workers' compensation and benefits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiving signatory", "reimburse aiding signatory upon request", [], [], "", "", "", [], ""⟩,
        ⟨.power, "aiding signatory", "assume costs or donate services", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Article VIII benefits", "not reimbursable under this section", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each signatory", "prepare and maintain evacuee movement plans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "originating signatory", "assume ultimate responsibility for evacuee support", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "invalid provision", "severable without affecting remainder", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "arrangement validity", "unaffected by insubstantial language differences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/1", some 14⟩, [⟨.duty, "all signatories", "review and exchange plans and lists", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "signatories", "promote emergency management coordination", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "undersigned signatories", "enter into Annex B implementing procedures", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "signatories", "recognize need for intergovernmental cooperation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "requested signatory", "respond as soon as possible", [], [], "", "", "", [], ""⟩,
        ⟨.power, "rendering signatory", "withhold or recall resources for self-protection", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiving signatory", "afford visiting forces equal treatment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "arrangement", "effective upon execution by two signatories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/2", some 15⟩, [⟨.duty, "all signatories", "provide plans to local emergency agencies", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "signatories", "set REMAC terms of reference", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "signatories", "utilize resources for safety and welfare", [], [], "", "", "", [], ""⟩,
        ⟨.power, "authorized representative", "request assistance from another signatory", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authorized representative", "confirm verbal request in writing", [], [], "within 15 days", "", "", [], ""⟩,
        ⟨.effect, "emergency forces", "under operational control of receiving signatory", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiving signatory", "inform assisting signatory when services unneeded", [], [], "", "", "", [], ""⟩,
        ⟨.power, "signatory", "withdraw from arrangement upon written notice", [], [], "30 days notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/2/a", some 19⟩, [⟨.power, "REMACs", "provide forum for emergency preparedness advice", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "signatories", "specified original 1996-1997 jurisdictions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "requesting representative", "describe emergency function and needed missions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/2/b", some 20⟩, [⟨.duty, "REMACs", "encourage and support emergency plans", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "signatories", "other states, provinces, or territories joining", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "requesting representative", "specify resources needed and estimated duration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/2/c", some 21⟩, [⟨.duty, "REMACs", "serve as links to Consultative Group", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "requesting representative", "specify staging location, time, and contact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3", some 22⟩, [⟨.establishment, "signatories", "establish four REMACs", [], [], "", "4 committees", "", [], ""⟩,
        ⟨.purpose, "signatories", "establish implementing procedures", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "arrangement", "provide mutual assistance managing emergencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "designated emergency management official", "formulate intersignatory mutual aid plans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "emergency management officials", "frequently consult and exchange emergency information", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "signatories", "deposit authenticated copies upon approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3/a", some 23⟩, [], true⟩,
    ⟨⟨x14, "_1/_2/3/a/A", some 24⟩, [⟨.effect, "Eastern REMAC", "covers New Brunswick, Nova Scotia, Quebec", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3/a/B", some 25⟩, [⟨.effect, "Eastern REMAC", "covers FEMA I, II, specified states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3/b", some 26⟩, [], true⟩,
    ⟨⟨x14, "_1/_2/3/b/A", some 27⟩, [⟨.effect, "Central REMAC", "covers Quebec and Ontario", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3/b/B", some 28⟩, [⟨.effect, "Central REMAC", "covers FEMA II, V, specified states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3/c", some 29⟩, [], true⟩,
    ⟨⟨x14, "_1/_2/3/c/A", some 30⟩, [⟨.effect, "Prairies REMAC", "covers Manitoba, Saskatchewan, Alberta", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3/c/B", some 31⟩, [⟨.effect, "Prairies REMAC", "covers FEMA VIII, specified states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3/d", some 32⟩, [], true⟩,
    ⟨⟨x14, "_1/_2/3/d/A", some 33⟩, [⟨.effect, "Western REMAC", "covers British Columbia and Yukon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/3/d/B", some 34⟩, [⟨.effect, "Western REMAC", "covers FEMA X, specified states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/4", some 41⟩, [⟨.purpose, "arrangement", "provide planning mechanisms and training activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/5", some 42⟩, [⟨.definition, "emergency forces", "police, security, fire-rescue, and medical services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/6", some 43⟩, [⟨.effect, "PNEMA and procedures", "do not supersede EMAC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/1/a", some 48⟩, [⟨.duty, "signatories", "review hazards analyses and determine emergencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/1/b", some 49⟩, [⟨.duty, "signatories", "review plans and develop cooperation mechanism", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/1/c", some 50⟩, [⟨.duty, "signatories", "develop procedures to resolve gaps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/1/d", some 51⟩, [⟨.duty, "signatories", "assist in warning border communities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/1/e", some 52⟩, [⟨.duty, "signatories", "protect and ensure delivery of lifelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/1/f", some 53⟩, [⟨.duty, "signatories", "inventory and agree on loan procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "_1/_2/1/g", some 54⟩, [⟨.power, "signatories", "temporarily suspend impeding statutes or ordinances", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 41, some 42, some 43, some 48, some 49, some 50, some 51, some 52, some 53, some 54]⟩

noncomputable def c_s402_255 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.permission, "ORS 402.250 (1)", "cited as Pacific Northwest Arrangement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.permission, "ORS 402.250 (2)", "cited as Annex A or Terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.permission, "ORS 402.250 (3)", "cited as Annex B or Procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s402_010, c_s402_015, c_s402_020, c_s402_100, c_s402_105, c_s402_200, c_s402_205, c_s402_210, c_s402_215, c_s402_220, c_s402_225, c_s402_230, c_s402_235, c_s402_240, c_s402_250, c_s402_255]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s402_010, c_s402_015, c_s402_020, c_s402_100, c_s402_105, c_s402_200, c_s402_205, c_s402_210, c_s402_215, c_s402_220, c_s402_225, c_s402_230, c_s402_235, c_s402_240, c_s402_250, c_s402_255].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T402.N0
