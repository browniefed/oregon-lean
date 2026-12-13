import States.OR.Code.T192.S0
import States.OR.Code.T279A.S0
import States.OR.Code.T357.S0
import States.OR.Code.T7.S0
import States.OR.Code.T8.S0

namespace States.OR.Code.T7.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s7.010», "4", some 3⟩, ⟨T8.«s8.125», "", none⟩⟩,
  ⟨⟨«s7.010», "4", some 3⟩, ⟨T192.«s192.105», "", none⟩⟩,
  ⟨⟨«s7.010», "4", some 3⟩, ⟨T357.«s357.825», "", none⟩⟩,
  ⟨⟨«s7.010», "4", some 3⟩, ⟨T357.«s357.835», "1", some 0⟩⟩,
  ⟨⟨«s7.015», "", none⟩, ⟨«s7.010», "", none⟩⟩,
  ⟨⟨«s7.095», "1", some 0⟩, ⟨T192.«s192.311», "", none⟩⟩,
  ⟨⟨«s7.120», "1", some 0⟩, ⟨T8.«s8.125», "", none⟩⟩,
  ⟨⟨«s7.124», "1", some 0⟩, ⟨T8.«s8.125», "11", some 14⟩⟩,
  ⟨⟨«s7.124», "2", some 1⟩, ⟨«s7.124», "1", some 0⟩⟩,
  ⟨⟨«s7.124», "4", some 5⟩, ⟨«s7.124», "1", some 0⟩⟩,
  ⟨⟨«s7.124», "5", some 6⟩, ⟨T8.«s8.125», "11", some 14⟩⟩,
  ⟨⟨«s7.150», "", none⟩, ⟨«s7.140», "", none⟩⟩,
  ⟨⟨«s7.240», "1", some 0⟩, ⟨«s7.020», "", none⟩⟩,
  ⟨⟨«s7.250», "2", some 1⟩, ⟨T279A.«s279A.010», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T7.Refs0
