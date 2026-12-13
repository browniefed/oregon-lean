import States.OR.Admin.T705.S0
import States.OR.Code.T183.S0
import States.OR.Code.T327.S0
import States.OR.Code.T329.S0
import States.OR.Code.T332.S0
import States.OR.Code.T339.S0
import States.OR.Code.T352.S0

namespace States.OR.Admin.T705.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s705-001-0000», "1/a", some 1⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s705-001-0000», "1/b", some 2⟩, ⟨States.OR.Code.T183.«s183.335», "8", some 48⟩⟩,
  ⟨⟨«s705-001-0000», "1/c", some 3⟩, ⟨States.OR.Code.T183.«s183.335», "15", some 67⟩⟩,
  ⟨⟨«s705-001-0000», "", none⟩, ⟨States.OR.Code.T183.«s183.335», "", none⟩⟩,
  ⟨⟨«s705-001-0000», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "4", some 6⟩⟩,
  ⟨⟨«s705-001-0005», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s705-010-0005», "3/a", some 3⟩, ⟨States.OR.Code.T332.«s332.002», "", none⟩⟩,
  ⟨⟨«s705-010-0005», "3/e", some 7⟩, ⟨States.OR.Code.T352.«s352.002», "", none⟩⟩,
  ⟨⟨«s705-010-0015», "1/a", some 1⟩, ⟨States.OR.Code.T329.«s329.015», "", none⟩⟩,
  ⟨⟨«s705-010-0015», "1/c", some 9⟩, ⟨«s705-010-0020», "", none⟩⟩,
  ⟨⟨«s705-010-0015», "2", some 10⟩, ⟨«s705-010-0015», "1", some 0⟩⟩,
  ⟨⟨«s705-010-0015», "3", some 11⟩, ⟨States.OR.Code.T327.«s327.506», "", none⟩⟩,
  ⟨⟨«s705-010-0025», "2/c", some 4⟩, ⟨«s705-010-0020», "", none⟩⟩,
  ⟨⟨«s705-010-0025», "2/d", some 5⟩, ⟨«s705-010-0040», "", none⟩⟩,
  ⟨⟨«s705-010-0025», "3/b", some 14⟩, ⟨«s705-010-0025», "3/a", some 8⟩⟩,
  ⟨⟨«s705-010-0025», "4/c", some 18⟩, ⟨States.OR.Code.T339.«s339.115», "", none⟩⟩,
  ⟨⟨«s705-010-0040», "1", some 0⟩, ⟨«s705-010-0015», "", none⟩⟩,
  ⟨⟨«s705-010-0040», "1", some 0⟩, ⟨«s705-010-0020», "", none⟩⟩,
  ⟨⟨«s705-010-0040», "1", some 0⟩, ⟨«s705-010-0040», "2", some 1⟩⟩,
  ⟨⟨«s705-010-0040», "1", some 0⟩, ⟨«s705-010-0040», "4", some 12⟩⟩,
  ⟨⟨«s705-010-0040», "3", some 9⟩, ⟨«s705-010-0040», "2", some 1⟩⟩,
  ⟨⟨«s705-010-0075», "3", some 2⟩, ⟨«s705-010-0075», "3/1", some 3⟩⟩,
  ⟨⟨«s705-010-0075», "3", some 2⟩, ⟨«s705-010-0075», "3/2", some 4⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T705.Refs0
