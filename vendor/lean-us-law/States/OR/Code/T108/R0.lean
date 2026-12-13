import States.OR.Code.T107.S0
import States.OR.Code.T108.S0
import States.OR.Code.T109.S0
import States.OR.Code.T110.S0
import States.OR.Code.T125.S0
import States.OR.Code.T25.S0
import States.OR.Code.T419B.S0

namespace States.OR.Code.T108.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s108.020», "", none⟩, ⟨«s108.040», "", none⟩⟩,
  ⟨⟨«s108.040», "2", some 5⟩, ⟨«s108.040», "1", some 0⟩⟩,
  ⟨⟨«s108.040», "3", some 6⟩, ⟨«s108.040», "2", some 5⟩⟩,
  ⟨⟨«s108.045», "2", some 1⟩, ⟨T107.«s107.108», "", none⟩⟩,
  ⟨⟨«s108.045», "3", some 2⟩, ⟨«s108.045», "1", some 0⟩⟩,
  ⟨⟨«s108.060», "", none⟩, ⟨«s108.040», "", none⟩⟩,
  ⟨⟨«s108.110», "1", some 0⟩, ⟨T107.«s107.108», "", none⟩⟩,
  ⟨⟨«s108.110», "2", some 1⟩, ⟨T107.«s107.108», "", none⟩⟩,
  ⟨⟨«s108.110», "3/a", some 3⟩, ⟨T25.«s25.501», "", none⟩⟩,
  ⟨⟨«s108.110», "3/a", some 3⟩, ⟨T107.«s107.085», "", none⟩⟩,
  ⟨⟨«s108.110», "3/a", some 3⟩, ⟨T109.«s109.100», "", none⟩⟩,
  ⟨⟨«s108.110», "3/a", some 3⟩, ⟨T125.«s125.025», "", none⟩⟩,
  ⟨⟨«s108.110», "3/a", some 3⟩, ⟨T419B.«s419B.400», "", none⟩⟩,
  ⟨⟨«s108.110», "3/b", some 4⟩, ⟨T110.«s110.503», "", none⟩⟩,
  ⟨⟨«s108.110», "4", some 5⟩, ⟨«s108.110», "3", some 2⟩⟩,
  ⟨⟨«s108.110», "6", some 7⟩, ⟨T110.«s110.503», "", none⟩⟩,
  ⟨⟨«s108.510», "3", some 2⟩, ⟨«s108.510», "2", some 1⟩⟩,
  ⟨⟨«s108.515», "1", some 0⟩, ⟨«s108.510», "", none⟩⟩,
  ⟨⟨«s108.520», "", none⟩, ⟨«s108.530», "", none⟩⟩,
  ⟨⟨«s108.520», "", none⟩, ⟨«s108.520», "", none⟩⟩,
  ⟨⟨«s108.520», "", none⟩, ⟨«s108.540», "", none⟩⟩,
  ⟨⟨«s108.550», "", none⟩, ⟨«s108.520», "", none⟩⟩,
  ⟨⟨«s108.700», "", none⟩, ⟨«s108.700», "", none⟩⟩,
  ⟨⟨«s108.740», "1", some 0⟩, ⟨«s108.700», "", none⟩⟩,
  ⟨⟨«s108.740», "2", some 1⟩, ⟨«s108.700», "", none⟩⟩,
  ⟨⟨«s108.740», "3", some 2⟩, ⟨«s108.700», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T108.Refs0
