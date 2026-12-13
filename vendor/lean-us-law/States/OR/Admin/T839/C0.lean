import States.OR.Admin.T839.S0
import States.OR.Admin.T839.S1

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T839.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s839-003-0205», "2/a", some 2⟩, ⟨«s839-003-0205», "", none⟩⟩,
  ⟨⟨«s839-008-0015», "9", some 13⟩, ⟨«s839-008-0015», "", none⟩⟩,
  ⟨⟨«s839-020-0220», "2/b", some 19⟩, ⟨«s839-020-0220», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T839.Coarse0
