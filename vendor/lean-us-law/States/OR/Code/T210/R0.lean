import States.OR.Code.T208.S0
import States.OR.Code.T210.S0
import States.OR.Code.T706.S0

namespace States.OR.Code.T210.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s210.120», "", none⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s210.140», "", none⟩, ⟨«s210.120», "", none⟩⟩,
  ⟨⟨«s210.140», "", none⟩, ⟨«s210.130», "", none⟩⟩,
  ⟨⟨«s210.150», "", none⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s210.170», "1", some 0⟩, ⟨T208.«s208.020», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T210.Refs0
