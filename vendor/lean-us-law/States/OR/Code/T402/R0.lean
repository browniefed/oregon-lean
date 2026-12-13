import States.OR.Code.T174.S0
import States.OR.Code.T30.S0
import States.OR.Code.T401.S0
import States.OR.Code.T402.S0

namespace States.OR.Code.T402.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s402.100», "", none⟩, ⟨«s402.105», "", none⟩⟩,
  ⟨⟨«s402.205», "", none⟩, ⟨«s402.200», "", none⟩⟩,
  ⟨⟨«s402.205», "2", some 1⟩, ⟨T174.«s174.116», "", none⟩⟩,
  ⟨⟨«s402.205», "7", some 6⟩, ⟨T174.«s174.111», "", none⟩⟩,
  ⟨⟨«s402.205», "8", some 7⟩, ⟨T401.«s401.305», "", none⟩⟩,
  ⟨⟨«s402.220», "4", some 5⟩, ⟨«s402.220», "2", some 1⟩⟩,
  ⟨⟨«s402.230», "1", some 0⟩, ⟨«s402.210», "", none⟩⟩,
  ⟨⟨«s402.230», "2", some 1⟩, ⟨«s402.230», "1", some 0⟩⟩,
  ⟨⟨«s402.240», "3", some 2⟩, ⟨T30.«s30.285», "", none⟩⟩,
  ⟨⟨«s402.240», "3", some 2⟩, ⟨T30.«s30.287», "", none⟩⟩,
  ⟨⟨«s402.255», "1", some 0⟩, ⟨«s402.250», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T402.Refs0
