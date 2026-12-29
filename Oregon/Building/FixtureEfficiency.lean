import Oregon.Building.Measurement

/-! Selected 2026 OPSC §§407.2.1, 412.1 and 420.2 fixture water-consumption
    screens read with §401.3.1 and Table 401.3.1 for new buildings, plus
    explicit ORS 447.145 exception review. Each record describes one reviewed
    plumbing fixture occurrence.

    Three checks cover lavatory faucets, flushing urinals and kitchen sink
    faucets. US and SI are separate published unit pairs; no unit conversion
    enters a decision and no classification is inferred from IFC geometry or
    predefined types.

    Quantities and absolute error bounds use exact integer thousandths for flow
    and flush readings (`milliGpm`, `mLPerMin`, `milliGpf`, `mLPerFlush`) and
    whole pressure units (`psi`, `kPa`) for rated test pressure.

    ODOE appliance point-of-sale requirements (ORS 469.233 / OAR 330-092),
    nonwater urinal installation rules (§§412.1.1–412.1.2), metering faucet
    per-cycle limits, wash fountain rim-space rules and fixture construction
    standards are evaluated separately.

    Record fields:
    - `recordRef`, `recordConfirmed`, `inventoryConfirmed`: review gates.
    - `newBuilding`: fixture is installed in a new building.
    - `fixture`: `"lavatory"`, `"urinal"`, `"kitchenSink"`, `"washFountain"`,
      `"clinicalSink"`, `"laundrySink"`, `"serviceSink"` or `"other"`.
    - `ors447145Exception`: explicit review of any ORS 447.145 statutory
      exemption claim.
    - `otherException`: any other code exception or alternate approval.
    - `useClass`: `"public"` or `"private"` (lavatory faucet classification).
    - `occupancyClass`: `"residential"` or `"nonresidential"`.
    - `metering`: faucet is a metering (self-closing) faucet.
    - `temporaryBoost`: kitchen sink faucet uses temporary flow increase.
    - `nonwaterUrinal`: urinal is a nonwater urinal rather than flushing.
    - `watersenseUrinal`: flushing urinal meets EPA WaterSense Flushing Urinal
      Specification (Table 401.3.1 Note 2).
    - `unitBasis`: `"US"` or `"SI"`.
    - `flowUnit`, `flowRate`: `"milliGpm"` (US) or `"mLPerMin"` (SI).
    - `pressureUnit`, `ratedPressure`: `"psi"` at 60 (US) or `"kPa"` at 414 (SI).
    - `flushUnit`, `flushVolume`: `"milliGpf"` (US) or `"mLPerFlush"` (SI). -/
namespace Oregon.Building.FixtureEfficiency
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | lavatory | urinal | kitchenSink
  deriving DecidableEq

inductive FixtureKind where
  | lavatory | urinal | kitchenSink
  | washFountain | clinicalSink | laundrySink | serviceSink | other
  deriving DecidableEq

def FixtureKind.parse : String → Option FixtureKind
  | "lavatory" => some .lavatory
  | "urinal" => some .urinal
  | "kitchenSink" => some .kitchenSink
  | "washFountain" => some .washFountain
  | "clinicalSink" => some .clinicalSink
  | "laundrySink" => some .laundrySink
  | "serviceSink" => some .serviceSink
  | "other" => some .other
  | _ => none

inductive LavatoryTier where
  | publicNonresidential | privateResidential | conflict
  deriving DecidableEq

def lavatoryTier (useClass occupancyClass : String) : Option LavatoryTier :=
  match useClass, occupancyClass with
  | "public", "nonresidential" => some .publicNonresidential
  | "private", "residential" => some .privateResidential
  | "public", "residential" | "private", "nonresidential" => some .conflict
  | _, _ => none

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newBuilding : Option Bool := none
  fixture : Option String := none
  ors447145Exception : Option Bool := none
  otherException : Option Bool := none
  useClass : Option String := none
  occupancyClass : Option String := none
  metering : Option Bool := none
  temporaryBoost : Option Bool := none
  nonwaterUrinal : Option Bool := none
  watersenseUrinal : Option Bool := none
  unitBasis : Option String := none
  flowUnit : Option String := none
  flowRate : Option Reading := none
  pressureUnit : Option String := none
  ratedPressure : Option Reading := none
  flushUnit : Option String := none
  flushVolume : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def lavatoryCeiling (us : Bool) : LavatoryTier → Option Nat
  | .publicNonresidential => some (if us then 500 else 1900)
  | .privateResidential => some (if us then 1500 else 5700)
  | .conflict => none

