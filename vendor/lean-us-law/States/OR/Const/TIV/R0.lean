import States.OR.Const.TII.S0
import States.OR.Const.TIV.S0
import States.OR.Const.TV.S0
import States.OR.Const.TXVII.S0

namespace States.OR.Const.TIV.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s1», "3/c", some 10⟩, ⟨TV.«s15b», "", none⟩⟩,
  ⟨⟨«s1», "4/a", some 12⟩, ⟨«s1», "2/e", some 6⟩⟩,
  ⟨⟨«s1», "4/a", some 12⟩, ⟨«s1», "3/b", some 9⟩⟩,
  ⟨⟨«s1», "4/d", some 15⟩, ⟨TXVII.«s1», "", none⟩⟩,
  ⟨⟨«s1», "5", some 16⟩, ⟨«s1», "2", some 1⟩⟩,
  ⟨⟨«s1», "5", some 16⟩, ⟨«s1», "3", some 7⟩⟩,
  ⟨⟨«s3», "2/b", some 3⟩, ⟨«s3», "2/c", some 4⟩⟩,
  ⟨⟨«s3», "2/c", some 4⟩, ⟨«s6», "", none⟩⟩,
  ⟨⟨«s6», "1", some 0⟩, ⟨«s6», "6", some 16⟩⟩,
  ⟨⟨«s6», "2/b", some 3⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "2/b", some 3⟩, ⟨«s6», "6", some 16⟩⟩,
  ⟨⟨«s6», "2/c", some 4⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "2/d", some 5⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "2/e", some 6⟩, ⟨«s6», "6", some 16⟩⟩,
  ⟨⟨«s6», "3/a", some 8⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "3/a", some 8⟩, ⟨«s6», "6", some 16⟩⟩,
  ⟨⟨«s6», "3/c", some 10⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "3/c", some 10⟩, ⟨«s6», "6", some 16⟩⟩,
  ⟨⟨«s6», "3/d", some 11⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "3/e", some 12⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "3/f", some 13⟩, ⟨«s6», "6", some 16⟩⟩,
  ⟨⟨«s6», "5", some 15⟩, ⟨TII.«s18», "", none⟩⟩,
  ⟨⟨«s6», "6/a", some 17⟩, ⟨«s6», "6/b", some 18⟩⟩,
  ⟨⟨«s8», "1/a", some 1⟩, ⟨«s8», "1/b", some 4⟩⟩,
  ⟨⟨«s8», "1/b", some 4⟩, ⟨«s6», "", none⟩⟩,
  ⟨⟨«s8», "6", some 13⟩, ⟨«s8», "4", some 9⟩⟩,
  ⟨⟨«s8», "6", some 13⟩, ⟨«s8», "3", some 6⟩⟩,
  ⟨⟨«s8», "7/a", some 17⟩, ⟨«s8», "7/b", some 18⟩⟩,
  ⟨⟨«s8», "7/b", some 18⟩, ⟨«s6», "", none⟩⟩,
  ⟨⟨«s10», "1", some 0⟩, ⟨«s10», "3", some 4⟩⟩,
  ⟨⟨«s10», "2", some 3⟩, ⟨«s10», "1", some 0⟩⟩,
  ⟨⟨«s10», "3", some 4⟩, ⟨«s10», "1", some 0⟩⟩,
  ⟨⟨«s10a», "", none⟩, ⟨«s10», "", none⟩⟩,
  ⟨⟨«s25», "1", some 0⟩, ⟨«s25», "2", some 1⟩⟩,
  ⟨⟨«s33», "", none⟩, ⟨«s25», "", none⟩⟩,
  ⟨⟨«s33», "", none⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s34», "1", some 0⟩, ⟨«s10a», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TIV.Refs0
