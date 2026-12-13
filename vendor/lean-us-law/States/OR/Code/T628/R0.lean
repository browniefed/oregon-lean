import States.OR.Code.T183.S0
import States.OR.Code.T561.S0
import States.OR.Code.T628.S0

namespace States.OR.Code.T628.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s628.210», "", none⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.210», "3", some 2⟩, ⟨«s628.210», "4", some 3⟩⟩,
  ⟨⟨«s628.210», "3", some 2⟩, ⟨«s628.210», "5", some 4⟩⟩,
  ⟨⟨«s628.230», "", none⟩, ⟨«s628.220», "", none⟩⟩,
  ⟨⟨«s628.240», "2", some 1⟩, ⟨«s628.240», "1", some 0⟩⟩,
  ⟨⟨«s628.240», "3", some 2⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.250», "", none⟩, ⟨«s628.220», "", none⟩⟩,
  ⟨⟨«s628.250», "1", some 0⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.260», "", none⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.270», "2", some 1⟩, ⟨«s628.270», "1", some 0⟩⟩,
  ⟨⟨«s628.280», "", none⟩, ⟨«s628.220», "", none⟩⟩,
  ⟨⟨«s628.280», "", none⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.290», "4", some 3⟩, ⟨«s628.290», "3", some 2⟩⟩,
  ⟨⟨«s628.300», "2", some 3⟩, ⟨«s628.300», "1", some 0⟩⟩,
  ⟨⟨«s628.350», "", none⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.370», "", none⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.990», "", none⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.995», "1", some 0⟩, ⟨T561.«s561.190», "", none⟩⟩,
  ⟨⟨«s628.995», "1", some 0⟩, ⟨«s628.990», "", none⟩⟩,
  ⟨⟨«s628.995», "1", some 0⟩, ⟨«s628.210», "", none⟩⟩,
  ⟨⟨«s628.995», "3", some 2⟩, ⟨T183.«s183.745», "", none⟩⟩,
  ⟨⟨«s628.995», "3", some 2⟩, ⟨«s628.995», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T628.Refs0
