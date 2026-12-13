import States.OR.Code.T240.S0
import States.OR.Code.T33.S0
import States.OR.Code.T662.S0

namespace States.OR.Code.T662.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s662.010», "1", some 0⟩, ⟨«s662.010», "", none⟩⟩,
  ⟨⟨«s662.010», "2", some 1⟩, ⟨«s662.010», "", none⟩⟩,
  ⟨⟨«s662.010», "3", some 7⟩, ⟨«s662.010», "", none⟩⟩,
  ⟨⟨«s662.020», "", none⟩, ⟨«s662.010», "", none⟩⟩,
  ⟨⟨«s662.020», "3", some 2⟩, ⟨«s662.010», "", none⟩⟩,
  ⟨⟨«s662.030», "", none⟩, ⟨«s662.020», "", none⟩⟩,
  ⟨⟨«s662.040», "", none⟩, ⟨«s662.010», "", none⟩⟩,
  ⟨⟨«s662.040», "", none⟩, ⟨«s662.020», "", none⟩⟩,
  ⟨⟨«s662.050», "2", some 1⟩, ⟨«s662.030», "", none⟩⟩,
  ⟨⟨«s662.050», "7", some 6⟩, ⟨«s662.050», "1", some 0⟩⟩,
  ⟨⟨«s662.050», "8", some 7⟩, ⟨«s662.050», "1", some 0⟩⟩,
  ⟨⟨«s662.050», "9", some 8⟩, ⟨«s662.030», "", none⟩⟩,
  ⟨⟨«s662.050», "9", some 8⟩, ⟨«s662.050», "1", some 0⟩⟩,
  ⟨⟨«s662.060», "", none⟩, ⟨«s662.050», "", none⟩⟩,
  ⟨⟨«s662.090», "3", some 2⟩, ⟨«s662.090», "2", some 1⟩⟩,
  ⟨⟨«s662.130», "1", some 0⟩, ⟨«s662.010», "", none⟩⟩,
  ⟨⟨«s662.130», "3", some 2⟩, ⟨T33.«s33.015», "", none⟩⟩,
  ⟨⟨«s662.130», "3", some 2⟩, ⟨«s662.130», "1", some 0⟩⟩,
  ⟨⟨«s662.130», "3", some 2⟩, ⟨«s662.130», "2", some 1⟩⟩,
  ⟨⟨«s662.205», "", none⟩, ⟨«s662.205», "", none⟩⟩,
  ⟨⟨«s662.425», "1", some 0⟩, ⟨T240.«s240.610», "", none⟩⟩,
  ⟨⟨«s662.805», "", none⟩, ⟨«s662.805», "", none⟩⟩,
  ⟨⟨«s662.810», "2", some 1⟩, ⟨«s662.805», "", none⟩⟩,
  ⟨⟨«s662.820», "", none⟩, ⟨«s662.815», "", none⟩⟩,
  ⟨⟨«s662.820», "", none⟩, ⟨«s662.805», "", none⟩⟩,
  ⟨⟨«s662.825», "", none⟩, ⟨«s662.805», "", none⟩⟩,
  ⟨⟨«s662.992», "1", some 0⟩, ⟨«s662.225», "", none⟩⟩,
  ⟨⟨«s662.992», "2", some 1⟩, ⟨«s662.215», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T662.Refs0
