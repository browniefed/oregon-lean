import States.OR.Code.T587.S0

namespace States.OR.Code.T587.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s587.040», "", none⟩, ⟨«s587.030», "", none⟩⟩,
  ⟨⟨«s587.100», "1/c", some 3⟩, ⟨«s587.990», "2", some 1⟩⟩,
  ⟨⟨«s587.990», "1", some 0⟩, ⟨«s587.090», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T587.Refs0
