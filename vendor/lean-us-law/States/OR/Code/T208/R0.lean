import States.OR.Code.T208.S0

namespace States.OR.Code.T208.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s208.110», "5", some 4⟩, ⟨«s208.110», "4", some 3⟩⟩,
  ⟨⟨«s208.990», "", none⟩, ⟨«s208.020», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T208.Refs0
