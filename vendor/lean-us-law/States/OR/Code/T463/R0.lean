import States.OR.Code.T181A.S0
import States.OR.Code.T244.S0
import States.OR.Code.T291.S0
import States.OR.Code.T292.S0
import States.OR.Code.T463.S0
import States.OR.Code.T677.S0

namespace States.OR.Code.T463.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s463.015», "9", some 13⟩, ⟨T677.«s677.505», "", none⟩⟩,
  ⟨⟨«s463.035», "4", some 12⟩, ⟨«s463.035», "3", some 4⟩⟩,
  ⟨⟨«s463.113», "3", some 6⟩, ⟨«s463.113», "2", some 1⟩⟩,
  ⟨⟨«s463.113», "6", some 9⟩, ⟨«s463.113», "2", some 1⟩⟩,
  ⟨⟨«s463.125», "8", some 12⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s463.145», "6", some 14⟩, ⟨T244.«s244.040», "", none⟩⟩,
  ⟨⟨«s463.145», "6", some 14⟩, ⟨«s463.145», "3", some 2⟩⟩,
  ⟨⟨«s463.145», "7", some 15⟩, ⟨«s463.145», "6", some 14⟩⟩,
  ⟨⟨«s463.149», "3", some 2⟩, ⟨«s463.125», "", none⟩⟩,
  ⟨⟨«s463.149», "6", some 10⟩, ⟨«s463.149», "5", some 4⟩⟩,
  ⟨⟨«s463.185», "3/c", some 5⟩, ⟨«s463.047», "", none⟩⟩,
  ⟨⟨«s463.185», "3/d", some 6⟩, ⟨«s463.047», "", none⟩⟩,
  ⟨⟨«s463.185», "4", some 10⟩, ⟨«s463.185», "3", some 2⟩⟩,
  ⟨⟨«s463.185», "8/a", some 15⟩, ⟨T181A.«s181A.020», "", none⟩⟩,
  ⟨⟨«s463.195», "1", some 0⟩, ⟨T291.«s291.201», "", none⟩⟩,
  ⟨⟨«s463.195», "2", some 1⟩, ⟨T291.«s291.232», "", none⟩⟩,
  ⟨⟨«s463.195», "2", some 1⟩, ⟨T291.«s291.990», "", none⟩⟩,
  ⟨⟨«s463.200», "", none⟩, ⟨T181A.«s181A.160», "", none⟩⟩,
  ⟨⟨«s463.220», "", none⟩, ⟨T181A.«s181A.020», "", none⟩⟩,
  ⟨⟨«s463.320», "2/c", some 4⟩, ⟨«s463.320», "2/b", some 3⟩⟩,
  ⟨⟨«s463.320», "2/c", some 4⟩, ⟨«s463.320», "1", some 0⟩⟩,
  ⟨⟨«s463.322», "", none⟩, ⟨«s463.015», "", none⟩⟩,
  ⟨⟨«s463.322», "", none⟩, ⟨«s463.035», "", none⟩⟩,
  ⟨⟨«s463.322», "", none⟩, ⟨«s463.113», "", none⟩⟩,
  ⟨⟨«s463.322», "", none⟩, ⟨«s463.320», "", none⟩⟩,
  ⟨⟨«s463.322», "", none⟩, ⟨«s463.322», "", none⟩⟩,
  ⟨⟨«s463.330», "", none⟩, ⟨«s463.320», "", none⟩⟩,
  ⟨⟨«s463.340», "1", some 0⟩, ⟨«s463.320», "", none⟩⟩,
  ⟨⟨«s463.340», "1", some 0⟩, ⟨«s463.185», "", none⟩⟩,
  ⟨⟨«s463.340», "1", some 0⟩, ⟨«s463.185», "8", some 14⟩⟩,
  ⟨⟨«s463.340», "2", some 1⟩, ⟨«s463.320», "", none⟩⟩,
  ⟨⟨«s463.340», "2", some 1⟩, ⟨«s463.330», "", none⟩⟩,
  ⟨⟨«s463.360», "", none⟩, ⟨T181A.«s181A.020», "", none⟩⟩,
  ⟨⟨«s463.370», "", none⟩, ⟨«s463.113», "", none⟩⟩,
  ⟨⟨«s463.370», "", none⟩, ⟨«s463.320», "", none⟩⟩,
  ⟨⟨«s463.370», "", none⟩, ⟨T181A.«s181A.020», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T463.Refs0