def urinalCeiling (us : Bool) : Nat :=
  if us then 500 else 1900

def kitchenCeiling (us : Bool) : Nat :=
  if us then 1800 else 6800

def flowUnitFor (us : Bool) : String :=
  if us then "milliGpm" else "mLPerMin"

def pressureUnitFor (us : Bool) : String :=
  if us then "psi" else "kPa"

def requiredPressure (us : Bool) : Nat :=
  if us then 60 else 414

def flushUnitFor (us : Bool) : String :=
  if us then "milliGpf" else "mLPerFlush"

def pressureMatches (us : Bool) (p : Reading) : Bool :=
  let target := requiredPressure us
  p.low == target && p.high == target

inductive Scope where
  | excluded (reason : String)
  | review (reason : String)
  | flow (x : Range) (pressure : Reading) (pressureUnit : String) (required : Nat)
  | urinal (x : Range) (watersense : Bool)

def scope (k : Check) (r : Record) : Option Scope := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.newBuilding) then
    return .excluded "This screen covers water-conserving fixtures in new buildings."
  let rawFixture ← r.fixture
  let some fk := FixtureKind.parse rawFixture
    | return .review "Classify the plumbing fixture type."
  match k, fk with
  | .lavatory, .lavatory => pure ()
  | .lavatory, .washFountain =>
    return .review "Review wash fountain rim-space flow provisions separately."
  | .lavatory, _ =>
    return .excluded "The fixture type is outside the lavatory faucet check."
  | .urinal, .urinal => pure ()
  | .urinal, _ =>
    return .excluded "The fixture type is outside the flushing urinal check."
  | .kitchenSink, .kitchenSink => pure ()
  | .kitchenSink, .clinicalSink | .kitchenSink, .laundrySink | .kitchenSink, .serviceSink =>
    return .review "Confirm the clinical, laundry or service sink exception classification."
  | .kitchenSink, _ =>
    return .excluded "The fixture type is outside the kitchen sink faucet check."
  if ← r.ors447145Exception then
    return .review "Review the claimed ORS 447.145 statutory fixture exception."
  if ← r.otherException then
    return .review "Review the recorded fixture exception or alternate approval."
  match k with
  | .lavatory =>
    if ← r.metering then
      return .review "Review the metering faucet per-cycle volume limit separately."
    let useCls ← r.useClass
    let occCls ← r.occupancyClass
    let some tier := lavatoryTier useCls occCls
      | return .review "Classify the lavatory faucet as public or private and residential or nonresidential."
    if tier == .conflict then
      return .review "Resolve the conflict between the public/private and residential/nonresidential lavatory classifications."
    let basis ← r.unitBasis
    if basis != "US" && basis != "SI" then
      return .review "Select the published US or SI unit basis."
    let us := basis == "US"
    guard (r.flowUnit == some (flowUnitFor us) && r.pressureUnit == some (pressureUnitFor us))
    let flow ← r.flowRate
    guard (flow.low > 0)
    let pressure ← r.ratedPressure
    let ceiling ← lavatoryCeiling us tier
    return .flow ⟨flow, flowUnitFor us, 0, some ceiling⟩ pressure (pressureUnitFor us) (requiredPressure us)
  | .urinal =>
    if ← r.nonwaterUrinal then
      return .excluded "Nonwater urinals are outside the flushing urinal check."
    let watersense ← r.watersenseUrinal
    let basis ← r.unitBasis
    if basis != "US" && basis != "SI" then
      return .review "Select the published US or SI unit basis."
    let us := basis == "US"
    guard (r.flushUnit == some (flushUnitFor us))
    let vol ← r.flushVolume
    guard (vol.low > 0)
    return .urinal ⟨vol, flushUnitFor us, 0, some (urinalCeiling us)⟩ watersense
  | .kitchenSink =>
    let occCls ← r.occupancyClass
    if occCls != "residential" && occCls != "nonresidential" then
      return .review "Classify the kitchen sink occupancy as residential or nonresidential."
    if ← r.metering then
      return .review "Review the metering faucet volume per cycle."
    if ← r.temporaryBoost then
      if occCls == "nonresidential" then
        return .review "Review whether the temporary boost allowance applies to a nonresidential kitchen sink faucet."
      return .review "Review the temporary boost peak flow and automatic reversion upon valve closure."
    let basis ← r.unitBasis
    if basis != "US" && basis != "SI" then
      return .review "Select the published US or SI unit basis."
    let us := basis == "US"
    guard (r.flowUnit == some (flowUnitFor us) && r.pressureUnit == some (pressureUnitFor us))
    let flow ← r.flowRate
    guard (flow.low > 0)
    let pressure ← r.ratedPressure
    return .flow ⟨flow, flowUnitFor us, 0, some (kitchenCeiling us)⟩ pressure (pressureUnitFor us) (requiredPressure us)

