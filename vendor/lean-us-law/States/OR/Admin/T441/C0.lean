import States.OR.Admin.T441.S0
import States.OR.Code.T59.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T441.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s441-025-0124», "12", some 16⟩, ⟨«s441-025-0124», "", none⟩⟩,
  ⟨⟨«s441-035-0160», "2", some 1⟩, ⟨States.OR.Code.T59.«s59.015», "", none⟩⟩,
  ⟨⟨«s441-065-0150», "2/c", some 4⟩, ⟨«s441-065-0150», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T441.Coarse0
