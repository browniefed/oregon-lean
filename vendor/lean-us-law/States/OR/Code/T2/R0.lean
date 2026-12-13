import States.OR.Code.T1.S0
import States.OR.Code.T138.S0
import States.OR.Code.T19.S0
import States.OR.Code.T2.S0
import States.OR.Code.T282.S0
import States.OR.Code.T305.S0

namespace States.OR.Code.T2.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s2.100», "", none⟩, ⟨«s2.111», "", none⟩⟩,
  ⟨⟨«s2.111», "4", some 3⟩, ⟨«s2.111», "5", some 4⟩⟩,
  ⟨⟨«s2.150», "1", some 0⟩, ⟨T305.«s305.450», "", none⟩⟩,
  ⟨⟨«s2.150», "2/b", some 3⟩, ⟨T282.«s282.020», "", none⟩⟩,
  ⟨⟨«s2.150», "4", some 7⟩, ⟨«s2.165», "", none⟩⟩,
  ⟨⟨«s2.150», "4", some 7⟩, ⟨«s2.150», "3/b", some 6⟩⟩,
  ⟨⟨«s2.150», "6", some 11⟩, ⟨«s2.165», "", none⟩⟩,
  ⟨⟨«s2.165», "", none⟩, ⟨«s2.150», "", none⟩⟩,
  ⟨⟨«s2.516», "", none⟩, ⟨T19.«s19.405», "", none⟩⟩,
  ⟨⟨«s2.516», "", none⟩, ⟨T138.«s138.255», "", none⟩⟩,
  ⟨⟨«s2.550», "1", some 0⟩, ⟨T1.«s1.003», "", none⟩⟩,
  ⟨⟨«s2.560», "1", some 0⟩, ⟨T1.«s1.085», "2", some 1⟩⟩,
  ⟨⟨«s2.560», "4", some 3⟩, ⟨«s2.560», "3", some 2⟩⟩,
  ⟨⟨«s2.570», "2/a", some 2⟩, ⟨«s2.570», "2/b", some 3⟩⟩,
  ⟨⟨«s2.570», "4", some 5⟩, ⟨«s2.570», "5", some 6⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T2.Refs0
