import States.OR.Code.T706.S0
import States.OR.Code.T99.S0

namespace States.OR.Code.T99.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s99.010», "", none⟩, ⟨«s99.050», "", none⟩⟩,
  ⟨⟨«s99.020», "", none⟩, ⟨«s99.010», "", none⟩⟩,
  ⟨⟨«s99.030», "", none⟩, ⟨«s99.010», "", none⟩⟩,
  ⟨⟨«s99.040», "", none⟩, ⟨«s99.010», "", none⟩⟩,
  ⟨⟨«s99.050», "", none⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s99.060», "", none⟩, ⟨«s99.050», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T99.Refs0
