import States.OR.Code.T818.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T818.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s818.012», "b", some 1⟩, ⟨«s818.012», "", none⟩⟩,
  ⟨⟨«s818.105», "6", some 17⟩, ⟨«s818.105», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T818.Coarse0
