import States.OR.Code.T336.S0
import States.OR.Code.T359.S0
import States.OR.Code.T446.S0
import States.OR.Code.T622.S0
import States.OR.Code.T646.S0
import States.OR.Code.T646A.S0
import States.OR.Code.T650.S0
import States.OR.Code.T698.S0
import States.OR.Code.T72.S0
import States.OR.Code.T822.S0

namespace States.OR.Code.T698.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s698.635», "", none⟩, ⟨«s698.640», "", none⟩⟩,
  ⟨⟨«s698.635», "", none⟩, ⟨«s698.650», "", none⟩⟩,
  ⟨⟨«s698.640», "1", some 0⟩, ⟨«s698.650», "", none⟩⟩,
  ⟨⟨«s698.640», "1/b", some 2⟩, ⟨T646.«s646.608», "1/v", some 22⟩⟩,
  ⟨⟨«s698.640», "1/b", some 2⟩, ⟨T336.«s336.184», "", none⟩⟩,
  ⟨⟨«s698.640», "1/b", some 2⟩, ⟨T646.«s646.605», "", none⟩⟩,
  ⟨⟨«s698.640», "1/c", some 3⟩, ⟨T72.«s72.3280», "", none⟩⟩,
  ⟨⟨«s698.650», "", none⟩, ⟨«s698.640», "", none⟩⟩,
  ⟨⟨«s698.650», "3", some 2⟩, ⟨T359.«s359.200», "", none⟩⟩,
  ⟨⟨«s698.650», "3", some 2⟩, ⟨T446.«s446.751», "", none⟩⟩,
  ⟨⟨«s698.650», "3", some 2⟩, ⟨T622.«s622.160», "", none⟩⟩,
  ⟨⟨«s698.650», "3", some 2⟩, ⟨T650.«s650.120», "", none⟩⟩,
  ⟨⟨«s698.650», "3", some 2⟩, ⟨T822.«s822.060», "", none⟩⟩,
  ⟨⟨«s698.650», "4", some 3⟩, ⟨«s698.640», "", none⟩⟩,
  ⟨⟨«s698.650», "5", some 4⟩, ⟨T646A.«s646A.100», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T698.Refs0
