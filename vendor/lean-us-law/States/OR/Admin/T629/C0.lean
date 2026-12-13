import States.OR.Admin.T629.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T629.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s629-042-1015», "7/a", some 7⟩, ⟨«s629-042-1035», "", none⟩⟩,
  ⟨⟨«s629-042-1035», "1", some 0⟩, ⟨«s629-042-1045», "", none⟩⟩,
  ⟨⟨«s629-042-1035», "1", some 0⟩, ⟨«s629-042-1035», "", none⟩⟩,
  ⟨⟨«s629-042-1045», "1", some 0⟩, ⟨«s629-042-1040», "", none⟩⟩,
  ⟨⟨«s629-042-1055», "1", some 0⟩, ⟨«s629-042-1045», "", none⟩⟩,
  ⟨⟨«s629-042-1055», "1", some 0⟩, ⟨«s629-042-1040», "", none⟩⟩,
  ⟨⟨«s629-042-1060», "1", some 0⟩, ⟨«s629-042-1035», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T629.Coarse0