def settle : Scope → Finding
  | .excluded reason => .outside reason
  | .review reason => .review reason
  | .flow x pressure _ required =>
    if pressure.low == required && pressure.high == required then x.decideReading
    else .review "Verify the flow rating at the required test pressure of 60 psi (414 kPa)."
  | .urinal x watersense =>
    match x.decideReading with
    | .failed reason => .failed reason
    | other =>
      if watersense then other
      else .failed "The flushing urinal does not meet the EPA WaterSense Flushing Urinal Specification."

def evaluate (k : Check) (r : Record) : Option Finding :=
  (scope k r).map settle

/-- Fixed unit labels and numeric readings only. No record text is echoed. -/
def metrics (k : Check) (r : Record) : Json :=
  match scope k r with
  | some (.flow x pressure pressureUnit required) =>
    Json.mkObj [
      ("comparison", toJson x),
      ("ratedPressure", toJson pressure),
      ("pressureUnit", toJson pressureUnit),
      ("requiredPressure", toJson required)
    ]
  | some (.urinal x watersense) =>
    Json.mkObj [
      ("comparison", toJson x),
      ("watersenseUrinal", toJson watersense)
    ]
  | _ => Json.mkObj []

/-! Soundness. -/

theorem pressureMatches_exact (us : Bool) (p : Reading) :
    pressureMatches us p = true ↔ p.value = requiredPressure us ∧ p.error = 0 := by
  unfold pressureMatches requiredPressure Garage.Reading.low Garage.Reading.high
  cases us <;> simp <;> omega

theorem public_stricter_than_private (us : Bool) (a b : Nat)
    (ha : lavatoryCeiling us .publicNonresidential = some a)
    (hb : lavatoryCeiling us .privateResidential = some b) : a < b := by
  cases us <;> simp [lavatoryCeiling] at ha hb <;> omega

theorem unconfirmed_record (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, scope, guard, h]

theorem unconfirmed_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, scope, guard, h]

theorem settle_flow_met (x : Range) (p : Reading) (u : String) (req : Nat) (reason : String)
    (h : settle (.flow x p u req) = .met reason) :
    p.low = req ∧ p.high = req ∧ x.decideReading = .met reason := by
  simp only [settle] at h
  split at h
  · rename_i hp
    simp only [Bool.and_eq_true, beq_iff_eq] at hp
    exact ⟨hp.1, hp.2, h⟩
  · contradiction

theorem settle_urinal_met (x : Range) (ws : Bool) (reason : String)
    (h : settle (.urinal x ws) = .met reason) :
    ws = true ∧ x.decideReading = .met reason := by
  simp only [settle] at h
  cases hd : x.decideReading with
  | failed msg => simp [hd] at h
  | met msg =>
    simp [hd] at h
    cases ws <;> simp at h
    exact ⟨rfl, by rw [h]⟩
  | review msg =>
    simp [hd] at h
    cases ws <;> simp at h
  | outside msg =>
    simp [hd] at h
    cases ws <;> simp at h

/-- Any met finding guarantees every actual reading within the error interval
    stays at or below the applicable maximum, and for faucets the rated test
    pressure equals the required pressure with zero uncertainty, while for
    flushing urinals WaterSense compliance is confirmed. -/
