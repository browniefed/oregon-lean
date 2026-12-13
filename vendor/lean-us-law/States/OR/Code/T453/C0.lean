import States.OR.Code.T453.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T453.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s453.757», "3", some 9⟩, ⟨«s453.757», "", none⟩⟩,
  ⟨⟨«s453.757», "5", some 13⟩, ⟨«s453.757», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T453.Coarse0
