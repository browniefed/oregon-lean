import States.OR.Admin.T635.S0
import States.OR.Admin.T635.S1
import States.OR.Admin.T635.S2
import States.OR.Admin.T635.S3
import States.OR.Admin.T635.S4
import States.OR.Code.T497.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T635.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s635-004-0585», "1/a", some 1⟩, ⟨«s635-004-0585», "", none⟩⟩,
  ⟨⟨«s635-005-0340», "2/c/D", some 8⟩, ⟨«s635-005-0340», "", none⟩⟩,
  ⟨⟨«s635-005-0915», "", none⟩, ⟨«s635-005-0915», "", none⟩⟩,
  ⟨⟨«s635-006-0205», "7/b", some 26⟩, ⟨«s635-006-0205», "", none⟩⟩,
  ⟨⟨«s635-006-0205», "7/c", some 27⟩, ⟨«s635-006-0205», "", none⟩⟩,
  ⟨⟨«s635-007-0545», "13/c/B", some 35⟩, ⟨«s635-007-0545», "", none⟩⟩,
  ⟨⟨«s635-008-0053», "9/c", some 11⟩, ⟨«s635-008-0053», "", none⟩⟩,
  ⟨⟨«s635-010-0150», "", none⟩, ⟨States.OR.Code.T497.«s497.102», "", none⟩⟩,
  ⟨⟨«s635-044-0475», "2", some 1⟩, ⟨«s635-010-0015», "", none⟩⟩,
  ⟨⟨«s635-067-0028», "2/e/E", some 11⟩, ⟨«s635-067-0032», "", none⟩⟩,
  ⟨⟨«s635-067-0032», "2/e/E", some 11⟩, ⟨«s635-067-0032», "", none⟩⟩,
  ⟨⟨«s635-067-0036», "2/e/E", some 11⟩, ⟨«s635-067-0032», "", none⟩⟩,
  ⟨⟨«s635-300-0015», "", none⟩, ⟨«s635-300-0015», "", none⟩⟩,
  ⟨⟨«s635-405-0005», "l/30/b", some 44⟩, ⟨«s635-405-0005», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T635.Coarse0
