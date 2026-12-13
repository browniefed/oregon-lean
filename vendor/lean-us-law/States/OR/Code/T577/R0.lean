import States.OR.Code.T240.S0
import States.OR.Code.T283.S0
import States.OR.Code.T291.S0
import States.OR.Code.T292.S0
import States.OR.Code.T293.S0
import States.OR.Code.T576.S0
import States.OR.Code.T577.S0
import States.OR.Code.T604.S0

namespace States.OR.Code.T577.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s577.120», "2/b", some 6⟩, ⟨«s577.120», "2/a", some 5⟩⟩,
  ⟨⟨«s577.210», "5", some 12⟩, ⟨«s577.220», "3", some 2⟩⟩,
  ⟨⟨«s577.270», "2", some 1⟩, ⟨«s577.270», "1", some 0⟩⟩,
  ⟨⟨«s577.290», "2", some 7⟩, ⟨T576.«s576.304», "", none⟩⟩,
  ⟨⟨«s577.290», "2", some 7⟩, ⟨«s577.290», "1", some 0⟩⟩,
  ⟨⟨«s577.295», "1", some 0⟩, ⟨T576.«s576.416», "", none⟩⟩,
  ⟨⟨«s577.295», "2", some 1⟩, ⟨T576.«s576.375», "", none⟩⟩,
  ⟨⟨«s577.295», "2", some 1⟩, ⟨T576.«s576.420», "", none⟩⟩,
  ⟨⟨«s577.295», "2", some 1⟩, ⟨T576.«s576.440», "", none⟩⟩,
  ⟨⟨«s577.295», "2", some 1⟩, ⟨T576.«s576.445», "", none⟩⟩,
  ⟨⟨«s577.320», "1", some 0⟩, ⟨T576.«s576.307», "", none⟩⟩,
  ⟨⟨«s577.320», "2", some 1⟩, ⟨«s577.320», "1", some 0⟩⟩,
  ⟨⟨«s577.330», "", none⟩, ⟨T576.«s576.051», "", none⟩⟩,
  ⟨⟨«s577.330», "", none⟩, ⟨T283.«s283.110», "", none⟩⟩,
  ⟨⟨«s577.340», "", none⟩, ⟨T291.«s291.026», "", none⟩⟩,
  ⟨⟨«s577.340», "", none⟩, ⟨T291.«s291.201», "", none⟩⟩,
  ⟨⟨«s577.340», "", none⟩, ⟨T291.«s291.232», "", none⟩⟩,
  ⟨⟨«s577.340», "", none⟩, ⟨T291.«s291.322», "", none⟩⟩,
  ⟨⟨«s577.340», "", none⟩, ⟨T292.«s292.210», "", none⟩⟩,
  ⟨⟨«s577.340», "", none⟩, ⟨T293.«s293.260», "", none⟩⟩,
  ⟨⟨«s577.340», "", none⟩, ⟨T293.«s293.295», "", none⟩⟩,
  ⟨⟨«s577.340», "", none⟩, ⟨T293.«s293.590», "", none⟩⟩,
  ⟨⟨«s577.345», "1", some 0⟩, ⟨T240.«s240.235», "", none⟩⟩,
  ⟨⟨«s577.512», "1", some 0⟩, ⟨T604.«s604.066», "3", some 5⟩⟩,
  ⟨⟨«s577.512», "2", some 1⟩, ⟨«s577.295», "", none⟩⟩,
  ⟨⟨«s577.512», "2", some 1⟩, ⟨«s577.532», "", none⟩⟩,
  ⟨⟨«s577.512», "2", some 1⟩, ⟨«s577.512», "1", some 0⟩⟩,
  ⟨⟨«s577.512», "3", some 2⟩, ⟨«s577.512», "1", some 0⟩⟩,
  ⟨⟨«s577.512», "3", some 2⟩, ⟨«s577.512», "2", some 1⟩⟩,
  ⟨⟨«s577.512», "4", some 5⟩, ⟨T604.«s604.066», "", none⟩⟩,
  ⟨⟨«s577.512», "4", some 5⟩, ⟨«s577.512», "1", some 0⟩⟩,
  ⟨⟨«s577.512», "4", some 5⟩, ⟨«s577.512», "2", some 1⟩⟩,
  ⟨⟨«s577.512», "7", some 18⟩, ⟨T576.«s576.325», "", none⟩⟩,
  ⟨⟨«s577.520», "1", some 0⟩, ⟨«s577.512», "", none⟩⟩,
  ⟨⟨«s577.525», "", none⟩, ⟨T293.«s293.240», "", none⟩⟩,
  ⟨⟨«s577.525», "", none⟩, ⟨T293.«s293.245», "", none⟩⟩,
  ⟨⟨«s577.532», "", none⟩, ⟨«s577.512», "2", some 1⟩⟩,
  ⟨⟨«s577.532», "4", some 3⟩, ⟨«s577.290», "1/c", some 3⟩⟩,
  ⟨⟨«s577.532», "5", some 4⟩, ⟨«s577.532», "1", some 0⟩⟩,
  ⟨⟨«s577.990», "", none⟩, ⟨«s577.520», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T577.Refs0
