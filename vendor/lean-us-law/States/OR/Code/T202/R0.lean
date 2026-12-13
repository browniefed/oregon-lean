import States.OR.Code.T199.S0
import States.OR.Code.T202.S0
import States.OR.Code.T203.S0
import States.OR.Code.T204.S0
import States.OR.Code.T249.S0
import States.OR.Code.T250.S0
import States.OR.Code.T308.S0

namespace States.OR.Code.T202.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s202.030», "1", some 0⟩, ⟨T203.«s203.085», "", none⟩⟩,
  ⟨⟨«s202.030», "2", some 4⟩, ⟨«s202.050», "", none⟩⟩,
  ⟨⟨«s202.030», "2", some 4⟩, ⟨«s202.060», "", none⟩⟩,
  ⟨⟨«s202.030», "3", some 5⟩, ⟨T250.«s250.185», "", none⟩⟩,
  ⟨⟨«s202.040», "1", some 0⟩, ⟨«s202.020», "", none⟩⟩,
  ⟨⟨«s202.040», "3", some 2⟩, ⟨«s202.040», "1", some 0⟩⟩,
  ⟨⟨«s202.040», "4", some 3⟩, ⟨«s202.030», "", none⟩⟩,
  ⟨⟨«s202.040», "4", some 3⟩, ⟨«s202.060», "", none⟩⟩,
  ⟨⟨«s202.050», "", none⟩, ⟨«s202.030», "", none⟩⟩,
  ⟨⟨«s202.060», "3", some 2⟩, ⟨«s202.060», "1", some 0⟩⟩,
  ⟨⟨«s202.060», "3", some 2⟩, ⟨«s202.060», "2", some 1⟩⟩,
  ⟨⟨«s202.070», "2", some 1⟩, ⟨«s202.050», "", none⟩⟩,
  ⟨⟨«s202.070», "3", some 2⟩, ⟨«s202.060», "", none⟩⟩,
  ⟨⟨«s202.080», "2", some 1⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s202.100», "1", some 0⟩, ⟨T199.«s199.790», "", none⟩⟩,
  ⟨⟨«s202.100», "1", some 0⟩, ⟨«s202.060», "", none⟩⟩,
  ⟨⟨«s202.100», "1", some 0⟩, ⟨T204.«s204.016», "", none⟩⟩,
  ⟨⟨«s202.100», "1", some 0⟩, ⟨T204.«s204.020», "", none⟩⟩,
  ⟨⟨«s202.100», "1", some 0⟩, ⟨T249.«s249.088», "", none⟩⟩,
  ⟨⟨«s202.100», "2", some 1⟩, ⟨T249.«s249.088», "", none⟩⟩,
  ⟨⟨«s202.100», "4", some 3⟩, ⟨T249.«s249.088», "", none⟩⟩,
  ⟨⟨«s202.110», "1", some 0⟩, ⟨«s202.100», "", none⟩⟩,
  ⟨⟨«s202.110», "1", some 0⟩, ⟨T204.«s204.016», "", none⟩⟩,
  ⟨⟨«s202.110», "1", some 0⟩, ⟨T204.«s204.020», "", none⟩⟩,
  ⟨⟨«s202.110», "1", some 0⟩, ⟨T204.«s204.010», "", none⟩⟩,
  ⟨⟨«s202.110», "2", some 1⟩, ⟨«s202.110», "1", some 0⟩⟩,
  ⟨⟨«s202.130», "", none⟩, ⟨«s202.100», "", none⟩⟩,
  ⟨⟨«s202.160», "3", some 2⟩, ⟨«s202.160», "1", some 0⟩⟩,
  ⟨⟨«s202.160», "3", some 2⟩, ⟨«s202.160», "2", some 1⟩⟩,
  ⟨⟨«s202.180», "2", some 4⟩, ⟨«s202.180», "1", some 0⟩⟩,
  ⟨⟨«s202.180», "4/a", some 7⟩, ⟨«s202.180», "4/b", some 8⟩⟩,
  ⟨⟨«s202.180», "4/b", some 8⟩, ⟨«s202.180», "4/a", some 7⟩⟩,
  ⟨⟨«s202.210», "3", some 2⟩, ⟨«s202.060», "", none⟩⟩,
  ⟨⟨«s202.210», "3/c", some 5⟩, ⟨«s202.220», "", none⟩⟩,
  ⟨⟨«s202.220», "", none⟩, ⟨«s202.210», "", none⟩⟩,
  ⟨⟨«s202.230», "1", some 0⟩, ⟨«s202.210», "", none⟩⟩,
  ⟨⟨«s202.230», "1", some 0⟩, ⟨«s202.210», "3", some 2⟩⟩,
  ⟨⟨«s202.250», "", none⟩, ⟨«s202.210», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T202.Refs0
