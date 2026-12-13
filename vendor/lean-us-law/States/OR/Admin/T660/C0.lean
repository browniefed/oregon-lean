import States.OR.Admin.T660.S0
import States.OR.Admin.T660.S1
import States.OR.Code.T197.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T660.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s660-004-0005», "2", some 4⟩, ⟨«s660-004-0005», "", none⟩⟩,
  ⟨⟨«s660-004-0010», "1/d", some 4⟩, ⟨«s660-004-0010», "", none⟩⟩,
  ⟨⟨«s660-004-0018», "4/a", some 11⟩, ⟨States.OR.Code.T197.«s197.732», "", none⟩⟩,
  ⟨⟨«s660-004-0018», "4/c", some 13⟩, ⟨States.OR.Code.T197.«s197.732», "", none⟩⟩,
  ⟨⟨«s660-004-0040», "9/c", some 64⟩, ⟨«s660-004-0040», "", none⟩⟩,
  ⟨⟨«s660-012-0070», "2", some 3⟩, ⟨States.OR.Code.T197.«s197.732», "", none⟩⟩,
  ⟨⟨«s660-021-0010», "3", some 4⟩, ⟨«s660-021-0010», "", none⟩⟩,
  ⟨⟨«s660-023-0195», "4/h/D", some 51⟩, ⟨«s660-023-0195», "", none⟩⟩,
  ⟨⟨«s660-033-0130», "40/i/i", some 407⟩, ⟨States.OR.Code.T197.«s197.732», "", none⟩⟩,
  ⟨⟨«s660-033-0130», "44/c/A", some 434⟩, ⟨«s660-033-0130», "", none⟩⟩,
  ⟨⟨«s660-033-0130», "44/e/H", some 470⟩, ⟨«s660-033-0130», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T660.Coarse0
