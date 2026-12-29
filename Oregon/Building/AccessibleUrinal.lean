import Oregon.Building.Measurement

/-! DOJ 2010 ADA §§605.1–605.4 (PDF p. 174) read with §§305 (PDF pp. 111–113),
    308.2.1 (PDF p. 118), 309 (PDF p. 120), and scoping §213.3.3 (PDF p. 74).
    One reviewed urinal occurrence.

    Four independent checks cover urinal type and rim height (§605.2),
    rim-to-back fixture depth (§605.2), forward-approach clear floor space
    including alcove maneuvering clearance (§605.3, §305), and flush controls
    including hand-operated reach and activating force (§605.4, §309, §308.2.1).

    Lengths and absolute errors use µm. Activating forces use `milliLbf` (US) or
    `mN` (SI). US and SI are separate published dimension sets; no unit
    conversion enters a decision.

    Multi-urinal room scoping counts (§213.3.3), knee and toe clearance geometry
    (§306), obstructed reach geometry (§308.2.2, §308.3.2), side-reach
    alternatives (§308.3), and detailed §302 carpet/opening surface geometry are
    reviewed separately.

    Record fields:
    - `recordRef`, `recordConfirmed`, `inventoryConfirmed`: review gates.
    - `accessibleUrinal`: urinal is designated or required to comply with §605.
    - `exceptionOrAlternate`: any claimed exception or §103 equivalent
      facilitation.
    - `unitBasis`: `"US"` or `"SI"`.
    - `urinalType`: `"wallHung"`, `"stall"`, or `"other"`.
    - `rimHeightUm`: wall-hung rim height above finish floor or ground (µm).
    - `rimToBackConfirmed`: depth measured from outer face of rim to back of
      fixture.
    - `fixtureDepthUm`: fixture depth from outer face of rim to back (µm).
    - `forwardApproach`: clear floor space positioned for forward approach.
    - `adjoinsRouteOrSpace`: one full unobstructed side adjoins an accessible
      route or another clear floor space (§305.6).
    - `surfaceComplies302`: floor or ground surface complies with §302.
    - `noLevelChanges`: no changes in level within the clear floor space
      (§305.2).
    - `slopeWithin1To48`: floor or ground slope does not exceed 1:48 (§305.2
      Exception).
    - `usesKneeToeClearance`: clear floor space includes under-fixture space
      relying on §306 knee/toe clearance (§305.4).
    - `inAlcove`: clear floor space is in an alcove or confined on all or part
      of three sides (§305.7).
    - `alcoveDepthUm`: alcove depth when `inAlcove` is true (µm).
    - `clearFloorWidthUm`: clear floor width perpendicular to forward approach
      (µm).
    - `clearFloorLengthUm`: clear floor length along forward approach (µm).
    - `flushControlType`: `"handOperated"`, `"automatic"`, or `"other"`.
    - `flushClearFloorProvided`: §305 clear floor space serves hand-operated
      flush control (§309.2).
    - `flushReachObstructed`: hand-operated flush control reach is obstructed
      (§308.2.2 / §308.3.2).
    - `flushControlHeightUm`: height of hand-operated flush control above
      finish floor or ground (µm).
    - `oneHandOperable`: operable with one hand (§309.4).
    - `noTightGrasping`: does not require tight grasping, pinching, or twisting
      of the wrist (§309.4).
    - `forceUnit`: `"milliLbf"` (US) or `"mN"` (SI).
    - `flushForce`: activating force reading in `forceUnit` (§309.4). -/
namespace Oregon.Building.AccessibleUrinal
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | height | depth | clearFloor | flushControls
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  accessibleUrinal : Option Bool := none
  exceptionOrAlternate : Option Bool := none
  unitBasis : Option String := none
  urinalType : Option String := none
  rimHeightUm : Option Reading := none
  rimToBackConfirmed : Option Bool := none
  fixtureDepthUm : Option Reading := none
  forwardApproach : Option Bool := none
  adjoinsRouteOrSpace : Option Bool := none
  surfaceComplies302 : Option Bool := none
  noLevelChanges : Option Bool := none
  slopeWithin1To48 : Option Bool := none
  usesKneeToeClearance : Option Bool := none
  inAlcove : Option Bool := none
  alcoveDepthUm : Option Reading := none
  clearFloorWidthUm : Option Reading := none
  clearFloorLengthUm : Option Reading := none
  flushControlType : Option String := none
  flushClearFloorProvided : Option Bool := none
  flushReachObstructed : Option Bool := none
  flushControlHeightUm : Option Reading := none
  oneHandOperable : Option Bool := none
  noTightGrasping : Option Bool := none
  forceUnit : Option String := none
  flushForce : Option Reading := none
  deriving FromJson, ToJson, Inhabited

structure Limits where
  basis : String
  rimHeightMax : Nat
  depthMin : Nat
  clearWidthMin : Nat
  clearLengthMin : Nat
  alcoveDepthTrigger : Nat
  alcoveWidthMin : Nat
  reachMin : Nat
  reachMax : Nat
  forceUnit : String
  forceMax : Nat

