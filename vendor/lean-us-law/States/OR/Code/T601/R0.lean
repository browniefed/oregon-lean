import States.OR.Code.T153.S0
import States.OR.Code.T561.S0
import States.OR.Code.T601.S0

namespace States.OR.Code.T601.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s601.020», "2", some 1⟩, ⟨«s601.010», "", none⟩⟩,
  ⟨⟨«s601.040», "2", some 1⟩, ⟨«s601.010», "", none⟩⟩,
  ⟨⟨«s601.060», "", none⟩, ⟨«s601.050», "", none⟩⟩,
  ⟨⟨«s601.060», "", none⟩, ⟨«s601.080», "", none⟩⟩,
  ⟨⟨«s601.070», "", none⟩, ⟨«s601.050», "", none⟩⟩,
  ⟨⟨«s601.070», "", none⟩, ⟨«s601.080», "", none⟩⟩,
  ⟨⟨«s601.070», "", none⟩, ⟨«s601.040», "", none⟩⟩,
  ⟨⟨«s601.070», "", none⟩, ⟨«s601.010», "", none⟩⟩,
  ⟨⟨«s601.100», "1", some 0⟩, ⟨«s601.050», "", none⟩⟩,
  ⟨⟨«s601.100», "1", some 0⟩, ⟨«s601.080», "", none⟩⟩,
  ⟨⟨«s601.100», "1", some 0⟩, ⟨«s601.100», "3", some 2⟩⟩,
  ⟨⟨«s601.100», "2", some 1⟩, ⟨«s601.050», "", none⟩⟩,
  ⟨⟨«s601.100», "2", some 1⟩, ⟨«s601.080», "", none⟩⟩,
  ⟨⟨«s601.100», "3", some 2⟩, ⟨«s601.100», "1", some 0⟩⟩,
  ⟨⟨«s601.110», "", none⟩, ⟨«s601.050», "", none⟩⟩,
  ⟨⟨«s601.110», "", none⟩, ⟨«s601.080», "", none⟩⟩,
  ⟨⟨«s601.120», "", none⟩, ⟨«s601.010», "", none⟩⟩,
  ⟨⟨«s601.120», "", none⟩, ⟨T561.«s561.190», "", none⟩⟩,
  ⟨⟨«s601.130», "1", some 0⟩, ⟨«s601.010», "", none⟩⟩,
  ⟨⟨«s601.130», "2", some 1⟩, ⟨«s601.990», "1", some 0⟩⟩,
  ⟨⟨«s601.130», "2", some 1⟩, ⟨«s601.010», "", none⟩⟩,
  ⟨⟨«s601.990», "1", some 0⟩, ⟨T153.«s153.022», "", none⟩⟩,
  ⟨⟨«s601.990», "1", some 0⟩, ⟨«s601.010», "", none⟩⟩,
  ⟨⟨«s601.990», "2", some 1⟩, ⟨«s601.140», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T601.Refs0
