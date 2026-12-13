import States.OR.Code.T419B.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T419B.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s419B.035», "10", some 41⟩, ⟨«s419B.035», "", none⟩⟩,
  ⟨⟨«s419B.310», "3/b", some 6⟩, ⟨«s419B.310», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T419B.Coarse0