theorem met_sound (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.met reason)) :
    (∃ x p u req, scope k r = some (.flow x p u req) ∧
      p.low = req ∧ p.high = req ∧
      ∀ n, x.reading.low ≤ n → n ≤ x.reading.high →
        ∀ upper, x.maximum = some upper → n ≤ upper) ∨
    (∃ x, scope k r = some (.urinal x true) ∧
      ∀ n, x.reading.low ≤ n → n ≤ x.reading.high →
        ∀ upper, x.maximum = some upper → n ≤ upper) := by
  unfold evaluate at h
  cases hs : scope k r with
  | none => simp [hs] at h
  | some s =>
    simp [hs] at h
    cases s with
    | excluded msg => simp [settle] at h
    | review msg => simp [settle] at h
    | flow x p u req =>
      obtain ⟨hl, hh, hd⟩ := settle_flow_met x p u req reason h
      exact Or.inl ⟨x, p, u, req, rfl, hl, hh, fun n hlo hhi upper hu =>
        (Measurement.interval_sound x reason hd n hlo hhi).2 upper hu⟩
    | urinal x ws =>
      obtain ⟨hws, hd⟩ := settle_urinal_met x ws reason h
      subst hws
      exact Or.inr ⟨x, rfl, fun n hlo hhi upper hu =>
        (Measurement.interval_sound x reason hd n hlo hhi).2 upper hu⟩

/-- Conflicting public/private and residential/nonresidential classifications
    never produce a passing or failing lavatory finding. -/
theorem lavatory_conflict_never_decides (r : Record) (useCls occCls : String)
    (hu : r.useClass = some useCls) (ho : r.occupancyClass = some occCls)
    (hc : lavatoryTier useCls occCls = some .conflict) :
    (evaluate .lavatory r).bind Finding.value = none := by
  have hnone : ∀ x : Option Scope,
      (∀ s, x = some s → (settle s).value = none) →
      (x.map settle).bind Finding.value = none := by
    intro x hx
    cases x with
    | none => rfl
    | some s => exact hx s rfl
  apply hnone
  intro s hs
  unfold scope at hs
  by_cases hgate : (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
      r.recordRef.any (fun ref => !ref.trimAscii.isEmpty)) = true
  · cases hnb : r.newBuilding with
    | none => simp [hgate, guard, hnb] at hs
    | some nb =>
      cases nb
      · simp [hgate, guard, hnb] at hs; subst hs; rfl
      · cases hfix : r.fixture with
        | none => simp [hgate, guard, hnb, hfix] at hs
        | some raw =>
          cases hfk : FixtureKind.parse raw with
          | none => simp [hgate, guard, hnb, hfix, hfk] at hs; subst hs; rfl
          | some fk =>
            cases fk with
            | lavatory =>
              cases hors : r.ors447145Exception with
              | none => simp [hgate, guard, hnb, hfix, hfk, hors] at hs
              | some ors =>
                cases ors
                · cases hoth : r.otherException with
                  | none => simp [hgate, guard, hnb, hfix, hfk, hors, hoth] at hs
                  | some oth =>
                    cases oth
                    · cases hmet : r.metering with
                      | none => simp [hgate, guard, hnb, hfix, hfk, hors, hoth, hmet] at hs
                      | some m =>
                        cases m
                        · simp [hgate, guard, hnb, hfix, hfk, hors, hoth, hmet, hu, ho, hc] at hs
                          subst hs; rfl
                        · simp [hgate, guard, hnb, hfix, hfk, hors, hoth, hmet] at hs
                          subst hs; rfl
                    · simp [hgate, guard, hnb, hfix, hfk, hors, hoth] at hs; subst hs; rfl
                · simp [hgate, guard, hnb, hfix, hfk, hors] at hs; subst hs; rfl
            | _ => simp [hgate, guard, hnb, hfix, hfk] at hs; subst hs; rfl
  · simp [hgate, guard, failure] at hs

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"
  | none => "unknown"

private def common : Record where
  recordRef := some "P-1"
  recordConfirmed := some true
  inventoryConfirmed := some true
  newBuilding := some true
  ors447145Exception := some false
  otherException := some false

