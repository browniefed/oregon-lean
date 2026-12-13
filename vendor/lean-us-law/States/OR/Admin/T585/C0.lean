import States.OR.Admin.T585.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T585.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s585-005-0045», "3/b", some 23⟩, ⟨«s585-005-0045», "", none⟩⟩,
  ⟨⟨«s585-005-0045», "3/d/A", some 28⟩, ⟨«s585-005-0045», "", none⟩⟩,
  ⟨⟨«s585-015-0050», "1/a/B", some 3⟩, ⟨«s585-015-0050», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T585.Coarse0
