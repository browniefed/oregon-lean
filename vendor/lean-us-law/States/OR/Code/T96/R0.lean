import States.OR.Code.T96.S0

namespace States.OR.Code.T96.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s96.020», "", none⟩, ⟨«s96.010», "", none⟩⟩,
  ⟨⟨«s96.030», "", none⟩, ⟨«s96.020», "", none⟩⟩,
  ⟨⟨«s96.060», "2", some 1⟩, ⟨«s96.060», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T96.Refs0
