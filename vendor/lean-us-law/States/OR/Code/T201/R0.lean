import States.OR.Code.T186.S0
import States.OR.Code.T196.S0
import States.OR.Code.T201.S0
import States.OR.Code.T308.S0

namespace States.OR.Code.T201.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s201.005», "", none⟩, ⟨T186.«s186.520», "", none⟩⟩,
  ⟨⟨«s201.020», "2", some 4⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s201.020», "2", some 4⟩, ⟨«s201.020», "1/a", some 1⟩⟩,
  ⟨⟨«s201.020», "2", some 4⟩, ⟨«s201.020», "1/c", some 3⟩⟩,
  ⟨⟨«s201.040», "2", some 1⟩, ⟨«s201.040», "1", some 0⟩⟩,
  ⟨⟨«s201.080», "", none⟩, ⟨«s201.060», "1", some 0⟩⟩,
  ⟨⟨«s201.080», "", none⟩, ⟨«s201.170», "", none⟩⟩,
  ⟨⟨«s201.120», "", none⟩, ⟨«s201.010», "1", some 0⟩⟩,
  ⟨⟨«s201.200», "2", some 4⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s201.200», "2", some 4⟩, ⟨«s201.200», "1", some 0⟩⟩,
  ⟨⟨«s201.220», "2", some 3⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s201.220», "2", some 3⟩, ⟨«s201.220», "1/b", some 2⟩⟩,
  ⟨⟨«s201.240», "2", some 3⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s201.240», "2", some 3⟩, ⟨«s201.240», "1/b", some 2⟩⟩,
  ⟨⟨«s201.260», "1", some 0⟩, ⟨«s201.140», "", none⟩⟩,
  ⟨⟨«s201.270», "2", some 1⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s201.270», "2", some 1⟩, ⟨«s201.270», "1", some 0⟩⟩,
  ⟨⟨«s201.300», "1", some 0⟩, ⟨«s201.250», "", none⟩⟩,
  ⟨⟨«s201.300», "1", some 0⟩, ⟨«s201.120», "", none⟩⟩,
  ⟨⟨«s201.300», "1", some 0⟩, ⟨«s201.300», "2", some 1⟩⟩,
  ⟨⟨«s201.320», "2", some 1⟩, ⟨«s201.320», "1", some 0⟩⟩,
  ⟨⟨«s201.370», "2", some 1⟩, ⟨T196.«s196.405», "", none⟩⟩,
  ⟨⟨«s201.370», "2", some 1⟩, ⟨«s201.370», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T201.Refs0
