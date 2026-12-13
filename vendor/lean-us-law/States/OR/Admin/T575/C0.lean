import States.OR.Admin.T575.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T575.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s575-039-0020», "3/a", some 3⟩, ⟨«s575-039-0020», "", none⟩⟩,
  ⟨⟨«s575-065-0065», "1", some 0⟩, ⟨«s575-065-0065», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T575.Coarse0
