import Lean

namespace Oregon.Building.Electrical
open Lean

/-- Reviewed records for a single door leaf. A leaf is distinct from the
    nominal opening, frame and clearance. Dimensions are micrometres. -/
structure Device where
  recordConfirmed : Option Bool := none
  singleLeaf : Option Bool := none
  osscVerified : Option Bool := none
  kind : Option String := none
  ul305 : Option Bool := none
  ul10c : Option Bool := none
  leafUm : Option Nat := none
  leafErrorUm : Option Nat := none
  actuatorUm : Option Nat := none
  actuatorErrorUm : Option Nat := none
  forceBasis : Option String := none
  peakMilli : Option Nat := none
  forceErrorMilli : Option Nat := none
  balanced : Option Bool := none
  panicRequired : Option Bool := none
  pushPad : Option Bool := none
  reachUm : Option Nat := none
  reachErrorUm : Option Nat := none
  lockInstalled : Option Bool := none
  keptLocked : Option Bool := none
  qualifiedOnly : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Lighting where
  reviewConfirmed : Option Bool := none
  independent : Option (List Bool) := none
  maintenanceSafe : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def Lighting.control (l : Lighting) : Option Bool := do
  let groups ← l.independent
  if groups.isEmpty then none else some (groups.any id)

theorem independent_source (l : Lighting) (ok : l.control = some true) :
    ∃ groups, l.independent = some groups ∧ true ∈ groups := by
  cases h : l.independent with
  | none => simp [Lighting.control, h] at ok
  | some groups =>
    refine ⟨groups, rfl, ?_⟩
    cases groups <;> simp [Lighting.control, h] at ok ⊢
    exact ok

def Device.hardware (d : Device) : Option Bool := do
  let k ← d.kind
  if k == "panic" || k == "fireExit" then some true
  else if k == "absent" || k == "other" then some false else none

/-- The Oregon vault branch accepts only fire exit hardware. -/
def Device.forSection (d : Device) (provision : Option String) : Option Bool := do
  let accepted ← d.hardware
  return accepted && (provision != some "450.43(C)" || d.kind == some "fireExit")

theorem vault_hardware (d : Device) (ok : d.forSection (some "450.43(C)") = some true) :
    d.kind = some "fireExit" := by
  cases h : d.hardware <;> simp [Device.forSection, h] at ok
  exact ok.2

def Device.listing (d : Device) : Option Bool := do
  let k ← d.kind
  if k == "panic" then return ← d.ul305
  if k != "fireExit" then return ← none
  let u ← d.ul305
  let fire ← d.ul10c
  return u && fire

theorem fire_listings (d : Device) (fire : d.kind = some "fireExit") :
    d.listing = some true ↔ d.ul305 = some true ∧ d.ul10c = some true := by
  cases h : d.ul305 <;> cases k : d.ul10c <;> simp [Device.listing, fire, h, k]

def Device.access (d : Device) : Option Bool := do
  let installed ← d.lockInstalled
  if !installed then return false
  let locked ← d.keptLocked
  let qualified ← d.qualifiedOnly
  return locked && qualified

/-- Twice the device dimension compared with the full leaf width keeps
    half-micrometre boundaries exact. Both measurements have error. -/
def ratio (maximum : Bool) (device leaf deviceError leafError : Nat) : Option Bool :=
  let e := 2 * deviceError + leafError
  if maximum then
    if 2 * device + e ≤ leaf then some true
    else if leaf + e < 2 * device then some false else none
  else
    if leaf + e ≤ 2 * device then some true
    else if 2 * device + e < leaf then some false else none

theorem ratio_sound (m : Bool) (d w ed ew actual width : Nat)
    (a : actual ≤ d + ed) (b : d ≤ actual + ed)
    (c : width ≤ w + ew) (e : w ≤ width + ew) :
    (ratio m d w ed ew = some true → if m then 2 * actual ≤ width else width ≤ 2 * actual) ∧
    (ratio m d w ed ew = some false → if m then width < 2 * actual else 2 * actual < width) := by
  cases m <;> simp [ratio] <;> split <;> simp <;> first | omega | split <;> simp <;> omega

def Device.span (d : Device) (pad : Bool) : Option Bool := do
  let width ← d.leafUm
  let err ← d.leafErrorUm
  if pad then
    if !(← d.pushPad) then return false
    ratio true (← d.reachUm) width (← d.reachErrorUm) err
  else
    ratio false (← d.actuatorUm) width (← d.actuatorErrorUm) err

end Oregon.Building.Electrical
