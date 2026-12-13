import States.OR.Code.T106.S0
import States.OR.Code.T204.S0
import States.OR.Code.T205.S0
import States.OR.Code.T249.S0
import States.OR.Code.T308.S0
import States.OR.Code.T706.S0

namespace States.OR.Code.T204.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s204.005», "1", some 0⟩, ⟨T249.«s249.088», "", none⟩⟩,
  ⟨⟨«s204.010», "1", some 0⟩, ⟨«s204.005», "", none⟩⟩,
  ⟨⟨«s204.010», "1", some 0⟩, ⟨«s204.010», "2", some 1⟩⟩,
  ⟨⟨«s204.010», "2", some 1⟩, ⟨«s204.005», "1/f", some 6⟩⟩,
  ⟨⟨«s204.016», "1", some 0⟩, ⟨«s204.005», "", none⟩⟩,
  ⟨⟨«s204.016», "2", some 1⟩, ⟨«s204.005», "", none⟩⟩,
  ⟨⟨«s204.016», "2", some 1⟩, ⟨«s204.016», "1", some 0⟩⟩,
  ⟨⟨«s204.016», "4/a", some 4⟩, ⟨T308.«s308.015», "", none⟩⟩,
  ⟨⟨«s204.016», "5", some 6⟩, ⟨«s204.016», "4", some 3⟩⟩,
  ⟨⟨«s204.020», "1", some 0⟩, ⟨«s204.005», "", none⟩⟩,
  ⟨⟨«s204.020», "2", some 1⟩, ⟨«s204.005», "", none⟩⟩,
  ⟨⟨«s204.020», "2", some 1⟩, ⟨«s204.020», "3", some 2⟩⟩,
  ⟨⟨«s204.020», "3", some 2⟩, ⟨«s204.005», "", none⟩⟩,
  ⟨⟨«s204.020», "3", some 2⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s204.112», "2", some 1⟩, ⟨«s204.005», "", none⟩⟩,
  ⟨⟨«s204.112», "4", some 3⟩, ⟨«s204.112», "1", some 0⟩⟩,
  ⟨⟨«s204.116», "2/a", some 2⟩, ⟨«s204.116», "1", some 0⟩⟩,
  ⟨⟨«s204.116», "2/c", some 4⟩, ⟨T106.«s106.120», "", none⟩⟩,
  ⟨⟨«s204.116», "2/c", some 4⟩, ⟨T205.«s205.320», "1/f", some 9⟩⟩,
  ⟨⟨«s204.121», "", none⟩, ⟨«s204.112», "", none⟩⟩,
  ⟨⟨«s204.121», "", none⟩, ⟨«s204.116», "", none⟩⟩,
  ⟨⟨«s204.121», "", none⟩, ⟨«s204.126», "", none⟩⟩,
  ⟨⟨«s204.121», "", none⟩, ⟨«s204.601», "", none⟩⟩,
  ⟨⟨«s204.635», "3", some 2⟩, ⟨«s204.635», "4", some 3⟩⟩,
  ⟨⟨«s204.635», "4", some 3⟩, ⟨«s204.635», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T204.Refs0
