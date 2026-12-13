import States.OR.Admin.T632.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T632.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s632-015-0040», "6/c", some 19⟩, ⟨«s632-015-0040», "", none⟩⟩,
  ⟨⟨«s632-035-0025», "2/a/C", some 15⟩, ⟨«s632-035-0025», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T632.Coarse0
