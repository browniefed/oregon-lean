import States.OR.Admin.T255.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T255.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s255-085-0040», "1", some 0⟩, ⟨«s255-085-0030», "", none⟩⟩,
  ⟨⟨«s255-085-0050», "1", some 0⟩, ⟨«s255-085-0030», "", none⟩⟩,
  ⟨⟨«s255-087-0020», "", none⟩, ⟨«s255-087-0020», "", none⟩⟩,
  ⟨⟨«s255-087-0050», "", none⟩, ⟨«s255-087-0050», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T255.Coarse0
