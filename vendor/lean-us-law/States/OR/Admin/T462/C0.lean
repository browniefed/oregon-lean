import States.OR.Admin.T462.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T462.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s462-200-0650», "14/a", some 24⟩, ⟨«s462-200-0650», "", none⟩⟩,
  ⟨⟨«s462-220-0040», "6", some 7⟩, ⟨«s462-220-0040», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T462.Coarse0
