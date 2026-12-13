import States.OR.Code.T695.S0

namespace States.OR.Code.T695.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s695.210», "", none⟩, ⟨«s695.210», "", none⟩⟩,
  ⟨⟨«s695.210», "3/a", some 3⟩, ⟨«s695.210», "", none⟩⟩,
  ⟨⟨«s695.990», "", none⟩, ⟨«s695.210», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T695.Refs0