private def lavPublicUs : Record :=
  { common with
    fixture := some "lavatory"
    useClass := some "public"
    occupancyClass := some "nonresidential"
    metering := some false
    unitBasis := some "US"
    flowUnit := some "milliGpm"
    flowRate := some ⟨500, 0⟩
    pressureUnit := some "psi"
    ratedPressure := some ⟨60, 0⟩ }

private def lavPrivateSi : Record :=
  { common with
    fixture := some "lavatory"
    useClass := some "private"
    occupancyClass := some "residential"
    metering := some false
    unitBasis := some "SI"
    flowUnit := some "mLPerMin"
    flowRate := some ⟨5700, 0⟩
    pressureUnit := some "kPa"
    ratedPressure := some ⟨414, 0⟩ }

private def urinalUs : Record :=
  { common with
    fixture := some "urinal"
    nonwaterUrinal := some false
    watersenseUrinal := some true
    unitBasis := some "US"
    flushUnit := some "milliGpf"
    flushVolume := some ⟨500, 0⟩ }

private def urinalSi : Record :=
  { urinalUs with
    unitBasis := some "SI"
    flushUnit := some "mLPerFlush"
    flushVolume := some ⟨1900, 0⟩ }

private def kitchenUs : Record :=
  { common with
    fixture := some "kitchenSink"
    occupancyClass := some "residential"
    metering := some false
    temporaryBoost := some false
    unitBasis := some "US"
    flowUnit := some "milliGpm"
    flowRate := some ⟨1800, 0⟩
    pressureUnit := some "psi"
    ratedPressure := some ⟨60, 0⟩ }

private def kitchenSi : Record :=
  { kitchenUs with
    occupancyClass := some "nonresidential"
    unitBasis := some "SI"
    flowUnit := some "mLPerMin"
    flowRate := some ⟨6800, 0⟩
    pressureUnit := some "kPa"
    ratedPressure := some ⟨414, 0⟩ }

#guard (evaluate .lavatory { lavPublicUs with flowRate := some ⟨0,0⟩ }).isNone
#guard (evaluate .urinal { urinalUs with flushVolume := some ⟨0,0⟩ }).isNone
#guard (evaluate .kitchenSink { kitchenUs with metering := none }).isNone
#guard tag (evaluate .kitchenSink { kitchenUs with metering := some true }) == "review"

-- Lavatory faucets: public/nonresidential and private/residential, US and SI, boundaries and uncertainty.
#guard tag (evaluate .lavatory lavPublicUs) == "met"
#guard tag (evaluate .lavatory { lavPublicUs with flowRate := some ⟨501, 0⟩ }) == "failed"
#guard tag (evaluate .lavatory { lavPublicUs with flowRate := some ⟨500, 1⟩ }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with flowRate := some ⟨499, 1⟩ }) == "met"
#guard tag (evaluate .lavatory { lavPublicUs with flowRate := some ⟨502, 1⟩ }) == "failed"
#guard tag (evaluate .lavatory { lavPublicUs with unitBasis := some "SI", flowUnit := some "mLPerMin",
                                                  flowRate := some ⟨1900, 0⟩, pressureUnit := some "kPa",
                                                  ratedPressure := some ⟨414, 0⟩ }) == "met"
#guard tag (evaluate .lavatory { lavPublicUs with unitBasis := some "SI", flowUnit := some "mLPerMin",
                                                  flowRate := some ⟨1901, 0⟩, pressureUnit := some "kPa",
                                                  ratedPressure := some ⟨414, 0⟩ }) == "failed"
#guard tag (evaluate .lavatory lavPrivateSi) == "met"
#guard tag (evaluate .lavatory { lavPrivateSi with flowRate := some ⟨5701, 0⟩ }) == "failed"
#guard tag (evaluate .lavatory { lavPrivateSi with unitBasis := some "US", flowUnit := some "milliGpm",
                                                   flowRate := some ⟨1500, 0⟩, pressureUnit := some "psi",
                                                   ratedPressure := some ⟨60, 0⟩ }) == "met"
#guard tag (evaluate .lavatory { lavPrivateSi with unitBasis := some "US", flowUnit := some "milliGpm",
                                                   flowRate := some ⟨1501, 0⟩, pressureUnit := some "psi",
                                                   ratedPressure := some ⟨60, 0⟩ }) == "failed"
