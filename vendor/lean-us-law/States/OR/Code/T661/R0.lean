import States.OR.Code.T647.S0
import States.OR.Code.T661.S0
import States.OR.Code.T663.S0

namespace States.OR.Code.T661.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s661.045», "2", some 1⟩, ⟨T663.«s663.127», "", none⟩⟩,
  ⟨⟨«s661.230», "1", some 0⟩, ⟨«s661.210», "", none⟩⟩,
  ⟨⟨«s661.230», "1", some 0⟩, ⟨T647.«s647.015», "", none⟩⟩,
  ⟨⟨«s661.230», "1", some 0⟩, ⟨T647.«s647.029», "", none⟩⟩,
  ⟨⟨«s661.230», "1", some 0⟩, ⟨T647.«s647.035», "", none⟩⟩,
  ⟨⟨«s661.230», "1", some 0⟩, ⟨T647.«s647.017», "", none⟩⟩,
  ⟨⟨«s661.230», "1", some 0⟩, ⟨T647.«s647.045», "", none⟩⟩,
  ⟨⟨«s661.230», "2/a", some 2⟩, ⟨T647.«s647.055», "", none⟩⟩,
  ⟨⟨«s661.230», "2/b", some 3⟩, ⟨T647.«s647.055», "", none⟩⟩,
  ⟨⟨«s661.230», "2/c", some 4⟩, ⟨T647.«s647.075», "", none⟩⟩,
  ⟨⟨«s661.230», "3", some 5⟩, ⟨T647.«s647.009», "", none⟩⟩,
  ⟨⟨«s661.230», "4", some 6⟩, ⟨T647.«s647.045», "", none⟩⟩,
  ⟨⟨«s661.230», "5", some 7⟩, ⟨T647.«s647.077», "", none⟩⟩,
  ⟨⟨«s661.250», "1", some 0⟩, ⟨«s661.210», "", none⟩⟩,
  ⟨⟨«s661.250», "2", some 3⟩, ⟨«s661.250», "1", some 0⟩⟩,
  ⟨⟨«s661.260», "1", some 0⟩, ⟨«s661.230», "", none⟩⟩,
  ⟨⟨«s661.260», "1", some 0⟩, ⟨«s661.250», "", none⟩⟩,
  ⟨⟨«s661.260», "1", some 0⟩, ⟨«s661.270», "", none⟩⟩,
  ⟨⟨«s661.260», "2", some 1⟩, ⟨«s661.260», "1", some 0⟩⟩,
  ⟨⟨«s661.270», "", none⟩, ⟨«s661.210», "", none⟩⟩,
  ⟨⟨«s661.280», "", none⟩, ⟨«s661.250», "", none⟩⟩,
  ⟨⟨«s661.280», "", none⟩, ⟨«s661.260», "", none⟩⟩,
  ⟨⟨«s661.990», "1", some 0⟩, ⟨«s661.040», "", none⟩⟩,
  ⟨⟨«s661.990», "2", some 1⟩, ⟨«s661.210», "", none⟩⟩,
  ⟨⟨«s661.990», "2", some 1⟩, ⟨«s661.220», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T661.Refs0
