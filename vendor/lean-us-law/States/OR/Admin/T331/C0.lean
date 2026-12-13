import States.OR.Admin.T331.S0
import States.OR.Code.T25.S0
import States.OR.Code.T690.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T331.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s331-020-0080», "1", some 0⟩, ⟨States.OR.Code.T25.«s25.750», "", none⟩⟩,
  ⟨⟨«s331-410-0050», "1/b", some 2⟩, ⟨«s331-410-0020», "", none⟩⟩,
  ⟨⟨«s331-950-0010», "1", some 0⟩, ⟨States.OR.Code.T690.«s690.360», "", none⟩⟩,
  ⟨⟨«s331-950-0010», "4", some 26⟩, ⟨States.OR.Code.T690.«s690.360», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T331.Coarse0