-- Classification conflicts, metering, wash fountains and unrecognized classes route to review.
#guard tag (evaluate .lavatory { lavPublicUs with useClass := some "private" }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with occupancyClass := some "residential" }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with useClass := some "mixed" }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with occupancyClass := some "commercial" }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with metering := some true }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with metering := none }) == "unknown"
#guard tag (evaluate .lavatory { common with fixture := some "washFountain" }) == "review"
-- Pressure and unit enforcement on lavatory faucets.
#guard tag (evaluate .lavatory { lavPublicUs with ratedPressure := some ⟨80, 0⟩ }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with ratedPressure := some ⟨60, 1⟩ }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with flowRate := some ⟨900, 0⟩, ratedPressure := some ⟨80, 0⟩ }) == "review"
#guard tag (evaluate .lavatory { lavPrivateSi with ratedPressure := some ⟨552, 0⟩ }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with flowUnit := some "mLPerMin" }) == "unknown"
#guard tag (evaluate .lavatory { lavPublicUs with pressureUnit := some "kPa" }) == "unknown"
#guard tag (evaluate .lavatory { lavPublicUs with unitBasis := some "metric" }) == "review"
#guard tag (evaluate .lavatory { lavPublicUs with ratedPressure := none }) == "unknown"

-- Flushing urinals: US and SI boundaries, uncertainty, WaterSense, nonwater exclusion.
#guard tag (evaluate .urinal urinalUs) == "met"
#guard tag (evaluate .urinal { urinalUs with flushVolume := some ⟨501, 0⟩ }) == "failed"
#guard tag (evaluate .urinal { urinalUs with flushVolume := some ⟨500, 1⟩ }) == "review"
#guard tag (evaluate .urinal { urinalUs with flushVolume := some ⟨499, 1⟩ }) == "met"
#guard tag (evaluate .urinal { urinalUs with flushVolume := some ⟨502, 1⟩ }) == "failed"
#guard tag (evaluate .urinal urinalSi) == "met"
#guard tag (evaluate .urinal { urinalSi with flushVolume := some ⟨1901, 0⟩ }) == "failed"
#guard tag (evaluate .urinal { urinalUs with watersenseUrinal := some false }) == "failed"
#guard tag (evaluate .urinal { urinalUs with flushVolume := some ⟨500, 1⟩, watersenseUrinal := some false }) == "failed"
#guard tag (evaluate .urinal { urinalUs with watersenseUrinal := none }) == "unknown"
#guard tag (evaluate .urinal { urinalUs with nonwaterUrinal := some true, watersenseUrinal := none,
                                             flushVolume := none }) == "outside"
#guard tag (evaluate .urinal { urinalUs with nonwaterUrinal := none }) == "unknown"
#guard tag (evaluate .urinal { urinalUs with flushUnit := some "mLPerFlush" }) == "unknown"
#guard tag (evaluate .urinal { urinalUs with flushUnit := some "milliGpm" }) == "unknown"
#guard tag (evaluate .urinal { urinalUs with unitBasis := some "imperial" }) == "review"

-- Kitchen sink faucets: residential and nonresidential, US and SI, temporary boost, §420.2 exceptions.
#guard tag (evaluate .kitchenSink kitchenUs) == "met"
#guard tag (evaluate .kitchenSink { kitchenUs with flowRate := some ⟨1801, 0⟩ }) == "failed"
#guard tag (evaluate .kitchenSink { kitchenUs with flowRate := some ⟨1800, 1⟩ }) == "review"
#guard tag (evaluate .kitchenSink kitchenSi) == "met"
#guard tag (evaluate .kitchenSink { kitchenSi with flowRate := some ⟨6801, 0⟩ }) == "failed"
#guard tag (evaluate .kitchenSink { kitchenUs with temporaryBoost := some true }) == "review"
#guard tag (evaluate .kitchenSink { kitchenSi with temporaryBoost := some true }) == "review"
#guard tag (evaluate .kitchenSink { kitchenUs with temporaryBoost := none }) == "unknown"
#guard tag (evaluate .kitchenSink { kitchenUs with occupancyClass := some "mixed" }) == "review"
#guard tag (evaluate .kitchenSink { kitchenUs with occupancyClass := none }) == "unknown"
#guard tag (evaluate .kitchenSink { kitchenUs with ratedPressure := some ⟨80, 0⟩ }) == "review"
#guard tag (evaluate .kitchenSink { kitchenSi with ratedPressure := some ⟨414, 2⟩ }) == "review"
#guard tag (evaluate .kitchenSink { kitchenUs with flowUnit := some "gpm" }) == "unknown"
#guard tag (evaluate .kitchenSink { common with fixture := some "clinicalSink" }) == "review"
#guard tag (evaluate .kitchenSink { common with fixture := some "laundrySink" }) == "review"
#guard tag (evaluate .kitchenSink { common with fixture := some "serviceSink" }) == "review"

