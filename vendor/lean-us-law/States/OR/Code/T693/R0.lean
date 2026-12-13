import States.OR.Code.T174.S0
import States.OR.Code.T183.S0
import States.OR.Code.T292.S0
import States.OR.Code.T316.S0
import States.OR.Code.T447.S0
import States.OR.Code.T455.S0
import States.OR.Code.T479.S0
import States.OR.Code.T660.S0
import States.OR.Code.T693.S0
import States.OR.Code.T705.S0
import States.OR.Const.TIII.S0

namespace States.OR.Code.T693.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s693.010», "1", some 0⟩, ⟨T660.«s660.002», "", none⟩⟩,
  ⟨⟨«s693.010», "4", some 3⟩, ⟨T447.«s447.010», "", none⟩⟩,
  ⟨⟨«s693.010», "5", some 4⟩, ⟨T447.«s447.010», "", none⟩⟩,
  ⟨⟨«s693.020», "1", some 0⟩, ⟨«s693.020», "2", some 10⟩⟩,
  ⟨⟨«s693.020», "1/a", some 1⟩, ⟨T447.«s447.010», "", none⟩⟩,
  ⟨⟨«s693.020», "1/d", some 4⟩, ⟨T447.«s447.010», "", none⟩⟩,
  ⟨⟨«s693.020», "1/e/B", some 7⟩, ⟨T316.«s316.162», "", none⟩⟩,
  ⟨⟨«s693.020», "1/f", some 8⟩, ⟨T455.«s455.312», "1", some 0⟩⟩,
  ⟨⟨«s693.020», "1/g", some 9⟩, ⟨T174.«s174.101», "", none⟩⟩,
  ⟨⟨«s693.020», "2", some 10⟩, ⟨«s693.020», "1/a", some 1⟩⟩,
  ⟨⟨«s693.020», "4", some 12⟩, ⟨T447.«s447.010», "", none⟩⟩,
  ⟨⟨«s693.020», "4", some 12⟩, ⟨«s693.020», "1/d", some 4⟩⟩,
  ⟨⟨«s693.025», "2", some 1⟩, ⟨«s693.025», "1", some 0⟩⟩,
  ⟨⟨«s693.025», "3", some 2⟩, ⟨«s693.025», "1", some 0⟩⟩,
  ⟨⟨«s693.025», "3", some 2⟩, ⟨«s693.025», "2", some 1⟩⟩,
  ⟨⟨«s693.025», "4", some 5⟩, ⟨«s693.992», "", none⟩⟩,
  ⟨⟨«s693.025», "4", some 5⟩, ⟨«s693.025», "1", some 0⟩⟩,
  ⟨⟨«s693.025», "5", some 6⟩, ⟨«s693.992», "", none⟩⟩,
  ⟨⟨«s693.025», "5", some 6⟩, ⟨«s693.025», "1", some 0⟩⟩,
  ⟨⟨«s693.030», "2", some 1⟩, ⟨T447.«s447.010», "", none⟩⟩,
  ⟨⟨«s693.030», "2/b", some 3⟩, ⟨T660.«s660.002», "", none⟩⟩,
  ⟨⟨«s693.060», "2", some 1⟩, ⟨T455.«s455.117», "", none⟩⟩,
  ⟨⟨«s693.060», "3", some 2⟩, ⟨«s693.135», "", none⟩⟩,
  ⟨⟨«s693.095», "2", some 1⟩, ⟨T455.«s455.117», "", none⟩⟩,
  ⟨⟨«s693.095», "3", some 2⟩, ⟨«s693.135», "", none⟩⟩,
  ⟨⟨«s693.103», "1/b", some 2⟩, ⟨«s693.135», "", none⟩⟩,
  ⟨⟨«s693.103», "3/a", some 5⟩, ⟨T479.«s479.630», "12", some 49⟩⟩,
  ⟨⟨«s693.103», "3/c", some 7⟩, ⟨«s693.103», "1", some 0⟩⟩,
  ⟨⟨«s693.105», "3", some 2⟩, ⟨T183.«s183.605», "", none⟩⟩,
  ⟨⟨«s693.115», "1", some 0⟩, ⟨States.OR.Const.TIII.«s4», "", none⟩⟩,
  ⟨⟨«s693.115», "4", some 10⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s693.165», "", none⟩, ⟨T447.«s447.010», "", none⟩⟩,
  ⟨⟨«s693.165», "", none⟩, ⟨T447.«s447.992», "", none⟩⟩,
  ⟨⟨«s693.165», "", none⟩, ⟨T455.«s455.895», "1/a", some 1⟩⟩,
  ⟨⟨«s693.165», "", none⟩, ⟨T705.«s705.145», "", none⟩⟩,
  ⟨⟨«s693.180», "", none⟩, ⟨T447.«s447.010», "", none⟩⟩,
  ⟨⟨«s693.992», "", none⟩, ⟨T455.«s455.895», "", none⟩⟩,
  ⟨⟨«s693.994», "", none⟩, ⟨T447.«s447.065», "", none⟩⟩,
  ⟨⟨«s693.994», "", none⟩, ⟨«s693.111», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T693.Refs0
