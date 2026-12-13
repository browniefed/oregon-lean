import States.OR.Admin.T740.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T740.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s740-100-0045», "", none⟩, ⟨«s740-100-0045», "", none⟩⟩,
  ⟨⟨«s740-200-0030», "3/b", some 16⟩, ⟨«s740-200-0030», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T740.Coarse0
