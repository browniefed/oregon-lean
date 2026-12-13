import States.OR.Code.T43.S0

namespace States.OR.Code.T43.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s43.170», "", none⟩, ⟨«s43.130», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T43.Refs0
