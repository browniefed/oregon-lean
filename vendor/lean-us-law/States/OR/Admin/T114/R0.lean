import States.OR.Admin.T114.S0
import States.OR.Code.T183.S0
import States.OR.Code.T441.S0
import States.OR.Code.T442.S0
import States.OR.Code.T443.S0

namespace States.OR.Admin.T114.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s114-001-0000», "", none⟩, ⟨States.OR.Code.T183.«s183.335», "5", some 31⟩⟩,
  ⟨⟨«s114-001-0000», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s114-001-0005», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s114-002-0010», "9", some 11⟩, ⟨States.OR.Code.T442.«s442.015», "", none⟩⟩,
  ⟨⟨«s114-002-0010», "9", some 11⟩, ⟨States.OR.Code.T443.«s443.400», "", none⟩⟩,
  ⟨⟨«s114-004-0000», "1", some 0⟩, ⟨«s114-004-0010», "", none⟩⟩,
  ⟨⟨«s114-004-0000», "2", some 1⟩, ⟨«s114-004-0020», "1", some 0⟩⟩,
  ⟨⟨«s114-004-0000», "3", some 2⟩, ⟨«s114-004-0020», "1", some 0⟩⟩,
  ⟨⟨«s114-004-0050», "8", some 10⟩, ⟨States.OR.Code.T441.«s441.630», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T114.Refs0
