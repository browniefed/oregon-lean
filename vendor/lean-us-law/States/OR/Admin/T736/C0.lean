import States.OR.Admin.T736.S0
import States.OR.Admin.T736.S1
import States.OR.Code.T358.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T736.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s736-040-0053», "11", some 13⟩, ⟨«s736-040-0053», "", none⟩⟩,
  ⟨⟨«s736-040-0070», "4/iiii/E", some 41⟩, ⟨«s736-040-0070», "", none⟩⟩,
  ⟨⟨«s736-050-0112», "1", some 0⟩, ⟨States.OR.Code.T358.«s358.487», "", none⟩⟩,
  ⟨⟨«s736-149-0650», "3/a/B/ii", some 13⟩, ⟨«s736-149-0650», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T736.Coarse0
