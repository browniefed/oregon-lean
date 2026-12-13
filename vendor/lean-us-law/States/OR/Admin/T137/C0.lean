import States.OR.Admin.T137.S0
import States.OR.Admin.T137.S1
import States.OR.Admin.T137.S2
import States.OR.Code.T161.S0
import States.OR.Code.T279A.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T137.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s137-025-0060», "2/a", some 10⟩, ⟨«s137-025-0030», "", none⟩⟩,
  ⟨⟨«s137-048-0100», "2", some 3⟩, ⟨States.OR.Code.T279A.«s279A.065», "", none⟩⟩,
  ⟨⟨«s137-049-0650», "3/a/B/ii", some 11⟩, ⟨«s137-049-0650», "", none⟩⟩,
  ⟨⟨«s137-055-1120», "4/g", some 42⟩, ⟨«s137-055-1120», "", none⟩⟩,
  ⟨⟨«s137-100-0020», "_1", some 24⟩, ⟨States.OR.Code.T161.«s161.655», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T137.Coarse0
