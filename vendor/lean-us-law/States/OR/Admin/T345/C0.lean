import States.OR.Admin.T345.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T345.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s345-020-0011», "1/d", some 41⟩, ⟨«s345-020-0011», "", none⟩⟩,
  ⟨⟨«s345-027-0110», "4/d", some 7⟩, ⟨«s345-021-0010», "", none⟩⟩,
  ⟨⟨«s345-060-0004», "", none⟩, ⟨«s345-060-0004», "", none⟩⟩,
  ⟨⟨«s345-092-0014», "", none⟩, ⟨«s345-092-0031», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T345.Coarse0
