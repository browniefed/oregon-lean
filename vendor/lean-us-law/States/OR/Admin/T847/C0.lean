import States.OR.Admin.T847.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T847.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s847-010-0066», "4/b/B/iv", some 21⟩, ⟨«s847-010-0066», "", none⟩⟩,
  ⟨⟨«s847-020-0140», "2/d", some 5⟩, ⟨«s847-020-0140», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T847.Coarse0
