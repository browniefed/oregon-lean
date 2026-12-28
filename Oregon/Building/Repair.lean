import Oregon.Building.Equipment

/-! Oregon's April 2026 Chapter 34 amendment. These comparisons use one
    engineer-selected governing force pair per limit state. Classification,
    load combinations and completeness remain outside the proof. -/
namespace Oregon.Building.Repair
open Lean Equipment

structure Force where
  n : Nat
  errorN : Nat
  deriving FromJson, ToJson, Inhabited

def Force.low (f : Force) := f.n - f.errorN
def Force.high (f : Force) := f.n + f.errorN

/-- A strict trigger must hold over the entire uncertainty interval.
    Use integer cross products, with no rounded demand-capacity ratio. -/
def exceeds (d c : Force) (tenths : Nat) : Option Bool :=
  if c.low == 0 || d.low == 0 then none
  else if 10 * d.low > tenths * c.high then some true
  else if 10 * d.high ≤ tenths * c.low then some false
  else none

theorem exceeds_sound (d c : Force) (k x y : Nat)
    (hx : d.low ≤ x) (hy : y ≤ c.high) (h : exceeds d c k = some true) :
    k * y < 10 * x := by
  unfold exceeds at h
  split at h
  · contradiction
  split at h
  · exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left k hy)
      (Nat.lt_of_lt_of_le (by assumption) (Nat.mul_le_mul_left 10 hx))
  · split at h <;> contradiction

theorem within_sound (d c : Force) (k x y : Nat)
    (hx : x ≤ d.high) (hy : c.low ≤ y) (h : exceeds d c k = some false) :
    10 * x ≤ k * y := by
  unfold exceeds at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · exact Nat.le_trans (Nat.mul_le_mul_left 10 hx)
      (Nat.le_trans (by assumption) (Nat.mul_le_mul_left k hy))
  · contradiction

structure Receiver where
  receives : Option Bool := none
  undamaged : Option Bool := none
  demand : Option Force := none
  existing : Option Force := none
  retrofit : Option Bool := none
  proposed : Option Force := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  basisConfirmed : Option Bool := none
  substantial : Option Bool := none
  dangerous : Option Bool := none
  snowRelated : Option Bool := none
  snowVerified : Option Bool := none
  snowBasis : Option String := none
  certificateRef : Option String := none
  certificateValid : Option Bool := none
  certificateBasisVerified : Option Bool := none
  method : Option String := none
  priorDemand : Option Force := none
  existing : Option Force := none
  demand : Option Force := none
  proposed : Option Force := none
  newConstructionVerified : Option Bool := none
  gravityMember : Option Bool := none
  retrofit : Option Bool := none
  inventoryConfirmed : Option Bool := none
  receivers : Option (List Receiver) := none
  deriving FromJson, ToJson, Inhabited

def snowBasisStop (r : Record) (repair : Bool) : Option (Option String) := do
  match ← r.snowBasis with
  | "current" => return none
  | "certificate" =>
    if repair then
      if ← r.snowRelated then
        return some "Use the current snow provisions for snow-related damage."
    guard (r.certificateRef.any fun v => !v.trimAscii.isEmpty)
    let valid ← r.certificateValid
    let matched ← r.certificateBasisVerified
    if !valid || !matched then
      return some "Verify the existing occupancy certificate and its issue-date snow provisions."
    return none
  | _ => return some "Resolve the snow design basis."

def snow (r : Record) : Option Finding := do
  if ← r.substantial then return .outside "Use the substantial damage provisions."
  if !(← r.snowRelated) then return .outside "The damage review excludes snow effects."
  if let some stop ← snowBasisStop r true then return .review stop
  if ← r.snowVerified then return .met "The engineer verified the snow design for the repair."
  return .failed "The repair failed the current snow design review."

