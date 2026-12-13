import States.OR.Code.T10.S0
import States.OR.Code.T192.S0
import States.OR.Code.T54.S0
import States.OR.Code.T802.S0

namespace States.OR.Code.T54.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s54.050», "", none⟩, ⟨T10.«s10.030», "", none⟩⟩,
  ⟨⟨«s54.060», "2", some 1⟩, ⟨T802.«s802.260», "2", some 1⟩⟩,
  ⟨⟨«s54.060», "2", some 1⟩, ⟨T10.«s10.010», "", none⟩⟩,
  ⟨⟨«s54.060», "3", some 2⟩, ⟨T192.«s192.820», "", none⟩⟩,
  ⟨⟨«s54.070», "1", some 0⟩, ⟨«s54.050», "", none⟩⟩,
  ⟨⟨«s54.110», "", none⟩, ⟨«s54.020», "", none⟩⟩,
  ⟨⟨«s54.130», "", none⟩, ⟨«s54.120», "", none⟩⟩,
  ⟨⟨«s54.150», "", none⟩, ⟨«s54.020», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T54.Refs0
