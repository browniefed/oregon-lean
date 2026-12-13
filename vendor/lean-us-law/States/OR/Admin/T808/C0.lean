import States.OR.Admin.T808.S0
import States.OR.Code.T671.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T808.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s808-002-0455», "1/c", some 3⟩, ⟨«s808-002-0500», "", none⟩⟩,
  ⟨⟨«s808-002-0875», "", none⟩, ⟨States.OR.Code.T671.«s671.540», "", none⟩⟩,
  ⟨⟨«s808-003-0015», "1", some 0⟩, ⟨«s808-003-0015», "", none⟩⟩,
  ⟨⟨«s808-003-0015», "6", some 12⟩, ⟨«s808-003-0015», "", none⟩⟩,
  ⟨⟨«s808-003-0040», "1", some 0⟩, ⟨«s808-003-0040», "", none⟩⟩,
  ⟨⟨«s808-003-0502», "3", some 5⟩, ⟨«s808-003-0040», "", none⟩⟩,
  ⟨⟨«s808-003-0510», "1", some 0⟩, ⟨«s808-003-0510», "", none⟩⟩,
  ⟨⟨«s808-003-0511», "4", some 16⟩, ⟨«s808-003-0511», "", none⟩⟩,
  ⟨⟨«s808-003-0512», "1", some 0⟩, ⟨«s808-003-0040», "", none⟩⟩,
  ⟨⟨«s808-003-0710», "5", some 4⟩, ⟨«s808-003-0710», "", none⟩⟩,
  ⟨⟨«s808-004-0600», "6", some 13⟩, ⟨«s808-004-0600», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T808.Coarse0
