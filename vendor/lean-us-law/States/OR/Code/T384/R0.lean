import States.OR.Code.T384.S0
import States.OR.Code.T706.S0

namespace States.OR.Code.T384.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s384.110», "", none⟩, ⟨«s384.105», "", none⟩⟩,
  ⟨⟨«s384.115», "", none⟩, ⟨«s384.105», "", none⟩⟩,
  ⟨⟨«s384.120», "", none⟩, ⟨«s384.105», "", none⟩⟩,
  ⟨⟨«s384.125», "", none⟩, ⟨«s384.105», "", none⟩⟩,
  ⟨⟨«s384.135», "", none⟩, ⟨«s384.105», "", none⟩⟩,
  ⟨⟨«s384.140», "", none⟩, ⟨«s384.105», "", none⟩⟩,
  ⟨⟨«s384.140», "", none⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s384.145», "2", some 1⟩, ⟨«s384.105», "", none⟩⟩,
  ⟨⟨«s384.145», "2", some 1⟩, ⟨«s384.135», "", none⟩⟩,
  ⟨⟨«s384.150», "", none⟩, ⟨«s384.105», "", none⟩⟩,
  ⟨⟨«s384.310», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.315», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.320», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.325», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.335», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.335», "1", some 0⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.335», "2", some 1⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.340», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.345», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.350», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.355», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.360», "", none⟩, ⟨«s384.305», "", none⟩⟩,
  ⟨⟨«s384.410», "", none⟩, ⟨«s384.405», "", none⟩⟩,
  ⟨⟨«s384.415», "", none⟩, ⟨«s384.405», "", none⟩⟩,
  ⟨⟨«s384.425», "", none⟩, ⟨«s384.405», "", none⟩⟩,
  ⟨⟨«s384.430», "1", some 0⟩, ⟨«s384.405», "", none⟩⟩,
  ⟨⟨«s384.430», "2", some 1⟩, ⟨«s384.405», "", none⟩⟩,
  ⟨⟨«s384.435», "", none⟩, ⟨«s384.405», "", none⟩⟩,
  ⟨⟨«s384.440», "", none⟩, ⟨«s384.405», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T384.Refs0
