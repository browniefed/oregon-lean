import States.OR.Code.T537.S0
import States.OR.Code.T538.S0
import States.OR.Code.T541.S0
import States.OR.Code.T757.S0

namespace States.OR.Code.T538.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s538.120», "", none⟩, ⟨«s538.130», "", none⟩⟩,
  ⟨⟨«s538.125», "", none⟩, ⟨T537.«s537.250», "", none⟩⟩,
  ⟨⟨«s538.130», "", none⟩, ⟨«s538.120», "", none⟩⟩,
  ⟨⟨«s538.160», "", none⟩, ⟨«s538.150», "", none⟩⟩,
  ⟨⟨«s538.170», "1", some 0⟩, ⟨«s538.170», "2", some 3⟩⟩,
  ⟨⟨«s538.180», "", none⟩, ⟨«s538.170», "", none⟩⟩,
  ⟨⟨«s538.200», "", none⟩, ⟨«s538.210», "", none⟩⟩,
  ⟨⟨«s538.210», "", none⟩, ⟨«s538.200», "", none⟩⟩,
  ⟨⟨«s538.220», "2", some 3⟩, ⟨«s538.220», "1", some 0⟩⟩,
  ⟨⟨«s538.230», "", none⟩, ⟨«s538.220», "", none⟩⟩,
  ⟨⟨«s538.260», "", none⟩, ⟨«s538.251», "", none⟩⟩,
  ⟨⟨«s538.290», "", none⟩, ⟨«s538.280», "", none⟩⟩,
  ⟨⟨«s538.410», "", none⟩, ⟨T537.«s537.010», "", none⟩⟩,
  ⟨⟨«s538.420», "1", some 0⟩, ⟨T537.«s537.010», "", none⟩⟩,
  ⟨⟨«s538.420», "2", some 1⟩, ⟨T541.«s541.010», "", none⟩⟩,
  ⟨⟨«s538.430», "2", some 1⟩, ⟨«s538.430», "1", some 0⟩⟩,
  ⟨⟨«s538.430», "3", some 4⟩, ⟨T757.«s757.005», "", none⟩⟩,
  ⟨⟨«s538.430», "3", some 4⟩, ⟨«s538.430», "2", some 1⟩⟩,
  ⟨⟨«s538.430», "4", some 5⟩, ⟨«s538.430», "1", some 0⟩⟩,
  ⟨⟨«s538.430», "4", some 5⟩, ⟨«s538.430», "2", some 1⟩⟩,
  ⟨⟨«s538.450», "6", some 13⟩, ⟨«s538.450», "5", some 4⟩⟩,
  ⟨⟨«s538.450», "7", some 14⟩, ⟨«s538.450», "5", some 4⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T538.Refs0
