import Oregon.Authority

/-! A single fact pattern, with evidence scoped to the rule that needs it.
The caller establishes the common subject and the legal basis for each link.
A newer date or a government's name alone cannot displace a rule. -/
namespace Oregon.Assessment
open Lean Review Authority

structure Evidence where
  subject : String
  link : Link
  deriving FromJson, ToJson

structure Issue where
  subject : String
  target : String
  reason : String
  deriving ToJson, Repr

def inScope (day : Nat) (v : Version) : Use :=
  screen day {assessed v with displacedBy := none}

/-- A dependency on another supplied rule must reach a supported, active version.
Peel resolved vertices in rounds. The remaining vertices include all cycles. -/
def unresolved (rules : Array Version) : Array Version :=
  (List.range rules.size).foldl (fun remaining _ =>
    remaining.filter fun v => v.reliesOn.any fun dep =>
      remaining.any fun w => w.rule.citation == dep) rules

def issues (day : Nat) (versions : Array Version) (evidence : Array Evidence) : Array Issue := Id.run do
  let relevant := versions.filter fun v => inScope day v != .exclude
  let active := relevant.filter fun v => screen day (assessed v) == .use
  let mut out := #[]
  for v in relevant do
    let key := v.rule.citation
    if inScope day v == .unresolved then
      out := out.push ⟨key, "", "Scope, version dates or priority unresolved"⟩
    if (relevant.filter (·.rule.citation == key)).size > 1 then
      out := out.push ⟨key, key, "Overlapping versions of one citation"⟩
    if let some controller := v.rule.displacedBy then
      if controller == key || (active.filter (·.rule.citation == controller)).size != 1 then
        out := out.push ⟨key, controller, "No unique active controlling rule"⟩
    for target in v.reliesOn do
      let links := evidence.filter fun e => e.subject == key && e.link.citation == target
      if links.isEmpty || !(links.all fun e => supported e.link) then
        out := out.push ⟨key,target,"Missing, unsupported or disputed evidence"⟩
      if versions.any (·.rule.citation == target) && !(active.any (·.rule.citation == target)) then
        out := out.push ⟨key,target,"Referenced version is inactive or displaced"⟩
  for v in unresolved relevant do
    out := out.push ⟨v.rule.citation,"","Circular dependency or reliance on one"⟩
  for e in evidence do
    if !(versions.any fun v => v.rule.citation == e.subject && v.reliesOn.contains e.link.citation) then
      out := out.push ⟨e.subject,e.link.citation,"Evidence has no declared dependency"⟩
  return out

def verdict (base : Outcome) (flags : Array Issue) : Outcome :=
  if flags.isEmpty || base == .conflictingAuthorities then base else .requiresLegalReview

theorem unresolved_blocks_permission (base : Outcome) (flags : Array Issue)
    (h : flags.isEmpty = false) :
    verdict base flags ≠ .permitted ∧ verdict base flags ≠ .conditionallyPermitted := by
  cases base <;> simp [verdict, h]

def review (day : Nat) (versions : Array Version) (evidence : Array Evidence) : Json :=
  let flags := issues day versions evidence
  let base := asOf day versions
  Json.mkObj [("result", toJson (verdict base flags)), ("issues",toJson flags),
    ("versions",toJson (versions.map fun v => Json.mkObj [
      ("citation",toJson v.rule.citation),("status",toJson (screen day (assessed v)))]))]

/-- Closed integer windows for one quantity. All bounds must have the same units
and origin. A witness satisfies every interval exactly, including endpoints. -/
def accepts (w : Window) (n : Nat) : Bool := w.earliest ≤ n && n ≤ w.latest

def candidate (ws : List Window) : Nat := (ws.map Window.earliest).foldr max 0

theorem dominates (ws : List Window) (w : Window) (h : w ∈ ws) : w.earliest ≤ candidate ws := by
  induction ws with
  | nil => simp at h
  | cons a rest ih =>
    simp only [List.mem_cons] at h
    change w.earliest ≤ max a.earliest (candidate rest)
    rcases h with rfl | h
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

theorem feasible (ws : List Window) :
    ws.all (fun w => accepts w (candidate ws)) = true ↔
      ∃ n, ∀ w ∈ ws, accepts w n = true := by
  constructor
  · intro h
    exact ⟨candidate ws, List.all_eq_true.mp h⟩
  · rintro ⟨n,h⟩
    have upper : candidate ws ≤ n := by
      induction ws with
      | nil => exact Nat.zero_le _
      | cons a rest ih =>
        change max a.earliest (candidate rest) ≤ n
        have ha := h a (by simp)
        simp [accepts] at ha
        have hr := ih fun w hw => h w (by simp [hw])
        omega
    apply List.all_eq_true.mpr
    intro w hw
    have hw' := h w hw
    simp [accepts] at hw' ⊢
    exact ⟨dominates ws w hw, Nat.le_trans upper hw'.2⟩

def windows (base exception : List Window) : Except String Json := do
  let all := base ++ exception
  if base.isEmpty || all.any (fun w => w.citation.trimAscii.isEmpty) then
    throw "Supply a base constraint and a citation for every bound"
  let n := candidate all
  let fits := all.all (fun w => accepts w n)
  let reachable := base.all (fun w => accepts w (candidate base))
  let status := if !reachable then "incompatible_base"
    else if !fits then "unreachable_exception" else "feasible"
  return Json.mkObj [("status",toJson status),("witness",if fits then toJson n else .null),
    ("lowerSources", toJson ((all.filter (·.earliest == n)).map Window.citation)),
    ("belowLowerBound", toJson ((all.filter (·.latest < n)).map Window.citation))]

end Oregon.Assessment
