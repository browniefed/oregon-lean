import States.OR.Admin.T581.S0
import States.OR.Admin.T581.S1
import States.OR.Admin.T581.S2
import States.OR.Code.T326.S0
import States.OR.Code.T334.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T581.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s581-015-2280», "3/c", some 8⟩, ⟨«s581-015-2280», "", none⟩⟩,
  ⟨⟨«s581-015-2325», "3/h/B", some 35⟩, ⟨«s581-015-2325», "", none⟩⟩,
  ⟨⟨«s581-015-2325», "3/i/F", some 46⟩, ⟨«s581-015-2325», "", none⟩⟩,
  ⟨⟨«s581-015-2325», "8/c/D", some 72⟩, ⟨«s581-015-2325», "", none⟩⟩,
  ⟨⟨«s581-015-2745», "4/c", some 18⟩, ⟨«s581-015-2745», "", none⟩⟩,
  ⟨⟨«s581-015-2825», "5", some 26⟩, ⟨«s581-015-2825», "", none⟩⟩,
  ⟨⟨«s581-017-0287», "9/c", some 11⟩, ⟨«s581-017-0287», "", none⟩⟩,
  ⟨⟨«s581-021-0023», "", none⟩, ⟨States.OR.Code.T326.«s326.051», "", none⟩⟩,
  ⟨⟨«s581-021-0026», "i/E", some 19⟩, ⟨«s581-021-0026», "", none⟩⟩,
  ⟨⟨«s581-021-0026», "j/3", some 22⟩, ⟨«s581-021-0026», "", none⟩⟩,
  ⟨⟨«s581-021-0029», "3/a/A", some 15⟩, ⟨«s581-021-0026», "", none⟩⟩,
  ⟨⟨«s581-021-0029», "3/b/A", some 18⟩, ⟨«s581-021-0026», "", none⟩⟩,
  ⟨⟨«s581-021-0029», "3/c/A", some 21⟩, ⟨«s581-021-0026», "", none⟩⟩,
  ⟨⟨«s581-021-0029», "3/d", some 24⟩, ⟨«s581-021-0029», "", none⟩⟩,
  ⟨⟨«s581-022-2010», "4/d", some 35⟩, ⟨«s581-022-2010», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "1/d", some 4⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "7/c", some 104⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "7/c/A", some 105⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "7/k/C/ii", some 126⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "11/h", some 153⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "11/i/B", some 156⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "11/i/C", some 157⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "12/h", some 179⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "12/i/A", some 181⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "12/i/B", some 182⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "12/i/C", some 183⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "12/i/D", some 184⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "12/i/E", some 185⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-023-0040», "13/f", some 194⟩, ⟨«s581-023-0040», "", none⟩⟩,
  ⟨⟨«s581-024-0208», "2/d", some 9⟩, ⟨States.OR.Code.T334.«s334.175», "", none⟩⟩,
  ⟨⟨«s581-029-0001», "2/i/A", some 42⟩, ⟨«s581-029-0001», "", none⟩⟩,
  ⟨⟨«s581-030-0220», "5", some 15⟩, ⟨«s581-030-0220», "", none⟩⟩,
  ⟨⟨«s581-030-5100», "2", some 4⟩, ⟨«s581-030-5100», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T581.Coarse0
