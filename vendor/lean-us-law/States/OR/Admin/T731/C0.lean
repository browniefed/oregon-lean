import States.OR.Admin.T731.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T731.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s731-005-0560», "5", some 4⟩, ⟨«s731-005-0470», "", none⟩⟩,
  ⟨⟨«s731-148-0130», "3/b", some 4⟩, ⟨«s731-148-0200», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T731.Coarse0
