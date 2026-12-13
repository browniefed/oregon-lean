import States.OR.Const.TIV.S0
import States.OR.Const.TIX.S0
import States.OR.Const.TV.S0
import States.OR.Const.TXI.S0
import States.OR.Const.TXV.S0
import States.OR.Const.TX_A.S0

namespace States.OR.Const.TX_A.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s1», "2", some 3⟩, ⟨«s1», "1", some 0⟩⟩,
  ⟨⟨«s1», "4", some 12⟩, ⟨TV.«s12», "", none⟩⟩,
  ⟨⟨«s1», "4", some 12⟩, ⟨«s1», "3", some 11⟩⟩,
  ⟨⟨«s2», "1/b", some 2⟩, ⟨TXV.«s4», "", none⟩⟩,
  ⟨⟨«s2», "2", some 3⟩, ⟨«s6», "", none⟩⟩,
  ⟨⟨«s3», "2", some 1⟩, ⟨TIV.«s12», "", none⟩⟩,
  ⟨⟨«s3», "3", some 2⟩, ⟨TIV.«s19», "", none⟩⟩,
  ⟨⟨«s3», "3", some 2⟩, ⟨«s3», "2", some 1⟩⟩,
  ⟨⟨«s3», "4", some 3⟩, ⟨TIV.«s25», "", none⟩⟩,
  ⟨⟨«s3», "4", some 3⟩, ⟨«s3», "3", some 2⟩⟩,
  ⟨⟨«s3», "5", some 4⟩, ⟨TIX.«s1a», "", none⟩⟩,
  ⟨⟨«s4», "1/a", some 1⟩, ⟨TIX.«s3a», "", none⟩⟩,
  ⟨⟨«s4», "1/b", some 2⟩, ⟨«s3», "2", some 1⟩⟩,
  ⟨⟨«s4», "1/b", some 2⟩, ⟨TIX.«s14», "", none⟩⟩,
  ⟨⟨«s4», "1/c", some 3⟩, ⟨TXI.«s7», "", none⟩⟩,
  ⟨⟨«s4», "1/d", some 4⟩, ⟨TXI.«s15», "", none⟩⟩,
  ⟨⟨«s4», "1/d", some 4⟩, ⟨«s3», "3", some 2⟩⟩,
  ⟨⟨«s4», "1/e", some 5⟩, ⟨TXI.«s15», "6", some 11⟩⟩,
  ⟨⟨«s4», "1/e", some 5⟩, ⟨«s3», "3", some 2⟩⟩,
  ⟨⟨«s4», "1/f", some 6⟩, ⟨TXV.«s4», "", none⟩⟩,
  ⟨⟨«s4», "2", some 7⟩, ⟨TV.«s15b», "", none⟩⟩,
  ⟨⟨«s5», "", none⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s6», "1", some 0⟩, ⟨«s6», "2", some 1⟩⟩,
  ⟨⟨«s6», "2", some 1⟩, ⟨«s3», "3", some 2⟩⟩,
  ⟨⟨«s6», "2", some 1⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "3", some 2⟩, ⟨TV.«s15b», "", none⟩⟩,
  ⟨⟨«s6», "3", some 2⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "3", some 2⟩, ⟨«s6», "2", some 1⟩⟩,
  ⟨⟨«s6», "4", some 5⟩, ⟨«s6», "3", some 2⟩⟩,
  ⟨⟨«s6», "5", some 6⟩, ⟨«s6», "1", some 0⟩⟩,
  ⟨⟨«s6», "5", some 6⟩, ⟨«s6», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TX_A.Refs0
