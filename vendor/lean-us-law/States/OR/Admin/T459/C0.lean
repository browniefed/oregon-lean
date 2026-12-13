import States.OR.Admin.T459.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T459.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s459-060-0010», "5/e", some 15⟩, ⟨«s459-060-0010», "", none⟩⟩,
  ⟨⟨«s459-080-0100», "7/b", some 38⟩, ⟨«s459-080-0100», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T459.Coarse0
