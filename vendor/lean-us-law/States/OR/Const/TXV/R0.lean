import States.OR.Const.TII.S0
import States.OR.Const.TV.S0
import States.OR.Const.TXI.S0
import States.OR.Const.TXI_P.S0
import States.OR.Const.TXV.S0

namespace States.OR.Const.TXV.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s4», "1", some 0⟩, ⟨«s4», "2", some 1⟩⟩,
  ⟨⟨«s4», "1", some 0⟩, ⟨«s4», "3", some 2⟩⟩,
  ⟨⟨«s4», "1", some 0⟩, ⟨«s4», "4", some 3⟩⟩,
  ⟨⟨«s4», "1", some 0⟩, ⟨«s4», "8", some 18⟩⟩,
  ⟨⟨«s4», "1", some 0⟩, ⟨«s4», "9", some 19⟩⟩,
  ⟨⟨«s4», "4/d", some 7⟩, ⟨TXI.«s6», "", none⟩⟩,
  ⟨⟨«s4», "4/d", some 7⟩, ⟨«s4», "6", some 11⟩⟩,
  ⟨⟨«s4», "5", some 8⟩, ⟨«s4», "4/d", some 7⟩⟩,
  ⟨⟨«s4», "5/b", some 10⟩, ⟨TXI_P.«s4», "", none⟩⟩,
  ⟨⟨«s4», "6", some 11⟩, ⟨«s4», "4/d", some 7⟩⟩,
  ⟨⟨«s4», "7", some 17⟩, ⟨«s4», "6", some 11⟩⟩,
  ⟨⟨«s4a», "1", some 0⟩, ⟨«s4», "", none⟩⟩,
  ⟨⟨«s4a», "1", some 0⟩, ⟨«s4a», "2", some 5⟩⟩,
  ⟨⟨«s4a», "3", some 9⟩, ⟨«s4», "", none⟩⟩,
  ⟨⟨«s4a», "3", some 9⟩, ⟨«s4a», "2/c", some 8⟩⟩,
  ⟨⟨«s4b», "1", some 0⟩, ⟨«s4», "", none⟩⟩,
  ⟨⟨«s4b», "1", some 0⟩, ⟨«s4b», "2", some 7⟩⟩,
  ⟨⟨«s4b», "1", some 0⟩, ⟨«s4b», "3", some 12⟩⟩,
  ⟨⟨«s4b», "2", some 7⟩, ⟨«s4», "", none⟩⟩,
  ⟨⟨«s4b», "2", some 7⟩, ⟨«s4b», "1", some 0⟩⟩,
  ⟨⟨«s4b», "2/d", some 11⟩, ⟨«s4b», "2/a", some 8⟩⟩,
  ⟨⟨«s4b», "3", some 12⟩, ⟨«s4b», "2", some 7⟩⟩,
  ⟨⟨«s4b», "3/b", some 14⟩, ⟨«s4b», "3/a", some 13⟩⟩,
  ⟨⟨«s4b», "3/e", some 17⟩, ⟨«s4b», "2", some 7⟩⟩,
  ⟨⟨«s4c», "", none⟩, ⟨«s4», "", none⟩⟩,
  ⟨⟨«s4f», "1", some 0⟩, ⟨«s4», "4", some 3⟩⟩,
  ⟨⟨«s8», "", none⟩, ⟨TII.«s10», "", none⟩⟩,
  ⟨⟨«s10», "4", some 11⟩, ⟨«s10», "3/c", some 9⟩⟩,
  ⟨⟨«s10», "4", some 11⟩, ⟨«s10», "3/d", some 10⟩⟩,
  ⟨⟨«s10», "5", some 12⟩, ⟨«s10», "3", some 6⟩⟩,
  ⟨⟨«s10», "6", some 16⟩, ⟨«s10», "6/b", some 18⟩⟩,
  ⟨⟨«s10», "6", some 16⟩, ⟨«s10», "3", some 6⟩⟩,
  ⟨⟨«s10», "6", some 16⟩, ⟨«s10», "5", some 12⟩⟩,
  ⟨⟨«s10», "9", some 21⟩, ⟨«s10», "3", some 6⟩⟩,
  ⟨⟨«s10», "11", some 23⟩, ⟨TV.«s14», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXV.Refs0
