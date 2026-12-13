import States.OR.Code.T183.S0
import States.OR.Code.T706.S0
import States.OR.Code.T708A.S0
import States.OR.Code.T713.S0
import States.OR.Code.T714.S0

namespace States.OR.Code.T714.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s714.015», "", none⟩, ⟨«s714.025», "", none⟩⟩,
  ⟨⟨«s714.015», "", none⟩, ⟨«s714.995», "", none⟩⟩,
  ⟨⟨«s714.025», "2", some 3⟩, ⟨«s714.035», "", none⟩⟩,
  ⟨⟨«s714.025», "3", some 4⟩, ⟨«s714.045», "", none⟩⟩,
  ⟨⟨«s714.035», "", none⟩, ⟨«s714.025», "", none⟩⟩,
  ⟨⟨«s714.045», "1", some 0⟩, ⟨«s714.025», "", none⟩⟩,
  ⟨⟨«s714.045», "4", some 3⟩, ⟨T183.«s183.310», "", none⟩⟩,
  ⟨⟨«s714.045», "4", some 3⟩, ⟨T183.«s183.315», "", none⟩⟩,
  ⟨⟨«s714.045», "4", some 3⟩, ⟨T183.«s183.330», "", none⟩⟩,
  ⟨⟨«s714.045», "4", some 3⟩, ⟨T183.«s183.335», "", none⟩⟩,
  ⟨⟨«s714.045», "4", some 3⟩, ⟨T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s714.045», "4", some 3⟩, ⟨T183.«s183.410», "", none⟩⟩,
  ⟨⟨«s714.049», "", none⟩, ⟨«s714.025», "", none⟩⟩,
  ⟨⟨«s714.059», "", none⟩, ⟨«s714.025», "", none⟩⟩,
  ⟨⟨«s714.064», "", none⟩, ⟨«s714.025», "", none⟩⟩,
  ⟨⟨«s714.095», "3", some 2⟩, ⟨T713.«s713.010», "", none⟩⟩,
  ⟨⟨«s714.205», "2", some 1⟩, ⟨«s714.205», "3", some 2⟩⟩,
  ⟨⟨«s714.205», "2", some 1⟩, ⟨«s714.205», "1", some 0⟩⟩,
  ⟨⟨«s714.205», "3", some 2⟩, ⟨«s714.205», "2", some 1⟩⟩,
  ⟨⟨«s714.210», "1", some 0⟩, ⟨T708A.«s708A.160», "", none⟩⟩,
  ⟨⟨«s714.210», "2", some 1⟩, ⟨«s714.025», "", none⟩⟩,
  ⟨⟨«s714.280», "1", some 0⟩, ⟨«s714.280», "", none⟩⟩,
  ⟨⟨«s714.280», "2", some 1⟩, ⟨«s714.280», "", none⟩⟩,
  ⟨⟨«s714.280», "2", some 1⟩, ⟨«s714.210», "", none⟩⟩,
  ⟨⟨«s714.285», "1", some 0⟩, ⟨«s714.290», "", none⟩⟩,
  ⟨⟨«s714.285», "1", some 0⟩, ⟨«s714.295», "", none⟩⟩,
  ⟨⟨«s714.290», "1", some 0⟩, ⟨«s714.295», "", none⟩⟩,
  ⟨⟨«s714.290», "2", some 1⟩, ⟨«s714.295», "", none⟩⟩,
  ⟨⟨«s714.305», "", none⟩, ⟨«s714.280», "2", some 1⟩⟩,
  ⟨⟨«s714.305», "", none⟩, ⟨«s714.285», "", none⟩⟩,
  ⟨⟨«s714.310», "", none⟩, ⟨«s714.210», "", none⟩⟩,
  ⟨⟨«s714.315», "", none⟩, ⟨«s714.280», "", none⟩⟩,
  ⟨⟨«s714.992», "", none⟩, ⟨«s714.270», "", none⟩⟩,
  ⟨⟨«s714.995», "", none⟩, ⟨«s714.025», "", none⟩⟩,
  ⟨⟨«s714.995», "", none⟩, ⟨T706.«s706.570», "3", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T714.Refs0
