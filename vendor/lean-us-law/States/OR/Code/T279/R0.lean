import States.OR.Code.T171.S0
import States.OR.Code.T190.S0
import States.OR.Code.T279.S0
import States.OR.Code.T279A.S0
import States.OR.Code.T279C.S0
import States.OR.Code.T65.S0

namespace States.OR.Code.T279.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s279.835», "", none⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.835», "6/c", some 8⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.840», "", none⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.840», "", none⟩, ⟨T279A.«s279A.025», "4", some 54⟩⟩,
  ⟨⟨«s279.840», "", none⟩, ⟨T279C.«s279C.335», "", none⟩⟩,
  ⟨⟨«s279.845», "1/c", some 3⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.845», "1/c", some 3⟩, ⟨T279A.«s279A.025», "4", some 54⟩⟩,
  ⟨⟨«s279.845», "1/c", some 3⟩, ⟨T279C.«s279C.335», "", none⟩⟩,
  ⟨⟨«s279.845», "1/d", some 4⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.845», "2", some 5⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.845», "2", some 5⟩, ⟨T279A.«s279A.025», "4", some 54⟩⟩,
  ⟨⟨«s279.845», "2", some 5⟩, ⟨T279C.«s279C.335», "", none⟩⟩,
  ⟨⟨«s279.850», "1/a", some 1⟩, ⟨«s279.845», "", none⟩⟩,
  ⟨⟨«s279.850», "1/a", some 1⟩, ⟨«s279.850», "1/b", some 2⟩⟩,
  ⟨⟨«s279.850», "1/a", some 1⟩, ⟨«s279.850», "1/c", some 5⟩⟩,
  ⟨⟨«s279.850», "1/b", some 2⟩, ⟨«s279.850», "1/a", some 1⟩⟩,
  ⟨⟨«s279.850», "2/a", some 11⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.850», "2/b", some 12⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.850», "2/b/A", some 13⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.850», "3", some 15⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.850», "3", some 15⟩, ⟨T279A.«s279A.025», "4", some 54⟩⟩,
  ⟨⟨«s279.850», "3", some 15⟩, ⟨T279C.«s279C.335», "", none⟩⟩,
  ⟨⟨«s279.853», "1/a", some 1⟩, ⟨«s279.850», "", none⟩⟩,
  ⟨⟨«s279.853», "1/b", some 2⟩, ⟨«s279.853», "1/a", some 1⟩⟩,
  ⟨⟨«s279.853», "2", some 3⟩, ⟨«s279.853», "1", some 0⟩⟩,
  ⟨⟨«s279.855», "", none⟩, ⟨T279A.«s279A.140», "", none⟩⟩,
  ⟨⟨«s279.855», "", none⟩, ⟨T279A.«s279A.250», "", none⟩⟩,
  ⟨⟨«s279.855», "1", some 0⟩, ⟨«s279.835», "", none⟩⟩,
  ⟨⟨«s279.855», "1", some 0⟩, ⟨T279A.«s279A.025», "4", some 54⟩⟩,
  ⟨⟨«s279.855», "1", some 0⟩, ⟨T279C.«s279C.335», "", none⟩⟩,
  ⟨⟨«s279.855», "3", some 2⟩, ⟨T65.«s65.001», "", none⟩⟩,
  ⟨⟨«s279.855», "3", some 2⟩, ⟨T171.«s171.133», "", none⟩⟩,
  ⟨⟨«s279.855», "3", some 2⟩, ⟨T190.«s190.003», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T279.Refs0
