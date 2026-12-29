import Oregon.Building.Garage

/-! 2026 OESC Table 1-E, p. 14, §408.36. Check one reviewed panelboard and
    one claimed protection path. Each finding concerns a single condition
    of that path. Section 408.14 and the underlying §230.71 review remain
    separate. Oregon struck the non-service limitation from Exception 2. -/
namespace Oregon.Building.PanelProtection
open Lean Equipment Std.Time
open Garage (Reading)

inductive Check where
  | individualLocation | individualRating
  | serviceEligibility | secondBus
  | dualSupply | dualRating | deviceCount
  | existingResidential
  deriving DecidableEq

structure Device where
  kind : String
  ratingMilliA : Reading
  poles : Nat
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- Reviewed governing date for the installation, in YYYY-MM-DD form. -/
  applicableDate : Option String := none
  applicableDateConfirmed : Option Bool := none
  panelboard : Option Bool := none
  route : Option String := none
  panelRatingMilliA : Option Reading := none
  individualProtection : Option Bool := none
  /-- "inside", "upstream", or "other" for a confirmed different location. -/
  individualLocation : Option String := none
  individualRatingMilliA : Option Reading := none
  serviceEquipment : Option Bool := none
  multipleDisconnects : Option Bool := none
  complies23071 : Option Bool := none
  /-- The mains feed a second bus in this same assembly. -/
  suppliesSecondBus : Option Bool := none
  /-- The listed mains protect the panel on its supply side. -/
  supplySideProtection : Option Bool := none
  mains : Option (List Device) := none
  /-- Dual mains in list order. "inside", "upstream", "firstInside" or "secondInside". -/
  mainLocation : Option String := none
  /-- All other OCPDs contained in the panel, excluding the mains. -/
  branches : Option (List Device) := none
  existingPanelboard : Option Bool := none
  individualResidentialOccupancy : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def Check.route : Check → String
  | .individualLocation | .individualRating => "individual"
  | .serviceEligibility | .secondBus => "service"
  | .dualSupply | .dualRating | .deviceCount => "dual"
  | .existingResidential => "existingResidential"

private def governingDate (r : Record) : Option PlainDate := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty) && r.applicableDateConfirmed == some true)
  let s ← r.applicableDate
  guard (s.utf8ByteSize == 10 && !s.startsWith "0000")
  let day ← (PlainDate.fromSQLDateString s).toOption
  guard (day.toSQLDateString == s)
  return day

def effective (day : PlainDate) : Bool :=
  compare day date("2026-10-01") != .lt && compare day date("2028-10-01") == .lt

/-- Opposite interval endpoints certify a result for every possible rating. -/
def rating (low high : Nat) (panel : Reading) : Finding :=
  if high ≤ panel.low then .met "The protective rating is within the panelboard rating on this path."
  else if low > panel.high then .failed "The protective rating on this path exceeds the panelboard rating."
  else .review "Resolve rating uncertainty before comparing the protective and panelboard ratings."

theorem rating_sound (low high a p : Nat) (panel : Reading)
    (ha : low ≤ a ∧ a ≤ high) (hp : panel.low ≤ p ∧ p ≤ panel.high) :
    ((rating low high panel).value = some 1 → a ≤ p) ∧
    ((rating low high panel).value = some 0 → a > p) := by
  unfold rating
  split
  · simp [Finding.value]; omega
  · split <;> simp [Finding.value] <;> omega

def combinedRating (a b panel : Reading) : Finding :=
  rating (a.low + b.low) (a.high + b.high) panel

theorem combined_sound (a b panel : Reading) (x y p : Nat)
    (ha : a.low ≤ x ∧ x ≤ a.high) (hb : b.low ≤ y ∧ y ≤ b.high)
    (hp : panel.low ≤ p ∧ p ≤ panel.high) :
    ((combinedRating a b panel).value = some 1 → x + y ≤ p) ∧
    ((combinedRating a b panel).value = some 0 → x + y > p) :=
  rating_sound _ _ (x + y) p panel ⟨Nat.add_le_add ha.1 hb.1, Nat.add_le_add ha.2 hb.2⟩ hp

