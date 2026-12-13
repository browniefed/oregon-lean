import States.OR.Code.T144.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T144.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s144.102», "7/d/A", some 67⟩, ⟨«s144.102», "", none⟩⟩,
  ⟨⟨«s144.270», "6/d/A", some 56⟩, ⟨«s144.270», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T144.Coarse0
