import States.OR.Admin.T170.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T170.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s170-002-0000», "3", some 16⟩, ⟨«s170-002-0002», "", none⟩⟩,
  ⟨⟨«s170-061-0000», "9/b", some 44⟩, ⟨«s170-061-0000», "", none⟩⟩,
  ⟨⟨«s170-063-0000», "1", some 0⟩, ⟨«s170-063-0000», "", none⟩⟩,
  ⟨⟨«s170-080-0015», "1", some 0⟩, ⟨«s170-080-0015», "", none⟩⟩,
  ⟨⟨«s170-080-0055», "1", some 0⟩, ⟨«s170-080-0015», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T170.Coarse0
