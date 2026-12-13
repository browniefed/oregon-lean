import States.OR.Admin.T603.S2
import States.OR.Admin.T845.S0
import States.OR.Admin.T845.S1

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T845.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s845-005-0414», "7", some 39⟩, ⟨«s845-005-0414», "", none⟩⟩,
  ⟨⟨«s845-005-0440», "22", some 74⟩, ⟨«s845-005-0440», "", none⟩⟩,
  ⟨⟨«s845-025-1450», "5", some 34⟩, ⟨«s845-025-1450», "", none⟩⟩,
  ⟨⟨«s845-025-2750», "2/a", some 2⟩, ⟨T603.«s603-048-0125», "", none⟩⟩,
  ⟨⟨«s845-025-2750», "2/b", some 3⟩, ⟨T603.«s603-048-0125», "", none⟩⟩,
  ⟨⟨«s845-025-2750», "2/c", some 4⟩, ⟨T603.«s603-048-0125», "", none⟩⟩,
  ⟨⟨«s845-025-3310», "6/d", some 21⟩, ⟨«s845-025-3310», "", none⟩⟩,
  ⟨⟨«s845-026-0400», "4/a/D/i", some 18⟩, ⟨«s845-026-0400», "", none⟩⟩,
  ⟨⟨«s845-026-0410», "4/a/D/i", some 18⟩, ⟨«s845-026-0410», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T845.Coarse0
