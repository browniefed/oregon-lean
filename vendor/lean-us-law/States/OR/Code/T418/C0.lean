import States.OR.Code.T418.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T418.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s418.330», "1/a/C/iii/V", some 12⟩, ⟨«s418.330», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T418.Coarse0
