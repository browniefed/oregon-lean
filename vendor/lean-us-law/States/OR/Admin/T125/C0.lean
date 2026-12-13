import States.OR.Admin.T125.S0
import States.OR.Code.T200.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T125.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s125-125-0100», "", none⟩, ⟨«s125-125-0150», "", none⟩⟩,
  ⟨⟨«s125-125-0150», "1", some 0⟩, ⟨«s125-125-0150», "", none⟩⟩,
  ⟨⟨«s125-125-0350», "1", some 0⟩, ⟨«s125-125-0350», "", none⟩⟩,
  ⟨⟨«s125-125-0400», "1", some 0⟩, ⟨«s125-125-0350», "", none⟩⟩,
  ⟨⟨«s125-246-0210», "4/b/B", some 15⟩, ⟨States.OR.Code.T200.«s200.075», "", none⟩⟩,
  ⟨⟨«s125-246-0330», "8/a", some 65⟩, ⟨«s125-246-0330», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T125.Coarse0
