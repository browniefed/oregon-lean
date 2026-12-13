import States.OR.Admin.T137.S0
import States.OR.Admin.T410.S0
import States.OR.Admin.T410.S1
import States.OR.Admin.T410.S2
import States.OR.Code.T675.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T410.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s410-120-1225», "6/e", some 67⟩, ⟨«s410-120-1225», "", none⟩⟩,
  ⟨⟨«s410-120-1280», "12/a", some 139⟩, ⟨«s410-120-1280», "", none⟩⟩,
  ⟨⟨«s410-120-1380», "1/c/K/iv", some 37⟩, ⟨«s410-120-1380», "", none⟩⟩,
  ⟨⟨«s410-120-1380», "1/c/K/v", some 38⟩, ⟨«s410-120-1380», "", none⟩⟩,
  ⟨⟨«s410-120-1380», "1/c/K/vii", some 40⟩, ⟨«s410-120-1380», "", none⟩⟩,
  ⟨⟨«s410-120-1380», "1/c/K/viii", some 41⟩, ⟨«s410-120-1380», "", none⟩⟩,
  ⟨⟨«s410-120-1570», "4/m", some 26⟩, ⟨«s410-120-1280», "", none⟩⟩,
  ⟨⟨«s410-134-0004», "2/i", some 10⟩, ⟨«s410-134-0004», "", none⟩⟩,
  ⟨⟨«s410-134-0004», "2/j", some 11⟩, ⟨«s410-134-0004», "", none⟩⟩,
  ⟨⟨«s410-141-3855», "9", some 43⟩, ⟨«s410-121-0420», "", none⟩⟩,
  ⟨⟨«s410-141-5060», "2/d/D", some 16⟩, ⟨«s410-141-5060», "", none⟩⟩,
  ⟨⟨«s410-141-5170», "2", some 1⟩, ⟨«s410-141-5170», "", none⟩⟩,
  ⟨⟨«s410-141-5325», "4", some 5⟩, ⟨«s410-141-5325», "", none⟩⟩,
  ⟨⟨«s410-147-0060», "4", some 3⟩, ⟨«s410-147-0120», "", none⟩⟩,
  ⟨⟨«s410-170-0110», "8", some 31⟩, ⟨«s410-170-0110», "", none⟩⟩,
  ⟨⟨«s410-172-0860», "2", some 1⟩, ⟨«s410-120-1280», "", none⟩⟩,
  ⟨⟨«s410-173-0030», "5", some 15⟩, ⟨States.OR.Code.T675.«s675.090», "", none⟩⟩,
  ⟨⟨«s410-200-0015», "51", some 93⟩, ⟨T137.«s137-003-0008», "", none⟩⟩,
  ⟨⟨«s410-200-0205», "3", some 7⟩, ⟨«s410-200-0015», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T410.Coarse0