private def recognized (d : Device) : Bool :=
  d.kind == "breaker" || d.kind == "fuseSet"

private def countable (d : Device) : Bool :=
  (d.kind == "breaker" && 1 ≤ d.poles && d.poles ≤ 3) ||
  (d.kind == "fuseSet" && d.poles == 1)

/-- A multipole fuse set or an unaddressed breaker configuration requires review. -/
def countOCPDs (devices : List Device) : Option Nat :=
  if devices.all countable then some (devices.map Device.poles).sum else none

theorem count_exact (devices : List Device) (n : Nat) :
    countOCPDs devices = some n ↔
      (∀ d ∈ devices, (d.kind = "breaker" ∧ 1 ≤ d.poles ∧ d.poles ≤ 3) ∨
        (d.kind = "fuseSet" ∧ d.poles = 1)) ∧ (devices.map Device.poles).sum = n := by
  simp [countOCPDs, countable, List.all_eq_true, and_assoc]

def insideCount (location : String) (a b : Device) (branches : List Device) : Option Nat :=
  match location with
  | "upstream" => countOCPDs branches
  | "inside" => countOCPDs (a :: b :: branches)
  | "firstInside" => countOCPDs (a :: branches)
  | "secondInside" => countOCPDs (b :: branches)
  | _ => none

theorem upstream_excluded (a b : Device) (branches : List Device) :
    insideCount "upstream" a b branches = countOCPDs branches := rfl

def countLimit (n : Nat) : Finding :=
  if n ≤ 42 then .met "The panelboard contains at most 42 OCPDs under Exception 2."
  else .failed "The panelboard exceeds the 42-OCPD limit for Exception 2."

theorem count_limit_exact (n : Nat) :
    ((countLimit n).value = some 1 ↔ n ≤ 42) ∧
    ((countLimit n).value = some 0 ↔ 42 < n) := by
  unfold countLimit
  split <;> simp_all [Finding.value]

private def serviceEligible (r : Record) : Option Bool := do
  let service ← r.serviceEquipment
  let multiple ← r.multipleDisconnects
  let compliant ← r.complies23071
  return service && multiple && compliant

theorem service_exact (r : Record) :
    serviceEligible r = some true ↔ r.serviceEquipment = some true ∧
      r.multipleDisconnects = some true ∧ r.complies23071 = some true := by
  simp [serviceEligible, Option.bind_eq_some_iff, and_assoc]

private def secondBus (r : Record) : Option Finding := do
  if !(← serviceEligible r) then return .outside "Exception 1 eligibility was not established."
  let mains ← r.mains
  if !mains.all recognized then return .review "Identify the main breakers or fuse sets."
  if mains.length < 3 then return .outside "Fewer than three main breakers or fuse sets protect this panel."
  if ← r.suppliesSecondBus then
    return .failed "The mains feed a second bus in the same assembly under Exception 1."
  return .met "The mains do not feed a second bus in this assembly under Exception 1."

theorem second_bus_restriction (r : Record) (mains : List Device)
    (eligible : serviceEligible r = some true) (known : r.mains = some mains)
    (devices : mains.all recognized = true) (many : 3 ≤ mains.length) :
    (secondBus r).bind Finding.value = some 0 ↔ r.suppliesSecondBus = some true := by
  simp only [secondBus, eligible, known, bind, Option.bind, devices]
  rcases h : r.suppliesSecondBus with _ | ⟨_ | _⟩ <;>
    simp [Nat.not_lt.mpr many, Finding.value]

