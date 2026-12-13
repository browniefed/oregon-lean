import States.OR.Code.T125.S0
import States.OR.Code.T17.S0
import States.OR.Code.T294.S0
import States.OR.Code.T30.S0

namespace States.OR.Code.T17.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s17.065», "", none⟩, ⟨«s17.065», "", none⟩⟩,
  ⟨⟨«s17.075», "2", some 4⟩, ⟨«s17.075», "1/c", some 3⟩⟩,
  ⟨⟨«s17.075», "3", some 5⟩, ⟨«s17.085», "", none⟩⟩,
  ⟨⟨«s17.085», "", none⟩, ⟨«s17.075», "", none⟩⟩,
  ⟨⟨«s17.095», "1", some 0⟩, ⟨T30.«s30.260», "", none⟩⟩,
  ⟨⟨«s17.095», "1", some 0⟩, ⟨T294.«s294.100», "", none⟩⟩,
  ⟨⟨«s17.095», "2", some 1⟩, ⟨«s17.095», "1", some 0⟩⟩,
  ⟨⟨«s17.095», "2/c", some 6⟩, ⟨«s17.204», "", none⟩⟩,
  ⟨⟨«s17.095», "3", some 7⟩, ⟨T30.«s30.260», "", none⟩⟩,
  ⟨⟨«s17.095», "3", some 7⟩, ⟨T294.«s294.100», "", none⟩⟩,
  ⟨⟨«s17.095», "4/b", some 10⟩, ⟨T30.«s30.260», "", none⟩⟩,
  ⟨⟨«s17.200», "1", some 0⟩, ⟨T125.«s125.005», "", none⟩⟩,
  ⟨⟨«s17.990», "", none⟩, ⟨«s17.075», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T17.Refs0
