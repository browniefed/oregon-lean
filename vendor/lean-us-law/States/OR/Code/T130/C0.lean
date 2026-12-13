import States.OR.Code.T130.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T130.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s130.193», "6", some 8⟩, ⟨«s130.193», "", none⟩⟩,
  ⟨⟨«s130.395», "4", some 5⟩, ⟨«s130.395», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T130.Coarse0