private def dual (k : Check) (r : Record) : Option Finding := do
  let mains ← r.mains
  let supply ← r.supplySideProtection
  if !mains.all recognized then return .review "Identify the main breakers or fuse sets."
  let ineligible := if k == .dualSupply then
      Finding.failed "Exception 2 requires supply-side protection by two main breakers or two fuse sets."
    else Finding.outside "The supply-side pair required for Exception 2 was not established."
  let [a, b] := mains | return ineligible
  if !supply || a.kind != b.kind then return ineligible
  match k with
  | .dualSupply => return .met "Two main breakers or two fuse sets protect the supply side under Exception 2."
  | .dualRating =>
    let panel ← r.panelRatingMilliA
    guard (panel.low > 0 && a.ratingMilliA.low > 0 && b.ratingMilliA.low > 0)
    return combinedRating a.ratingMilliA b.ratingMilliA panel
  | .deviceCount =>
    let loc ← r.mainLocation
    let branches ← r.branches
    let some n := insideCount loc a b branches |
      return .review "Review main locations, fuse counts or unsupported pole configurations under Exception 2."
    return countLimit n
  | _ => none

private def permittedLocation : String → Option Bool
  | "inside" | "upstream" => some true
  | "other" => some false
  | _ => none

private def checkPath (k : Check) (r : Record) : Option Finding := do
  match k with
  | .individualLocation =>
    if !(← r.individualProtection) then return .failed "The individual protection path lacks an OCPD."
    match permittedLocation (← r.individualLocation) with
    | some true => return .met "The individual OCPD is in the panelboard or on its supply side."
    | some false => return .failed "The individual OCPD is neither in the panelboard nor on its supply side."
    | none => return .review "Identify the individual OCPD location."
  | .individualRating =>
    if !(← r.individualProtection) then return .outside "There is no individual OCPD to compare."
    let panel ← r.panelRatingMilliA
    let device ← r.individualRatingMilliA
    guard (panel.low > 0 && device.low > 0)
    return rating device.low device.high panel
  | .serviceEligibility =>
    if ← serviceEligible r then
      return .met "Service equipment has multiple disconnects reviewed under 230.71 for Exception 1."
    return .failed "The claimed Exception 1 lacks qualifying service equipment or multiple 230.71 disconnects."
  | .secondBus => secondBus r
  | .dualSupply | .dualRating | .deviceCount => dual k r
  | .existingResidential =>
    assess "The existing panelboard serves as service equipment for an individual residential occupancy."
      [(r.existingPanelboard, "existing panelboard status for Exception 3"),
       (r.serviceEquipment, "service equipment use for Exception 3"),
       (r.individualResidentialOccupancy, "individual residential occupancy for Exception 3")]

def evaluate (k : Check) (r : Record) : Option Equipment.Finding := do
  if !effective (← governingDate r) then return .outside "The Oregon 408.36 amendment is outside its effective period."
  if !(← r.panelboard) then return .outside "This equipment is not a panelboard."
  let route ← r.route
  if !["individual", "service", "dual", "existingResidential"].contains route then
    return .review "Identify the 408.36 protection path being claimed."
  if route != k.route then return .outside "This check addresses a different protection path."
  checkPath k r

theorem unconfirmed (k : Check) (r : Record)
    (h : r.recordConfirmed ≠ some true ∨ r.inventoryConfirmed ≠ some true ∨
      r.applicableDateConfirmed ≠ some true ∨ r.applicableDate = none) :
    evaluate k r = none := by
  have invalid : governingDate r = none := by
    rcases h with h|h|h|h <;> simp [governingDate, guard, h]
  simp [evaluate, invalid]

theorem scored_scope (k : Check) (r : Record) (f : Finding)
    (h : evaluate k r = some f) (score : f.value ≠ none) :
    (∃ day, governingDate r = some day ∧ compare day date("2026-10-01") ≠ .lt ∧
      compare day date("2028-10-01") = .lt) ∧
    r.panelboard = some true ∧ r.route = some k.route := by
  simp [evaluate, Option.bind_eq_some_iff] at h
  obtain ⟨day, hd, h⟩ := h
  split at h
  · rw [← Option.some.inj h] at score
    exact False.elim (score rfl)
  · have he : effective day = true := by simp_all
    refine ⟨⟨day, hd, by simpa [effective] using he⟩, ?_⟩
    simp [Option.bind_eq_some_iff] at h
    rcases h with ⟨_, rfl⟩ | ⟨hp, route, hr, h⟩
    · exact False.elim (score rfl)
    split at h
    · rw [← Option.some.inj h] at score
      exact False.elim (score rfl)
    split at h
    · exact ⟨hp, by simp_all⟩
    · rw [← Option.some.inj h] at score
      exact False.elim (score rfl)

