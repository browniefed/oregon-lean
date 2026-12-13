import States.OR.Code.T336.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T336.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s336.184», "3/a/E/v/II", some 37⟩, ⟨«s336.184», "", none⟩⟩,
  ⟨⟨«s336.184», "5", some 43⟩, ⟨«s336.184», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T336.Coarse0
