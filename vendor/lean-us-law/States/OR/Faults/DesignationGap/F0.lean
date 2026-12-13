import UsLaw.Kernel.Fault
import States.OR.Code.T678.S0

namespace States.OR.Faults.DesignationGap.F0
open UsLaw

/-- /us/or/code/t678/s678.050: Paragraph (d) is skipped between paragraphs (c) and (e) in ORS 678.050(4). -/
noncomputable def f_f532af0adc4a : Fault := { id := "f532af0adc4a", kind := .designationGap, site := ⟨States.OR.Code.T678.«s678.050», "", none⟩, words := "c then e", evidence := .gap States.OR.Code.T678.«s678.050» "4/c" "4/d" "4/e", note := "Paragraph (d) is skipped between paragraphs (c) and (e) in ORS 678.050(4)." }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_f532af0adc4a].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_f532af0adc4a]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_f532af0adc4a].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.DesignationGap.F0
