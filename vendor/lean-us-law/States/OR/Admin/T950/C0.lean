import States.OR.Admin.T950.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T950.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s950-030-0040», "1", some 0⟩, ⟨«s950-030-0040», "", none⟩⟩,
  ⟨⟨«s950-030-0040», "4", some 40⟩, ⟨«s950-030-0040», "", none⟩⟩,
  ⟨⟨«s950-030-0060», "7", some 41⟩, ⟨«s950-030-0030», "", none⟩⟩,
  ⟨⟨«s950-050-0120», "1", some 0⟩, ⟨«s950-050-0050», "", none⟩⟩,
  ⟨⟨«s950-050-0130», "1", some 0⟩, ⟨«s950-050-0130», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T950.Coarse0
