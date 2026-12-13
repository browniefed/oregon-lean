import States.OR.Code.T119.S0
import States.OR.Code.T125.S0
import States.OR.Code.T127.S0
import States.OR.Code.T130.S0

namespace States.OR.Code.T119.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s119.006», "", none⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.006», "2", some 1⟩, ⟨T127.«s127.005», "", none⟩⟩,
  ⟨⟨«s119.006», "5", some 4⟩, ⟨T125.«s125.005», "", none⟩⟩,
  ⟨⟨«s119.011», "1", some 0⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.011», "2", some 4⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.011», "3", some 5⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.011», "4", some 6⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.016», "2", some 1⟩, ⟨«s119.016», "1", some 0⟩⟩,
  ⟨⟨«s119.016», "3", some 2⟩, ⟨«s119.016», "1", some 0⟩⟩,
  ⟨⟨«s119.016», "3", some 2⟩, ⟨«s119.016», "2", some 1⟩⟩,
  ⟨⟨«s119.021», "5/c/A", some 8⟩, ⟨«s119.021», "5/a", some 5⟩⟩,
  ⟨⟨«s119.026», "4/d/A", some 8⟩, ⟨«s119.026», "4/a", some 4⟩⟩,
  ⟨⟨«s119.046», "2", some 1⟩, ⟨T130.«s130.860», "", none⟩⟩,
  ⟨⟨«s119.052», "2", some 1⟩, ⟨T130.«s130.860», "", none⟩⟩,
  ⟨⟨«s119.062», "2/a", some 5⟩, ⟨«s119.016», "", none⟩⟩,
  ⟨⟨«s119.062», "7/c/C", some 21⟩, ⟨«s119.062», "7/c/A", some 19⟩⟩,
  ⟨⟨«s119.066», "1", some 0⟩, ⟨«s119.021», "", none⟩⟩,
  ⟨⟨«s119.066», "2", some 1⟩, ⟨«s119.066», "1", some 0⟩⟩,
  ⟨⟨«s119.066», "3", some 2⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.066», "4", some 3⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.066», "5", some 4⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.066», "5/c", some 7⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.066», "6", some 8⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.071», "1", some 0⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.071», "2", some 1⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.071», "3", some 2⟩, ⟨«s119.016», "", none⟩⟩,
  ⟨⟨«s119.081», "", none⟩, ⟨«s119.006», "", none⟩⟩,
  ⟨⟨«s119.086», "", none⟩, ⟨«s119.006», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T119.Refs0
