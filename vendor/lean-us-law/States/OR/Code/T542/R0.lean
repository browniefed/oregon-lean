import States.OR.Code.T542.S0

namespace States.OR.Code.T542.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s542.010», "", none⟩, ⟨«s542.010», "", none⟩⟩,
  ⟨⟨«s542.020», "", none⟩, ⟨«s542.010», "", none⟩⟩,
  ⟨⟨«s542.040», "1", some 0⟩, ⟨«s542.010», "", none⟩⟩,
  ⟨⟨«s542.050», "", none⟩, ⟨«s542.010», "", none⟩⟩,
  ⟨⟨«s542.070», "", none⟩, ⟨«s542.060», "", none⟩⟩,
  ⟨⟨«s542.075», "2", some 1⟩, ⟨«s542.075», "1", some 0⟩⟩,
  ⟨⟨«s542.510», "1", some 0⟩, ⟨«s542.520», "", none⟩⟩,
  ⟨⟨«s542.510», "1", some 0⟩, ⟨«s542.510», "2", some 1⟩⟩,
  ⟨⟨«s542.610», "1", some 0⟩, ⟨«s542.620», "", none⟩⟩,
  ⟨⟨«s542.610», "1", some 0⟩, ⟨«s542.610», "2", some 1⟩⟩,
  ⟨⟨«s542.620», "_2/B", some 18⟩, ⟨«s542.620», "B", some 1⟩⟩,
  ⟨⟨«s542.620», "_2/B/1", some 19⟩, ⟨«s542.620», "B", some 1⟩⟩,
  ⟨⟨«s542.620», "_2/B/2", some 28⟩, ⟨«s542.620», "B", some 1⟩⟩,
  ⟨⟨«s542.620», "_2/B/3", some 31⟩, ⟨«s542.620», "B", some 1⟩⟩,
  ⟨⟨«s542.620», "_12/B/2", some 115⟩, ⟨«s542.620», "_12/B/2", some 115⟩⟩,
  ⟨⟨«s542.620», "_12/B/4", some 119⟩, ⟨«s542.620», "_12/B/2", some 115⟩⟩,
  ⟨⟨«s542.630», "", none⟩, ⟨«s542.620», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T542.Refs0
