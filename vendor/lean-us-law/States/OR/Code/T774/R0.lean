import States.OR.Code.T192.S0
import States.OR.Code.T279.S0
import States.OR.Code.T283.S0
import States.OR.Code.T65.S0
import States.OR.Code.T774.S0

namespace States.OR.Code.T774.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s774.030», "2", some 1⟩, ⟨T65.«s65.077», "", none⟩⟩,
  ⟨⟨«s774.040», "2", some 1⟩, ⟨T192.«s192.311», "", none⟩⟩,
  ⟨⟨«s774.060», "", none⟩, ⟨T65.«s65.354», "", none⟩⟩,
  ⟨⟨«s774.110», "", none⟩, ⟨T192.«s192.660», "", none⟩⟩,
  ⟨⟨«s774.130», "1", some 0⟩, ⟨«s774.120», "", none⟩⟩,
  ⟨⟨«s774.190», "1", some 0⟩, ⟨T279.«s279.835», "", none⟩⟩,
  ⟨⟨«s774.190», "1", some 0⟩, ⟨T283.«s283.085», "", none⟩⟩,
  ⟨⟨«s774.990», "", none⟩, ⟨«s774.120», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T774.Refs0
