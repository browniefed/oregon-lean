import States.OR.Admin.T735.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T735.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s735-040-0110», "7", some 37⟩, ⟨«s735-040-0110», "", none⟩⟩,
  ⟨⟨«s735-040-0115», "7", some 36⟩, ⟨«s735-040-0115», "", none⟩⟩,
  ⟨⟨«s735-040-0120», "6", some 33⟩, ⟨«s735-040-0120», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T735.Coarse0