def limits (basis : String) : Option Limits :=
  if basis == "US" then
    some ⟨"US", 431800, 342900, 762000, 1219200, 609600, 914400, 381000, 1219200, "milliLbf", 5000⟩
  else if basis == "SI" then
    some ⟨"SI", 430000, 345000, 760000, 1220000, 610000, 915000, 380000, 1220000, "mN", 22200⟩
  else none

def fixedUrinalType : String → Option String
  | "wallHung" => some "wallHung"
  | "stall" => some "stall"
  | "other" => some "other"
  | _ => none

def fixedFlushControlType : String → Option String
  | "handOperated" => some "handOperated"
  | "automatic" => some "automatic"
  | "other" => some "other"
  | _ => none

/-- Lowest and highest required clear floor width implied by an alcove depth interval (§305.7.1). -/
def requiredClearWidth (l : Limits) (alcoveDepth : Reading) : Nat × Nat :=
  if alcoveDepth.high ≤ l.alcoveDepthTrigger then (l.clearWidthMin, l.clearWidthMin)
  else if alcoveDepth.low > l.alcoveDepthTrigger then (l.alcoveWidthMin, l.alcoveWidthMin)
  else (l.clearWidthMin, l.alcoveWidthMin)

def checkClearWidth (l : Limits) (inAlcove : Bool) (alcoveDepth : Option Reading)
    (width : Reading) : Option Finding := do
  let (least, most) ←
    if inAlcove then
      let d ← alcoveDepth
      some (requiredClearWidth l d)
    else
      some (l.clearWidthMin, l.clearWidthMin)
  if width.low ≥ most then
    return .met "The clear floor width meets the required minimum."
  else if width.high < least then
    return .failed "The clear floor width falls below the required minimum."
  else
    return .review "Resolve clear floor width or alcove depth uncertainty near the limit."

def checkFlushHeight (l : Limits) (obstructed : Bool)
    (height : Option Reading) : Option Finding := do
  if obstructed then
    return .review "Verify obstructed flush control reach range under section 308.2.2 or 308.3.2 separately."
  let h ← height
  guard (h.low > 0)
  return (Range.mk h "um" l.reachMin (some l.reachMax)).decideReading

/-- Combine independent sub-findings with strict precedence: failed, then review, then met. -/
def combineFindings (success : String) (xs : List Finding) : Finding :=
  if let some (.failed msg) := xs.find? (fun f => match f with | .failed _ => true | _ => false) then
    .failed msg
  else if let some (.review msg) := xs.find? (fun f => match f with | .review _ => true | _ => false) then
    .review msg
  else if let some (.outside msg) := xs.find? (fun f => match f with | .outside _ => true | _ => false) then
    .outside msg
  else
    .met success

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.accessibleUrinal) then
    return .outside "This urinal is not designated as an accessible urinal."
  if ← r.exceptionOrAlternate then
    return .review "Review any claimed accessibility exception or equivalent facilitation separately."
  let some l := limits (← r.unitBasis)
    | return .review "Select the published US or SI unit basis."
  match k with
  | .height =>
    match ← r.urinalType with
    | "stall" =>
      return .met "A stall-type urinal meets the urinal height requirement."
    | "wallHung" =>
      let h ← r.rimHeightUm
      guard (h.low > 0)
      return (Range.mk h "um" 0 (some l.rimHeightMax)).decideReading
    | "other" =>
      return .failed "Only stall-type and wall-hung urinals comply with the urinal type requirement."
    | _ =>
      return .review "Classify the urinal as stall, wallHung or other."
  | .depth =>
    if !(← r.rimToBackConfirmed) then
      return .review "Confirm fixture depth is measured from the outer face of the urinal rim to the back of the fixture."
    let d ← r.fixtureDepthUm
    guard (d.low > 0)
    return (Range.mk d "um" l.depthMin none).decideReading
  | .clearFloor =>
    let forward ← r.forwardApproach
    let adjoins ← r.adjoinsRouteOrSpace
    let surface ← r.surfaceComplies302
    let noLevel ← r.noLevelChanges
    let slope ← r.slopeWithin1To48
    let kneeToe ← r.usesKneeToeClearance
    let alcove ← r.inAlcove
    let width ← r.clearFloorWidthUm
    let length ← r.clearFloorLengthUm
    guard (width.low > 0 && length.low > 0)
    let widthFinding ← checkClearWidth l alcove r.alcoveDepthUm width
    let lengthFinding := (Range.mk length "um" l.clearLengthMin none).decideReading
    let boolFinding ← assess "The clear floor space positioning, approach and surface requirements are confirmed."
      [(some forward, "forward approach"),
       (some adjoins, "unobstructed side adjoining an accessible route or clear floor space"),
       (some surface, "floor or ground surface compliance"),
       (some noLevel, "absence of level changes"),
       (some slope, "surface slope within 1:48")]
    let kneeToeFinding :=
      if kneeToe then
        .review "Verify knee and toe clearance included in the clear floor space under section 306 separately."
      else
        .met "No section 306 knee or toe clearance is required."
    return combineFindings
      "The clear floor space meets the forward-approach, size, alcove and surface requirements."
      [boolFinding, widthFinding, lengthFinding, kneeToeFinding]
  | .flushControls =>
    match ← r.flushControlType with
    | "automatic" =>
      return .met "Automatic flush controls comply with the urinal flush control requirement."
    | "other" =>
      return .failed "Flush controls must be hand operated or automatic."
    | "handOperated" =>
      let hasClearFloor ← r.flushClearFloorProvided
      let obstructed ← r.flushReachObstructed
      let oneHand ← r.oneHandOperable
      let noGrasp ← r.noTightGrasping
      let fUnit ← r.forceUnit
      guard (fUnit == l.forceUnit)
      let force ← r.flushForce
      let heightFinding ← checkFlushHeight l obstructed r.flushControlHeightUm
      let forceFinding := (Range.mk force l.forceUnit 0 (some l.forceMax)).decideReading
      let opFinding ← assess "Hand-operated flush control clear floor space and operation requirements are confirmed."
        [(some hasClearFloor, "clear floor space at flush control"),
         (some oneHand, "one-hand operation"),
         (some noGrasp, "operation without tight grasping, pinching or twisting")]
      return combineFindings
        "Hand-operated flush controls meet the reach, operation and activating force requirements."
        [opFinding, heightFinding, forceFinding]
    | _ =>
      return .review "Classify flush controls as handOperated, automatic or other."

