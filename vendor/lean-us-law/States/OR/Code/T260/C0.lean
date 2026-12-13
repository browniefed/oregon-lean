import States.OR.Code.T260.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T260.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s260.266», "4/a", some 18⟩, ⟨«s260.266», "", none⟩⟩,
  ⟨⟨«s260.266», "4/b", some 19⟩, ⟨«s260.266», "", none⟩⟩,
  ⟨⟨«s260.266», "4/c", some 20⟩, ⟨«s260.266», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T260.Coarse0
