import States.OR.Code.T63.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T63.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s63.004», "3/c", some 25⟩, ⟨«s63.004», "", none⟩⟩,
  ⟨⟨«s63.245», "2/b", some 5⟩, ⟨«s63.245», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T63.Coarse0
