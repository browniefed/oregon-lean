import Lean

/-! ORSC 2023 with the January 2026 amendment. All areas in square micrometres.
A survey covers one rectangular floor partitioned into horizontal ceiling zones.
Error in any subset of their areas is bounded by the single area error. -/

namespace Oregon.Building.Residential
open Lean

structure Zone where
  areaUm2 : Nat
  heightUm : Nat
  deriving FromJson, ToJson

structure Loft where
  depthUm : Nat
  depthErrorUm : Nat
  areaUm2 : Nat
  areaErrorUm2 : Nat
  permanentEgress : Bool
  zones : Option (List Zone) := none
  heightErrorUm : Option Nat := none
  roomAreaUm2 : Option Nat := none
  roomErrorUm2 : Option Nat := none
  singleLoft : Option Bool := none
  dwelling13D : Option Bool := none
  deriving FromJson, ToJson

def low (si : Bool) := if si then 914000 else 914400
def high (si : Bool) := if si then 2134000 else 2133600
def small (si : Bool) := if si then 3300000000000 else 35 * 304800 ^ 2
def cap (si : Bool) := if si then 6500000000000 else 70 * 304800 ^ 2

inductive Scope where
  | applies | outside | uncertain
  deriving DecidableEq

def classify (si : Bool) (l : Loft) : Scope :=
  if !l.permanentEgress || l.depthUm + l.depthErrorUm < low si ||
      l.areaUm2 + l.areaErrorUm2 < small si then .outside
  else if low si + l.depthErrorUm ≤ l.depthUm &&
      small si + l.areaErrorUm2 ≤ l.areaUm2 then .applies
  else .uncertain

theorem applies_bounds (si : Bool) (l : Loft) (h : classify si l = .applies) :
    l.permanentEgress ∧ low si + l.depthErrorUm ≤ l.depthUm ∧
    small si + l.areaErrorUm2 ≤ l.areaUm2 := by
  unfold classify at h
  split at h
  · contradiction
  · split at h
    · simp_all
    · contradiction

theorem strict_cap (si : Bool) (area error : Nat) :
    area + error ≤ cap si - 1 ↔ area + error < cap si := by
  cases si <;> simp [cap] <;> omega

def valid (l : Loft) (zones : List Zone) : Bool :=
  !zones.isEmpty && zones.all (fun z => z.areaUm2 > 0 && z.heightUm > 0) &&
    (zones.map (·.areaUm2)).sum == l.areaUm2

def highArea (si : Bool) (zones : List Zone) : Nat :=
  ((zones.filter fun z => high si < z.heightUm).map (·.areaUm2)).sum

def ambiguous (si : Bool) (error : Nat) (zones : List Zone) : Bool :=
  zones.any fun z => z.heightUm ≤ high si + error && high si < z.heightUm + error

/-- Include uncertainty in the denominator, rounded outward. -/
def shareError (areaError roomError : Nat) := areaError + (2 * roomError + 2) / 3
def halfError (areaError : Nat) := areaError + (areaError + 1) / 2

theorem half_sound (tall total e : Nat)
    (h : tall + halfError e ≤ total / 2) : 2 * (tall + e) + e ≤ total := by
  unfold halfError at h
  omega

theorem share_sound (floor room e r : Nat)
    (h : floor + shareError e r ≤ (2 * room) / 3) :
    3 * (floor + e) + 2 * r ≤ 2 * room := by
  unfold shareError at h
  omega

structure Ladder where
  complete : Bool
  widthsUm : List Nat
  pitchesUm : List Nat
  widthErrorUm : Nat
  pitchErrorUm : Nat
  pitchBasis : String
  angleMilliDegrees : Nat
  angleErrorMilliDegrees : Nat
  ratings : Option (List Nat) := none
  ratingUnit : Option String := none
  ratingsConfirmed : Option Bool := none
  deriving FromJson, ToJson

def Ladder.valid (s : Ladder) : Bool :=
  s.complete && !s.pitchesUm.isEmpty && s.widthsUm.length == s.pitchesUm.length + 1 &&
    s.widthsUm.all (· > 0) && s.pitchesUm.all (· > 0) &&
    (s.pitchBasis == "rail" || s.pitchBasis == "vertical") &&
    s.angleMilliDegrees ≤ 90000

def deviation (a : Nat) := (a - 75000) + (75000 - a)

theorem incline_bounds (a e : Nat) :
    deviation a + e ≤ 5000 ↔ 70000 + e ≤ a ∧ a + e ≤ 80000 := by
  unfold deviation
  omega

def spread (values : List Nat) := values.max?.getD 0 - values.min?.getD 0

theorem spread_bounds (lo hi a b e limit : Nat)
    (ha : a ≤ hi + e) (hb : lo ≤ b + e)
    (ok : hi - lo + 2 * e ≤ limit) : a ≤ b + limit := by
  omega

/-! ORSC 2023, October 2024 R310.1 amendment. The reviewer verifies
operability, destination and other opening criteria for each candidate. -/
structure Candidate where
  operable : Option Bool := none
  destination : Option String := none
  otherCriteriaMet : Option Bool := none
  deriving FromJson, ToJson

def Candidate.complete (c : Candidate) : Bool :=
  c.operable.isSome && c.otherCriteriaMet.isSome &&
  c.destination.any (["publicWay", "connectedYard", "connectedCourt", "other"].contains ·)

def Candidate.qualifies (c : Candidate) : Bool :=
  c.complete && c.operable == some true && c.otherCriteriaMet == some true &&
  c.destination != some "other"

structure Escape where
  kind : Option String := none
  scheduleConfirmed : Option Bool := none
  candidates : Option (List Candidate) := none
  dwelling13D : Option Bool := none
  r311Routes : Option Nat := none
  basementOpening : Option Bool := none
  deriving FromJson, ToJson

def alternative (sprinkler : Bool) (routes : Nat) (opening : Bool) : Bool :=
  sprinkler && (routes ≥ 2 || (routes == 1 && opening))

theorem alternative_requires_protection (s : Bool) (n : Nat) (b : Bool)
    (h : alternative s n b = true) : s = true ∧ 1 ≤ n ∧ (n = 1 → b = true) := by
  simp [alternative] at h
  rcases h with ⟨hs, hn | ⟨hn, hb⟩⟩
  · exact ⟨hs, by omega, by omega⟩
  · exact ⟨hs, by omega, fun _ => hb⟩

theorem qualifying_witness (cs : List Candidate) (h : 1 ≤ (cs.filter Candidate.qualifies).length) :
    ∃ c ∈ cs, c.operable = some true ∧ c.otherCriteriaMet = some true ∧
      c.destination ≠ some "other" := by
  have hn : (cs.filter Candidate.qualifies) ≠ [] := by
    intro he
    simp [he] at h
  obtain ⟨c, hc⟩ := List.exists_mem_of_ne_nil _ hn
  have ⟨hm, hq⟩ := List.mem_filter.mp hc
  simp [Candidate.qualifies] at hq
  exact ⟨c, hm, hq.1.1.2, hq.1.2, hq.2⟩

end Oregon.Building.Residential
