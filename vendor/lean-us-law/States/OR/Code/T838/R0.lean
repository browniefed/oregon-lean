import States.OR.Code.T198.S0
import States.OR.Code.T255.S0
import States.OR.Code.T308.S0
import States.OR.Code.T310.S0
import States.OR.Code.T836.S0
import States.OR.Code.T838.S0
import States.OR.Const.TXI.S0

namespace States.OR.Code.T838.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s838.010», "1", some 0⟩, ⟨T198.«s198.705», "", none⟩⟩,
  ⟨⟨«s838.010», "2", some 3⟩, ⟨States.OR.Const.TXI.«s11», "3/c", some 33⟩⟩,
  ⟨⟨«s838.010», "2", some 3⟩, ⟨States.OR.Const.TXI.«s11», "3", some 22⟩⟩,
  ⟨⟨«s838.010», "3", some 4⟩, ⟨T198.«s198.705», "", none⟩⟩,
  ⟨⟨«s838.015», "", none⟩, ⟨States.OR.Const.TXI.«s11», "3", some 22⟩⟩,
  ⟨⟨«s838.015», "", none⟩, ⟨«s838.010», "2", some 3⟩⟩,
  ⟨⟨«s838.020», "1", some 0⟩, ⟨T255.«s255.235», "", none⟩⟩,
  ⟨⟨«s838.020», "1", some 0⟩, ⟨T198.«s198.705», "", none⟩⟩,
  ⟨⟨«s838.020», "1", some 0⟩, ⟨«s838.010», "", none⟩⟩,
  ⟨⟨«s838.020», "1", some 0⟩, ⟨«s838.020», "2", some 1⟩⟩,
  ⟨⟨«s838.020», "2", some 1⟩, ⟨«s838.020», "1", some 0⟩⟩,
  ⟨⟨«s838.025», "2", some 3⟩, ⟨T255.«s255.135», "", none⟩⟩,
  ⟨⟨«s838.030», "2", some 1⟩, ⟨T198.«s198.320», "", none⟩⟩,
  ⟨⟨«s838.040», "", none⟩, ⟨T836.«s836.200», "", none⟩⟩,
  ⟨⟨«s838.045», "", none⟩, ⟨T198.«s198.510», "", none⟩⟩,
  ⟨⟨«s838.060», "1", some 0⟩, ⟨T308.«s308.207», "", none⟩⟩,
  ⟨⟨«s838.060», "2", some 1⟩, ⟨T310.«s310.060», "", none⟩⟩,
  ⟨⟨«s838.065», "1", some 0⟩, ⟨T308.«s308.207», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T838.Refs0
