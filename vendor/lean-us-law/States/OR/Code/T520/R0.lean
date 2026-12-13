import States.OR.Code.T153.S0
import States.OR.Code.T174.S0
import States.OR.Code.T192.S0
import States.OR.Code.T274.S0
import States.OR.Code.T516.S0
import States.OR.Code.T520.S0
import States.OR.Code.T59.S0
import States.OR.Code.T772.S0

namespace States.OR.Code.T520.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s520.005», "3", some 2⟩, ⟨«s520.005», "5", some 4⟩⟩,
  ⟨⟨«s520.005», "6", some 5⟩, ⟨T174.«s174.109», "", none⟩⟩,
  ⟨⟨«s520.005», "12", some 11⟩, ⟨«s520.260», "", none⟩⟩,
  ⟨⟨«s520.005», "12", some 11⟩, ⟨«s520.230», "2", some 1⟩⟩,
  ⟨⟨«s520.017», "3", some 8⟩, ⟨T516.«s516.070», "", none⟩⟩,
  ⟨⟨«s520.025», "1", some 0⟩, ⟨«s520.095», "1", some 0⟩⟩,
  ⟨⟨«s520.025», "2", some 1⟩, ⟨«s520.017», "", none⟩⟩,
  ⟨⟨«s520.025», "2", some 1⟩, ⟨«s520.025», "3", some 2⟩⟩,
  ⟨⟨«s520.027», "1", some 0⟩, ⟨«s520.017», "", none⟩⟩,
  ⟨⟨«s520.027», "2", some 1⟩, ⟨T192.«s192.345», "", none⟩⟩,
  ⟨⟨«s520.027», "2", some 1⟩, ⟨T192.«s192.311», "", none⟩⟩,
  ⟨⟨«s520.035», "", none⟩, ⟨«s520.005», "", none⟩⟩,
  ⟨⟨«s520.055», "1", some 0⟩, ⟨T274.«s274.705», "", none⟩⟩,
  ⟨⟨«s520.055», "2", some 1⟩, ⟨T274.«s274.705», "", none⟩⟩,
  ⟨⟨«s520.095», "18", some 17⟩, ⟨«s520.027», "", none⟩⟩,
  ⟨⟨«s520.095», "19", some 18⟩, ⟨T274.«s274.705», "", none⟩⟩,
  ⟨⟨«s520.097», "1", some 0⟩, ⟨T192.«s192.345», "", none⟩⟩,
  ⟨⟨«s520.097», "1", some 0⟩, ⟨T192.«s192.311», "", none⟩⟩,
  ⟨⟨«s520.097», "2", some 1⟩, ⟨«s520.097», "1", some 0⟩⟩,
  ⟨⟨«s520.230», "1", some 0⟩, ⟨T59.«s59.005», "", none⟩⟩,
  ⟨⟨«s520.230», "1", some 0⟩, ⟨T59.«s59.710», "", none⟩⟩,
  ⟨⟨«s520.230», "1", some 0⟩, ⟨T59.«s59.991», "", none⟩⟩,
  ⟨⟨«s520.230», "1", some 0⟩, ⟨T59.«s59.995», "", none⟩⟩,
  ⟨⟨«s520.230», "2", some 1⟩, ⟨T59.«s59.005», "", none⟩⟩,
  ⟨⟨«s520.230», "2", some 1⟩, ⟨T59.«s59.710», "", none⟩⟩,
  ⟨⟨«s520.230», "2", some 1⟩, ⟨T59.«s59.991», "", none⟩⟩,
  ⟨⟨«s520.230», "2", some 1⟩, ⟨T59.«s59.995», "", none⟩⟩,
  ⟨⟨«s520.240», "1", some 0⟩, ⟨T274.«s274.705», "", none⟩⟩,
  ⟨⟨«s520.270», "", none⟩, ⟨«s520.260», "", none⟩⟩,
  ⟨⟨«s520.280», "1", some 0⟩, ⟨«s520.270», "3", some 2⟩⟩,
  ⟨⟨«s520.290», "1/a", some 1⟩, ⟨«s520.270», "", none⟩⟩,
  ⟨⟨«s520.290», "2", some 3⟩, ⟨«s520.290», "1", some 0⟩⟩,
  ⟨⟨«s520.320», "3", some 2⟩, ⟨«s520.260», "", none⟩⟩,
  ⟨⟨«s520.320», "3", some 2⟩, ⟨«s520.230», "2", some 1⟩⟩,
  ⟨⟨«s520.350», "2", some 1⟩, ⟨«s520.340», "", none⟩⟩,
  ⟨⟨«s520.350», "2", some 1⟩, ⟨T772.«s772.610», "", none⟩⟩,
  ⟨⟨«s520.991», "", none⟩, ⟨T153.«s153.022», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T520.Refs0
