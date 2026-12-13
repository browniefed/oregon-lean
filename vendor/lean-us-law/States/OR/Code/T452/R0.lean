import States.OR.Code.T198.S0
import States.OR.Code.T308.S0
import States.OR.Code.T431.S0
import States.OR.Code.T452.S0
import States.OR.Code.T610.S0
import States.OR.Code.T634.S0

namespace States.OR.Code.T452.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s452.010», "", none⟩, ⟨«s452.020», "", none⟩⟩,
  ⟨⟨«s452.010», "3", some 2⟩, ⟨T634.«s634.650», "1", some 0⟩⟩,
  ⟨⟨«s452.010», "4", some 3⟩, ⟨T431.«s431.003», "", none⟩⟩,
  ⟨⟨«s452.010», "6", some 5⟩, ⟨T610.«s610.002», "", none⟩⟩,
  ⟨⟨«s452.080», "2/a", some 2⟩, ⟨«s452.080», "2/b", some 3⟩⟩,
  ⟨⟨«s452.080», "6", some 11⟩, ⟨«s452.110», "", none⟩⟩,
  ⟨⟨«s452.110», "4", some 3⟩, ⟨«s452.020», "", none⟩⟩,
  ⟨⟨«s452.110», "8", some 7⟩, ⟨T198.«s198.010», "", none⟩⟩,
  ⟨⟨«s452.130», "", none⟩, ⟨«s452.110», "", none⟩⟩,
  ⟨⟨«s452.130», "", none⟩, ⟨«s452.110», "8", some 7⟩⟩,
  ⟨⟨«s452.145», "", none⟩, ⟨«s452.110», "", none⟩⟩,
  ⟨⟨«s452.145», "1", some 0⟩, ⟨«s452.110», "", none⟩⟩,
  ⟨⟨«s452.153», "1", some 0⟩, ⟨«s452.020», "", none⟩⟩,
  ⟨⟨«s452.153», "1", some 0⟩, ⟨T308.«s308.207», "", none⟩⟩,
  ⟨⟨«s452.157», "1", some 0⟩, ⟨«s452.153», "", none⟩⟩,
  ⟨⟨«s452.157», "1", some 0⟩, ⟨«s452.157», "3", some 2⟩⟩,
  ⟨⟨«s452.157», "2", some 1⟩, ⟨«s452.153», "", none⟩⟩,
  ⟨⟨«s452.158», "", none⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s452.160», "1/a", some 1⟩, ⟨«s452.153», "", none⟩⟩,
  ⟨⟨«s452.160», "1/a", some 1⟩, ⟨«s452.020», "", none⟩⟩,
  ⟨⟨«s452.160», "1/b", some 2⟩, ⟨«s452.160», "1/c", some 3⟩⟩,
  ⟨⟨«s452.160», "1/b", some 2⟩, ⟨«s452.160», "1/a", some 1⟩⟩,
  ⟨⟨«s452.160», "1/c", some 3⟩, ⟨«s452.153», "", none⟩⟩,
  ⟨⟨«s452.160», "1/c", some 3⟩, ⟨T308.«s308.207», "", none⟩⟩,
  ⟨⟨«s452.160», "1/c", some 3⟩, ⟨«s452.160», "1/b", some 2⟩⟩,
  ⟨⟨«s452.160», "1/c", some 3⟩, ⟨«s452.160», "1/a", some 1⟩⟩,
  ⟨⟨«s452.170», "", none⟩, ⟨«s452.160», "", none⟩⟩,
  ⟨⟨«s452.240», "8", some 7⟩, ⟨«s452.230», "", none⟩⟩,
  ⟨⟨«s452.245», "", none⟩, ⟨«s452.210», "", none⟩⟩,
  ⟨⟨«s452.250», "", none⟩, ⟨«s452.230», "", none⟩⟩,
  ⟨⟨«s452.990», "", none⟩, ⟨«s452.250», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T452.Refs0
