import States.OR.Admin.T582.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T582.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s582-070-0030», "2/h", some 34⟩, ⟨«s582-070-0030», "", none⟩⟩,
  ⟨⟨«s582-072-0005», "9/e/A", some 69⟩, ⟨«s582-072-0005», "", none⟩⟩,
  ⟨⟨«s582-115-0040», "", none⟩, ⟨«s582-115-0040», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T582.Coarse0
