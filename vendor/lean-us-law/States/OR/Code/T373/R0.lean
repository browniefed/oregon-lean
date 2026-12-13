import States.OR.Code.T105.S0
import States.OR.Code.T366.S0
import States.OR.Code.T373.S0
import States.OR.Code.T374.S0

namespace States.OR.Code.T373.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s373.015», "1", some 0⟩, ⟨T374.«s374.329», "", none⟩⟩,
  ⟨⟨«s373.015», "2", some 1⟩, ⟨«s373.015», "1", some 0⟩⟩,
  ⟨⟨«s373.020», "1", some 0⟩, ⟨T105.«s105.760», "", none⟩⟩,
  ⟨⟨«s373.020», "1", some 0⟩, ⟨«s373.010», "", none⟩⟩,
  ⟨⟨«s373.020», "1", some 0⟩, ⟨«s373.015», "", none⟩⟩,
  ⟨⟨«s373.020», "1", some 0⟩, ⟨«s373.030», "", none⟩⟩,
  ⟨⟨«s373.020», "4", some 3⟩, ⟨T105.«s105.760», "", none⟩⟩,
  ⟨⟨«s373.020», "4", some 3⟩, ⟨«s373.010», "", none⟩⟩,
  ⟨⟨«s373.020», "4", some 3⟩, ⟨«s373.015», "", none⟩⟩,
  ⟨⟨«s373.020», "4", some 3⟩, ⟨«s373.030», "", none⟩⟩,
  ⟨⟨«s373.050», "1", some 0⟩, ⟨«s373.010», "", none⟩⟩,
  ⟨⟨«s373.060», "1", some 0⟩, ⟨«s373.050», "", none⟩⟩,
  ⟨⟨«s373.210», "", none⟩, ⟨«s373.220», "", none⟩⟩,
  ⟨⟨«s373.210», "", none⟩, ⟨«s373.230», "", none⟩⟩,
  ⟨⟨«s373.220», "", none⟩, ⟨«s373.210», "", none⟩⟩,
  ⟨⟨«s373.230», "", none⟩, ⟨«s373.220», "", none⟩⟩,
  ⟨⟨«s373.250», "", none⟩, ⟨«s373.240», "", none⟩⟩,
  ⟨⟨«s373.250», "3", some 2⟩, ⟨«s373.260», "", none⟩⟩,
  ⟨⟨«s373.270», "7", some 14⟩, ⟨«s373.270», "5", some 8⟩⟩,
  ⟨⟨«s373.270», "7", some 14⟩, ⟨«s373.270», "6", some 11⟩⟩,
  ⟨⟨«s373.280», "", none⟩, ⟨«s373.270», "", none⟩⟩,
  ⟨⟨«s373.330», "1/a", some 1⟩, ⟨T366.«s366.739», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T373.Refs0
