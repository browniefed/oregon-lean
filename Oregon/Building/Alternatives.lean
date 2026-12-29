import Oregon.Building.Equipment

namespace Oregon.Building.Alternatives
open Equipment

/-- Unknown alternatives cannot establish a negative finding. -/
def eitherRoute (options : List (Option Bool)) (item : String) : Option Finding := do
  if options.contains (some true) then return .met ("A reviewed route qualifies for " ++ item ++ ".")
  guard (options.all (· == some false))
  return .failed ("No reviewed route qualifies for " ++ item ++ ".")

def both (a b : Option Bool) : Option Bool :=
  if a == some false || b == some false then some false
  else if a == some true && b == some true then some true
  else none

theorem failed_routes (options : List (Option Bool)) (item reason : String)
    (h : eitherRoute options item = some (.failed reason)) :
    options.all (· == some false) = true := by
  by_cases hf : options.all (· == some false) = true
  · exact hf
  simp [eitherRoute, guard, hf] at h
  split at h <;> cases h

end Oregon.Building.Alternatives
