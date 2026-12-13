import States.OR.Code.T137.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T137.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s137.700», "1", some 0⟩, ⟨«s137.700», "", none⟩⟩,
  ⟨⟨«s137.700», "2/a/I", some 11⟩, ⟨«s137.700», "", none⟩⟩,
  ⟨⟨«s137.717», "6", some 44⟩, ⟨«s137.717», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T137.Coarse0
