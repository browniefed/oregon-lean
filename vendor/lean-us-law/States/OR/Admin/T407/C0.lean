import States.OR.Admin.T407.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T407.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s407-007-0330», "8/f", some 26⟩, ⟨«s407-007-0330», "", none⟩⟩,
  ⟨⟨«s407-120-0325», "1/c/K/vii", some 40⟩, ⟨«s407-120-0325», "", none⟩⟩,
  ⟨⟨«s407-120-0325», "1/c/K/viii", some 41⟩, ⟨«s407-120-0325», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T407.Coarse0
