import States.OR.Code.T272.S0
import States.OR.Code.T291.S0
import States.OR.Code.T376.S0

namespace States.OR.Code.T272.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s272.015», "", none⟩, ⟨«s272.020», "", none⟩⟩,
  ⟨⟨«s272.015», "", none⟩, ⟨«s272.030», "", none⟩⟩,
  ⟨⟨«s272.015», "", none⟩, ⟨«s272.033», "", none⟩⟩,
  ⟨⟨«s272.015», "", none⟩, ⟨«s272.036», "", none⟩⟩,
  ⟨⟨«s272.020», "", none⟩, ⟨«s272.015», "", none⟩⟩,
  ⟨⟨«s272.030», "", none⟩, ⟨«s272.015», "", none⟩⟩,
  ⟨⟨«s272.033», "", none⟩, ⟨«s272.015», "", none⟩⟩,
  ⟨⟨«s272.036», "", none⟩, ⟨«s272.015», "", none⟩⟩,
  ⟨⟨«s272.040», "1", some 0⟩, ⟨«s272.050», "", none⟩⟩,
  ⟨⟨«s272.040», "2/c", some 4⟩, ⟨T376.«s376.505», "", none⟩⟩,
  ⟨⟨«s272.050», "", none⟩, ⟨«s272.040», "", none⟩⟩,
  ⟨⟨«s272.085», "1", some 0⟩, ⟨T291.«s291.238», "", none⟩⟩,
  ⟨⟨«s272.085», "2", some 1⟩, ⟨«s272.085», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T272.Refs0
