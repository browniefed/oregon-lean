import States.OR.Admin.T309.S0
import States.OR.Admin.T309.S1
import States.OR.Admin.T309.S2

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T309.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s309-019-0248», "10/a", some 23⟩, ⟨«s309-019-0225», "", none⟩⟩,
  ⟨⟨«s309-033-0240», "2/c/A/iv", some 37⟩, ⟨«s309-033-0240», "", none⟩⟩,
  ⟨⟨«s309-035-0156», "5/a", some 12⟩, ⟨«s309-035-0156», "", none⟩⟩,
  ⟨⟨«s309-035-0156», "10/a", some 47⟩, ⟨«s309-035-0156», "", none⟩⟩,
  ⟨⟨«s309-065-0050», "1", some 0⟩, ⟨«s309-065-0050», "", none⟩⟩,
  ⟨⟨«s309-114-0010», "4", some 32⟩, ⟨«s309-114-0010», "", none⟩⟩,
  ⟨⟨«s309-114-0020», "4/a/B", some 18⟩, ⟨«s309-114-0020», "", none⟩⟩,
  ⟨⟨«s309-120-0080», "l/2", some 1⟩, ⟨«s309-120-0080», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T309.Coarse0
