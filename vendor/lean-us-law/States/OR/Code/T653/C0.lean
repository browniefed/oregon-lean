import States.OR.Code.T653.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T653.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s653.606», "1/c", some 3⟩, ⟨«s653.606», "", none⟩⟩,
  ⟨⟨«s653.606», "1/d", some 4⟩, ⟨«s653.606», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T653.Coarse0
