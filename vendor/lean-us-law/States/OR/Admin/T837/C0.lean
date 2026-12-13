import States.OR.Admin.T837.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T837.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s837-007-0230», "", none⟩, ⟨«s837-007-0280», "", none⟩⟩,
  ⟨⟨«s837-007-0240», "1", some 0⟩, ⟨«s837-007-0250», "", none⟩⟩,
  ⟨⟨«s837-007-0250», "", none⟩, ⟨«s837-007-0210», "", none⟩⟩,
  ⟨⟨«s837-007-0270», "", none⟩, ⟨«s837-007-0250», "", none⟩⟩,
  ⟨⟨«s837-085-0280», "3", some 15⟩, ⟨«s837-085-0090», "", none⟩⟩,
  ⟨⟨«s837-085-0280», "4", some 16⟩, ⟨«s837-085-0090», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T837.Coarse0
