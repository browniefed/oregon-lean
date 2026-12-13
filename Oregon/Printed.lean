import Oregon.PrintIndex
import Portland.Corpus.Statutes

/-! Alternatives printed in the 2025 ORS only. A date match supplies text,
without resolving later enactments, applicability or transition facts. -/
namespace Oregon.Printed

def covers (day first stop : Nat) : Bool :=
  decide (first ≤ day) && (stop == 0 || decide (day < stop))

theorem boundary (stop : Nat) (positive : 0 < stop) (first : Nat) :
    covers stop first stop = false := by
  simp [covers, Nat.ne_of_gt positive]

/-- Day 1 means 0001-01-01. The reviewed range begins 2026-01-01. -/
def index? (citation : String) (day : Nat) : Option Nat :=
  match intervals.filter (fun (key, first, stop, _) => key == citation && covers day first stop) with
  | #[(_, _, _, i)] => some i
  | _ => none

def lookup (citation : String) (day : Nat) : Except String (Option Portland.Corpus.Entry) := do
  let some i := index? citation day | return none
  let versions ← Portland.Corpus.statutes.lookup citation
  let some entry := versions[i]? | throw "Stale ORS version index"
  return some entry

#guard index? "ORS 105.136" 740251 == some 0
#guard index? "ORS 105.136" 740252 == some 1
#guard index? "ORS 105.136" 739616 == none

end Oregon.Printed
