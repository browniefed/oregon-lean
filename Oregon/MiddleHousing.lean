/-!
ORS 197A.420(1)(a), (b), (j), (2) and (3), 2025 edition.
A classification of the printed thresholds only. Check operative dates, extensions,
subsections (4) onward, administrative rules and local law separately.
The caller supplies established facts. A GIS label alone cannot establish them.
-/
namespace Oregon.MiddleHousing

structure Land where
  withinUGB : Bool
  residentialBase : Bool
  residentialDesignation : Bool
  permitsDetachedSingleUnit : Bool
  primarilyCommercialIndustrialAgriculturalOrPublic : Bool
  incorporated : Bool
  urbanUnincorporated : Bool
  deriving Repr

def residential (p : Land) : Bool :=
  p.withinUGB && (p.residentialBase || p.residentialDesignation) &&
  p.permitsDetachedSingleUnit && !p.primarilyCommercialIndustrialAgriculturalOrPublic &&
  (p.incorporated || p.urbanUnincorporated)

inductive Government where
  | county
  /-- Includes qualifying local governments under subsection (1)(a).
  The final flag is true for a Tillamook County city or a community named in (1)(b). -/
  | city (population : Nat) (withinMetro deemedLarge : Bool)
  deriving Repr

inductive Threshold where
  | allTypes | duplex | outsideThresholds
  deriving DecidableEq, Repr

/-- Subsection (2) takes priority for jurisdictions deemed large by (1)(b). -/
def threshold : Government → Threshold
  | .county => .allTypes
  | .city n metro special =>
    if special || n ≥ 25000 || (metro && n ≥ 1000) then .allTypes
    else if !metro && n ≥ 2500 then .duplex
    else .outsideThresholds

/-- No result if the land definition fails. This does not evaluate an application. -/
def classify (g : Government) (p : Land) : Option Threshold :=
  if residential p then some (threshold g) else none

theorem outsideUGB (g : Government) (p : Land) (h : p.withinUGB = false) :
    classify g p = none := by simp [classify, residential, h]

theorem excludedPrimaryUse (g : Government) (p : Land)
    (h : p.primarilyCommercialIndustrialAgriculturalOrPublic = true) :
    classify g p = none := by simp [classify, residential, h]

theorem deemedLarge (n : Nat) (metro : Bool) :
    threshold (.city n metro true) = .allTypes := by simp [threshold]

theorem nonMetroDuplex (n : Nat) :
    threshold (.city n false false) = .duplex ↔ 2500 ≤ n ∧ n < 25000 := by
  simp [threshold]
  by_cases h : 25000 ≤ n <;> by_cases k : 2500 ≤ n <;> simp [h, k] <;> omega

#guard threshold (.city 999 true false) == .outsideThresholds
#guard threshold (.city 1000 true false) == .allTypes
#guard threshold (.city 2499 false false) == .outsideThresholds
#guard threshold (.city 2500 false false) == .duplex
#guard threshold (.city 24999 false false) == .duplex
#guard threshold (.city 25000 false false) == .allTypes

end Oregon.MiddleHousing
