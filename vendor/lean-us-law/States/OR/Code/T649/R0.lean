import States.OR.Code.T647.S0
import States.OR.Code.T649.S0

namespace States.OR.Code.T649.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s649.010», "", none⟩, ⟨«s649.010», "", none⟩⟩,
  ⟨⟨«s649.020», "1", some 0⟩, ⟨T647.«s647.015», "", none⟩⟩,
  ⟨⟨«s649.020», "1", some 0⟩, ⟨T647.«s647.029», "", none⟩⟩,
  ⟨⟨«s649.020», "1", some 0⟩, ⟨T647.«s647.035», "", none⟩⟩,
  ⟨⟨«s649.020», "1", some 0⟩, ⟨T647.«s647.017», "", none⟩⟩,
  ⟨⟨«s649.020», "1", some 0⟩, ⟨T647.«s647.045», "", none⟩⟩,
  ⟨⟨«s649.020», "2/a", some 2⟩, ⟨T647.«s647.055», "", none⟩⟩,
  ⟨⟨«s649.020», "2/b", some 3⟩, ⟨T647.«s647.055», "", none⟩⟩,
  ⟨⟨«s649.020», "2/c", some 4⟩, ⟨T647.«s647.075», "", none⟩⟩,
  ⟨⟨«s649.020», "3", some 5⟩, ⟨T647.«s647.009», "", none⟩⟩,
  ⟨⟨«s649.020», "4", some 6⟩, ⟨T647.«s647.045», "", none⟩⟩,
  ⟨⟨«s649.020», "5", some 7⟩, ⟨T647.«s647.077», "", none⟩⟩,
  ⟨⟨«s649.030», "", none⟩, ⟨«s649.020», "", none⟩⟩,
  ⟨⟨«s649.050», "", none⟩, ⟨«s649.020», "", none⟩⟩,
  ⟨⟨«s649.080», "", none⟩, ⟨«s649.020», "", none⟩⟩,
  ⟨⟨«s649.990», "1", some 0⟩, ⟨«s649.030», "", none⟩⟩,
  ⟨⟨«s649.990», "2", some 1⟩, ⟨«s649.080», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T649.Refs0