/-- Fixed labels and numeric readings only. No unvalidated record text is echoed. -/
def metrics (k : Check) (r : Record) : Json :=
  let l := r.unitBasis.bind limits
  match k with
  | .height =>
    Json.mkObj [
      ("unitBasis", toJson (l.map (·.basis))),
      ("urinalType", toJson (r.urinalType.bind fixedUrinalType)),
      ("rimHeightUm", toJson r.rimHeightUm),
      ("maximumRimHeightUm", toJson (l.map (·.rimHeightMax)))
    ]
  | .depth =>
    Json.mkObj [
      ("unitBasis", toJson (l.map (·.basis))),
      ("fixtureDepthUm", toJson r.fixtureDepthUm),
      ("minimumDepthUm", toJson (l.map (·.depthMin)))
    ]
  | .clearFloor =>
    let reqWidth : Option Nat := do
      let lim ← l
      let alcove ← r.inAlcove
      if !alcove then return lim.clearWidthMin
      let depth ← r.alcoveDepthUm
      let (least, most) := requiredClearWidth lim depth
      if least == most then some least else none
    Json.mkObj [
      ("unitBasis", toJson (l.map (·.basis))),
      ("clearFloorWidthUm", toJson r.clearFloorWidthUm),
      ("minimumClearWidthUm", toJson reqWidth),
      ("clearFloorLengthUm", toJson r.clearFloorLengthUm),
      ("minimumClearLengthUm", toJson (l.map (·.clearLengthMin))),
      ("inAlcove", toJson r.inAlcove),
      ("alcoveDepthUm", toJson r.alcoveDepthUm),
      ("alcoveDepthTriggerUm", toJson (l.map (·.alcoveDepthTrigger)))
    ]
  | .flushControls =>
    let heightComp : Option Range := do
      let lim ← l
      guard (r.flushControlType == some "handOperated" && r.flushReachObstructed == some false)
      return ⟨← r.flushControlHeightUm, "um", lim.reachMin, some lim.reachMax⟩
    let forceComp : Option Range := do
      let lim ← l
      guard (r.flushControlType == some "handOperated" && r.forceUnit == some lim.forceUnit)
      return ⟨← r.flushForce, lim.forceUnit, 0, some lim.forceMax⟩
    Json.mkObj [
      ("unitBasis", toJson (l.map (·.basis))),
      ("flushControlType", toJson (r.flushControlType.bind fixedFlushControlType)),
      ("heightComparison", toJson heightComp),
      ("forceComparison", toJson forceComp)
    ]

/-! Soundness. -/

