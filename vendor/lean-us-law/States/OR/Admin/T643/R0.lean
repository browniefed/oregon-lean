import States.OR.Admin.T643.S0
import States.OR.Code.T183.S0
import States.OR.Code.T576.S0

namespace States.OR.Admin.T643.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s643-001-0000», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s643-001-0000», "2", some 1⟩, ⟨States.OR.Code.T183.«s183.335», "7", some 40⟩⟩,
  ⟨⟨«s643-001-0000», "3", some 2⟩, ⟨States.OR.Code.T183.«s183.335», "14", some 66⟩⟩,
  ⟨⟨«s643-001-0000», "", none⟩, ⟨States.OR.Code.T183.«s183.335», "1", some 0⟩⟩,
  ⟨⟨«s643-001-0000», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "4", some 6⟩⟩,
  ⟨⟨«s643-010-0010», "", none⟩, ⟨States.OR.Code.T183.«s183.325», "", none⟩⟩,
  ⟨⟨«s643-010-0010», "", none⟩, ⟨States.OR.Code.T576.«s576.325», "", none⟩⟩,
  ⟨⟨«s643-010-0015», "1", some 0⟩, ⟨«s643-010-0010», "", none⟩⟩,
  ⟨⟨«s643-010-0015», "", none⟩, ⟨States.OR.Code.T576.«s576.355», "", none⟩⟩,
  ⟨⟨«s643-010-0020», "", none⟩, ⟨States.OR.Code.T576.«s576.325», "1", some 0⟩⟩,
  ⟨⟨«s643-010-0020», "", none⟩, ⟨«s643-010-0025», "", none⟩⟩,
  ⟨⟨«s643-010-0030», "1", some 0⟩, ⟨States.OR.Code.T576.«s576.991», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T643.Refs0