def critical (r : Record) : Option Finding := do
  if ← r.substantial then return .outside "Use the substantial damage provisions."
  if r.dangerous != some true then
    let k ← match ← r.method with
      | "ASD" => some 15
      | "LRFD" => some 13
      | _ => none
    let some triggered := exceeds (← r.priorDemand) (← r.existing) k
      | return .review "Resolve the predamage demand and capacity intervals."
    if !triggered then
      guard (r.dangerous == some false)
      return .outside "Neither critical damage trigger was established by the reviewed evidence."
  if let some stop ← snowBasisStop r true then return .review stop
  if ← r.newConstructionVerified then
    return .met "The critical repair has an affirmative new-construction review."
  return .failed "The critical repair failed its new-construction review."

def altered (r : Record) (provision : Option String) : Option Finding := do
  if !["3405.3.3", "3408.5.2"].contains (← provision) then
    return .review "Select a supported capacity-reduction provision."
  if !(← r.gravityMember) then return .outside "This element carries no gravity load."
  let proposed ← r.proposed
  let some decreased := exceeds (← r.existing) proposed 10
    | return .review "Resolve whether the alteration reduces gravity capacity."
  if !decreased then return .outside "The assessed capacity does not decrease."
  if let some stop ← snowBasisStop r false then return .review stop
  let some deficient := exceeds (← r.demand) proposed 10
    | return .review "Resolve the design demand and remaining capacity intervals."
  if deficient then return .failed "The reduced capacity is below the required gravity demand."
  return .met "The reduced capacity covers the reviewed gravity demand."

def receiverCheck (a : Receiver) : Option Finding := do
  if !(← a.receives) then return .outside "No gravity transfer."
  if !(← a.undamaged) then return .review "Check each damaged receiver separately."
  let d ← a.demand
  let upgraded ← a.retrofit
  let c ← if upgraded then a.proposed else a.existing
  let some deficient := exceeds d c 10
    | return .review "Resolve the gravity demand and capacity of a receiving element."
  if deficient then return .failed "A receiving element lacks sufficient gravity capacity."
  return .met "Receiving capacity covers the transferred load."

def gravityRetrofit (r : Record) : Option Finding := do
  if !(← r.substantial) then return .outside "Use the lesser damage provisions."
  if !(← r.gravityMember) then
    return .outside "This branch covers substantial damage to a gravity member."
  if let some stop ← snowBasisStop r true then return .review stop
  if !(← r.retrofit) then return .failed "The damaged gravity member lacks the required retrofit."
  let some deficient := exceeds (← r.demand) (← r.proposed) 10
    | return .review "Resolve the retrofit demand and capacity intervals."
  if deficient then return .failed "The retrofitted member lacks sufficient gravity capacity."
  guard (r.inventoryConfirmed == some true)
  let checks ← (← r.receivers).mapM receiverCheck
  for check in checks do
    match check with
    | .review _ => return check
    | _ => pure ()
  for check in checks do
    match check with
    | .failed _ => return check
    | _ => pure ()
  return .met "The retrofit and all identified receivers cover their reviewed gravity demands."

/-- A positive retrofit determination cannot be inferred from the
    primary member alone. Even an empty inventory must be confirmed. -/
theorem retrofit_requires_inventory (r : Record) (why : String)
    (h : gravityRetrofit r = some (.met why)) :
    r.inventoryConfirmed = some true ∧ r.receivers.isSome := by
  unfold gravityRetrofit at h
  simp only [bind, Option.bind_eq_some_iff, Option.pure_def] at h
  obtain ⟨s, _, h⟩ := h
  cases s <;> simp [Option.bind_eq_some_iff] at h
  obtain ⟨_, stop, _, h⟩ := h
  cases stop <;> simp [Option.bind_eq_some_iff] at h
  obtain ⟨_, d, _, c, _, h⟩ := h
  cases e : exceeds d c 10 with
  | none => simp [e] at h
  | some bad =>
    cases bad <;> simp [e, guard, Option.bind_eq_some_iff] at h
    obtain ⟨confirmed, _, receivers, _⟩ := h
    exact ⟨confirmed, by simp [receivers]⟩

end Oregon.Building.Repair
