import States.OR.Admin.T858.S0
import States.OR.Code.T675.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T858.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s858-010-0019», "1", some 0⟩, ⟨«s858-010-0019», "", none⟩⟩,
  ⟨⟨«s858-010-0036», "1/d", some 4⟩, ⟨States.OR.Code.T675.«s675.090», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T858.Coarse0
