import States.OR.Code.T517.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T517.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s517.800», "6", some 9⟩, ⟨«s517.800», "", none⟩⟩,
  ⟨⟨«s517.830», "6/a", some 13⟩, ⟨«s517.830», "", none⟩⟩,
  ⟨⟨«s517.989», "1", some 0⟩, ⟨«s517.989», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T517.Coarse0
