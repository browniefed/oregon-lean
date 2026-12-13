import States.OR.Code.T315.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T315.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s315.104», "9", some 22⟩, ⟨«s315.104», "", none⟩⟩,
  ⟨⟨«s315.113», "6", some 19⟩, ⟨«s315.113», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T315.Coarse0
