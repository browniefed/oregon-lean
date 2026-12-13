import States.OR.Admin.T173.S0
import States.OR.Code.T178.S0
import States.OR.Code.T183.S0
import States.OR.Code.T192.S0
import States.OR.Code.T243.S0
import States.OR.Code.T36.S0
import States.OR.Code.T40.S0

namespace States.OR.Admin.T173.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s173-001-0000», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s173-001-0000», "2", some 1⟩, ⟨States.OR.Code.T183.«s183.335», "7", some 40⟩⟩,
  ⟨⟨«s173-001-0000», "3", some 2⟩, ⟨States.OR.Code.T183.«s183.335», "14", some 66⟩⟩,
  ⟨⟨«s173-001-0000», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s173-001-0005», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s173-001-0010», "", none⟩, ⟨States.OR.Code.T183.«s183.502», "3", some 2⟩⟩,
  ⟨⟨«s173-001-0015», "1", some 0⟩, ⟨States.OR.Code.T36.«s36.110», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "1", some 0⟩, ⟨States.OR.Code.T36.«s36.234», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "2", some 1⟩, ⟨States.OR.Code.T192.«s192.610», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "3", some 2⟩, ⟨States.OR.Code.T36.«s36.234», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "4", some 3⟩, ⟨States.OR.Code.T40.«s40.190», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "6/b", some 12⟩, ⟨«s173-001-0015», "9/c", some 24⟩⟩,
  ⟨⟨«s173-001-0015», "_1", some 15⟩, ⟨«s173-001-0015», "8", some 14⟩⟩,
  ⟨⟨«s173-001-0015», "_1/b", some 17⟩, ⟨«s173-001-0015», "8", some 14⟩⟩,
  ⟨⟨«s173-001-0015», "9/k/C", some 35⟩, ⟨States.OR.Code.T243.«s243.712», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "9/p", some 46⟩, ⟨States.OR.Code.T36.«s36.232», "4", some 6⟩⟩,
  ⟨⟨«s173-001-0015», "", none⟩, ⟨States.OR.Code.T36.«s36.224», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "", none⟩, ⟨States.OR.Code.T36.«s36.228», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "", none⟩, ⟨States.OR.Code.T36.«s36.230», "", none⟩⟩,
  ⟨⟨«s173-001-0015», "", none⟩, ⟨States.OR.Code.T36.«s36.232», "", none⟩⟩,
  ⟨⟨«s173-001-0020», "", none⟩, ⟨States.OR.Code.T36.«s36.224», "", none⟩⟩,
  ⟨⟨«s173-001-0020», "", none⟩, ⟨States.OR.Code.T36.«s36.228», "", none⟩⟩,
  ⟨⟨«s173-001-0020», "", none⟩, ⟨States.OR.Code.T36.«s36.230», "", none⟩⟩,
  ⟨⟨«s173-001-0020», "", none⟩, ⟨States.OR.Code.T36.«s36.232», "", none⟩⟩,
  ⟨⟨«s173-005-0000», "1", some 0⟩, ⟨States.OR.Code.T178.«s178.300», "", none⟩⟩,
  ⟨⟨«s173-008-0005», "4", some 3⟩, ⟨«s173-009-0015», "", none⟩⟩,
  ⟨⟨«s173-009-0010», "4", some 3⟩, ⟨«s173-009-0015», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T173.Refs0
