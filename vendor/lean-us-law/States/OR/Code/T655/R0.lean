import States.OR.Code.T144.S0
import States.OR.Code.T278.S0
import States.OR.Code.T419A.S0
import States.OR.Code.T420.S0
import States.OR.Code.T421.S0
import States.OR.Code.T653.S0
import States.OR.Code.T655.S0
import States.OR.Code.T656.S0
import States.OR.Code.T656.S1
import States.OR.Const.TI.S0

namespace States.OR.Code.T655.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s655.505», "", none⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.505», "3/a", some 3⟩, ⟨T421.«s421.305», "", none⟩⟩,
  ⟨⟨«s655.505», "3/a", some 3⟩, ⟨T421.«s421.312», "", none⟩⟩,
  ⟨⟨«s655.505», "3/b", some 4⟩, ⟨T421.«s421.450», "", none⟩⟩,
  ⟨⟨«s655.505», "3/c", some 5⟩, ⟨T144.«s144.410», "", none⟩⟩,
  ⟨⟨«s655.505», "3/d", some 6⟩, ⟨T420.«s420.011», "", none⟩⟩,
  ⟨⟨«s655.505», "3/e", some 7⟩, ⟨T420.«s420.240», "", none⟩⟩,
  ⟨⟨«s655.505», "3/f", some 8⟩, ⟨States.OR.Const.TI.«s41», "", none⟩⟩,
  ⟨⟨«s655.505», "8", some 19⟩, ⟨T656.«s656.005», "", none⟩⟩,
  ⟨⟨«s655.510», "1", some 0⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.510», "3/d", some 10⟩, ⟨T419A.«s419A.004», "", none⟩⟩,
  ⟨⟨«s655.510», "4", some 11⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.510», "4", some 11⟩, ⟨T144.«s144.420», "", none⟩⟩,
  ⟨⟨«s655.510», "4", some 11⟩, ⟨T420.«s420.240», "", none⟩⟩,
  ⟨⟨«s655.515», "", none⟩, ⟨«s655.510», "", none⟩⟩,
  ⟨⟨«s655.515», "3", some 2⟩, ⟨T278.«s278.425», "", none⟩⟩,
  ⟨⟨«s655.515», "4", some 3⟩, ⟨T420.«s420.005», "", none⟩⟩,
  ⟨⟨«s655.520», "1", some 0⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.520», "2", some 1⟩, ⟨«s655.515», "", none⟩⟩,
  ⟨⟨«s655.520», "3", some 2⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.525», "", none⟩, ⟨T656.«s656.283», "", none⟩⟩,
  ⟨⟨«s655.530», "", none⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.535», "", none⟩, ⟨T278.«s278.435», "", none⟩⟩,
  ⟨⟨«s655.540», "1", some 0⟩, ⟨T278.«s278.425», "", none⟩⟩,
  ⟨⟨«s655.540», "1", some 0⟩, ⟨T278.«s278.435», "", none⟩⟩,
  ⟨⟨«s655.540», "2", some 1⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.545», "", none⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.550», "", none⟩, ⟨«s655.505», "", none⟩⟩,
  ⟨⟨«s655.605», "", none⟩, ⟨«s655.605», "", none⟩⟩,
  ⟨⟨«s655.605», "", none⟩, ⟨«s655.615», "", none⟩⟩,
  ⟨⟨«s655.605», "5", some 4⟩, ⟨T656.«s656.752», "", none⟩⟩,
  ⟨⟨«s655.615», "3", some 2⟩, ⟨T653.«s653.010», "", none⟩⟩,
  ⟨⟨«s655.615», "3", some 2⟩, ⟨T653.«s653.991», "", none⟩⟩,
  ⟨⟨«s655.615», "4", some 3⟩, ⟨T656.«s656.156», "", none⟩⟩,
  ⟨⟨«s655.615», "4", some 3⟩, ⟨T656.«s656.202», "", none⟩⟩,
  ⟨⟨«s655.615», "4", some 3⟩, ⟨«s655.615», "2", some 1⟩⟩,
  ⟨⟨«s655.615», "5", some 4⟩, ⟨T656.«s656.576», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T655.Refs0
