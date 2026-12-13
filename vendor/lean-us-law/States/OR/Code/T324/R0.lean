import States.OR.Code.T205.S0
import States.OR.Code.T293.S0
import States.OR.Code.T305.S0
import States.OR.Code.T324.S0
import States.OR.Code.T706.S0

namespace States.OR.Code.T324.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s324.080», "", none⟩, ⟨«s324.070», "", none⟩⟩,
  ⟨⟨«s324.090», "1", some 0⟩, ⟨«s324.070», "", none⟩⟩,
  ⟨⟨«s324.120», "2", some 7⟩, ⟨«s324.120», "1", some 0⟩⟩,
  ⟨⟨«s324.140», "1", some 0⟩, ⟨«s324.120», "", none⟩⟩,
  ⟨⟨«s324.140», "1", some 0⟩, ⟨«s324.130», "", none⟩⟩,
  ⟨⟨«s324.140», "1", some 0⟩, ⟨«s324.340», "", none⟩⟩,
  ⟨⟨«s324.170», "2", some 1⟩, ⟨T305.«s305.220», "", none⟩⟩,
  ⟨⟨«s324.180», "", none⟩, ⟨«s324.190», "", none⟩⟩,
  ⟨⟨«s324.190», "1", some 0⟩, ⟨T305.«s305.895», "", none⟩⟩,
  ⟨⟨«s324.190», "2", some 1⟩, ⟨T205.«s205.125», "", none⟩⟩,
  ⟨⟨«s324.200», "1", some 0⟩, ⟨«s324.190», "", none⟩⟩,
  ⟨⟨«s324.200», "2", some 1⟩, ⟨«s324.200», "1", some 0⟩⟩,
  ⟨⟨«s324.200», "2/c", some 4⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s324.340», "1", some 0⟩, ⟨T293.«s293.445», "", none⟩⟩,
  ⟨⟨«s324.340», "2", some 1⟩, ⟨«s324.340», "1", some 0⟩⟩,
  ⟨⟨«s324.410», "2", some 4⟩, ⟨«s324.410», "1", some 0⟩⟩,
  ⟨⟨«s324.520», "4", some 3⟩, ⟨«s324.340», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T324.Refs0
