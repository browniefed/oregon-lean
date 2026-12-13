import States.OR.Code.T112.S0
import States.OR.Code.T194.S0
import States.OR.Code.T40.S0
import States.OR.Code.T42.S0
import States.OR.Code.T807.S0

namespace States.OR.Code.T42.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s42.125», "1", some 0⟩, ⟨T40.«s40.510», "1/a", some 1⟩⟩,
  ⟨⟨«s42.125», "2/a", some 2⟩, ⟨«s42.110», "", none⟩⟩,
  ⟨⟨«s42.141», "4", some 13⟩, ⟨«s42.141», "3/a", some 5⟩⟩,
  ⟨⟨«s42.141», "4/a", some 14⟩, ⟨T807.«s807.400», "", none⟩⟩,
  ⟨⟨«s42.141», "5/a", some 17⟩, ⟨«s42.141», "3/d", some 11⟩⟩,
  ⟨⟨«s42.141», "5/a", some 17⟩, ⟨«s42.141», "3/e", some 12⟩⟩,
  ⟨⟨«s42.141», "5/b", some 18⟩, ⟨«s42.141», "3/d", some 11⟩⟩,
  ⟨⟨«s42.141», "5/c", some 19⟩, ⟨«s42.141», "3/e", some 12⟩⟩,
  ⟨⟨«s42.141», "6", some 20⟩, ⟨«s42.141», "3", some 4⟩⟩,
  ⟨⟨«s42.141», "7/a", some 22⟩, ⟨«s42.141», "3", some 4⟩⟩,
  ⟨⟨«s42.141», "7/b", some 23⟩, ⟨«s42.141», "7/a", some 22⟩⟩,
  ⟨⟨«s42.141», "7/b/A", some 24⟩, ⟨T194.«s194.215», "", none⟩⟩,
  ⟨⟨«s42.141», "7/b/B", some 25⟩, ⟨T112.«s112.232», "", none⟩⟩,
  ⟨⟨«s42.141», "7/b/B", some 25⟩, ⟨T112.«s112.235», "", none⟩⟩,
  ⟨⟨«s42.141», "8", some 27⟩, ⟨T112.«s112.238», "", none⟩⟩,
  ⟨⟨«s42.141», "8", some 27⟩, ⟨T112.«s112.235», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T42.Refs0
