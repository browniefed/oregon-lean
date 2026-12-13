import States.OR.Code.T153.S0
import States.OR.Code.T35.S0
import States.OR.Code.T36.S0
import States.OR.Code.T536.S0
import States.OR.Code.T549.S0

namespace States.OR.Code.T549.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s549.010», "", none⟩, ⟨«s549.020», "", none⟩⟩,
  ⟨⟨«s549.010», "", none⟩, ⟨«s549.030», "", none⟩⟩,
  ⟨⟨«s549.030», "", none⟩, ⟨«s549.010», "", none⟩⟩,
  ⟨⟨«s549.030», "", none⟩, ⟨«s549.020», "", none⟩⟩,
  ⟨⟨«s549.190», "", none⟩, ⟨«s549.110», "", none⟩⟩,
  ⟨⟨«s549.310», "", none⟩, ⟨«s549.320», "", none⟩⟩,
  ⟨⟨«s549.370», "", none⟩, ⟨«s549.310», "", none⟩⟩,
  ⟨⟨«s549.370», "", none⟩, ⟨«s549.350», "", none⟩⟩,
  ⟨⟨«s549.380», "", none⟩, ⟨«s549.310», "", none⟩⟩,
  ⟨⟨«s549.390», "", none⟩, ⟨«s549.310», "", none⟩⟩,
  ⟨⟨«s549.400», "", none⟩, ⟨«s549.310», "", none⟩⟩,
  ⟨⟨«s549.520», "", none⟩, ⟨«s549.510», "", none⟩⟩,
  ⟨⟨«s549.540», "", none⟩, ⟨«s549.510», "", none⟩⟩,
  ⟨⟨«s549.605», "", none⟩, ⟨«s549.605», "", none⟩⟩,
  ⟨⟨«s549.610», "", none⟩, ⟨«s549.605», "", none⟩⟩,
  ⟨⟨«s549.615», "", none⟩, ⟨«s549.605», "", none⟩⟩,
  ⟨⟨«s549.620», "", none⟩, ⟨T35.«s35.550», "1", some 0⟩⟩,
  ⟨⟨«s549.620», "", none⟩, ⟨T35.«s35.550», "", none⟩⟩,
  ⟨⟨«s549.620», "", none⟩, ⟨«s549.610», "", none⟩⟩,
  ⟨⟨«s549.625», "", none⟩, ⟨«s549.605», "", none⟩⟩,
  ⟨⟨«s549.640», "", none⟩, ⟨T536.«s536.500», "", none⟩⟩,
  ⟨⟨«s549.640», "", none⟩, ⟨«s549.605», "", none⟩⟩,
  ⟨⟨«s549.645», "", none⟩, ⟨T36.«s36.600», "", none⟩⟩,
  ⟨⟨«s549.645», "", none⟩, ⟨«s549.605», "", none⟩⟩,
  ⟨⟨«s549.730», "", none⟩, ⟨«s549.710», "", none⟩⟩,
  ⟨⟨«s549.990», "1", some 0⟩, ⟨T153.«s153.022», "", none⟩⟩,
  ⟨⟨«s549.990», "1", some 0⟩, ⟨«s549.180», "", none⟩⟩,
  ⟨⟨«s549.990», "2", some 1⟩, ⟨«s549.400», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T549.Refs0
