import States.OR.Admin.T619.S0
import States.OR.Code.T183.S0
import States.OR.Code.T192.S0
import States.OR.Code.T291.S0

namespace States.OR.Admin.T619.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s619-001-0010», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s619-001-0010», "2", some 1⟩, ⟨States.OR.Code.T183.«s183.335», "8", some 48⟩⟩,
  ⟨⟨«s619-001-0010», "4", some 3⟩, ⟨States.OR.Code.T183.«s183.335», "15", some 67⟩⟩,
  ⟨⟨«s619-001-0050», "2", some 1⟩, ⟨States.OR.Code.T291.«s291.206», "1", some 0⟩⟩,
  ⟨⟨«s619-001-0060», "2", some 3⟩, ⟨States.OR.Code.T192.«s192.610», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T619.Refs0
