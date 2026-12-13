import States.OR.Code.T308.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T308.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s308.250», "3/c", some 9⟩, ⟨«s308.250», "", none⟩⟩,
  ⟨⟨«s308.250», "5/a", some 18⟩, ⟨«s308.250», "", none⟩⟩,
  ⟨⟨«s308.290», "5/a", some 13⟩, ⟨«s308.290», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T308.Coarse0
