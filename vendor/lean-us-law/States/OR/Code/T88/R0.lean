import States.OR.Code.T105.S0
import States.OR.Code.T18.S0
import States.OR.Code.T407.S0
import States.OR.Code.T408.S0
import States.OR.Code.T86.S0
import States.OR.Code.T88.S0
import States.OR.Const.TXI_A.S0

namespace States.OR.Code.T88.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s88.010», "1/b", some 2⟩, ⟨T86.«s86.797», "", none⟩⟩,
  ⟨⟨«s88.010», "1/b", some 2⟩, ⟨«s88.103», "", none⟩⟩,
  ⟨⟨«s88.010», "2/b", some 6⟩, ⟨T86.«s86.756», "", none⟩⟩,
  ⟨⟨«s88.010», "3/a/A", some 9⟩, ⟨T86.«s86.736», "", none⟩⟩,
  ⟨⟨«s88.010», "3/a/B", some 10⟩, ⟨T86.«s86.726», "1/b", some 2⟩⟩,
  ⟨⟨«s88.010», "3/a/C", some 11⟩, ⟨T86.«s86.736», "1/c", some 7⟩⟩,
  ⟨⟨«s88.010», "3/a/D", some 12⟩, ⟨T407.«s407.125», "", none⟩⟩,
  ⟨⟨«s88.010», "3/a/D", some 12⟩, ⟨T86.«s86.726», "", none⟩⟩,
  ⟨⟨«s88.010», "3/b/A/i", some 15⟩, ⟨«s88.010», "3/a/A", some 9⟩⟩,
  ⟨⟨«s88.010», "3/b/A/i", some 15⟩, ⟨«s88.010», "3/a/B", some 10⟩⟩,
  ⟨⟨«s88.010», "3/b/A/i", some 15⟩, ⟨«s88.010», "3/a/D", some 12⟩⟩,
  ⟨⟨«s88.010», "3/b/A/ii", some 16⟩, ⟨«s88.010», "3/a/C", some 11⟩⟩,
  ⟨⟨«s88.010», "3/b/B", some 17⟩, ⟨«s88.010», "3/b/A", some 14⟩⟩,
  ⟨⟨«s88.010», "3/b/B", some 17⟩, ⟨«s88.010», "3/a/A", some 9⟩⟩,
  ⟨⟨«s88.010», "3/b/B", some 17⟩, ⟨«s88.010», "3/a/B", some 10⟩⟩,
  ⟨⟨«s88.010», "3/b/B", some 17⟩, ⟨«s88.010», "3/a/D", some 12⟩⟩,
  ⟨⟨«s88.010», "4", some 19⟩, ⟨T408.«s408.515», "3", some 10⟩⟩,
  ⟨⟨«s88.010», "4", some 19⟩, ⟨T408.«s408.515», "", none⟩⟩,
  ⟨⟨«s88.020», "", none⟩, ⟨«s88.010», "", none⟩⟩,
  ⟨⟨«s88.020», "", none⟩, ⟨T105.«s105.605», "", none⟩⟩,
  ⟨⟨«s88.030», "", none⟩, ⟨«s88.106», "", none⟩⟩,
  ⟨⟨«s88.040», "", none⟩, ⟨«s88.010», "", none⟩⟩,
  ⟨⟨«s88.106», "", none⟩, ⟨T18.«s18.860», "", none⟩⟩,
  ⟨⟨«s88.110», "", none⟩, ⟨«s88.120», "", none⟩⟩,
  ⟨⟨«s88.120», "1", some 0⟩, ⟨«s88.110», "", none⟩⟩,
  ⟨⟨«s88.120», "1/c", some 3⟩, ⟨«s88.110», "", none⟩⟩,
  ⟨⟨«s88.710», "", none⟩, ⟨«s88.710», "", none⟩⟩,
  ⟨⟨«s88.720», "", none⟩, ⟨T407.«s407.135», "", none⟩⟩,
  ⟨⟨«s88.740», "1", some 0⟩, ⟨«s88.710», "", none⟩⟩,
  ⟨⟨«s88.740», "1", some 0⟩, ⟨States.OR.Const.TXI_A.«s1», "", none⟩⟩,
  ⟨⟨«s88.740», "2", some 1⟩, ⟨«s88.710», "", none⟩⟩,
  ⟨⟨«s88.740», "3/a", some 3⟩, ⟨«s88.710», "", none⟩⟩,
  ⟨⟨«s88.740», "3/b", some 4⟩, ⟨«s88.710», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T88.Refs0
