import States.OR.Admin.T812.S0
import States.OR.Code.T701.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T812.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s812-005-0250», "3/d", some 6⟩, ⟨States.OR.Code.T701.«s701.098», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T812.Coarse0
