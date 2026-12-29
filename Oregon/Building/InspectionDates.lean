import Oregon.Building.Equipment

/-! Compare two recorded civil dates over a supplied calendar-year interval. -/
namespace Oregon.Building.InspectionDates
open Std.Time Equipment

private def digits (width : Nat) (s : String) : Option Nat := do
  -- String.toNat? also accepts digit separators.
  guard (s.length == width && s.all Char.isDigit)
  s.toNat?

private def parseDate (s : String) : Option PlainDate := do
  guard (s.utf8ByteSize == 10)
  let [y, m, d] := s.splitOn "-" | none
  let year ← digits 4 y
  let month ← digits 2 m
  let day ← digits 2 d
  guard (year > 0)
  if hm : 1 ≤ month ∧ month ≤ 12 then
    if hd : 1 ≤ day ∧ day ≤ 31 then
      PlainDate.ofYearMonthDay? (.ofNat year) (.ofNat month hm) (.ofNat day hd)
    else none
  else none

private def classify (next clipped rolled : PlainDate) : Finding :=
  if clipped ≠ rolled ∧ (next = clipped ∨ next = rolled) then
    .review "Confirm how to count the leap-day anniversary."
  else if compare next clipped = .gt then
    .failed "The recorded inspection interval exceeds the specified number of calendar years."
  else
    .met "The recorded inspection interval is within the specified number of calendar years."

/-- Require positive years and strictly increasing Gregorian YYYY-MM-DD dates.
    Clipping and rolling agree except for a leap day in a nonleap target year.
    In that case both February 28 and March 1 require review. -/
def compareInterval (years : Nat) (previous next : String) : Option Equipment.Finding := do
  guard (years > 0)
  let start ← parseDate previous
  let finish ← parseDate next
  guard (compare start finish == .lt)
  let target := start.year + Year.Offset.ofNat years
  return classify finish (start.withYearClip target) (start.withYearRollOver target)

private theorem anniversary_inclusive (next anniversary : PlainDate) :
    (classify next anniversary anniversary).value = some 1 ↔
      compare next anniversary ≠ .gt := by
  simp [classify]
  split <;> simp_all [Finding.value]

private theorem review_exact (next clipped rolled : PlainDate) :
    (classify next clipped rolled).value = none ↔
      clipped ≠ rolled ∧ (next = clipped ∨ next = rolled) := by
  unfold classify
  split
  · simp_all [Finding.value]
  · split <;> simp_all [Finding.value]

private theorem interval_defined_iff (years : Nat) (previous next : String) :
    (compareInterval years previous next).isSome ↔
      0 < years ∧ ∃ start finish, parseDate previous = some start ∧
        parseDate next = some finish ∧ compare start finish = .lt := by
  cases a : parseDate previous <;> cases b : parseDate next <;>
    simp [compareInterval, guard, a, b]
  split <;> simp_all
  split <;> simp_all

theorem same_date_rejected (years : Nat) (date : String) :
    compareInterval years date date = none := by
  cases h : parseDate date <;> simp [compareInterval, h, guard]

#guard (compareInterval 4 "1896-02-29" "1900-02-29").isNone
#guard (compareInterval 4 "1996-02-29" "2000-02-29").bind Finding.value == some 1
#guard (compareInterval 4 "1996-02-29" "2000-03-01").bind Finding.value == some 0
#guard (compareInterval 4 "2096-02-29" "2100-02-27").bind Finding.value == some 1
#guard (compareInterval 4 "2096-02-29" "2100-02-28").map Finding.value == some none
#guard (compareInterval 4 "2096-02-29" "2100-03-01").map Finding.value == some none
#guard (compareInterval 4 "2096-02-29" "2100-03-02").bind Finding.value == some 0
#guard (compareInterval 1 "2023-03-01" "2024-03-01").bind Finding.value == some 1
#guard (compareInterval 1 "2023-03-01" "2024-03-02").bind Finding.value == some 0
#guard (compareInterval 1 "2025-01-01" "2024-12-31").isNone
#guard (compareInterval 0 "2024-12-31" "2025-01-01").isNone
#guard (compareInterval 1 "0000-01-01" "0001-01-01").isNone
#guard (compareInterval 1 "2_24-01-01" "2025-01-01").isNone
#guard (compareInterval 1 "2024-1-01" "2025-01-01").isNone
#guard (compareInterval 1 "2024-01-01" "2024-04-31").isNone

end Oregon.Building.InspectionDates
