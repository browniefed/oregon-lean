import States.OR.Code.T308.S0
import States.OR.Code.T35.S0
import States.OR.Code.T376.S0
import States.OR.Code.T520.S0
import States.OR.Code.T757.S0
import States.OR.Code.T758.S0
import States.OR.Code.T772.S0
import States.OR.Code.T824.S0

namespace States.OR.Code.T772.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s772.015», "", none⟩, ⟨«s772.010», "", none⟩⟩,
  ⟨⟨«s772.020», "1", some 0⟩, ⟨«s772.010», "", none⟩⟩,
  ⟨⟨«s772.020», "1", some 0⟩, ⟨«s772.015», "", none⟩⟩,
  ⟨⟨«s772.025», "1", some 0⟩, ⟨«s772.020», "", none⟩⟩,
  ⟨⟨«s772.025», "1", some 0⟩, ⟨T824.«s824.228», "", none⟩⟩,
  ⟨⟨«s772.045», "", none⟩, ⟨«s772.010», "", none⟩⟩,
  ⟨⟨«s772.045», "", none⟩, ⟨«s772.055», "", none⟩⟩,
  ⟨⟨«s772.050», "", none⟩, ⟨«s772.010», "", none⟩⟩,
  ⟨⟨«s772.055», "", none⟩, ⟨«s772.010», "", none⟩⟩,
  ⟨⟨«s772.055», "", none⟩, ⟨«s772.030», "", none⟩⟩,
  ⟨⟨«s772.065», "1", some 0⟩, ⟨«s772.010», "", none⟩⟩,
  ⟨⟨«s772.065», "3", some 2⟩, ⟨«s772.065», "", none⟩⟩,
  ⟨⟨«s772.065», "3", some 2⟩, ⟨«s772.070», "", none⟩⟩,
  ⟨⟨«s772.070», "1", some 0⟩, ⟨«s772.065», "", none⟩⟩,
  ⟨⟨«s772.105», "2", some 1⟩, ⟨«s772.105», "1", some 0⟩⟩,
  ⟨⟨«s772.205», "", none⟩, ⟨«s772.210», "", none⟩⟩,
  ⟨⟨«s772.205», "", none⟩, ⟨«s772.215», "", none⟩⟩,
  ⟨⟨«s772.205», "1", some 0⟩, ⟨T308.«s308.805», "", none⟩⟩,
  ⟨⟨«s772.205», "2", some 1⟩, ⟨T757.«s757.005», "", none⟩⟩,
  ⟨⟨«s772.205», "4", some 3⟩, ⟨T758.«s758.015», "", none⟩⟩,
  ⟨⟨«s772.210», "1/a", some 1⟩, ⟨T35.«s35.220», "", none⟩⟩,
  ⟨⟨«s772.210», "2", some 3⟩, ⟨«s772.210», "1", some 0⟩⟩,
  ⟨⟨«s772.210», "3", some 4⟩, ⟨«s772.210», "1", some 0⟩⟩,
  ⟨⟨«s772.215», "", none⟩, ⟨«s772.210», "", none⟩⟩,
  ⟨⟨«s772.305», "4", some 3⟩, ⟨«s772.305», "1", some 0⟩⟩,
  ⟨⟨«s772.410», "2", some 1⟩, ⟨T35.«s35.220», "", none⟩⟩,
  ⟨⟨«s772.415», "1", some 0⟩, ⟨«s772.410», "", none⟩⟩,
  ⟨⟨«s772.420», "1", some 0⟩, ⟨T376.«s376.505», "", none⟩⟩,
  ⟨⟨«s772.505», "", none⟩, ⟨«s772.505», "", none⟩⟩,
  ⟨⟨«s772.510», "1", some 0⟩, ⟨T35.«s35.220», "", none⟩⟩,
  ⟨⟨«s772.515», "3", some 2⟩, ⟨«s772.510», "", none⟩⟩,
  ⟨⟨«s772.515», "4", some 3⟩, ⟨«s772.510», "", none⟩⟩,
  ⟨⟨«s772.515», "4", some 3⟩, ⟨«s772.515», "3", some 2⟩⟩,
  ⟨⟨«s772.520», "1", some 0⟩, ⟨«s772.510», "", none⟩⟩,
  ⟨⟨«s772.610», "", none⟩, ⟨«s772.610», "", none⟩⟩,
  ⟨⟨«s772.610», "2", some 1⟩, ⟨«s772.505», "1", some 0⟩⟩,
  ⟨⟨«s772.615», "", none⟩, ⟨T520.«s520.340», "", none⟩⟩,
  ⟨⟨«s772.615», "", none⟩, ⟨T520.«s520.350», "", none⟩⟩,
  ⟨⟨«s772.620», "3", some 2⟩, ⟨«s772.615», "", none⟩⟩,
  ⟨⟨«s772.620», "4", some 3⟩, ⟨«s772.615», "", none⟩⟩,
  ⟨⟨«s772.620», "4", some 3⟩, ⟨«s772.620», "3", some 2⟩⟩,
  ⟨⟨«s772.625», "1", some 0⟩, ⟨«s772.615», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T772.Refs0
