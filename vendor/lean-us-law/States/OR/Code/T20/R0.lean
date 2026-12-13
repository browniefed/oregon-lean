import States.OR.Code.T163.S0
import States.OR.Code.T18.S0
import States.OR.Code.T19.S0
import States.OR.Code.T20.S0
import States.OR.Code.T21.S0
import States.OR.Code.T30.S0
import States.OR.Code.T36.S0
import States.OR.Code.T46.S0
import States.OR.Const.TXI.S0

namespace States.OR.Code.T20.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s20.075», "1/g", some 7⟩, ⟨«s20.190», "", none⟩⟩,
  ⟨⟨«s20.075», "2", some 9⟩, ⟨«s20.075», "1", some 0⟩⟩,
  ⟨⟨«s20.077», "2/d", some 5⟩, ⟨T18.«s18.038», "", none⟩⟩,
  ⟨⟨«s20.077», "2/d", some 5⟩, ⟨T18.«s18.042», "", none⟩⟩,
  ⟨⟨«s20.077», "3", some 6⟩, ⟨«s20.077», "2", some 1⟩⟩,
  ⟨⟨«s20.080», "1", some 0⟩, ⟨T46.«s46.465», "", none⟩⟩,
  ⟨⟨«s20.080», "1", some 0⟩, ⟨T46.«s46.461», "", none⟩⟩,
  ⟨⟨«s20.080», "4", some 5⟩, ⟨«s20.080», "3", some 2⟩⟩,
  ⟨⟨«s20.080», "5", some 6⟩, ⟨«s20.080», "3", some 2⟩⟩,
  ⟨⟨«s20.080», "5", some 6⟩, ⟨«s20.080», "4", some 5⟩⟩,
  ⟨⟨«s20.082», "3", some 7⟩, ⟨T46.«s46.465», "", none⟩⟩,
  ⟨⟨«s20.082», "3", some 7⟩, ⟨T46.«s46.461», "", none⟩⟩,
  ⟨⟨«s20.082», "4", some 8⟩, ⟨T46.«s46.465», "", none⟩⟩,
  ⟨⟨«s20.082», "4", some 8⟩, ⟨T46.«s46.461», "", none⟩⟩,
  ⟨⟨«s20.082», "5/c", some 12⟩, ⟨«s20.098», "", none⟩⟩,
  ⟨⟨«s20.082», "5/d", some 13⟩, ⟨T30.«s30.701», "", none⟩⟩,
  ⟨⟨«s20.085», "", none⟩, ⟨States.OR.Const.TXI.«s4», "", none⟩⟩,
  ⟨⟨«s20.096», "2", some 1⟩, ⟨«s20.096», "1", some 0⟩⟩,
  ⟨⟨«s20.096», "3", some 2⟩, ⟨«s20.097», "", none⟩⟩,
  ⟨⟨«s20.098», "2", some 1⟩, ⟨«s20.098», "1", some 0⟩⟩,
  ⟨⟨«s20.115», "1/a", some 1⟩, ⟨T21.«s21.300», "", none⟩⟩,
  ⟨⟨«s20.115», "1/b", some 2⟩, ⟨T21.«s21.300», "", none⟩⟩,
  ⟨⟨«s20.115», "1/b", some 2⟩, ⟨«s20.115», "2", some 3⟩⟩,
  ⟨⟨«s20.115», "2", some 3⟩, ⟨«s20.115», "1", some 0⟩⟩,
  ⟨⟨«s20.115», "3", some 8⟩, ⟨«s20.115», "1", some 0⟩⟩,
  ⟨⟨«s20.115», "3", some 8⟩, ⟨«s20.115», "2", some 3⟩⟩,
  ⟨⟨«s20.190», "1", some 0⟩, ⟨«s20.190», "2", some 8⟩⟩,
  ⟨⟨«s20.190», "2", some 8⟩, ⟨«s20.190», "1", some 0⟩⟩,
  ⟨⟨«s20.190», "3", some 15⟩, ⟨«s20.190», "2", some 8⟩⟩,
  ⟨⟨«s20.190», "5", some 25⟩, ⟨«s20.190», "2", some 8⟩⟩,
  ⟨⟨«s20.190», "6/b", some 31⟩, ⟨T30.«s30.866», "", none⟩⟩,
  ⟨⟨«s20.190», "6/b", some 31⟩, ⟨T163.«s163.730», "", none⟩⟩,
  ⟨⟨«s20.190», "7", some 32⟩, ⟨T36.«s36.400», "", none⟩⟩,
  ⟨⟨«s20.220», "1", some 0⟩, ⟨T19.«s19.005», "", none⟩⟩,
  ⟨⟨«s20.220», "2", some 1⟩, ⟨T19.«s19.205», "", none⟩⟩,
  ⟨⟨«s20.220», "3", some 2⟩, ⟨T19.«s19.205», "", none⟩⟩,
  ⟨⟨«s20.310», "2", some 1⟩, ⟨«s20.190», "", none⟩⟩,
  ⟨⟨«s20.320», "", none⟩, ⟨«s20.190», "1", some 0⟩⟩,
  ⟨⟨«s20.340», "2", some 4⟩, ⟨«s20.340», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T20.Refs0
