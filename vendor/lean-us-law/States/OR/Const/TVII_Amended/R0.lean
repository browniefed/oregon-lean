import States.OR.Const.TII.S0
import States.OR.Const.TIV.S0
import States.OR.Const.TVII_Amended.S0

namespace States.OR.Const.TVII_Amended.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s1a», "", none⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s2b», "", none⟩, ⟨TIV.«s23», "", none⟩⟩,
  ⟨⟨«s5», "3", some 6⟩, ⟨«s5», "4", some 7⟩⟩,
  ⟨⟨«s5», "3", some 6⟩, ⟨«s5», "5", some 8⟩⟩,
  ⟨⟨«s8», "1", some 0⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s8», "2", some 7⟩, ⟨«s6», "", none⟩⟩,
  ⟨⟨«s8», "2", some 7⟩, ⟨«s1a», "", none⟩⟩,
  ⟨⟨«s8», "2", some 7⟩, ⟨TII.«s18», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TVII_Amended.Refs0