theorem unconfirmed_record (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

theorem unconfirmed_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

/-- A passing alcove clear-width check satisfies the 36 in / 915 mm alcove minimum
    whenever any point of the depth interval exceeds the 24 in / 610 mm trigger. -/
theorem checkClearWidth_alcove_sound (l : Limits) (depth width : Reading) (f : Finding)
    (res : checkClearWidth l true (some depth) width = some f)
    (met : f.value = some 1) :
    (depth.high ≤ l.alcoveDepthTrigger → l.clearWidthMin ≤ width.low) ∧
    (l.alcoveDepthTrigger < depth.high → l.alcoveWidthMin ≤ width.low) := by
  unfold checkClearWidth at res
  simp only [↓reduceIte, Option.pure_def, Option.bind_eq_bind, Option.bind_some] at res
  split at res
  · rename_i h
    unfold requiredClearWidth at h
    constructor <;> intro _ <;> (split at h <;> try split at h) <;> simp at h <;> omega
  · split at res
    · injection res with eq; subst eq; simp [Finding.value] at met
    · injection res with eq; subst eq; simp [Finding.value] at met

theorem combineFindings_met (success : String) (xs : List Finding) (reason : String)
    (h : combineFindings success xs = .met reason) (f : Finding) (hf : f ∈ xs) :
    ∃ msg, f = .met msg := by
  unfold combineFindings at h
  cases hf1 : xs.find? (fun x => match x with | .failed _ => true | _ => false) with
  | some x =>
    cases x with
    | failed m => simp [hf1] at h
    | _ =>
      have hp := List.find?_some hf1
      simp at hp
  | none =>
    cases hf2 : xs.find? (fun x => match x with | .review _ => true | _ => false) with
    | some x =>
      cases x with
      | review m => simp [hf1, hf2] at h
      | _ =>
        have hp := List.find?_some hf2
        simp at hp
    | none =>
      cases hf3 : xs.find? (fun x => match x with | .outside _ => true | _ => false) with
      | some x =>
        cases x with
        | outside m => simp [hf1, hf2, hf3] at h
        | _ =>
          have hp := List.find?_some hf3
          simp at hp
      | none =>
        cases f with
        | met msg => exact ⟨msg, rfl⟩
        | failed msg =>
          have := List.find?_eq_none.mp hf1 (.failed msg) hf
          simp at this
        | review msg =>
          have := List.find?_eq_none.mp hf2 (.review msg) hf
          simp at this
        | outside msg =>
          have := List.find?_eq_none.mp hf3 (.outside msg) hf
          simp at this

theorem height_wallHung_sound (r : Record) (reason : String)
    (ht : r.urinalType = some "wallHung")
    (h : evaluate .height r = some (.met reason)) :
    ∃ l x, r.unitBasis.bind limits = some l ∧ r.rimHeightUm = some x ∧
      ∀ n, x.low ≤ n → n ≤ x.high → n ≤ l.rimHeightMax := by
  unfold evaluate at h
  simp only [guard, Option.pure_def, Option.bind_eq_bind, ht] at h
  split at h
  · simp only [Option.bind_some] at h
    cases ha : r.accessibleUrinal with
    | none => simp [ha] at h
    | some acc =>
      cases acc <;> simp [ha] at h
      cases he : r.exceptionOrAlternate with
      | none => simp [he] at h
      | some exc =>
        cases exc <;> simp [he] at h
        cases hb : r.unitBasis with
        | none => simp [hb] at h
        | some basis =>
          cases hl : limits basis with
          | none => simp [hb, hl] at h
          | some l =>
            simp [hb, hl] at h
            cases hh : r.rimHeightUm with
            | none => simp [hh] at h
            | some x =>
              simp [hh] at h
              split at h
              · simp only [Option.bind_some, Option.some.injEq] at h
                exact ⟨l, x, by simp [hl], rfl, fun n hlo hhi =>
                  (Measurement.interval_sound ⟨x, "um", 0, some l.rimHeightMax⟩ reason h n hlo hhi).2
                    l.rimHeightMax rfl⟩
              · simp [failure] at h
  · simp [failure] at h

theorem depth_sound (r : Record) (reason : String)
    (h : evaluate .depth r = some (.met reason)) :
    ∃ l x, r.unitBasis.bind limits = some l ∧ r.fixtureDepthUm = some x ∧
      ∀ n, x.low ≤ n → n ≤ x.high → l.depthMin ≤ n := by
  unfold evaluate at h
  simp only [guard, Option.pure_def, Option.bind_eq_bind] at h
  split at h
  · simp only [Option.bind_some] at h
    cases ha : r.accessibleUrinal with
    | none => simp [ha] at h
    | some acc =>
      cases acc <;> simp [ha] at h
      cases he : r.exceptionOrAlternate with
      | none => simp [he] at h
      | some exc =>
        cases exc <;> simp [he] at h
        cases hb : r.unitBasis with
        | none => simp [hb] at h
        | some basis =>
          cases hl : limits basis with
          | none => simp [hb, hl] at h
          | some l =>
            simp [hb, hl] at h
            cases hc : r.rimToBackConfirmed with
            | none => simp [hc] at h
            | some conf =>
              cases conf <;> simp [hc] at h
              cases hd : r.fixtureDepthUm with
              | none => simp [hd] at h
              | some x =>
                simp [hd] at h
                split at h
                · simp only [Option.bind_some, Option.some.injEq] at h
                  exact ⟨l, x, by simp [hl], rfl, fun n hlo hhi =>
                    (Measurement.interval_sound ⟨x, "um", l.depthMin, none⟩ reason h n hlo hhi).1⟩
                · simp [failure] at h
  · simp [failure] at h

theorem flush_handOperated_sound (r : Record) (reason : String)
    (hm : r.flushControlType = some "handOperated")
    (h : evaluate .flushControls r = some (.met reason)) :
    r.flushClearFloorProvided = some true ∧
    r.flushReachObstructed = some false ∧
    r.oneHandOperable = some true ∧
    r.noTightGrasping = some true ∧
    ∃ l ht force, r.unitBasis.bind limits = some l ∧
      r.forceUnit = some l.forceUnit ∧
      r.flushControlHeightUm = some ht ∧
      r.flushForce = some force ∧
      (∀ n, ht.low ≤ n → n ≤ ht.high → l.reachMin ≤ n ∧ n ≤ l.reachMax) ∧
      (∀ f, force.low ≤ f → f ≤ force.high → f ≤ l.forceMax) := by
  unfold evaluate at h
  simp only [guard, Option.pure_def, Option.bind_eq_bind, hm] at h
  split at h
  · simp only [Option.bind_some] at h
    cases ha : r.accessibleUrinal with
    | none => simp [ha] at h
    | some acc =>
      cases acc <;> simp [ha] at h
      cases he : r.exceptionOrAlternate with
      | none => simp [he] at h
      | some exc =>
        cases exc <;> simp [he] at h
        cases hb : r.unitBasis with
        | none => simp [hb] at h
        | some basis =>
          cases hl : limits basis with
          | none => simp [hb, hl] at h
          | some l =>
            simp [hb, hl] at h
            cases hcf : r.flushClearFloorProvided with
            | none => simp [hcf] at h
            | some cf =>
              cases hob : r.flushReachObstructed with
              | none => simp [hcf, hob] at h
              | some ob =>
                cases hoh : r.oneHandOperable with
                | none => simp [hcf, hob, hoh] at h
                | some oh =>
                  cases hng : r.noTightGrasping with
                  | none => simp [hcf, hob, hoh, hng] at h
                  | some ng =>
                    cases hfu : r.forceUnit with
                    | none => simp [hcf, hob, hoh, hng, hfu] at h
                    | some fu =>
                      simp [hcf, hob, hoh, hng, hfu] at h
                      split at h
                      · rename_i hfuEq
                        simp only [Option.bind_some] at h
                        cases hff : r.flushForce with
                        | none => simp [hff] at h
                        | some force =>
                          simp [hff] at h
                          cases hhf : checkFlushHeight l ob r.flushControlHeightUm with
                          | none => simp [hhf] at h
                          | some hf =>
                            simp [hhf] at h
                            cases hop : assess
                              "Hand-operated flush control clear floor space and operation requirements are confirmed."
                              [(some cf, "clear floor space at flush control"),
                               (some oh, "one-hand operation"),
                               (some ng, "operation without tight grasping, pinching or twisting")] with
                            | none => simp [hop] at h
                            | some op =>
                              simp [hop] at h
                              obtain ⟨mOp, hmOp⟩ := combineFindings_met _ _ _ h op (by simp)
                              obtain ⟨mHt, hmHt⟩ := combineFindings_met _ _ _ h hf (by simp)
                              obtain ⟨mFc, hmFc⟩ := combineFindings_met _ _ _ h
                                (Range.mk force l.forceUnit 0 (some l.forceMax)).decideReading (by simp)
                              subst hmOp hmHt
                              have hbools : cf = true ∧ oh = true ∧ ng = true := by
                                cases cf <;> cases oh <;> cases ng <;> simp [assess] at hop
                                exact ⟨rfl, rfl, rfl⟩
                              obtain ⟨rfl, rfl, rfl⟩ := hbools
                              cases ob with
                              | true => simp [checkFlushHeight] at hhf
                              | false =>
                                unfold checkFlushHeight at hhf
                                simp only [Bool.false_eq_true, ↓reduceIte, guard, Option.pure_def,
                                  Option.bind_eq_bind] at hhf
                                cases hht : r.flushControlHeightUm with
                                | none => simp [hht] at hhf
                                | some ht =>
                                  simp [hht] at hhf
                                  split at hhf
                                  · simp only [Option.bind_some, Option.some.injEq] at hhf
                                    refine ⟨rfl, rfl, rfl, rfl, l, ht, force, by simp [hl],
                                      by simp [hfuEq], rfl, rfl, ?_, ?_⟩
                                    · intro n hlo hhi
                                      have hs := Measurement.interval_sound
                                        ⟨ht, "um", l.reachMin, some l.reachMax⟩ mHt hhf n hlo hhi
                                      exact ⟨hs.1, hs.2 l.reachMax rfl⟩
                                    · intro f hlo hhi
                                      exact (Measurement.interval_sound
                                        ⟨force, l.forceUnit, 0, some l.forceMax⟩ mFc hmFc f hlo hhi).2
                                        l.forceMax rfl
                                  · simp [failure] at hhf
                      · simp [failure] at h
  · simp [failure] at h

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def base : Record :=
  { recordRef := some "PRIVATE-URINAL-1"
    recordConfirmed := some true
    inventoryConfirmed := some true
    accessibleUrinal := some true
    exceptionOrAlternate := some false
    unitBasis := some "US"
    urinalType := some "wallHung"
    rimHeightUm := some ⟨425000, 2000⟩
    rimToBackConfirmed := some true
    fixtureDepthUm := some ⟨355000, 2000⟩
    forwardApproach := some true
    adjoinsRouteOrSpace := some true
    surfaceComplies302 := some true
    noLevelChanges := some true
    slopeWithin1To48 := some true
    usesKneeToeClearance := some false
    inAlcove := some false
    clearFloorWidthUm := some ⟨780000, 2000⟩
    clearFloorLengthUm := some ⟨1230000, 2000⟩
    flushControlType := some "handOperated"
    flushClearFloorProvided := some true
    flushReachObstructed := some false
    flushControlHeightUm := some ⟨1100000, 2000⟩
    oneHandOperable := some true
    noTightGrasping := some true
    forceUnit := some "milliLbf"
    flushForce := some ⟨4200, 200⟩ }

-- Height: US and SI limits, uncertainty, stall-type, non-qualifying type.
#guard tag (evaluate .height base) == "met"
#guard tag (evaluate .height { base with rimHeightUm := some ⟨431800, 0⟩ }) == "met"
#guard tag (evaluate .height { base with rimHeightUm := some ⟨431801, 0⟩ }) == "failed"
#guard tag (evaluate .height { base with rimHeightUm := some ⟨431800, 1⟩ }) == "review"
#guard tag (evaluate .height { base with rimHeightUm := some ⟨431000, 800⟩ }) == "met"
#guard tag (evaluate .height { base with rimHeightUm := some ⟨432000, 199⟩ }) == "failed"
#guard tag (evaluate .height { base with rimHeightUm := some ⟨432000, 200⟩ }) == "review"
#guard tag (evaluate .height { base with unitBasis := some "SI", rimHeightUm := some ⟨430000, 0⟩ }) == "met"
#guard tag (evaluate .height { base with unitBasis := some "SI", rimHeightUm := some ⟨430001, 0⟩ }) == "failed"
#guard tag (evaluate .height { base with unitBasis := some "SI", rimHeightUm := some ⟨430500, 0⟩ }) == "failed"
#guard tag (evaluate .height { base with urinalType := some "stall", rimHeightUm := none }) == "met"
#guard tag (evaluate .height { base with unitBasis := some "SI", urinalType := some "stall", rimHeightUm := none }) == "met"
#guard tag (evaluate .height { base with urinalType := some "other" }) == "failed"
#guard tag (evaluate .height { base with urinalType := some "trough" }) == "review"
#guard tag (evaluate .height { base with urinalType := none }) == "unknown"
#guard tag (evaluate .height { base with rimHeightUm := none }) == "unknown"
#guard tag (evaluate .height { base with rimHeightUm := some ⟨0, 0⟩ }) == "unknown"

-- Depth: US and SI limits, uncertainty, datum confirmation.
#guard tag (evaluate .depth base) == "met"
#guard tag (evaluate .depth { base with fixtureDepthUm := some ⟨342900, 0⟩ }) == "met"
#guard tag (evaluate .depth { base with fixtureDepthUm := some ⟨342899, 0⟩ }) == "failed"
#guard tag (evaluate .depth { base with fixtureDepthUm := some ⟨342900, 1⟩ }) == "review"
#guard tag (evaluate .depth { base with unitBasis := some "SI", fixtureDepthUm := some ⟨345000, 0⟩ }) == "met"
#guard tag (evaluate .depth { base with unitBasis := some "SI", fixtureDepthUm := some ⟨344999, 0⟩ }) == "failed"
#guard tag (evaluate .depth { base with unitBasis := some "SI", fixtureDepthUm := some ⟨343000, 0⟩ }) == "failed"
#guard tag (evaluate .depth { base with rimToBackConfirmed := some false }) == "review"
#guard tag (evaluate .depth { base with rimToBackConfirmed := none }) == "unknown"
#guard tag (evaluate .depth { base with fixtureDepthUm := none }) == "unknown"
#guard tag (evaluate .depth { base with fixtureDepthUm := some ⟨0, 0⟩ }) == "unknown"

-- Clear floor: US/SI size, alcove trigger, straddling uncertainty, booleans, knee/toe.
#guard tag (evaluate .clearFloor base) == "met"
#guard tag (evaluate .clearFloor { base with clearFloorWidthUm := some ⟨762000, 0⟩, clearFloorLengthUm := some ⟨1219200, 0⟩ }) == "met"
#guard tag (evaluate .clearFloor { base with clearFloorWidthUm := some ⟨761999, 0⟩ }) == "failed"
#guard tag (evaluate .clearFloor { base with clearFloorLengthUm := some ⟨1219199, 0⟩ }) == "failed"
#guard tag (evaluate .clearFloor { base with clearFloorWidthUm := some ⟨762000, 1⟩ }) == "review"
#guard tag (evaluate .clearFloor { base with clearFloorLengthUm := some ⟨1219200, 1⟩ }) == "review"
#guard tag (evaluate .clearFloor { base with unitBasis := some "SI", clearFloorWidthUm := some ⟨760000, 0⟩, clearFloorLengthUm := some ⟨1220000, 0⟩ }) == "met"
#guard tag (evaluate .clearFloor { base with unitBasis := some "SI", clearFloorWidthUm := some ⟨759999, 0⟩, clearFloorLengthUm := some ⟨1220000, 0⟩ }) == "failed"
#guard tag (evaluate .clearFloor { base with unitBasis := some "SI", clearFloorWidthUm := some ⟨760000, 0⟩, clearFloorLengthUm := some ⟨1219500, 0⟩ }) == "failed"
-- Alcove depth trigger (24 in / 610 mm -> 36 in / 915 mm width).
#guard tag (evaluate .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨609600, 0⟩, clearFloorWidthUm := some ⟨762000, 0⟩ }) == "met"
#guard tag (evaluate .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨609601, 0⟩, clearFloorWidthUm := some ⟨762000, 0⟩ }) == "failed"
#guard tag (evaluate .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨609601, 0⟩, clearFloorWidthUm := some ⟨914400, 0⟩ }) == "met"
#guard tag (evaluate .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨609601, 0⟩, clearFloorWidthUm := some ⟨914399, 0⟩ }) == "failed"
#guard tag (evaluate .clearFloor { base with unitBasis := some "SI", inAlcove := some true, alcoveDepthUm := some ⟨610000, 0⟩, clearFloorWidthUm := some ⟨760000, 0⟩, clearFloorLengthUm := some ⟨1220000, 0⟩ }) == "met"
#guard tag (evaluate .clearFloor { base with unitBasis := some "SI", inAlcove := some true, alcoveDepthUm := some ⟨610001, 0⟩, clearFloorWidthUm := some ⟨915000, 0⟩, clearFloorLengthUm := some ⟨1220000, 0⟩ }) == "met"
#guard tag (evaluate .clearFloor { base with unitBasis := some "SI", inAlcove := some true, alcoveDepthUm := some ⟨610001, 0⟩, clearFloorWidthUm := some ⟨914999, 0⟩, clearFloorLengthUm := some ⟨1220000, 0⟩ }) == "failed"
-- Alcove depth straddling trigger: decisive when both candidate widths agree.
#guard tag (evaluate .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨609600, 1000⟩, clearFloorWidthUm := some ⟨800000, 0⟩ }) == "review"
#guard tag (evaluate .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨609600, 1000⟩, clearFloorWidthUm := some ⟨915000, 0⟩ }) == "met"
#guard tag (evaluate .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨609600, 1000⟩, clearFloorWidthUm := some ⟨700000, 0⟩ }) == "failed"
#guard tag (evaluate .clearFloor { base with inAlcove := some true, alcoveDepthUm := none }) == "unknown"
-- Clear floor booleans, knee/toe flag, failure precedence over review.
#guard tag (evaluate .clearFloor { base with forwardApproach := some false }) == "failed"
#guard tag (evaluate .clearFloor { base with adjoinsRouteOrSpace := some false }) == "failed"
#guard tag (evaluate .clearFloor { base with surfaceComplies302 := some false }) == "failed"
#guard tag (evaluate .clearFloor { base with noLevelChanges := some false }) == "failed"
#guard tag (evaluate .clearFloor { base with slopeWithin1To48 := some false }) == "failed"
#guard tag (evaluate .clearFloor { base with usesKneeToeClearance := some true }) == "review"
#guard tag (evaluate .clearFloor { base with usesKneeToeClearance := some true, clearFloorWidthUm := some ⟨700000, 0⟩ }) == "failed"
#guard tag (evaluate .clearFloor { base with clearFloorWidthUm := some ⟨762000, 1000⟩, clearFloorLengthUm := some ⟨1000000, 0⟩ }) == "failed"
#guard tag (evaluate .clearFloor { base with clearFloorWidthUm := none }) == "unknown"
#guard tag (evaluate .clearFloor { base with clearFloorLengthUm := none }) == "unknown"
#guard tag (evaluate .clearFloor { base with forwardApproach := none }) == "unknown"

-- Flush controls: automatic, hand-operated US/SI reach & force, units, obstructed reach.
#guard tag (evaluate .flushControls base) == "met"
#guard tag (evaluate .flushControls { base with flushControlType := some "automatic", flushClearFloorProvided := none, flushReachObstructed := none, flushControlHeightUm := none, oneHandOperable := none, noTightGrasping := none, forceUnit := none, flushForce := none }) == "met"
#guard tag (evaluate .flushControls { base with flushControlType := some "other" }) == "failed"
#guard tag (evaluate .flushControls { base with flushControlType := some "foot" }) == "review"
#guard tag (evaluate .flushControls { base with flushControlHeightUm := some ⟨381000, 0⟩, flushForce := some ⟨5000, 0⟩ }) == "met"
#guard tag (evaluate .flushControls { base with flushControlHeightUm := some ⟨1219200, 0⟩, flushForce := some ⟨5000, 0⟩ }) == "met"
#guard tag (evaluate .flushControls { base with flushControlHeightUm := some ⟨380999, 0⟩ }) == "failed"
#guard tag (evaluate .flushControls { base with flushControlHeightUm := some ⟨1219201, 0⟩ }) == "failed"
#guard tag (evaluate .flushControls { base with flushControlHeightUm := some ⟨1219200, 1⟩ }) == "review"
#guard tag (evaluate .flushControls { base with flushForce := some ⟨5001, 0⟩ }) == "failed"
#guard tag (evaluate .flushControls { base with flushForce := some ⟨5000, 1⟩ }) == "review"
#guard tag (evaluate .flushControls { base with unitBasis := some "SI", forceUnit := some "mN", flushControlHeightUm := some ⟨380000, 0⟩, flushForce := some ⟨22200, 0⟩ }) == "met"
#guard tag (evaluate .flushControls { base with unitBasis := some "SI", forceUnit := some "mN", flushControlHeightUm := some ⟨1220000, 0⟩, flushForce := some ⟨22200, 0⟩ }) == "met"
#guard tag (evaluate .flushControls { base with unitBasis := some "SI", forceUnit := some "mN", flushControlHeightUm := some ⟨379999, 0⟩, flushForce := some ⟨22200, 0⟩ }) == "failed"
#guard tag (evaluate .flushControls { base with unitBasis := some "SI", forceUnit := some "mN", flushControlHeightUm := some ⟨1220001, 0⟩, flushForce := some ⟨22200, 0⟩ }) == "failed"
#guard tag (evaluate .flushControls { base with unitBasis := some "SI", forceUnit := some "mN", flushControlHeightUm := some ⟨1000000, 0⟩, flushForce := some ⟨22201, 0⟩ }) == "failed"
#guard tag (evaluate .flushControls { base with forceUnit := some "mN", flushForce := some ⟨1000, 0⟩ }) == "unknown"
#guard tag (evaluate .flushControls { base with unitBasis := some "SI", forceUnit := some "milliLbf" }) == "unknown"
#guard tag (evaluate .flushControls { base with oneHandOperable := some false }) == "failed"
#guard tag (evaluate .flushControls { base with noTightGrasping := some false }) == "failed"
#guard tag (evaluate .flushControls { base with flushClearFloorProvided := some false }) == "failed"
#guard tag (evaluate .flushControls { base with flushReachObstructed := some true, flushControlHeightUm := none }) == "review"
#guard tag (evaluate .flushControls { base with flushReachObstructed := some true, flushForce := some ⟨6000, 0⟩ }) == "failed"
#guard tag (evaluate .flushControls { base with flushForce := none }) == "unknown"
#guard tag (evaluate .flushControls { base with flushControlHeightUm := none }) == "unknown"

-- Scope, exception, unit basis and review gates across all 4 selectors.
#guard [Check.height, .depth, .clearFloor, .flushControls].all fun k =>
  tag (evaluate k { base with accessibleUrinal := some false }) == "outside" &&
  tag (evaluate k { base with accessibleUrinal := none }) == "unknown" &&
  tag (evaluate k { base with exceptionOrAlternate := some true }) == "review" &&
  tag (evaluate k { base with exceptionOrAlternate := none }) == "unknown" &&
  tag (evaluate k { base with unitBasis := some "metric" }) == "review" &&
  tag (evaluate k { base with unitBasis := none }) == "unknown" &&
  tag (evaluate k { base with recordRef := some "  " }) == "unknown" &&
  tag (evaluate k { base with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { base with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k {}) == "unknown"

-- JSON round trip and fixed-label metrics.
#guard (fromJson? (α := Record) (toJson base)).toOption.map (fun r => tag (evaluate .height r)) == some "met"
#guard ((metrics .height base).getObjValAs? Nat "maximumRimHeightUm").toOption == some 431800
#guard ((metrics .depth { base with unitBasis := some "SI" }).getObjValAs? Nat "minimumDepthUm").toOption == some 345000
#guard ((metrics .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨700000, 0⟩ }).getObjValAs? Nat
  "minimumClearWidthUm").toOption == some 914400
#guard ((metrics .clearFloor { base with inAlcove := some true, alcoveDepthUm := some ⟨609600, 1000⟩ }).getObjVal?
  "minimumClearWidthUm").toOption == some Json.null
#guard ((metrics .clearFloor base).getObjValAs? Nat "minimumClearWidthUm").toOption == some 762000
#guard ((metrics .flushControls base).getObjValAs? String "flushControlType").toOption == some "handOperated"
#guard ((metrics .flushControls { base with flushControlType := some "automatic" }).getObjVal? "forceComparison").toOption == some Json.null
#guard ((metrics .height { base with unitBasis := some "bogus", urinalType := some "secret" }).getObjVal? "unitBasis").toOption == some Json.null
#guard ((metrics .height { base with unitBasis := some "bogus", urinalType := some "secret" }).getObjVal? "urinalType").toOption == some Json.null
#guard ((metrics .flushControls { base with flushControlType := some "secret" }).getObjVal? "flushControlType").toOption == some Json.null

end Tests

end Oregon.Building.AccessibleUrinal
