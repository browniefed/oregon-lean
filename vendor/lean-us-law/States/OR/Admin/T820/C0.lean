import States.OR.Admin.T820.S0
import States.OR.Code.T209.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T820.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s820-010-2020», "4/b", some 17⟩, ⟨«s820-010-2020», "", none⟩⟩,
  ⟨⟨«s820-030-0060», "", none⟩, ⟨States.OR.Code.T209.«s209.250», "", none⟩⟩,
  ⟨⟨«s820-050-0010», "2", some 1⟩, ⟨«s820-050-0010», "", none⟩⟩,
  ⟨⟨«s820-050-0010», "3", some 2⟩, ⟨«s820-050-0010», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T820.Coarse0
