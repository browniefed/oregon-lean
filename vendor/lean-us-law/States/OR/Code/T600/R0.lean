import States.OR.Code.T153.S0
import States.OR.Code.T183.S0
import States.OR.Code.T561.S0
import States.OR.Code.T596.S0
import States.OR.Code.T600.S0

namespace States.OR.Code.T600.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s600.010», "", none⟩, ⟨«s600.095», "", none⟩⟩,
  ⟨⟨«s600.010», "", none⟩, ⟨«s600.105», "", none⟩⟩,
  ⟨⟨«s600.105», "", none⟩, ⟨«s600.095», "", none⟩⟩,
  ⟨⟨«s600.105», "", none⟩, ⟨T596.«s596.388», "", none⟩⟩,
  ⟨⟨«s600.120», "1", some 0⟩, ⟨«s600.095», "", none⟩⟩,
  ⟨⟨«s600.120», "1", some 0⟩, ⟨«s600.105», "", none⟩⟩,
  ⟨⟨«s600.120», "2", some 1⟩, ⟨«s600.990», "", none⟩⟩,
  ⟨⟨«s600.120», "2", some 1⟩, ⟨«s600.095», "", none⟩⟩,
  ⟨⟨«s600.120», "2", some 1⟩, ⟨«s600.105», "", none⟩⟩,
  ⟨⟨«s600.125», "1", some 0⟩, ⟨«s600.095», "", none⟩⟩,
  ⟨⟨«s600.125», "1", some 0⟩, ⟨«s600.105», "", none⟩⟩,
  ⟨⟨«s600.125», "5", some 4⟩, ⟨T183.«s183.745», "", none⟩⟩,
  ⟨⟨«s600.125», "6", some 5⟩, ⟨T561.«s561.144», "", none⟩⟩,
  ⟨⟨«s600.150», "3", some 6⟩, ⟨«s600.150», "2", some 3⟩⟩,
  ⟨⟨«s600.990», "", none⟩, ⟨T153.«s153.022», "", none⟩⟩,
  ⟨⟨«s600.990», "", none⟩, ⟨T596.«s596.990», "", none⟩⟩,
  ⟨⟨«s600.990», "", none⟩, ⟨«s600.095», "", none⟩⟩,
  ⟨⟨«s600.990», "", none⟩, ⟨«s600.105», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T600.Refs0