theorem dual_service_irrelevant (k : Check) (r : Record) (status : Option Bool)
    (h : k = .dualSupply ∨ k = .dualRating ∨ k = .deviceCount) :
    evaluate k { r with serviceEquipment := status } = evaluate k r := by
  rcases h with rfl|rfl|rfl <;> rfl

private def recordedCount (r : Record) : Option Nat := do
  let [a, b] ← r.mains | none
  insideCount (← r.mainLocation) a b (← r.branches)

/-- Emit only reviewed numeric and boolean observations for the selected path.
    No record reference, date, supplied device kind or other free text is copied. -/
def metrics (k : Check) (r : Record) : Lean.Json := Id.run do
  let some day := governingDate r | return Json.mkObj []
  if !effective day || r.panelboard != some true || r.route != some k.route then
    return Json.mkObj []
  let fields := match k with
    | .individualLocation => [("individualProtection", toJson r.individualProtection),
        ("insideOrUpstream", toJson (r.individualLocation.bind permittedLocation))]
    | .individualRating => [("individualRatingMilliA", toJson r.individualRatingMilliA),
        ("panelRatingMilliA", toJson r.panelRatingMilliA)]
    | .serviceEligibility => [("serviceEquipment", toJson r.serviceEquipment),
        ("multipleDisconnects", toJson r.multipleDisconnects), ("complies23071", toJson r.complies23071)]
    | .secondBus => [("mainCount", toJson (r.mains.map List.length)),
        ("suppliesSecondBus", toJson r.suppliesSecondBus)]
    | .dualSupply => [("mainCount", toJson (r.mains.map List.length)),
        ("supplySideProtection", toJson r.supplySideProtection)]
    | .dualRating => [("mainRatingsMilliA", toJson (r.mains.map (·.map Device.ratingMilliA))),
        ("panelRatingMilliA", toJson r.panelRatingMilliA)]
    | .deviceCount => [("containedOCPDs", toJson (recordedCount r)), ("limit", toJson 42)]
    | .existingResidential => [("existingPanelboard", toJson r.existingPanelboard),
        ("serviceEquipment", toJson r.serviceEquipment),
        ("individualResidentialOccupancy", toJson r.individualResidentialOccupancy)]
  return Json.mkObj fields


private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | none => "missing"
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"

private def sample : Record :=
  { recordRef := some "private", recordConfirmed := some true, inventoryConfirmed := some true,
    applicableDate := some "2026-10-01", applicableDateConfirmed := some true, panelboard := some true,
    route := some "individual", individualProtection := some true, individualLocation := some "inside",
    individualRatingMilliA := some ⟨100000, 0⟩, panelRatingMilliA := some ⟨100000, 0⟩ }

#guard tag .individualLocation sample == "met"
#guard tag .individualLocation { sample with individualLocation := some "upstream" } == "met"
#guard tag .individualLocation { sample with individualLocation := some "other" } == "failed"
#guard tag .individualLocation { sample with individualProtection := some false } == "failed"
#guard tag .individualLocation { sample with individualLocation := none } == "missing"
#guard tag .individualRating sample == "met"
#guard tag .individualRating { sample with panelRatingMilliA := some ⟨99999, 0⟩ } == "failed"
#guard tag .individualRating { sample with panelRatingMilliA := some ⟨99999, 1⟩ } == "review"
#guard tag .individualRating { sample with panelRatingMilliA := some ⟨0, 0⟩ } == "missing"
#guard tag .individualRating { sample with recordRef := some "  " } == "missing"
#guard tag .individualRating { sample with applicableDateConfirmed := some false } == "missing"
#guard tag .individualRating { sample with applicableDate := some "2026-09-30" } == "outside"
#guard tag .individualRating { sample with applicableDate := some "2027-02-29" } == "missing"
#guard tag .individualRating { sample with applicableDate := some "2028-02-29" } == "met"
#guard tag .individualRating { sample with applicableDate := some "2028-09-30" } == "met"
#guard tag .individualRating { sample with applicableDate := some "2028-10-01" } == "outside"

