import Oregon.Building.Measurement

/-! DOJ 2010 ADA §§603.3–603.4. Selected accessible mirrors and shelves only.
    Measure from finished floor to the reflecting edge or shelf surface. -/
namespace Oregon.Building.RoomAccessory
open Lean Equipment
open Garage (Reading)

inductive Check where
  | mirror | shelf
  deriving DecidableEq

structure Record where
  roomConfirmed : Option Bool := none
  datumConfirmed : Option Bool := none
  surfaceConfirmed : Option Bool := none
  unitBasis : Option String := none
  overLavatoryOrCounter : Option Bool := none
  heightUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def comparison (k : Check) (r : Record) : Option Measurement.Range := do
  guard (r.roomConfirmed == some true && r.datumConfirmed == some true &&
    r.surfaceConfirmed == some true)
  let basis ← r.unitBasis
  guard (basis == "SI" || basis == "US")
  let si := basis == "SI"
  let h ← r.heightUm
  let counter := if si then 1015000 else 1016000
  match k with
  | .mirror =>
    let over ← r.overLavatoryOrCounter
    return ⟨h, "um", 0, some (if over then counter else if si then 890000 else 889000)⟩
  | .shelf => return ⟨h, "um", counter, some (if si then 1220000 else 1219200)⟩

def evaluate (k : Check) (r : Record) : Option Finding :=
  (comparison k r).map Measurement.Range.decideReading

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj [("unitBasis", toJson r.unitBasis), ("comparison", toJson (comparison k r))]

theorem missing_datum (k : Check) (r : Record) (h : r.datumConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, comparison, guard, h]

theorem met_in_range (k : Check) (r : Record) (x : Measurement.Range) (reason : String)
    (hr : comparison k r = some x) (h : evaluate k r = some (.met reason))
    (n : Nat) (hl : x.reading.low ≤ n) (hh : n ≤ x.reading.high) :
    x.minimum ≤ n ∧ ∀ upper, x.maximum = some upper → n ≤ upper := by
  simp [evaluate, hr] at h
  exact Measurement.interval_sound x reason h n hl hh

private def test (k : Check) (basis : String) (height err : Nat) (over : Option Bool) :=
  (evaluate k {
    roomConfirmed := some true, datumConfirmed := some true,
    surfaceConfirmed := some true, unitBasis := some basis, heightUm := some ⟨height,err⟩,
    overLavatoryOrCounter := over }).map Finding.value

#guard test .mirror "US" 889000 0 (some false) == some (some 1)
#guard test .mirror "US" 889001 0 (some false) == some (some 0)
#guard test .mirror "SI" 890000 1 (some false) == some none
#guard test .mirror "SI" 1015000 0 none == none
#guard test .mirror "US" 1016000 0 (some true) == some (some 1)
#guard test .shelf "SI" 1015000 0 none == some (some 1)
#guard test .shelf "US" 1015000 0 none == some (some 0)
#guard test .shelf "US" 1219200 1 none == some none
#guard test .shelf "SI" 1220001 0 none == some (some 0)
#guard test .shelf "IP" 1100000 0 none == none

end Oregon.Building.RoomAccessory
