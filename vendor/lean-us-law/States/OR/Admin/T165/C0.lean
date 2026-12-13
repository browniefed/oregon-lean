import States.OR.Admin.T165.S0
import States.OR.Const.TIV.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T165.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s165-013-0020», "1/d/B", some 9⟩, ⟨States.OR.Const.TIV.«s1», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T165.Coarse0
