import States.OR.Admin.T583.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T583.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s583-030-0056», "2/a/E", some 10⟩, ⟨«s583-030-0054», "", none⟩⟩,
  ⟨⟨«s583-030-0056», "2/b/E", some 16⟩, ⟨«s583-030-0054», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T583.Coarse0
