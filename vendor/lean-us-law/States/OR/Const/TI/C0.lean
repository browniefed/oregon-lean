import States.OR.Const.TI.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Const.TI.Coarse0
open UsLaw States.OR.Const

noncomputable def c0 : List Ref := [
  ⟨⟨«s42», "3/a", some 10⟩, ⟨«s42», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TI.Coarse0
