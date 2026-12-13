import States.OR.Code.T136.S0
import States.OR.Code.T165.S0
import States.OR.Code.T192.S0
import States.OR.Code.T41.S0
import States.OR.Code.T42.S0
import States.OR.Code.T676.S0
import States.OR.Code.T706.S0
import States.OR.Code.T750.S0
import States.OR.Code.T801.S0
import States.OR.Code.T86A.S0

namespace States.OR.Code.T41.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s41.500», "", none⟩, ⟨«s41.500», "", none⟩⟩,
  ⟨⟨«s41.580», "1/h/A", some 9⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s41.580», "1/h/A", some 9⟩, ⟨T86A.«s86A.100», "", none⟩⟩,
  ⟨⟨«s41.580», "2/a", some 12⟩, ⟨«s41.580», "1/h", some 8⟩⟩,
  ⟨⟨«s41.580», "2/b", some 13⟩, ⟨«s41.580», "1/h", some 8⟩⟩,
  ⟨⟨«s41.580», "2/c", some 14⟩, ⟨«s41.580», "1/h", some 8⟩⟩,
  ⟨⟨«s41.580», "3/a", some 16⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s41.580», "3/a", some 16⟩, ⟨T86A.«s86A.100», "", none⟩⟩,
  ⟨⟨«s41.580», "3/a", some 16⟩, ⟨«s41.580», "1/h", some 8⟩⟩,
  ⟨⟨«s41.580», "3/b", some 17⟩, ⟨«s41.580», "3/a", some 16⟩⟩,
  ⟨⟨«s41.675», "1", some 0⟩, ⟨T750.«s750.005», "", none⟩⟩,
  ⟨⟨«s41.675», "1", some 0⟩, ⟨«s41.685», "", none⟩⟩,
  ⟨⟨«s41.675», "2", some 1⟩, ⟨«s41.675», "3", some 2⟩⟩,
  ⟨⟨«s41.675», "4", some 3⟩, ⟨«s41.675», "1", some 0⟩⟩,
  ⟨⟨«s41.675», "5", some 4⟩, ⟨«s41.675», "1", some 0⟩⟩,
  ⟨⟨«s41.675», "6", some 5⟩, ⟨«s41.675», "3", some 2⟩⟩,
  ⟨⟨«s41.685», "1", some 0⟩, ⟨T192.«s192.311», "", none⟩⟩,
  ⟨⟨«s41.685», "1", some 0⟩, ⟨T676.«s676.175», "", none⟩⟩,
  ⟨⟨«s41.685», "2", some 1⟩, ⟨T676.«s676.175», "", none⟩⟩,
  ⟨⟨«s41.740», "", none⟩, ⟨T42.«s42.220», "", none⟩⟩,
  ⟨⟨«s41.905», "", none⟩, ⟨T801.«s801.545», "", none⟩⟩,
  ⟨⟨«s41.910», "1", some 0⟩, ⟨T165.«s165.540», "", none⟩⟩,
  ⟨⟨«s41.910», "1", some 0⟩, ⟨T165.«s165.540», "5/d/B", some 25⟩⟩,
  ⟨⟨«s41.910», "2", some 1⟩, ⟨T165.«s165.540», "2/a", some 7⟩⟩,
  ⟨⟨«s41.930», "", none⟩, ⟨T136.«s136.447», "", none⟩⟩,
  ⟨⟨«s41.945», "", none⟩, ⟨«s41.930», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T41.Refs0
