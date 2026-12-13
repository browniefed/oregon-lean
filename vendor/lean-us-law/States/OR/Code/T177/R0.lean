import States.OR.Code.T174.S0
import States.OR.Code.T177.S0
import States.OR.Code.T181A.S0
import States.OR.Code.T192.S0
import States.OR.Code.T194.S0
import States.OR.Code.T240.S0
import States.OR.Code.T279A.S0
import States.OR.Code.T7.S0

namespace States.OR.Code.T177.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s177.050», "3", some 2⟩, ⟨«s177.050», "4", some 3⟩⟩,
  ⟨⟨«s177.050», "4", some 3⟩, ⟨T240.«s240.165», "", none⟩⟩,
  ⟨⟨«s177.050», "4", some 3⟩, ⟨T240.«s240.167», "", none⟩⟩,
  ⟨⟨«s177.050», "4", some 3⟩, ⟨T240.«s240.240», "3", some 2⟩⟩,
  ⟨⟨«s177.050», "4", some 3⟩, ⟨T240.«s240.321», "", none⟩⟩,
  ⟨⟨«s177.065», "1", some 0⟩, ⟨T7.«s7.130», "", none⟩⟩,
  ⟨⟨«s177.065», "1", some 0⟩, ⟨T194.«s194.255», "1/b", some 2⟩⟩,
  ⟨⟨«s177.075», "", none⟩, ⟨T181A.«s181A.195», "", none⟩⟩,
  ⟨⟨«s177.120», "4", some 3⟩, ⟨T279A.«s279A.290», "", none⟩⟩,
  ⟨⟨«s177.150», "", none⟩, ⟨T279A.«s279A.290», "", none⟩⟩,
  ⟨⟨«s177.170», "2", some 1⟩, ⟨«s177.170», "1", some 0⟩⟩,
  ⟨⟨«s177.170», "3", some 2⟩, ⟨«s177.170», "1", some 0⟩⟩,
  ⟨⟨«s177.180», "2", some 1⟩, ⟨«s177.170», "", none⟩⟩,
  ⟨⟨«s177.180», "2", some 1⟩, ⟨«s177.180», "3", some 2⟩⟩,
  ⟨⟨«s177.180», "2", some 1⟩, ⟨«s177.180», "5", some 6⟩⟩,
  ⟨⟨«s177.180», "3", some 2⟩, ⟨«s177.170», "", none⟩⟩,
  ⟨⟨«s177.180», "3", some 2⟩, ⟨«s177.180», "2", some 1⟩⟩,
  ⟨⟨«s177.180», "4", some 5⟩, ⟨«s177.170», "", none⟩⟩,
  ⟨⟨«s177.180», "4", some 5⟩, ⟨«s177.180», "3", some 2⟩⟩,
  ⟨⟨«s177.180», "4", some 5⟩, ⟨«s177.180», "5", some 6⟩⟩,
  ⟨⟨«s177.180», "4", some 5⟩, ⟨«s177.180», "6", some 7⟩⟩,
  ⟨⟨«s177.180», "5", some 6⟩, ⟨«s177.170», "", none⟩⟩,
  ⟨⟨«s177.180», "5", some 6⟩, ⟨T174.«s174.109», "", none⟩⟩,
  ⟨⟨«s177.180», "5", some 6⟩, ⟨«s177.180», "2", some 1⟩⟩,
  ⟨⟨«s177.180», "5", some 6⟩, ⟨«s177.180», "4", some 5⟩⟩,
  ⟨⟨«s177.180», "6", some 7⟩, ⟨«s177.180», "2", some 1⟩⟩,
  ⟨⟨«s177.180», "6/b", some 9⟩, ⟨«s177.170», "", none⟩⟩,
  ⟨⟨«s177.180», "7", some 11⟩, ⟨T192.«s192.311», "", none⟩⟩,
  ⟨⟨«s177.180», "7", some 11⟩, ⟨«s177.170», "", none⟩⟩,
  ⟨⟨«s177.180», "8", some 12⟩, ⟨«s177.170», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T177.Refs0
