import States.OR.Code.T178.S0
import States.OR.Code.T411.S0
import States.OR.Code.T412.S0
import States.OR.Code.T414.S0
import States.OR.Code.T416.S0
import States.OR.Code.T444.S0
import States.OR.Code.T743.S1
import States.OR.Code.T87.S0

namespace States.OR.Code.T416.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s416.310», "1", some 0⟩, ⟨T411.«s411.708», "", none⟩⟩,
  ⟨⟨«s416.310», "1", some 0⟩, ⟨T412.«s412.006», "", none⟩⟩,
  ⟨⟨«s416.310», "1", some 0⟩, ⟨T444.«s444.120», "", none⟩⟩,
  ⟨⟨«s416.310», "1", some 0⟩, ⟨T444.«s444.220», "", none⟩⟩,
  ⟨⟨«s416.320», "", none⟩, ⟨«s416.310», "", none⟩⟩,
  ⟨⟨«s416.350», "2", some 1⟩, ⟨T178.«s178.380», "", none⟩⟩,
  ⟨⟨«s416.350», "2", some 1⟩, ⟨T411.«s411.620», "2", some 1⟩⟩,
  ⟨⟨«s416.350», "5", some 4⟩, ⟨T743.«s743.652», "", none⟩⟩,
  ⟨⟨«s416.351», "1", some 0⟩, ⟨«s416.351», "2", some 1⟩⟩,
  ⟨⟨«s416.351», "2", some 1⟩, ⟨«s416.351», "1", some 0⟩⟩,
  ⟨⟨«s416.510», "", none⟩, ⟨«s416.510», "", none⟩⟩,
  ⟨⟨«s416.510», "2", some 1⟩, ⟨T414.«s414.025», "", none⟩⟩,
  ⟨⟨«s416.510», "4", some 3⟩, ⟨T414.«s414.591», "", none⟩⟩,
  ⟨⟨«s416.510», "8", some 7⟩, ⟨T414.«s414.572», "", none⟩⟩,
  ⟨⟨«s416.510», "10", some 9⟩, ⟨T414.«s414.025», "", none⟩⟩,
  ⟨⟨«s416.530», "2", some 1⟩, ⟨«s416.530», "1", some 0⟩⟩,
  ⟨⟨«s416.540», "1", some 0⟩, ⟨«s416.590», "", none⟩⟩,
  ⟨⟨«s416.540», "1", some 0⟩, ⟨«s416.540», "2", some 1⟩⟩,
  ⟨⟨«s416.540», "3", some 2⟩, ⟨«s416.540», "1", some 0⟩⟩,
  ⟨⟨«s416.540», "5", some 6⟩, ⟨«s416.510», "", none⟩⟩,
  ⟨⟨«s416.550», "1", some 0⟩, ⟨«s416.530», "", none⟩⟩,
  ⟨⟨«s416.550», "1/a", some 1⟩, ⟨«s416.560», "", none⟩⟩,
  ⟨⟨«s416.550», "2", some 3⟩, ⟨T87.«s87.575», "", none⟩⟩,
  ⟨⟨«s416.560», "", none⟩, ⟨«s416.550», "1", some 0⟩⟩,
  ⟨⟨«s416.560», "", none⟩, ⟨«s416.510», "", none⟩⟩,
  ⟨⟨«s416.580», "1", some 0⟩, ⟨«s416.550», "2", some 3⟩⟩,
  ⟨⟨«s416.580», "1", some 0⟩, ⟨«s416.540», "", none⟩⟩,
  ⟨⟨«s416.580», "3", some 2⟩, ⟨«s416.540», "2", some 1⟩⟩,
  ⟨⟨«s416.580», "3", some 2⟩, ⟨«s416.590», "", none⟩⟩,
  ⟨⟨«s416.590», "1", some 0⟩, ⟨«s416.510», "", none⟩⟩,
  ⟨⟨«s416.610», "", none⟩, ⟨«s416.530», "", none⟩⟩,
  ⟨⟨«s416.810», "", none⟩, ⟨T411.«s411.060», "", none⟩⟩,
  ⟨⟨«s416.810», "", none⟩, ⟨T411.«s411.710», "", none⟩⟩,
  ⟨⟨«s416.820», "", none⟩, ⟨T411.«s411.060», "", none⟩⟩,
  ⟨⟨«s416.820», "", none⟩, ⟨T411.«s411.710», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T416.Refs0
