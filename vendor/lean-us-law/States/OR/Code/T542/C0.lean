import States.OR.Code.T542.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T542.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s542.620», "_2/C/2", some 38⟩, ⟨«s542.620», "", none⟩⟩,
  ⟨⟨«s542.620», "_8/A/10", some 81⟩, ⟨«s542.620», "", none⟩⟩,
  ⟨⟨«s542.620», "_9/B", some 98⟩, ⟨«s542.620», "", none⟩⟩,
  ⟨⟨«s542.620», "_12/B/4", some 119⟩, ⟨«s542.620», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T542.Coarse0
