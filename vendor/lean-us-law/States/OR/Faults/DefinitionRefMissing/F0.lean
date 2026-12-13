import UsLaw.Kernel.Fault
import States.OR.Code.T418.S1
import States.OR.Code.T475C.S0

namespace States.OR.Faults.DefinitionRefMissing.F0
open UsLaw

/-- /us/or/code/t418/s418.976/1: ORS 174.111 defines 'state government', not 'agency of state government'. -/
noncomputable def f_ce1f60d176c6 : Fault := { id := "ce1f60d176c6", kind := .definitionRefMissing, site := ⟨States.OR.Code.T418.«s418.976», "1", some 0⟩, words := "ORS 174.111", evidence := .reading "ORS 174.111" "ORS 174.111 defines 'state government', not 'agency of state government'.", note := "ORS 174.111 defines 'state government', not 'agency of state government'." }
/-- /us/or/code/t475C/s475C.738/4: ORS 475.005 no longer defines 'marijuana', which is now defined in ORS 475C.009. -/
noncomputable def f_4bcbc779e084 : Fault := { id := "4bcbc779e084", kind := .definitionRefMissing, site := ⟨States.OR.Code.T475C.«s475C.738», "4", some 8⟩, words := "ORS 475.005", evidence := .reading "ORS 475.005" "ORS 475.005 no longer defines 'marijuana', which is now defined in ORS 475C.009.", note := "ORS 475.005 no longer defines 'marijuana', which is now defined in ORS 475C.009." }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_ce1f60d176c6, f_4bcbc779e084].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_ce1f60d176c6, f_4bcbc779e084]

end States.OR.Faults.DefinitionRefMissing.F0
