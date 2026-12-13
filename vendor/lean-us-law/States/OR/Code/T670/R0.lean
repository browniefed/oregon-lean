import States.OR.Code.T174.S0
import States.OR.Code.T183.S0
import States.OR.Code.T192.S0
import States.OR.Code.T292.S0
import States.OR.Code.T314.S0
import States.OR.Code.T342.S0
import States.OR.Code.T419A.S0
import States.OR.Code.T455.S0
import States.OR.Code.T670.S0
import States.OR.Code.T671.S0

namespace States.OR.Code.T670.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s670.020», "1", some 0⟩, ⟨«s670.010», "", none⟩⟩,
  ⟨⟨«s670.020», "2", some 1⟩, ⟨«s670.010», "", none⟩⟩,
  ⟨⟨«s670.280», "2", some 3⟩, ⟨T342.«s342.143», "3", some 2⟩⟩,
  ⟨⟨«s670.280», "2", some 3⟩, ⟨T342.«s342.175», "3", some 12⟩⟩,
  ⟨⟨«s670.280», "3", some 4⟩, ⟨T342.«s342.143», "3", some 2⟩⟩,
  ⟨⟨«s670.280», "3", some 4⟩, ⟨T342.«s342.175», "3", some 12⟩⟩,
  ⟨⟨«s670.290», "1", some 0⟩, ⟨T419A.«s419A.260», "", none⟩⟩,
  ⟨⟨«s670.290», "2", some 1⟩, ⟨T419A.«s419A.260», "", none⟩⟩,
  ⟨⟨«s670.290», "3", some 2⟩, ⟨T419A.«s419A.260», "", none⟩⟩,
  ⟨⟨«s670.300», "4", some 3⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s670.304», "", none⟩, ⟨«s670.300», "", none⟩⟩,
  ⟨⟨«s670.306», "1", some 0⟩, ⟨«s670.306», "2", some 7⟩⟩,
  ⟨⟨«s670.306», "1", some 0⟩, ⟨«s670.306», "3", some 8⟩⟩,
  ⟨⟨«s670.315», "2", some 1⟩, ⟨T183.«s183.440», "", none⟩⟩,
  ⟨⟨«s670.380», "1", some 0⟩, ⟨T455.«s455.100», "", none⟩⟩,
  ⟨⟨«s670.403», "1/a", some 1⟩, ⟨«s670.400», "", none⟩⟩,
  ⟨⟨«s670.403», "1/b", some 2⟩, ⟨«s670.400», "", none⟩⟩,
  ⟨⟨«s670.403», "2", some 3⟩, ⟨T192.«s192.245», "", none⟩⟩,
  ⟨⟨«s670.406», "2/a", some 6⟩, ⟨«s670.406», "2/b", some 7⟩⟩,
  ⟨⟨«s670.406», "2/b", some 7⟩, ⟨«s670.406», "2/a", some 6⟩⟩,
  ⟨⟨«s670.600», "1/b", some 2⟩, ⟨T174.«s174.100», "", none⟩⟩,
  ⟨⟨«s670.600», "2/b", some 6⟩, ⟨«s670.600», "4", some 24⟩⟩,
  ⟨⟨«s670.600», "3", some 9⟩, ⟨«s670.600», "2/b", some 6⟩⟩,
  ⟨⟨«s670.600», "4", some 24⟩, ⟨«s670.600», "2/b", some 6⟩⟩,
  ⟨⟨«s670.600», "5/b", some 27⟩, ⟨«s670.600», "2", some 4⟩⟩,
  ⟨⟨«s670.600», "5/b", some 27⟩, ⟨«s670.600», "3", some 9⟩⟩,
  ⟨⟨«s670.600», "5/b", some 27⟩, ⟨«s670.600», "4", some 24⟩⟩,
  ⟨⟨«s670.605», "1", some 0⟩, ⟨T671.«s671.510», "", none⟩⟩,
  ⟨⟨«s670.605», "1", some 0⟩, ⟨«s670.600», "", none⟩⟩,
  ⟨⟨«s670.605», "2", some 1⟩, ⟨T671.«s671.510», "", none⟩⟩,
  ⟨⟨«s670.605», "2", some 1⟩, ⟨«s670.600», "", none⟩⟩,
  ⟨⟨«s670.610», "", none⟩, ⟨«s670.600», "", none⟩⟩,
  ⟨⟨«s670.700», "1/h", some 8⟩, ⟨«s670.700», "3", some 19⟩⟩,
  ⟨⟨«s670.700», "3", some 19⟩, ⟨T174.«s174.111», "", none⟩⟩,
  ⟨⟨«s670.700», "3", some 19⟩, ⟨«s670.700», "1/a", some 1⟩⟩,
  ⟨⟨«s670.700», "4", some 20⟩, ⟨T314.«s314.835», "", none⟩⟩,
  ⟨⟨«s670.700», "5", some 21⟩, ⟨T192.«s192.610», "", none⟩⟩,
  ⟨⟨«s670.700», "5", some 21⟩, ⟨«s670.700», "2", some 9⟩⟩,
  ⟨⟨«s670.705», "", none⟩, ⟨T192.«s192.245», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T670.Refs0
