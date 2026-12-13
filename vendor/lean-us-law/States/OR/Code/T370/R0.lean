import States.OR.Code.T250.S0
import States.OR.Code.T370.S0

namespace States.OR.Code.T370.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s370.020», "1", some 0⟩, ⟨«s370.010», "", none⟩⟩,
  ⟨⟨«s370.031», "1", some 0⟩, ⟨«s370.010», "", none⟩⟩,
  ⟨⟨«s370.031», "2", some 3⟩, ⟨T250.«s250.165», "", none⟩⟩,
  ⟨⟨«s370.031», "3", some 4⟩, ⟨T250.«s250.155», "", none⟩⟩,
  ⟨⟨«s370.031», "3", some 4⟩, ⟨T250.«s250.165», "", none⟩⟩,
  ⟨⟨«s370.031», "3", some 4⟩, ⟨«s370.031», "2", some 3⟩⟩,
  ⟨⟨«s370.031», "5", some 8⟩, ⟨«s370.031», "4", some 5⟩⟩,
  ⟨⟨«s370.120», "", none⟩, ⟨«s370.031», "", none⟩⟩,
  ⟨⟨«s370.130», "", none⟩, ⟨«s370.031», "", none⟩⟩,
  ⟨⟨«s370.140», "", none⟩, ⟨«s370.130», "", none⟩⟩,
  ⟨⟨«s370.150», "", none⟩, ⟨«s370.031», "", none⟩⟩,
  ⟨⟨«s370.150», "", none⟩, ⟨«s370.120», "", none⟩⟩,
  ⟨⟨«s370.150», "", none⟩, ⟨«s370.130», "", none⟩⟩,
  ⟨⟨«s370.150», "", none⟩, ⟨«s370.170», "", none⟩⟩,
  ⟨⟨«s370.150», "", none⟩, ⟨«s370.200», "", none⟩⟩,
  ⟨⟨«s370.160», "", none⟩, ⟨«s370.150», "", none⟩⟩,
  ⟨⟨«s370.240», "1", some 0⟩, ⟨«s370.031», "", none⟩⟩,
  ⟨⟨«s370.240», "1", some 0⟩, ⟨«s370.120», "", none⟩⟩,
  ⟨⟨«s370.240», "1", some 0⟩, ⟨«s370.130», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T370.Refs0
