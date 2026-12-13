import States.OR.Code.T608.S0

namespace States.OR.Code.T608.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s608.015», "3", some 2⟩, ⟨«s608.310», "", none⟩⟩,
  ⟨⟨«s608.015», "3", some 2⟩, ⟨«s608.015», "2", some 1⟩⟩,
  ⟨⟨«s608.320», "1", some 0⟩, ⟨«s608.310», "", none⟩⟩,
  ⟨⟨«s608.320», "2", some 1⟩, ⟨«s608.310», "", none⟩⟩,
  ⟨⟨«s608.320», "3", some 2⟩, ⟨«s608.310», "", none⟩⟩,
  ⟨⟨«s608.350», "", none⟩, ⟨«s608.340», "", none⟩⟩,
  ⟨⟨«s608.360», "", none⟩, ⟨«s608.340», "", none⟩⟩,
  ⟨⟨«s608.370», "", none⟩, ⟨«s608.340», "", none⟩⟩,
  ⟨⟨«s608.380», "", none⟩, ⟨«s608.340», "", none⟩⟩,
  ⟨⟨«s608.390», "", none⟩, ⟨«s608.380», "", none⟩⟩,
  ⟨⟨«s608.400», "", none⟩, ⟨«s608.380», "", none⟩⟩,
  ⟨⟨«s608.990», "1", some 0⟩, ⟨«s608.330», "", none⟩⟩,
  ⟨⟨«s608.990», "2", some 1⟩, ⟨«s608.380», "", none⟩⟩,
  ⟨⟨«s608.990», "3", some 2⟩, ⟨«s608.510», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T608.Refs0
