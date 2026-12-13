import States.OR.Admin.T177.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T177.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s177-093-0040», "3", some 5⟩, ⟨«s177-093-0040», "", none⟩⟩,
  ⟨⟨«s177-094-0080», "7/k/B", some 36⟩, ⟨«s177-094-0080», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T177.Coarse0
