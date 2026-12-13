import States.OR.Code.T90.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Code.T90.Coarse0
open UsLaw States.OR.Code

noncomputable def c0 : List Ref := [
  ⟨⟨«s90.323», "5", some 12⟩, ⟨«s90.323», "", none⟩⟩,
  ⟨⟨«s90.323», "6", some 17⟩, ⟨«s90.323», "", none⟩⟩,
  ⟨⟨«s90.425», "20/e", some 138⟩, ⟨«s90.425», "", none⟩⟩,
  ⟨⟨«s90.427», "12/a", some 63⟩, ⟨«s90.427», "", none⟩⟩,
  ⟨⟨«s90.427», "12/b", some 64⟩, ⟨«s90.427», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T90.Coarse0
