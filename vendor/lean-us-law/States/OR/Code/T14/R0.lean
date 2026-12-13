import States.OR.Code.T14.S0
import States.OR.Code.T174.S0
import States.OR.Code.T192.S0
import States.OR.Code.T2.S0
import States.OR.Code.T3.S0
import States.OR.Code.T34.S0

namespace States.OR.Code.T14.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s14.060», "", none⟩, ⟨«s14.040», "", none⟩⟩,
  ⟨⟨«s14.120», "", none⟩, ⟨«s14.110», "1/a", some 1⟩⟩,
  ⟨⟨«s14.130», "", none⟩, ⟨«s14.110», "", none⟩⟩,
  ⟨⟨«s14.165», "9", some 19⟩, ⟨T34.«s34.102», "", none⟩⟩,
  ⟨⟨«s14.165», "10/a", some 21⟩, ⟨T192.«s192.311», "", none⟩⟩,
  ⟨⟨«s14.175», "", none⟩, ⟨T174.«s174.109», "", none⟩⟩,
  ⟨⟨«s14.210», "1/b", some 2⟩, ⟨T2.«s2.111», "", none⟩⟩,
  ⟨⟨«s14.210», "1/b", some 2⟩, ⟨T2.«s2.570», "", none⟩⟩,
  ⟨⟨«s14.210», "2", some 6⟩, ⟨«s14.210», "1/c", some 3⟩⟩,
  ⟨⟨«s14.210», "2", some 6⟩, ⟨«s14.210», "1/d", some 4⟩⟩,
  ⟨⟨«s14.250», "", none⟩, ⟨«s14.250», "", none⟩⟩,
  ⟨⟨«s14.260», "1", some 0⟩, ⟨«s14.250», "", none⟩⟩,
  ⟨⟨«s14.260», "1", some 0⟩, ⟨«s14.260», "7", some 6⟩⟩,
  ⟨⟨«s14.260», "4", some 3⟩, ⟨«s14.270», "", none⟩⟩,
  ⟨⟨«s14.260», "5", some 4⟩, ⟨«s14.270», "", none⟩⟩,
  ⟨⟨«s14.260», "5", some 4⟩, ⟨T3.«s3.220», "", none⟩⟩,
  ⟨⟨«s14.260», "7/a", some 7⟩, ⟨«s14.270», "", none⟩⟩,
  ⟨⟨«s14.260», "7/a", some 7⟩, ⟨«s14.260», "1", some 0⟩⟩,
  ⟨⟨«s14.260», "7/b/B", some 10⟩, ⟨«s14.270», "", none⟩⟩,
  ⟨⟨«s14.260», "7/b/B", some 10⟩, ⟨«s14.260», "1", some 0⟩⟩,
  ⟨⟨«s14.260», "7/c", some 11⟩, ⟨«s14.260», "1", some 0⟩⟩,
  ⟨⟨«s14.275», "", none⟩, ⟨«s14.210», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T14.Refs0
