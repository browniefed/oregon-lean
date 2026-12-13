import States.OR.Code.T501.S0

namespace States.OR.Code.T501.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s501.005», "2", some 1⟩, ⟨«s501.005», "1", some 0⟩⟩,
  ⟨⟨«s501.035», "2", some 1⟩, ⟨«s501.035», "1", some 0⟩⟩,
  ⟨⟨«s501.505», "2", some 5⟩, ⟨«s501.505», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T501.Refs0
