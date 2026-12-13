import States.OR.Code.T113.S0
import States.OR.Code.T117.S0
import States.OR.Code.T176.S0

namespace States.OR.Code.T117.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s117.005», "", none⟩, ⟨T113.«s113.035», "", none⟩⟩,
  ⟨⟨«s117.005», "3/c", some 5⟩, ⟨T176.«s176.740», "", none⟩⟩,
  ⟨⟨«s117.015», "1", some 0⟩, ⟨«s117.005», "", none⟩⟩,
  ⟨⟨«s117.045», "1", some 0⟩, ⟨«s117.015», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T117.Refs0
