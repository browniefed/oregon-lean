import States.OR.Admin.T350.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T350.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s350-060-0060», "1/f/B", some 8⟩, ⟨«s350-060-0060», "", none⟩⟩,
  ⟨⟨«s350-082-0200», "1/a", some 1⟩, ⟨«s350-082-0200», "", none⟩⟩,
  ⟨⟨«s350-082-0200», "1/c/iv/E", some 10⟩, ⟨«s350-082-0200», "", none⟩⟩,
  ⟨⟨«s350-082-0200», "1/f", some 11⟩, ⟨«s350-082-0200», "", none⟩⟩,
  ⟨⟨«s350-082-0200», "1/f/A/v", some 17⟩, ⟨«s350-082-0200», "", none⟩⟩,
  ⟨⟨«s350-082-0200», "1/f/B/iii", some 21⟩, ⟨«s350-082-0200», "", none⟩⟩,
  ⟨⟨«s350-082-0240», "1", some 0⟩, ⟨«s350-082-0240», "", none⟩⟩,
  ⟨⟨«s350-082-0250», "1", some 0⟩, ⟨«s350-082-0250», "", none⟩⟩,
  ⟨⟨«s350-082-0260», "1", some 0⟩, ⟨«s350-082-0260», "", none⟩⟩,
  ⟨⟨«s350-082-0270», "1", some 0⟩, ⟨«s350-082-0270», "", none⟩⟩,
  ⟨⟨«s350-082-0280», "1", some 0⟩, ⟨«s350-082-0280», "", none⟩⟩,
  ⟨⟨«s350-082-0290», "1", some 0⟩, ⟨«s350-082-0290», "", none⟩⟩,
  ⟨⟨«s350-082-0300», "1", some 0⟩, ⟨«s350-082-0300», "", none⟩⟩,
  ⟨⟨«s350-082-0310», "1", some 0⟩, ⟨«s350-082-0310», "", none⟩⟩,
  ⟨⟨«s350-082-0340», "1", some 0⟩, ⟨«s350-082-0340», "", none⟩⟩,
  ⟨⟨«s350-082-0350», "1", some 0⟩, ⟨«s350-082-0350», "", none⟩⟩,
  ⟨⟨«s350-082-0360», "1", some 0⟩, ⟨«s350-082-0360», "", none⟩⟩,
  ⟨⟨«s350-082-0450», "1", some 0⟩, ⟨«s350-082-0450», "", none⟩⟩,
  ⟨⟨«s350-082-0490», "1", some 0⟩, ⟨«s350-082-0490», "", none⟩⟩,
  ⟨⟨«s350-082-0520», "1", some 0⟩, ⟨«s350-082-0520», "", none⟩⟩,
  ⟨⟨«s350-082-0530», "1", some 0⟩, ⟨«s350-082-0530», "", none⟩⟩,
  ⟨⟨«s350-082-0570», "1", some 0⟩, ⟨«s350-082-0570», "", none⟩⟩,
  ⟨⟨«s350-082-0600», "", none⟩, ⟨«s350-082-0600», "", none⟩⟩,
  ⟨⟨«s350-082-0630», "1", some 0⟩, ⟨«s350-082-0630», "", none⟩⟩,
  ⟨⟨«s350-082-0640», "1", some 0⟩, ⟨«s350-082-0640», "", none⟩⟩,
  ⟨⟨«s350-082-0670», "1", some 0⟩, ⟨«s350-082-0670», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T350.Coarse0