private def breaker (poles : Nat) : Device := ⟨"breaker", ⟨50000, 0⟩, poles⟩
private def fuses : Device := ⟨"fuseSet", ⟨50000, 0⟩, 2⟩

private def service : Record :=
  { sample with
    route := some "service", serviceEquipment := some true,
    multipleDisconnects := some true, complies23071 := some true,
    mains := some [breaker 2, breaker 2, breaker 2], suppliesSecondBus := some false }

#guard tag .serviceEligibility service == "met"
#guard tag .serviceEligibility { service with complies23071 := some false } == "failed"
#guard tag .serviceEligibility { service with multipleDisconnects := none } == "missing"
#guard tag .secondBus service == "met"
#guard tag .secondBus { service with suppliesSecondBus := some true } == "failed"
#guard tag .secondBus { service with mains := some [fuses, fuses] } == "outside"
#guard tag .secondBus { service with suppliesSecondBus := none } == "missing"
#guard tag .secondBus { service with serviceEquipment := some false } == "outside"

private def pair : Record :=
  { sample with
    route := some "dual", serviceEquipment := some true, supplySideProtection := some true,
    mains := some [breaker 2, breaker 3], mainLocation := some "firstInside",
    branches := some (List.replicate 20 (breaker 2)) }

#guard tag .dualSupply pair == "met"
#guard tag .dualSupply { pair with mains := some [fuses, fuses] } == "met"
#guard tag .dualSupply { pair with mains := some [fuses, breaker 2] } == "failed"
#guard tag .dualSupply { pair with supplySideProtection := some false } == "failed"
#guard tag .dualRating pair == "met"
#guard tag .dualRating { pair with panelRatingMilliA := some ⟨99999, 0⟩ } == "failed"
#guard tag .dualRating { pair with mains := some [breaker 1, ⟨"breaker", ⟨50001, 1⟩, 2⟩] } == "review"
#guard tag .dualRating { pair with mains := some [breaker 1] } == "outside"
#guard tag .deviceCount pair == "met"
#guard tag .deviceCount { pair with mainLocation := some "secondInside" } == "failed"
#guard tag .deviceCount { pair with mainLocation := some "inside" } == "failed"
#guard tag .deviceCount { pair with mainLocation := none } == "missing"
#guard tag .deviceCount { pair with branches := none } == "missing"
#guard tag .deviceCount { pair with branches := some [breaker 4] } == "review"
#guard tag .deviceCount { pair with mains := some [fuses, fuses] } == "review"
#guard tag .deviceCount { pair with
  mains := some [fuses, fuses], mainLocation := some "upstream",
  branches := some (List.replicate 14 (breaker 3)) } == "met"
#guard tag .deviceCount { pair with mainLocation := some "upstream", branches := some [fuses] } == "review"
#guard (metrics .deviceCount pair).compress == "{\"containedOCPDs\":42,\"limit\":42}"
#guard (metrics .deviceCount { pair with inventoryConfirmed := none }).compress == "{}"

private def existing : Record :=
  { service with
    route := some "existingResidential", existingPanelboard := some true,
    individualResidentialOccupancy := some true }

#guard tag .existingResidential existing == "met"
#guard tag .existingResidential { existing with existingPanelboard := some false } == "failed"
#guard tag .existingResidential { existing with individualResidentialOccupancy := none } == "missing"
#guard tag .individualRating { existing with serviceEquipment := some false } == "outside"

end Oregon.Building.PanelProtection
