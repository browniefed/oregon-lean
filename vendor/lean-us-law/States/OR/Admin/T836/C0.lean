import States.OR.Admin.T409.S0
import States.OR.Admin.T836.S1
import States.OR.Admin.T836.S2
import States.OR.Admin.T836.S3
import States.OR.Code.T735.S0
import States.OR.Code.T742.S0
import States.OR.Code.T744.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T836.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s836-052-0142», "5/a", some 47⟩, ⟨«s836-052-0142», "", none⟩⟩,
  ⟨⟨«s836-053-0473», "2/h/A/i/vii", some 82⟩, ⟨«s836-053-0473», "", none⟩⟩,
  ⟨⟨«s836-053-0510», "4/c", some 22⟩, ⟨«s836-053-0510», "", none⟩⟩,
  ⟨⟨«s836-053-1430», "3/c", some 5⟩, ⟨«s836-053-1430», "", none⟩⟩,
  ⟨⟨«s836-053-1430», "3/e", some 7⟩, ⟨«s836-053-1430», "", none⟩⟩,
  ⟨⟨«s836-053-1525», "3", some 2⟩, ⟨T409.«s409-025-0120», "", none⟩⟩,
  ⟨⟨«s836-058-0020», "2", some 1⟩, ⟨States.OR.Code.T742.«s742.450», "", none⟩⟩,
  ⟨⟨«s836-060-0026», "1/g", some 9⟩, ⟨«s836-060-0026», "", none⟩⟩,
  ⟨⟨«s836-071-0450», "1", some 0⟩, ⟨States.OR.Code.T744.«s744.104», "", none⟩⟩,
  ⟨⟨«s836-071-0450», "1/a", some 1⟩, ⟨States.OR.Code.T744.«s744.104», "", none⟩⟩,
  ⟨⟨«s836-071-0450», "1/b/A", some 3⟩, ⟨States.OR.Code.T744.«s744.104», "", none⟩⟩,
  ⟨⟨«s836-071-0450», "1/b/B", some 4⟩, ⟨States.OR.Code.T744.«s744.104», "", none⟩⟩,
  ⟨⟨«s836-071-0450», "3", some 12⟩, ⟨States.OR.Code.T744.«s744.104», "", none⟩⟩,
  ⟨⟨«s836-200-0418», "3", some 2⟩, ⟨States.OR.Code.T735.«s735.537», "", none⟩⟩,
  ⟨⟨«s836-200-0630», "", none⟩, ⟨«s836-200-0630», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T836.Coarse0
