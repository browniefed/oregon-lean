import States.OR.Code.T260.S0
import States.OR.Code.T30.S0
import States.OR.Code.T352.S0
import States.OR.Code.T353.S0
import States.OR.Code.T44.S0
import States.OR.Code.T8.S0

namespace States.OR.Code.T44.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s44.240», "2", some 1⟩, ⟨«s44.240», "1", some 0⟩⟩,
  ⟨⟨«s44.240», "3", some 2⟩, ⟨«s44.240», "1", some 0⟩⟩,
  ⟨⟨«s44.240», "3", some 2⟩, ⟨«s44.240», "2", some 1⟩⟩,
  ⟨⟨«s44.240», "4", some 5⟩, ⟨«s44.415», "2", some 1⟩⟩,
  ⟨⟨«s44.240», "4", some 5⟩, ⟨«s44.240», "2", some 1⟩⟩,
  ⟨⟨«s44.320», "", none⟩, ⟨T8.«s8.415», "", none⟩⟩,
  ⟨⟨«s44.415», "1", some 0⟩, ⟨«s44.415», "2", some 1⟩⟩,
  ⟨⟨«s44.510», "", none⟩, ⟨«s44.510», "", none⟩⟩,
  ⟨⟨«s44.510», "2", some 1⟩, ⟨T260.«s260.532», "", none⟩⟩,
  ⟨⟨«s44.530», "1", some 0⟩, ⟨«s44.520», "", none⟩⟩,
  ⟨⟨«s44.530», "2", some 1⟩, ⟨«s44.520», "", none⟩⟩,
  ⟨⟨«s44.530», "3", some 2⟩, ⟨«s44.520», "1", some 0⟩⟩,
  ⟨⟨«s44.540», "", none⟩, ⟨«s44.520», "", none⟩⟩,
  ⟨⟨«s44.545», "1", some 0⟩, ⟨«s44.545», "2", some 1⟩⟩,
  ⟨⟨«s44.545», "2", some 1⟩, ⟨«s44.545», "1", some 0⟩⟩,
  ⟨⟨«s44.547», "1", some 0⟩, ⟨«s44.547», "2", some 7⟩⟩,
  ⟨⟨«s44.550», "", none⟩, ⟨«s44.550», "", none⟩⟩,
  ⟨⟨«s44.550», "2/c", some 4⟩, ⟨T352.«s352.121», "", none⟩⟩,
  ⟨⟨«s44.550», "2/c", some 4⟩, ⟨T353.«s353.125», "", none⟩⟩,
  ⟨⟨«s44.554», "1", some 0⟩, ⟨«s44.552», "2", some 1⟩⟩,
  ⟨⟨«s44.554», "2/a", some 4⟩, ⟨«s44.552», "2", some 1⟩⟩,
  ⟨⟨«s44.554», "2/a", some 4⟩, ⟨«s44.554», "1", some 0⟩⟩,
  ⟨⟨«s44.554», "2/b", some 5⟩, ⟨«s44.552», "2", some 1⟩⟩,
  ⟨⟨«s44.554», "2/c", some 6⟩, ⟨«s44.554», "2/b", some 5⟩⟩,
  ⟨⟨«s44.554», "4/b", some 10⟩, ⟨«s44.554», "4/a", some 9⟩⟩,
  ⟨⟨«s44.556», "", none⟩, ⟨«s44.554», "2", some 3⟩⟩,
  ⟨⟨«s44.558», "", none⟩, ⟨«s44.552», "2", some 1⟩⟩,
  ⟨⟨«s44.560», "", none⟩, ⟨«s44.552», "", none⟩⟩,
  ⟨⟨«s44.560», "", none⟩, ⟨«s44.554», "", none⟩⟩,
  ⟨⟨«s44.560», "", none⟩, ⟨«s44.558», "", none⟩⟩,
  ⟨⟨«s44.562», "", none⟩, ⟨«s44.552», "", none⟩⟩,
  ⟨⟨«s44.562», "", none⟩, ⟨«s44.560», "", none⟩⟩,
  ⟨⟨«s44.564», "", none⟩, ⟨«s44.550», "", none⟩⟩,
  ⟨⟨«s44.566», "", none⟩, ⟨«s44.550», "", none⟩⟩,
  ⟨⟨«s44.566», "", none⟩, ⟨T30.«s30.260», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T44.Refs0
