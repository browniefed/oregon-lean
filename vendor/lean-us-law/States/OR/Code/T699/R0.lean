import States.OR.Code.T164.S0
import States.OR.Code.T699.S0
import States.OR.Code.T87.S0

namespace States.OR.Code.T699.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s699.005», "", none⟩, ⟨«s699.005», "", none⟩⟩,
  ⟨⟨«s699.010», "", none⟩, ⟨T164.«s164.125», "", none⟩⟩,
  ⟨⟨«s699.010», "", none⟩, ⟨«s699.005», "", none⟩⟩,
  ⟨⟨«s699.010», "", none⟩, ⟨«s699.060», "", none⟩⟩,
  ⟨⟨«s699.030», "1", some 0⟩, ⟨«s699.010», "", none⟩⟩,
  ⟨⟨«s699.030», "1", some 0⟩, ⟨«s699.020», "", none⟩⟩,
  ⟨⟨«s699.040», "", none⟩, ⟨«s699.005», "", none⟩⟩,
  ⟨⟨«s699.050», "2", some 1⟩, ⟨«s699.050», "1", some 0⟩⟩,
  ⟨⟨«s699.055», "", none⟩, ⟨T164.«s164.243», "", none⟩⟩,
  ⟨⟨«s699.055», "", none⟩, ⟨T87.«s87.156», "", none⟩⟩,
  ⟨⟨«s699.060», "", none⟩, ⟨T87.«s87.156», "", none⟩⟩,
  ⟨⟨«s699.060», "", none⟩, ⟨T164.«s164.125», "", none⟩⟩,
  ⟨⟨«s699.060», "", none⟩, ⟨T164.«s164.245», "", none⟩⟩,
  ⟨⟨«s699.060», "", none⟩, ⟨«s699.005», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T699.Refs0
