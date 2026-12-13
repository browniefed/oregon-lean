import States.OR.Admin.T124.S0
import States.OR.Code.T174.S0
import States.OR.Code.T284.S0
import States.OR.Code.T285A.S0
import States.OR.Code.T285B.S0
import States.OR.Code.T348.S0

namespace States.OR.Admin.T124.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s124-001-0010», "", none⟩, ⟨States.OR.Code.T284.«s284.771», "", none⟩⟩,
  ⟨⟨«s124-001-0010», "", none⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩,
  ⟨⟨«s124-001-0020», "", none⟩, ⟨States.OR.Code.T284.«s284.771», "", none⟩⟩,
  ⟨⟨«s124-001-0020», "", none⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩,
  ⟨⟨«s124-005-0010», "5", some 9⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩,
  ⟨⟨«s124-005-0010», "6", some 10⟩, ⟨States.OR.Code.T174.«s174.116», "", none⟩⟩,
  ⟨⟨«s124-005-0010», "9", some 13⟩, ⟨States.OR.Code.T285A.«s285A.010», "", none⟩⟩,
  ⟨⟨«s124-005-0010», "", none⟩, ⟨States.OR.Code.T284.«s284.771», "", none⟩⟩,
  ⟨⟨«s124-005-0010», "", none⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩,
  ⟨⟨«s124-010-0010», "2", some 1⟩, ⟨States.OR.Code.T348.«s348.582», "", none⟩⟩,
  ⟨⟨«s124-010-0010», "", none⟩, ⟨States.OR.Code.T284.«s284.771», "", none⟩⟩,
  ⟨⟨«s124-010-0010», "", none⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩,
  ⟨⟨«s124-010-0020», "5", some 4⟩, ⟨States.OR.Code.T285B.«s285B.635», "", none⟩⟩,
  ⟨⟨«s124-010-0020», "7", some 6⟩, ⟨States.OR.Code.T285B.«s285B.165», "", none⟩⟩,
  ⟨⟨«s124-010-0020», "", none⟩, ⟨States.OR.Code.T284.«s284.771», "", none⟩⟩,
  ⟨⟨«s124-010-0020», "", none⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩,
  ⟨⟨«s124-010-0030», "", none⟩, ⟨States.OR.Code.T284.«s284.771», "", none⟩⟩,
  ⟨⟨«s124-010-0030», "", none⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩,
  ⟨⟨«s124-010-0040», "", none⟩, ⟨States.OR.Code.T284.«s284.771», "", none⟩⟩,
  ⟨⟨«s124-010-0040», "", none⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩,
  ⟨⟨«s124-010-0050», "", none⟩, ⟨States.OR.Code.T284.«s284.771», "", none⟩⟩,
  ⟨⟨«s124-010-0050», "", none⟩, ⟨States.OR.Code.T284.«s284.801», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T124.Refs0
