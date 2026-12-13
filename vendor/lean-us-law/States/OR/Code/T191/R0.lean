import States.OR.Code.T191.S0

namespace States.OR.Code.T191.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s191.010», "", none⟩, ⟨«s191.020», "", none⟩⟩,
  ⟨⟨«s191.010», "", none⟩, ⟨«s191.030», "", none⟩⟩,
  ⟨⟨«s191.020», "", none⟩, ⟨«s191.010», "", none⟩⟩,
  ⟨⟨«s191.030», "", none⟩, ⟨«s191.010», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T191.Refs0