-- Cross-fixture isolation: each check marks other fixture kinds outside.
#guard tag (evaluate .urinal lavPublicUs) == "outside"
#guard tag (evaluate .kitchenSink lavPublicUs) == "outside"
#guard tag (evaluate .lavatory urinalUs) == "outside"
#guard tag (evaluate .kitchenSink urinalUs) == "outside"
#guard tag (evaluate .lavatory kitchenUs) == "outside"
#guard tag (evaluate .urinal kitchenUs) == "outside"
#guard tag (evaluate .lavatory { common with fixture := some "other" }) == "outside"
#guard tag (evaluate .urinal { common with fixture := some "clinicalSink" }) == "outside"
#guard tag (evaluate .kitchenSink { common with fixture := some "washFountain" }) == "outside"

-- Explicit ORS 447.145 exception, other exception, new-building scope and record gates across all 3 checks.
#guard [(Check.lavatory, lavPublicUs), (.urinal, urinalUs), (.kitchenSink, kitchenUs)].all fun (k, r) =>
  tag (evaluate k { r with ors447145Exception := some true }) == "review" &&
  tag (evaluate k { r with ors447145Exception := none }) == "unknown" &&
  tag (evaluate k { r with otherException := some true }) == "review" &&
  tag (evaluate k { r with otherException := none }) == "unknown" &&
  tag (evaluate k { r with newBuilding := some false }) == "outside" &&
  tag (evaluate k { r with newBuilding := none }) == "unknown" &&
  tag (evaluate k { r with fixture := some "mystery" }) == "review" &&
  tag (evaluate k { r with fixture := none }) == "unknown" &&
  tag (evaluate k { r with recordRef := some "   " }) == "unknown" &&
  tag (evaluate k { r with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { r with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k {}) == "unknown"

-- Metrics emit only fixed unit strings and numbers (never free-text record fields).
#guard (metrics .lavatory { lavPublicUs with recordRef := some "SECRET-REF-123" }).compress ==
  "{\"comparison\":{\"maximum\":500,\"minimum\":0,\"reading\":{\"error\":0,\"value\":500},\"unit\":\"milliGpm\"},\"pressureUnit\":\"psi\",\"ratedPressure\":{\"error\":0,\"value\":60},\"requiredPressure\":60}"
#guard (metrics .urinal { urinalSi with recordRef := some "SECRET-REF-456" }).compress ==
  "{\"comparison\":{\"maximum\":1900,\"minimum\":0,\"reading\":{\"error\":0,\"value\":1900},\"unit\":\"mLPerFlush\"},\"watersenseUrinal\":true}"
#guard (metrics .kitchenSink { kitchenUs with recordRef := some "SECRET-REF-789" }).compress ==
  "{\"comparison\":{\"maximum\":1800,\"minimum\":0,\"reading\":{\"error\":0,\"value\":1800},\"unit\":\"milliGpm\"},\"pressureUnit\":\"psi\",\"ratedPressure\":{\"error\":0,\"value\":60},\"requiredPressure\":60}"
#guard (metrics .lavatory { lavPublicUs with useClass := some "private" }).compress == "{}"
#guard (metrics .urinal lavPublicUs).compress == "{}"
#guard (metrics .kitchenSink { kitchenUs with flowUnit := some "mLPerMin" }).compress == "{}"
#guard (fromJson? (α := Record) (toJson lavPublicUs)).toOption.map (fun r => tag (evaluate .lavatory r)) == some "met"

end Tests

end Oregon.Building.FixtureEfficiency
