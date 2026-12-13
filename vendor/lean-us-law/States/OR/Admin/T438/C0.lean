import States.OR.Admin.T438.S0
import States.OR.Code.T654.S0
import States.OR.Code.T656.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T438.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s438-015-0030», "", none⟩, ⟨States.OR.Code.T656.«s656.386», "", none⟩⟩,
  ⟨⟨«s438-015-0080», "", none⟩, ⟨States.OR.Code.T656.«s656.386», "", none⟩⟩,
  ⟨⟨«s438-015-0082», "", none⟩, ⟨States.OR.Code.T656.«s656.386», "", none⟩⟩,
  ⟨⟨«s438-085-0111», "", none⟩, ⟨States.OR.Code.T654.«s654.078», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T438.Coarse0
