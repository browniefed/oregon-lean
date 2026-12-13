import States.OR.Code.T86.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T86.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s86.748», "3/a", some 6⟩, ⟨«s86.748», "", none⟩⟩,
  ⟨⟨«s86.782», "11/a", some 85⟩, ⟨«s86.782», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T86.Coarse0
