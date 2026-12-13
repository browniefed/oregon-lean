import States.OR.Code.T18.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T18.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s18.785», "2/a/C", some 8⟩, ⟨«s18.785», "", none⟩⟩,
  ⟨⟨«s18.840», "1", some 0⟩, ⟨«s18.840», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T18.Coarse0
