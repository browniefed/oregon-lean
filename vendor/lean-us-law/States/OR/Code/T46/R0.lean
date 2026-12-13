import States.OR.Code.T18.S0
import States.OR.Code.T20.S0
import States.OR.Code.T21.S0
import States.OR.Code.T30.S0
import States.OR.Code.T46.S0
import States.OR.Code.T9.S0

namespace States.OR.Code.T46.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s46.405», "1", some 0⟩, ⟨«s46.405», "6", some 7⟩⟩,
  ⟨⟨«s46.405», "4/b", some 5⟩, ⟨T30.«s30.642», "", none⟩⟩,
  ⟨⟨«s46.405», "5", some 6⟩, ⟨T20.«s20.082», "", none⟩⟩,
  ⟨⟨«s46.415», "5", some 4⟩, ⟨T9.«s9.320», "", none⟩⟩,
  ⟨⟨«s46.425», "2/c", some 4⟩, ⟨«s46.425», "2/a", some 2⟩⟩,
  ⟨⟨«s46.425», "2/c", some 4⟩, ⟨«s46.425», "2/b", some 3⟩⟩,
  ⟨⟨«s46.425», "4", some 8⟩, ⟨«s46.425», "3", some 7⟩⟩,
  ⟨⟨«s46.455», "", none⟩, ⟨«s46.445», "", none⟩⟩,
  ⟨⟨«s46.455», "3", some 6⟩, ⟨T21.«s21.160», "", none⟩⟩,
  ⟨⟨«s46.461», "1", some 0⟩, ⟨«s46.445», "", none⟩⟩,
  ⟨⟨«s46.461», "3/a", some 3⟩, ⟨«s46.461», "2", some 1⟩⟩,
  ⟨⟨«s46.461», "3/b", some 4⟩, ⟨«s46.570», "", none⟩⟩,
  ⟨⟨«s46.461», "3/b", some 4⟩, ⟨T21.«s21.160», "", none⟩⟩,
  ⟨⟨«s46.465», "3/c", some 5⟩, ⟨«s46.570», "", none⟩⟩,
  ⟨⟨«s46.465», "3/c", some 5⟩, ⟨T21.«s21.160», "", none⟩⟩,
  ⟨⟨«s46.465», "4/b", some 8⟩, ⟨«s46.461», "", none⟩⟩,
  ⟨⟨«s46.475», "2", some 1⟩, ⟨«s46.465», "3/c", some 5⟩⟩,
  ⟨⟨«s46.475», "2", some 1⟩, ⟨T20.«s20.190», "", none⟩⟩,
  ⟨⟨«s46.475», "3", some 2⟩, ⟨«s46.465», "3/a", some 3⟩⟩,
  ⟨⟨«s46.485», "1", some 0⟩, ⟨T20.«s20.190», "1/c", some 5⟩⟩,
  ⟨⟨«s46.485», "1", some 0⟩, ⟨T20.«s20.190», "3", some 15⟩⟩,
  ⟨⟨«s46.485», "6", some 5⟩, ⟨T18.«s18.075», "", none⟩⟩,
  ⟨⟨«s46.485», "6", some 5⟩, ⟨«s46.488», "", none⟩⟩,
  ⟨⟨«s46.485», "6", some 5⟩, ⟨T18.«s18.005», "", none⟩⟩,
  ⟨⟨«s46.485», "6", some 5⟩, ⟨T18.«s18.042», "", none⟩⟩,
  ⟨⟨«s46.488», "1", some 0⟩, ⟨«s46.488», "3", some 2⟩⟩,
  ⟨⟨«s46.488», "2", some 1⟩, ⟨T18.«s18.152», "", none⟩⟩,
  ⟨⟨«s46.488», "3", some 2⟩, ⟨T18.«s18.180», "", none⟩⟩,
  ⟨⟨«s46.488», "3", some 2⟩, ⟨T21.«s21.235», "1/a", some 1⟩⟩,
  ⟨⟨«s46.488», "3", some 2⟩, ⟨T18.«s18.150», "", none⟩⟩,
  ⟨⟨«s46.488», "3", some 2⟩, ⟨T18.«s18.152», "", none⟩⟩,
  ⟨⟨«s46.560», "1", some 0⟩, ⟨«s46.560», "2", some 1⟩⟩,
  ⟨⟨«s46.560», "1", some 0⟩, ⟨«s46.560», "3", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T46.Refs0
