import States.OR.Code.T162.S0
import States.OR.Code.T198.S0
import States.OR.Code.T255.S0
import States.OR.Code.T287A.S0
import States.OR.Code.T311.S0
import States.OR.Code.T354.S0

namespace States.OR.Code.T354.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s354.410», "", none⟩, ⟨«s354.410», "", none⟩⟩,
  ⟨⟨«s354.420», "1", some 0⟩, ⟨«s354.410», "", none⟩⟩,
  ⟨⟨«s354.430», "5", some 4⟩, ⟨«s354.410», "", none⟩⟩,
  ⟨⟨«s354.430», "8", some 7⟩, ⟨«s354.430», "7", some 6⟩⟩,
  ⟨⟨«s354.605», "", none⟩, ⟨«s354.605», "", none⟩⟩,
  ⟨⟨«s354.605», "2", some 1⟩, ⟨«s354.605», "", none⟩⟩,
  ⟨⟨«s354.615», "", none⟩, ⟨«s354.690», "5", some 7⟩⟩,
  ⟨⟨«s354.615», "", none⟩, ⟨«s354.605», "", none⟩⟩,
  ⟨⟨«s354.625», "1", some 0⟩, ⟨«s354.605», "", none⟩⟩,
  ⟨⟨«s354.625», "2", some 1⟩, ⟨«s354.605», "", none⟩⟩,
  ⟨⟨«s354.625», "2", some 1⟩, ⟨T198.«s198.720», "", none⟩⟩,
  ⟨⟨«s354.625», "3", some 2⟩, ⟨T198.«s198.705», "", none⟩⟩,
  ⟨⟨«s354.625», "3", some 2⟩, ⟨«s354.625», "2", some 1⟩⟩,
  ⟨⟨«s354.625», "4", some 3⟩, ⟨T198.«s198.705», "", none⟩⟩,
  ⟨⟨«s354.625», "5", some 4⟩, ⟨«s354.625», "4", some 3⟩⟩,
  ⟨⟨«s354.635», "1", some 0⟩, ⟨T198.«s198.750», "", none⟩⟩,
  ⟨⟨«s354.635», "2", some 3⟩, ⟨T198.«s198.705», "", none⟩⟩,
  ⟨⟨«s354.645», "", none⟩, ⟨T198.«s198.705», "", none⟩⟩,
  ⟨⟨«s354.650», "2", some 3⟩, ⟨T255.«s255.135», "", none⟩⟩,
  ⟨⟨«s354.655», "1", some 0⟩, ⟨«s354.690», "", none⟩⟩,
  ⟨⟨«s354.655», "3", some 2⟩, ⟨«s354.655», "1", some 0⟩⟩,
  ⟨⟨«s354.655», "5", some 4⟩, ⟨T198.«s198.320», "", none⟩⟩,
  ⟨⟨«s354.675», "5", some 4⟩, ⟨«s354.605», "", none⟩⟩,
  ⟨⟨«s354.685», "1", some 0⟩, ⟨«s354.690», "", none⟩⟩,
  ⟨⟨«s354.685», "2", some 1⟩, ⟨T287A.«s287A.150», "", none⟩⟩,
  ⟨⟨«s354.690», "6", some 10⟩, ⟨«s354.690», "4", some 3⟩⟩,
  ⟨⟨«s354.690», "7", some 11⟩, ⟨T311.«s311.370», "", none⟩⟩,
  ⟨⟨«s354.690», "7", some 11⟩, ⟨T311.«s311.115», "", none⟩⟩,
  ⟨⟨«s354.690», "7", some 11⟩, ⟨T311.«s311.390», "", none⟩⟩,
  ⟨⟨«s354.705», "1", some 0⟩, ⟨«s354.635», "", none⟩⟩,
  ⟨⟨«s354.705», "2", some 1⟩, ⟨«s354.685», "", none⟩⟩,
  ⟨⟨«s354.715», "", none⟩, ⟨T198.«s198.920», "", none⟩⟩,
  ⟨⟨«s354.990», "", none⟩, ⟨«s354.690», "", none⟩⟩,
  ⟨⟨«s354.990», "", none⟩, ⟨T162.«s162.085», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T354.Refs0
