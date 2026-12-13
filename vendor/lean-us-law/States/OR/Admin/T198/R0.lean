import States.OR.Admin.T198.S0
import States.OR.Code.T1.S0
import States.OR.Code.T183.S0
import States.OR.Code.T240.S0
import States.OR.Code.T292.S0

namespace States.OR.Admin.T198.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s198-001-0000», "", none⟩, ⟨States.OR.Code.T292.«s292.951», "1", some 0⟩⟩,
  ⟨⟨«s198-001-0000», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s198-001-0000», "2", some 1⟩, ⟨States.OR.Code.T183.«s183.335», "7", some 40⟩⟩,
  ⟨⟨«s198-001-0000», "", none⟩, ⟨States.OR.Code.T292.«s292.956», "", none⟩⟩,
  ⟨⟨«s198-001-0005», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s198-001-0005», "", none⟩, ⟨States.OR.Code.T292.«s292.956», "", none⟩⟩,
  ⟨⟨«s198-001-0010», "1", some 0⟩, ⟨States.OR.Code.T1.«s1.002», "", none⟩⟩,
  ⟨⟨«s198-001-0010», "1", some 0⟩, ⟨States.OR.Code.T292.«s292.956», "", none⟩⟩,
  ⟨⟨«s198-001-0010», "", none⟩, ⟨States.OR.Code.T240.«s240.190», "", none⟩⟩,
  ⟨⟨«s198-001-0010», "", none⟩, ⟨States.OR.Code.T292.«s292.956», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T198.Refs0
