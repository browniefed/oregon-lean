import States.OR.Code.T459A.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T459A.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s459A.010», "4/a", some 70⟩, ⟨«s459A.010», "", none⟩⟩,
  ⟨⟨«s459A.914», "4/a", some 17⟩, ⟨«s459A.914», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T459A.Coarse0
