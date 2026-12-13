import States.OR.Code.T757.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T757.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s757.259», "4", some 12⟩, ⟨«s757.259», "", none⟩⟩,
  ⟨⟨«s757.259», "9", some 17⟩, ⟨«s757.259», "", none⟩⟩,
  ⟨⟨«s757.480», "4", some 6⟩, ⟨«s757.480», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T757.Coarse0
