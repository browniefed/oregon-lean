import States.OR.Code.T197A.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T197A.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s197A.445», "4/d", some 30⟩, ⟨«s197A.445», "", none⟩⟩,
  ⟨⟨«s197A.465», "10", some 39⟩, ⟨«s197A.465», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T197A.Coarse0
