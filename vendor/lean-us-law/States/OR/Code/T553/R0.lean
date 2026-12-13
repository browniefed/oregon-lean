import States.OR.Code.T174.S0
import States.OR.Code.T198.S0
import States.OR.Code.T255.S0
import States.OR.Code.T294.S0
import States.OR.Code.T308.S0
import States.OR.Code.T34.S0
import States.OR.Code.T545.S0
import States.OR.Code.T553.S0

namespace States.OR.Code.T553.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s553.010», "5", some 4⟩, ⟨T174.«s174.109», "", none⟩⟩,
  ⟨⟨«s553.020», "2", some 1⟩, ⟨«s553.020», "1", some 0⟩⟩,
  ⟨⟨«s553.035», "2", some 3⟩, ⟨T255.«s255.135», "", none⟩⟩,
  ⟨⟨«s553.090», "10", some 9⟩, ⟨«s553.510», "2", some 1⟩⟩,
  ⟨⟨«s553.090», "11", some 10⟩, ⟨«s553.510», "", none⟩⟩,
  ⟨⟨«s553.105», "2", some 1⟩, ⟨«s553.105», "1", some 0⟩⟩,
  ⟨⟨«s553.107», "", none⟩, ⟨«s553.105», "", none⟩⟩,
  ⟨⟨«s553.110», "1", some 0⟩, ⟨T174.«s174.109», "", none⟩⟩,
  ⟨⟨«s553.210», "3", some 5⟩, ⟨T198.«s198.320», "", none⟩⟩,
  ⟨⟨«s553.230», "14", some 13⟩, ⟨«s553.510», "", none⟩⟩,
  ⟨⟨«s553.250», "2", some 1⟩, ⟨T174.«s174.109», "", none⟩⟩,
  ⟨⟨«s553.270», "", none⟩, ⟨«s553.090», "4", some 3⟩⟩,
  ⟨⟨«s553.310», "1", some 0⟩, ⟨«s553.020», "", none⟩⟩,
  ⟨⟨«s553.310», "2", some 1⟩, ⟨«s553.310», "1", some 0⟩⟩,
  ⟨⟨«s553.340», "2", some 1⟩, ⟨«s553.760», "", none⟩⟩,
  ⟨⟨«s553.340», "2", some 1⟩, ⟨«s553.340», "1", some 0⟩⟩,
  ⟨⟨«s553.360», "4", some 3⟩, ⟨«s553.815», "", none⟩⟩,
  ⟨⟨«s553.510», "", none⟩, ⟨«s553.020», "", none⟩⟩,
  ⟨⟨«s553.510», "1", some 0⟩, ⟨T308.«s308.207», "", none⟩⟩,
  ⟨⟨«s553.535», "1", some 0⟩, ⟨«s553.535», "", none⟩⟩,
  ⟨⟨«s553.535», "1", some 0⟩, ⟨T545.«s545.482», "", none⟩⟩,
  ⟨⟨«s553.535», "2", some 1⟩, ⟨«s553.510», "", none⟩⟩,
  ⟨⟨«s553.535», "3", some 2⟩, ⟨T545.«s545.482», "", none⟩⟩,
  ⟨⟨«s553.535», "3", some 2⟩, ⟨T545.«s545.484», "", none⟩⟩,
  ⟨⟨«s553.535», "3", some 2⟩, ⟨T545.«s545.508», "", none⟩⟩,
  ⟨⟨«s553.570», "", none⟩, ⟨«s553.560», "", none⟩⟩,
  ⟨⟨«s553.610», "", none⟩, ⟨«s553.610», "1", some 0⟩⟩,
  ⟨⟨«s553.610», "", none⟩, ⟨«s553.610», "2", some 1⟩⟩,
  ⟨⟨«s553.610», "1", some 0⟩, ⟨«s553.330», "", none⟩⟩,
  ⟨⟨«s553.610», "1", some 0⟩, ⟨«s553.340», "", none⟩⟩,
  ⟨⟨«s553.610», "2", some 1⟩, ⟨«s553.610», "1", some 0⟩⟩,
  ⟨⟨«s553.615», "", none⟩, ⟨«s553.535», "", none⟩⟩,
  ⟨⟨«s553.620», "2", some 1⟩, ⟨«s553.020», "1", some 0⟩⟩,
  ⟨⟨«s553.623», "", none⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s553.625», "", none⟩, ⟨«s553.620», "", none⟩⟩,
  ⟨⟨«s553.625», "", none⟩, ⟨T294.«s294.305», "", none⟩⟩,
  ⟨⟨«s553.720», "", none⟩, ⟨«s553.710», "", none⟩⟩,
  ⟨⟨«s553.720», "", none⟩, ⟨T294.«s294.305», "", none⟩⟩,
  ⟨⟨«s553.730», "", none⟩, ⟨«s553.710», "", none⟩⟩,
  ⟨⟨«s553.730», "", none⟩, ⟨T308.«s308.207», "", none⟩⟩,
  ⟨⟨«s553.740», "", none⟩, ⟨«s553.710», "", none⟩⟩,
  ⟨⟨«s553.815», "", none⟩, ⟨T34.«s34.010», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T553.Refs0
