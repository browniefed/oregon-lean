import States.OR.Admin.T330.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T330.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s330-140-0010», "1/b", some 2⟩, ⟨«s330-140-0010», "", none⟩⟩,
  ⟨⟨«s330-140-0080», "4", some 9⟩, ⟨«s330-140-0080», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T330.Coarse0
