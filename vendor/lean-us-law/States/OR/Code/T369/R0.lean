import States.OR.Code.T369.S0
import States.OR.Code.T373.S0

namespace States.OR.Code.T369.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s369.025», "", none⟩, ⟨«s369.020», "", none⟩⟩,
  ⟨⟨«s369.025», "", none⟩, ⟨T373.«s373.270», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T369.Refs0
