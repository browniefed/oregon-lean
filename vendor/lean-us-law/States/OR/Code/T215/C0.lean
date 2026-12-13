import States.OR.Code.T215.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T215.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s215.453», "10", some 45⟩, ⟨«s215.453», "", none⟩⟩,
  ⟨⟨«s215.780», "3", some 33⟩, ⟨«s215.780», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T215.Coarse0
