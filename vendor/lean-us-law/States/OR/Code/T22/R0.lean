import States.OR.Code.T105.S0
import States.OR.Code.T125.S0
import States.OR.Code.T22.S0
import States.OR.Code.T706.S0

namespace States.OR.Code.T22.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s22.020», "1", some 0⟩, ⟨«s22.020», "", none⟩⟩,
  ⟨⟨«s22.020», "1", some 0⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s22.020», "2", some 1⟩, ⟨T105.«s105.395», "", none⟩⟩,
  ⟨⟨«s22.020», "2", some 1⟩, ⟨T125.«s125.715», "", none⟩⟩,
  ⟨⟨«s22.020», "2", some 1⟩, ⟨«s22.020», "1", some 0⟩⟩,
  ⟨⟨«s22.030», "1", some 0⟩, ⟨«s22.020», "", none⟩⟩,
  ⟨⟨«s22.030», "1", some 0⟩, ⟨«s22.030», "2", some 1⟩⟩,
  ⟨⟨«s22.050», "", none⟩, ⟨«s22.020», "", none⟩⟩,
  ⟨⟨«s22.060», "", none⟩, ⟨«s22.030», "", none⟩⟩,
  ⟨⟨«s22.070», "", none⟩, ⟨«s22.020», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T22.Refs0
