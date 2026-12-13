import States.OR.Admin.T150.S0
import States.OR.Admin.T150.S1
import States.OR.Admin.T150.S2
import States.OR.Admin.T150.S3
import States.OR.Code.T314.S0
import States.OR.Code.T316.S0
import States.OR.Code.T316.S1
import States.OR.Code.T317.S0
import States.OR.Const.TXI.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T150.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s150-294-0310», "1/f", some 6⟩, ⟨States.OR.Const.TXI.«s11», "", none⟩⟩,
  ⟨⟨«s150-305-0062», "1", some 0⟩, ⟨States.OR.Code.T316.«s316.202», "", none⟩⟩,
  ⟨⟨«s150-305-0062», "4", some 7⟩, ⟨States.OR.Code.T316.«s316.202», "", none⟩⟩,
  ⟨⟨«s150-305-0062», "5", some 8⟩, ⟨States.OR.Code.T316.«s316.202», "", none⟩⟩,
  ⟨⟨«s150-305-0062», "5/a", some 9⟩, ⟨States.OR.Code.T316.«s316.202», "", none⟩⟩,
  ⟨⟨«s150-308-0010», "4/c", some 25⟩, ⟨«s150-308-0010», "", none⟩⟩,
  ⟨⟨«s150-308-0030», "3/c", some 6⟩, ⟨«s150-308-0030», "", none⟩⟩,
  ⟨⟨«s150-309-0130», "5", some 7⟩, ⟨«s150-309-0130», "", none⟩⟩,
  ⟨⟨«s150-314-0224», "4", some 6⟩, ⟨States.OR.Code.T314.«s314.410», "", none⟩⟩,
  ⟨⟨«s150-314-0353», "3/b/C", some 26⟩, ⟨«s150-314-0353», "", none⟩⟩,
  ⟨⟨«s150-316-0060», "6/a", some 8⟩, ⟨States.OR.Code.T316.«s316.127», "", none⟩⟩,
  ⟨⟨«s150-316-0084», "2/c", some 7⟩, ⟨States.OR.Code.T316.«s316.695», "", none⟩⟩,
  ⟨⟨«s150-316-0173», "3", some 35⟩, ⟨«s150-316-0173», "", none⟩⟩,
  ⟨⟨«s150-316-0359», "6/b/A/ii", some 41⟩, ⟨States.OR.Code.T316.«s316.202», "", none⟩⟩,
  ⟨⟨«s150-316-0359», "6/d", some 50⟩, ⟨States.OR.Code.T316.«s316.202», "", none⟩⟩,
  ⟨⟨«s150-316-0525», "4", some 3⟩, ⟨«s150-316-0525», "", none⟩⟩,
  ⟨⟨«s150-316-0585», "1", some 0⟩, ⟨States.OR.Code.T316.«s316.695», "", none⟩⟩,
  ⟨⟨«s150-317-0330», "1", some 0⟩, ⟨«s150-317-0330», "", none⟩⟩,
  ⟨⟨«s150-317-0340», "", none⟩, ⟨«s150-317-0340», "", none⟩⟩,
  ⟨⟨«s150-317-0640», "2", some 1⟩, ⟨States.OR.Code.T317.«s317.715», "", none⟩⟩,
  ⟨⟨«s150-317-0640», "3", some 2⟩, ⟨States.OR.Code.T317.«s317.715», "", none⟩⟩,
  ⟨⟨«s150-457-0420», "11", some 67⟩, ⟨States.OR.Const.TXI.«s11», "", none⟩⟩,
  ⟨⟨«s150-457-0420», "12/c", some 71⟩, ⟨States.OR.Const.TXI.«s11», "", none⟩⟩,
  ⟨⟨«s150-457-0440», "2/a", some 2⟩, ⟨«s150-457-0440», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T150.Coarse0
