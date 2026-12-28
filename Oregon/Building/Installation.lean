import Oregon.Building.Equipment

/-! 2025 OMSC §304. Reviewed installation facts and a uniform minimum
    separation profile. Project documents stay outside the evaluator. -/
namespace Oregon.Building.Installation
open Lean Equipment

structure Gap where
  distanceUm : Nat
  exactSweep : Bool
  deriving FromJson, ToJson, Inhabited

structure Clearance where
  codeUm : Option Nat := none
  listingUm : Option Nat := none
  manualUm : Option Nat := none
  sameBasis : Option Bool := none
  reduction : Option Bool := none
  unrestrictedMotion : Option Bool := none
  inventoryConfirmed : Option Bool := none
  errorUm : Option Nat := none
  gaps : Option (List Gap) := none
  deriving FromJson, ToJson, Inhabited

/-- Only for comparable minima over the same surfaces and travel. -/
def Clearance.minimum (c : Clearance) : Option Nat := do
  return max (← c.codeUm) (max (← c.listingUm) (← c.manualUm))

theorem respects_all (code listing manual d e : Nat) :
    max code (max listing manual) + e ≤ d ↔
      code + e ≤ d ∧ listing + e ≤ d ∧ manual + e ≤ d := by omega

/-- An enclosing box can establish adequate clearance. Only a reachable
    point can witness inadequate clearance. -/
def selectGap (xs : List Gap) (limit error : Nat) : Option Nat := do
  let nearest ← (xs.map Gap.distanceUm).min?
  if limit + error ≤ nearest then return nearest
  let witness ← ((xs.filter Gap.exactSweep).map Gap.distanceUm).min?
  if witness + error < limit then return witness else none

theorem adequate_clears_every_gap (xs : List Gap) (limit error m : Nat)
    (h : selectGap xs limit error = some m) (ok : limit + error ≤ m) :
    ∀ g ∈ xs, limit + error ≤ g.distanceUm := by
  intro g hg
  have mem : g.distanceUm ∈ xs.map Gap.distanceUm := List.mem_map.mpr ⟨g,hg,rfl⟩
  have bound : (xs.map Gap.distanceUm).min?.getD 0 ≤ g.distanceUm := List.min?_getD_le_of_mem mem
  unfold selectGap at h
  cases hn : (xs.map Gap.distanceUm).min? with
  | none => simp [hn] at h
  | some n =>
    simp [hn] at h
    by_cases good : limit + error ≤ n
    · rw [hn] at bound
      exact Nat.le_trans good bound
    · cases hw : ((xs.filter Gap.exactSweep).map Gap.distanceUm).min? with
      | none => simp [good, hw] at h
      | some w =>
        by_cases short : w + error < limit <;> simp [good, hw, short] at h
        omega

theorem failure_has_reachable_witness (xs : List Gap) (limit error m : Nat)
    (h : selectGap xs limit error = some m) (short : m + error < limit) :
    ∃ g ∈ xs, g.exactSweep = true ∧ g.distanceUm = m := by
  unfold selectGap at h
  cases hn : (xs.map Gap.distanceUm).min? with
  | none => simp [hn] at h
  | some n =>
    simp [hn] at h
    by_cases good : limit + error ≤ n
    · simp [good] at h
      omega
    cases hw : ((xs.filter Gap.exactSweep).map Gap.distanceUm).min? with
    | none => simp [good, hw] at h
    | some w =>
      by_cases low : w + error < limit
      · simp [good, hw, low] at h
        obtain ⟨g, hg, he⟩ := List.mem_map.mp (List.min?_mem hw)
        obtain ⟨member, exactSweep⟩ := List.mem_filter.mp hg
        exact ⟨g, member, exactSweep, he.trans h⟩
      · simp [good, hw, low] at h

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  approvalTerms : Option Bool := none
  listingTerms : Option Bool := none
  manualTerms : Option Bool := none
  otherCodeTerms : Option Bool := none
  manualOnSite : Option Bool := none
  fuelFired : Option Bool := none
  parkingConnection : Option Bool := none
  garageException : Option Bool := none
  vestibule : Option Bool := none
  doorways : Option Nat := none
  elevatedSources : Option Bool := none
  ignitionSource : Option Bool := none
  restrictedArea : Option Bool := none
  openHazard : Option Bool := none
  hydrogen : Option Bool := none
  garageScope : Option Bool := none
  ventilationPath : Option String := none
  plantRoom : Option Bool := none
  buildingProtection : Option Bool := none
  heatProducing : Option Bool := none
  clearance : Option Clearance := none
  remoteService : Option Bool := none
  permanentMark : Option Bool := none
  markingApproved : Option Bool := none
  uniqueAsset : Option Bool := none
  identifiesAreas : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def terms (r : Record) := assess "The installation review and site document check are complete."
  [(r.approvalTerms, "approval conditions"), (r.listingTerms, "listing conditions"),
   (r.manualTerms, "manufacturer requirements"), (r.otherCodeTerms, "other applicable installation rules"),
   (r.manualOnSite, "availability of instructions at inspection")]

def separation (r : Record) : Option Finding := do
  if r.fuelFired == some false || r.parkingConnection == some false then
    return .outside "No applicable fuel appliance room connection to a parking garage."
  guard (r.fuelFired == some true && r.parkingConnection == some true)
  if ← r.garageException then
    return .outside "The installation was separately verified under the garage exception."
  let count ← r.doorways
  if count == 2 then
    if ← r.vestibule then return .met "The reviewed vestibule provides the required separation."
  if count == 1 then
    return ← assess "The single door is supported by the ignition elevation review."
      [(r.elevatedSources, "ignition elevation at a single-door connection")]
  if count > 2 then return .review "Review the multi-door route and vestibule arrangement."
  return .failed "The connection lacks a qualifying vestibule or single-door alternative."

def zone (r : Record) : Option Finding := do
  if !(← r.ignitionSource) then return .outside "No ignition source was identified."
  if !(← r.restrictedArea) then return .outside "The reviewed area lies outside this restriction."
  if ← r.openHazard then return .failed "Ignition equipment shares the restricted area with an open hazardous operation."
  return .met "The area review found no conflicting open operation."

def hydrogenTerms (r : Record) : Option Finding := do
  if !(← r.hydrogen) then return .outside "No hydrogen production or refueling operation."
  let path ← if ← r.garageScope then do
      match ← r.ventilationPath with
      | "natural" | "mechanical" | "engineered" => pure true
      | "absent" => pure false
      | _ => none
    else pure true
  assess "The installation record and ventilation path selection were checked."
    [(r.listingTerms, "hydrogen listing"), (r.manualTerms, "manufacturer requirements"),
     (some path, "garage ventilation path")]

def plant (r : Record) : Option Finding := do
  if !(← r.plantRoom) then return .outside "The space is outside the boiler and furnace room check."
  assess "The room protection review is affirmative."
    [(r.buildingProtection, "room protection under the applicable building code")]

def marking (r : Record) : Option Finding := do
  if !(← r.remoteService) then return .outside "The appliance serves only its installation area."
  assess "The marking review identifies the appliance and its service areas."
    [(r.permanentMark, "mark durability"), (r.markingApproved, "mark approval"),
     (r.uniqueAsset, "unique equipment identification"), (r.identifiesAreas, "identification of served areas")]

end Oregon.Building.Installation
