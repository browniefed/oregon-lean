import States.OR.Code.T171.S0
import States.OR.Code.T185.S0
import States.OR.Code.T292.S0
import States.OR.Code.T410.S0
import States.OR.Const.TIII.S0

namespace States.OR.Code.T185.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s185.010», "3", some 2⟩, ⟨«s185.010», "2", some 1⟩⟩,
  ⟨⟨«s185.020», "", none⟩, ⟨«s185.005», "", none⟩⟩,
  ⟨⟨«s185.110», "", none⟩, ⟨«s185.110», "", none⟩⟩,
  ⟨⟨«s185.130», "3", some 2⟩, ⟨«s185.110», "3", some 2⟩⟩,
  ⟨⟨«s185.200», "", none⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s185.225», "", none⟩, ⟨T410.«s410.740», "", none⟩⟩,
  ⟨⟨«s185.230», "2", some 1⟩, ⟨«s185.230», "1", some 0⟩⟩,
  ⟨⟨«s185.320», "1", some 0⟩, ⟨States.OR.Const.TIII.«s4», "", none⟩⟩,
  ⟨⟨«s185.320», "6", some 5⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s185.320», "7", some 6⟩, ⟨T171.«s171.072», "", none⟩⟩,
  ⟨⟨«s185.330», "", none⟩, ⟨«s185.310», "", none⟩⟩,
  ⟨⟨«s185.420», "1", some 0⟩, ⟨States.OR.Const.TIII.«s4», "", none⟩⟩,
  ⟨⟨«s185.420», "6", some 5⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s185.420», "7", some 6⟩, ⟨T171.«s171.072», "", none⟩⟩,
  ⟨⟨«s185.430», "", none⟩, ⟨«s185.410», "", none⟩⟩,
  ⟨⟨«s185.510», "2", some 1⟩, ⟨«s185.510», "", none⟩⟩,
  ⟨⟨«s185.520», "1", some 0⟩, ⟨States.OR.Const.TIII.«s4», "", none⟩⟩,
  ⟨⟨«s185.550», "1", some 0⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s185.550», "2", some 1⟩, ⟨T171.«s171.072», "", none⟩⟩,
  ⟨⟨«s185.610», "1", some 0⟩, ⟨T171.«s171.562», "", none⟩⟩,
  ⟨⟨«s185.610», "1", some 0⟩, ⟨T171.«s171.565», "", none⟩⟩,
  ⟨⟨«s185.610», "5/b", some 6⟩, ⟨«s185.620», "", none⟩⟩,
  ⟨⟨«s185.610», "6", some 7⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s185.610», "7", some 8⟩, ⟨T171.«s171.072», "", none⟩⟩,
  ⟨⟨«s185.620», "1/i", some 9⟩, ⟨«s185.620», "1/c", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T185.Refs0
