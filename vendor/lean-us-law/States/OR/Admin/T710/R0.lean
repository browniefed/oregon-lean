import States.OR.Admin.T710.S0
import States.OR.Code.T182.S0
import States.OR.Code.T183.S0
import States.OR.Code.T250.S0

namespace States.OR.Admin.T710.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s710-001-0000», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s710-001-0000», "2", some 1⟩, ⟨States.OR.Code.T183.«s183.335», "8", some 48⟩⟩,
  ⟨⟨«s710-001-0000», "3", some 2⟩, ⟨States.OR.Code.T183.«s183.335», "15", some 67⟩⟩,
  ⟨⟨«s710-001-0000», "", none⟩, ⟨States.OR.Code.T250.«s250.137», "3/b", some 10⟩⟩,
  ⟨⟨«s710-001-0000», "", none⟩, ⟨States.OR.Code.T182.«s182.462», "1", some 0⟩⟩,
  ⟨⟨«s710-001-0005», "", none⟩, ⟨States.OR.Code.T250.«s250.137», "3/b", some 10⟩⟩,
  ⟨⟨«s710-001-0005», "", none⟩, ⟨States.OR.Code.T182.«s182.462», "1", some 0⟩⟩,
  ⟨⟨«s710-005-0005», "", none⟩, ⟨States.OR.Code.T182.«s182.462», "1", some 0⟩⟩,
  ⟨⟨«s710-005-0005», "", none⟩, ⟨States.OR.Code.T250.«s250.137», "3/b", some 10⟩⟩,
  ⟨⟨«s710-010-0000», "", none⟩, ⟨States.OR.Code.T250.«s250.139», "5/a", some 19⟩⟩,
  ⟨⟨«s710-015-0000», "", none⟩, ⟨States.OR.Code.T250.«s250.139», "6/e", some 28⟩⟩,
  ⟨⟨«s710-015-0000», "", none⟩, ⟨States.OR.Code.T250.«s250.137», "3/a", some 9⟩⟩,
  ⟨⟨«s710-015-0000», "", none⟩, ⟨States.OR.Code.T250.«s250.139», "6/d", some 27⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T710.Refs0
