import States.OR.Code.T312.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T312.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s312.520», "3/a/C", some 14⟩, ⟨«s312.520», "", none⟩⟩,
  ⟨⟨«s312.520», "3/d/B", some 22⟩, ⟨«s312.520», "", none⟩⟩,
  ⟨⟨«s312.520», "6", some 26⟩, ⟨«s312.520», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T312.Coarse0
