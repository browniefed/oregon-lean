import UsLaw.Kernel.Norm
import States.OR.Code.T282.S0

namespace States.OR.Rules.Code.T282.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T282.«s282.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T282.«s282.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T282.«s282.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T282.«s282.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T282.«s282.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T282.«s282.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T282.«s282.050»
noncomputable abbrev x7 : Sec := States.OR.Code.T282.«s282.060»
noncomputable abbrev x8 : Sec := States.OR.Code.T282.«s282.076»
noncomputable abbrev x9 : Sec := States.OR.Code.T282.«s282.080»
noncomputable abbrev x10 : Sec := States.OR.Code.T282.«s282.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T282.«s282.150»
noncomputable abbrev x12 : Sec := States.OR.Code.T282.«s282.210»
noncomputable abbrev x13 : Sec := States.OR.Code.T282.«s282.220»
noncomputable abbrev x14 : Sec := States.OR.Code.T282.«s282.230»
noncomputable abbrev x15 : Sec := States.OR.Code.T282.«s282.990»

noncomputable def c_s282_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "printing", "printing, duplicating and copying", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s282_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "Director of DAS", "control and manage all state printing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "Director of DAS", "control all state printing purchases", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "conduct outside printing without director authority", [], [], "", "", "on behalf of state", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 4⟩, [⟨.exemption, "printing and binding", "excluded from state printing controls", ["advertises agricultural or manufactured products"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x1, "2/b/A", some 6⟩, [⟨.exemption, "printing and binding", "excluded from state printing controls", ["Parks and Recreation recreational sites communication"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/B", some 7⟩, [⟨.exemption, "printing and binding", "excluded from state printing controls", ["Parks and Recreation recreational sites advertising"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 8⟩, [⟨.power, "Director of DAS", "advertise bids and award printing contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s282_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "DAS", "give first priority to legislative printing", [], [], "during and immediately after sessions", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s282_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "state agency", "submit copy specifications for DAS approval", [], [], "before being printed", "", "", [], ""⟩,
        ⟨.power, "Director of DAS", "revise copy specifications for economy", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Director of DAS", "destroy purpose or quantity of copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "copy specification", "excludes specifications of Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s282_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "DAS", "determine charges for department printing work", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "consider labor, materials, expense, and depreciation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agency", "pay for secured printing per invoice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s282_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.permission, "state agency", "print symbol on selected paper products", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "determine recycled paper symbol with DEQ", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state agency", "print symbol on nonrecycled paper", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s282_050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.definition, "state agency", "state agency as defined in ORS 291.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "DAS", "control and regulate multiple duplication work", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "perform central duplicating services for state agencies", [], [], "", "", "", [], ""⟩,
        ⟨.power, "DAS", "require duplicating equipment transfers to department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "DAS", "require duplicating equipment transfers between agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "adjust accounts and allotments upon transfer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s282_060 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "federal laws and regulations", "govern over ORS 282.020 and 282.050", ["federal granted funds involved"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s282_076 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.exemption, "state agency", "exempt from mandatory state printing services", ["gives prior notice", "demonstrates better value"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s282_080 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Director of DAS", "appoint State Printer", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Operating Fund", "pays State Printer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Director of DAS", "establish State Printer qualifications and duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s282_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "DAS", "deposit printing receipts into Operating Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.appropriation, "Operating Fund", "continuously appropriated for printing activities expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "pay Operating Fund administrative costs from account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s282_150 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "DAS", "print copies of Governor's inaugural address", [], [], "at inauguration of Governor", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s282_210 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "public body", "perform printing and binding within state", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.duty, "public body", "stipulate in bid requests and contracts", [], [], "", "", "public printing", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.permission, "public body", "perform work outside state", ["work cannot be performed within state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.permission, "public body", "perform work outside state", ["in-state price exceeds usual private charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.permission, "public body", "perform work outside state", ["all in-state bids excessive and noncompetitive"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s282_220 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "state or political subdivision", "pay for unauthorized out-of-state printing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s282_230 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "contracting agency", "require conformity to state labor laws", [], [], "", "", "out-of-state work contracts", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "violation of section", "grounds for contract cancellation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s282_990 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.penalty, "violator of ORS 282.020", "punished under ORS 291.990", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator of ORS 282.040, 282.050, 282.060", "punished as prescribed in ORS 291.990", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s282_010, c_s282_020, c_s282_025, c_s282_030, c_s282_040, c_s282_045, c_s282_050, c_s282_060, c_s282_076, c_s282_080, c_s282_110, c_s282_150, c_s282_210, c_s282_220, c_s282_230, c_s282_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s282_010, c_s282_020, c_s282_025, c_s282_030, c_s282_040, c_s282_045, c_s282_050, c_s282_060, c_s282_076, c_s282_080, c_s282_110, c_s282_150, c_s282_210, c_s282_220, c_s282_230, c_s282_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T282.N0
