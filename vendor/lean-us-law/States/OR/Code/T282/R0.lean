import States.OR.Code.T282.S0
import States.OR.Code.T283.S0
import States.OR.Code.T291.S0

namespace States.OR.Code.T282.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s282.010», "", none⟩, ⟨«s282.010», "", none⟩⟩,
  ⟨⟨«s282.020», "2", some 3⟩, ⟨«s282.020», "1", some 0⟩⟩,
  ⟨⟨«s282.050», "1", some 0⟩, ⟨T291.«s291.002», "", none⟩⟩,
  ⟨⟨«s282.060», "", none⟩, ⟨«s282.020», "", none⟩⟩,
  ⟨⟨«s282.060», "", none⟩, ⟨«s282.050», "", none⟩⟩,
  ⟨⟨«s282.076», "", none⟩, ⟨«s282.020», "1", some 0⟩⟩,
  ⟨⟨«s282.080», "1", some 0⟩, ⟨«s282.110», "", none⟩⟩,
  ⟨⟨«s282.110», "1", some 0⟩, ⟨T283.«s283.076», "", none⟩⟩,
  ⟨⟨«s282.210», "1", some 0⟩, ⟨«s282.210», "2", some 1⟩⟩,
  ⟨⟨«s282.210», "2", some 1⟩, ⟨«s282.210», "1", some 0⟩⟩,
  ⟨⟨«s282.220», "", none⟩, ⟨«s282.210», "", none⟩⟩,
  ⟨⟨«s282.230», "1", some 0⟩, ⟨«s282.210», "", none⟩⟩,
  ⟨⟨«s282.990», "", none⟩, ⟨T291.«s291.990», "", none⟩⟩,
  ⟨⟨«s282.990», "", none⟩, ⟨«s282.020», "", none⟩⟩,
  ⟨⟨«s282.990», "", none⟩, ⟨«s282.050», "", none⟩⟩,
  ⟨⟨«s282.990», "", none⟩, ⟨«s282.040», "", none⟩⟩,
  ⟨⟨«s282.990», "", none⟩, ⟨«s282.060», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T282.Refs0
