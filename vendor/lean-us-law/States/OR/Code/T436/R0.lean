import States.OR.Code.T135.S0
import States.OR.Code.T136.S0
import States.OR.Code.T138.S0
import States.OR.Code.T192.S0
import States.OR.Code.T435.S0
import States.OR.Code.T436.S0
import States.OR.Code.T677.S0
import States.OR.Code.T678.S0

namespace States.OR.Code.T436.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s436.200», "1", some 0⟩, ⟨T677.«s677.505», "", none⟩⟩,
  ⟨⟨«s436.200», "3", some 2⟩, ⟨T435.«s435.205», "", none⟩⟩,
  ⟨⟨«s436.200», "3", some 2⟩, ⟨«s436.200», "1", some 0⟩⟩,
  ⟨⟨«s436.200», "3", some 2⟩, ⟨«s436.200», "4/d", some 7⟩⟩,
  ⟨⟨«s436.200», "4/a", some 4⟩, ⟨T678.«s678.375», "", none⟩⟩,
  ⟨⟨«s436.205», "2/a", some 7⟩, ⟨«s436.225», "1", some 0⟩⟩,
  ⟨⟨«s436.225», "4", some 9⟩, ⟨T435.«s435.210», "", none⟩⟩,
  ⟨⟨«s436.255», "2/c", some 4⟩, ⟨T192.«s192.517», "1", some 0⟩⟩,
  ⟨⟨«s436.265», "3", some 2⟩, ⟨T135.«s135.055», "", none⟩⟩,
  ⟨⟨«s436.275», "1/a", some 1⟩, ⟨«s436.225», "1", some 0⟩⟩,
  ⟨⟨«s436.275», "2", some 6⟩, ⟨«s436.275», "1/a", some 1⟩⟩,
  ⟨⟨«s436.275», "2/b", some 8⟩, ⟨«s436.285», "", none⟩⟩,
  ⟨⟨«s436.275», "4", some 10⟩, ⟨T136.«s136.567», "", none⟩⟩,
  ⟨⟨«s436.275», "4", some 10⟩, ⟨T136.«s136.575», "4", some 9⟩⟩,
  ⟨⟨«s436.305», "1", some 0⟩, ⟨«s436.205», "1", some 0⟩⟩,
  ⟨⟨«s436.315», "", none⟩, ⟨T138.«s138.500», "", none⟩⟩,
  ⟨⟨«s436.335», "1", some 0⟩, ⟨T192.«s192.517», "1", some 0⟩⟩,
  ⟨⟨«s436.335», "2", some 1⟩, ⟨T192.«s192.517», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T436.Refs0
