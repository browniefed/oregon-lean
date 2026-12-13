import States.OR.Code.T161.S0
import States.OR.Code.T426.S0
import States.OR.Code.T427.S0
import States.OR.Code.T428.S0

namespace States.OR.Code.T428.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s428.210», "", none⟩, ⟨«s428.210», "", none⟩⟩,
  ⟨⟨«s428.210», "3", some 2⟩, ⟨T427.«s427.005», "", none⟩⟩,
  ⟨⟨«s428.210», "7", some 6⟩, ⟨T427.«s427.235», "", none⟩⟩,
  ⟨⟨«s428.210», "7", some 6⟩, ⟨T161.«s161.341», "", none⟩⟩,
  ⟨⟨«s428.210», "7", some 6⟩, ⟨T161.«s161.370», "", none⟩⟩,
  ⟨⟨«s428.210», "9", some 8⟩, ⟨T426.«s426.010», "", none⟩⟩,
  ⟨⟨«s428.220», "2/b", some 5⟩, ⟨«s428.210», "8", some 7⟩⟩,
  ⟨⟨«s428.220», "3/b", some 8⟩, ⟨«s428.210», "8", some 7⟩⟩,
  ⟨⟨«s428.230», "1", some 0⟩, ⟨«s428.205», "", none⟩⟩,
  ⟨⟨«s428.230», "1", some 0⟩, ⟨«s428.220», "", none⟩⟩,
  ⟨⟨«s428.230», "1", some 0⟩, ⟨«s428.330», "", none⟩⟩,
  ⟨⟨«s428.230», "3", some 2⟩, ⟨«s428.220», "2", some 3⟩⟩,
  ⟨⟨«s428.230», "3", some 2⟩, ⟨«s428.230», "2", some 1⟩⟩,
  ⟨⟨«s428.230», "5", some 4⟩, ⟨«s428.220», "3", some 6⟩⟩,
  ⟨⟨«s428.230», "5", some 4⟩, ⟨«s428.230», "4", some 3⟩⟩,
  ⟨⟨«s428.240», "1", some 0⟩, ⟨T427.«s427.235», "", none⟩⟩,
  ⟨⟨«s428.240», "3/a", some 3⟩, ⟨«s428.210», "8", some 7⟩⟩,
  ⟨⟨«s428.250», "1", some 0⟩, ⟨«s428.270», "", none⟩⟩,
  ⟨⟨«s428.250», "1", some 0⟩, ⟨«s428.230», "", none⟩⟩,
  ⟨⟨«s428.250», "1", some 0⟩, ⟨«s428.240», "", none⟩⟩,
  ⟨⟨«s428.260», "1", some 0⟩, ⟨«s428.210», "", none⟩⟩,
  ⟨⟨«s428.270», "3", some 2⟩, ⟨«s428.270», "2", some 1⟩⟩,
  ⟨⟨«s428.320», "1", some 0⟩, ⟨«s428.310», "", none⟩⟩,
  ⟨⟨«s428.320», "2", some 1⟩, ⟨«s428.310», "", none⟩⟩,
  ⟨⟨«s428.330», "2", some 1⟩, ⟨«s428.330», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T428.Refs0
