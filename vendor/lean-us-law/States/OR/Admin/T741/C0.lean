import States.OR.Admin.T741.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T741.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s741-065-0010», "1", some 0⟩, ⟨«s741-065-0020», "", none⟩⟩,
  ⟨⟨«s741-065-0030», "1", some 0⟩, ⟨«s741-065-0020», "", none⟩⟩,
  ⟨⟨«s741-065-0030», "1", some 0⟩, ⟨«s741-065-0010», "", none⟩⟩,
  ⟨⟨«s741-065-0040», "1", some 0⟩, ⟨«s741-065-0020», "", none⟩⟩,
  ⟨⟨«s741-065-0070», "1", some 0⟩, ⟨«s741-065-0078», "", none⟩⟩,
  ⟨⟨«s741-065-0090», "1", some 0⟩, ⟨«s741-065-0078», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T741.Coarse0
