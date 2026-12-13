import States.OR.Admin.T123.S2
import States.OR.Code.T285C.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T123.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s123-668-2000», "4/b", some 18⟩, ⟨States.OR.Code.T285C.«s285C.200», "", none⟩⟩,
  ⟨⟨«s123-674-0400», "2", some 7⟩, ⟨States.OR.Code.T285C.«s285C.200», "", none⟩⟩,
  ⟨⟨«s123-674-1300», "", none⟩, ⟨States.OR.Code.T285C.«s285C.135», "", none⟩⟩,
  ⟨⟨«s123-674-4300», "4/c/B", some 15⟩, ⟨States.OR.Code.T285C.«s285C.200», "", none⟩⟩,
  ⟨⟨«s123-674-4300», "5", some 16⟩, ⟨States.OR.Code.T285C.«s285C.200», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T123.Coarse0
