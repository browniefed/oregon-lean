import States.OR.Const.TII.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Const.TII.Coarse0
open UsLaw States.OR.Const

noncomputable def c0 : List Ref := [
  ⟨⟨«s8», "1", some 0⟩, ⟨«s8», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TII.Coarse0
