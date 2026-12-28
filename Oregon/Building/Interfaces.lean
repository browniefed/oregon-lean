import Oregon.Building.Equipment

/-! 2025 OMSC §301. Check relationships between a mechanical installation
    and the applicable specialty reviews. The referenced technical codes
    still require their own analysis. No edition is inferred from the clock. -/
namespace Oregon.Building.Interfaces
open Lean Equipment

inductive Kind where
  | energy | gas | electrical | plumbing | enclosure
  deriving DecidableEq

def edition : Kind → String
  | .energy => "2025 OEESC"
  | .gas => "2025 OMSC"
  | .electrical => "2026 OESC"
  | .plumbing => "2026 OPSC"
  | .enclosure => "2025 OSSC"

structure Port where
  medium : String
  system : String
  flow : String
  peerMedium : String
  peerSystem : String
  peerFlow : String
  service : String
  accepted : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def Port.paired (p : Port) : Bool :=
  p.medium == p.peerMedium && p.system == p.peerSystem &&
    ((p.flow == "SOURCE" && p.peerFlow == "SINK") ||
     (p.flow == "SINK" && p.peerFlow == "SOURCE"))

/-- A service classification is a reviewed fact. Check it against both
    ends of the IFC connection before deciding which records to use. -/
def Port.compatible (p : Port) : Bool :=
  p.paired && match p.service with
  | "power" => p.medium == "CABLE" && ["ELECTRICAL", "EARTHING"].contains p.system
  | "control" => p.medium == "CABLE" && ["CONTROL", "SIGNAL", "DATA"].contains p.system
  | "potable" | "nonpotable" => p.medium == "PIPE" &&
      ["DOMESTICCOLDWATER", "DOMESTICHOTWATER", "WATERSUPPLY"].contains p.system
  | "drain" | "processDrain" => p.medium == "PIPE" &&
      ["DRAINAGE", "WASTEWATER", "SEWAGE"].contains p.system
  | "fuelGas" | "otherGas" => p.medium == "PIPE" && ["GAS", "FUEL"].contains p.system
  | "hydronic" => p.medium == "PIPE" &&
      ["HEATING", "CHILLEDWATER", "CONDENSERWATER"].contains p.system
  | "air" => p.medium == "DUCT" &&
      ["AIRCONDITIONING", "VENTILATION", "EXHAUST"].contains p.system
  | _ => false

def Port.applies (k : Kind) (p : Port) : Bool :=
  match k with
  | .electrical => p.service == "power" || p.service == "control"
  | .plumbing => p.service == "potable" || p.service == "drain"
  | .gas => p.service == "fuelGas"
  | _ => false

def Port.issue (p : Port) : String :=
  match p.service with
  | "power" => "power connection"
  | "control" => "control connection"
  | "potable" => "potable supply"
  | "drain" => "building drainage"
  | _ => "fuel gas connection"

theorem compatible_requires_pair (p : Port) (h : p.compatible = true) :
    p.medium = p.peerMedium ∧ p.system = p.peerSystem ∧ p.flow ≠ p.peerFlow := by
  simp [Port.compatible, Port.paired] at h
  rcases h with ⟨⟨⟨hm, hs⟩, dir⟩, _⟩
  refine ⟨hm, hs, ?_⟩
  rcases dir with ⟨a, b⟩ | ⟨a, b⟩ <;> simp [a, b]

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  regulated : Option Bool := none
  governingEdition : Option String := none
  reviewEdition : Option String := none
  reviewRef : Option String := none
  hvac : Option Bool := none
  energyDesign : Option Bool := none
  energyInstallation : Option Bool := none
  ports : Option (List Port) := none
  inventoryConfirmed : Option Bool := none
  hasWiring : Option Bool := none
  hasControls : Option Bool := none
  wiringAccepted : Option Bool := none
  controlsAccepted : Option Bool := none
  gasEquipment : Option Bool := none
  gasVenting : Option Bool := none
  gasPiping : Option Bool := none
  gasApproval : Option Bool := none
  gasInstallation : Option Bool := none
  occupiedUse : Option Bool := none
  foodOrFeedUse : Option Bool := none
  buildingProtected : Option Bool := none
  walls : Option (List Bool) := none
  deriving FromJson, ToJson, Inhabited

abbrev Items := List (Option Bool × String)

def connectionItems (k : Kind) (ps : List Port) : Items :=
  (ps.filter (Port.applies k)).map fun p => (p.accepted, p.issue)

theorem every_connection (k : Kind) (ps : List Port)
    (ok : (connectionItems k ps).all (fun i => i.1 == some true) = true) :
    ∀ p ∈ ps, p.applies k = true → p.accepted = some true := by
  intro p hp applicable
  simp [connectionItems, List.all_eq_true] at ok
  simpa [applicable] using ok p hp

def items (k : Kind) (r : Record) : Option Items := do
  if k == .energy then
    if !(← r.hvac) then return []
    return [(r.energyDesign, "energy design"), (r.energyInstallation, "energy installation")]
  guard (r.inventoryConfirmed == some true)
  if k == .enclosure then
    if r.occupiedUse != some true && r.foodOrFeedUse != some true then
      guard (r.occupiedUse == some false && r.foodOrFeedUse == some false)
      return []
    let walls ← r.walls
    guard (!walls.isEmpty)
    return [(r.buildingProtected, "building protection"), (some (walls.all id), "enclosing walls")]
  let ps ← r.ports
  let links := connectionItems k ps
  if k == .electrical then
    let wiring ← r.hasWiring
    let controls ← r.hasControls
    return links ++ (if wiring then [(r.wiringAccepted, "wiring")] else []) ++
      (if controls then [(r.controlsAccepted, "controls")] else [])
  if k == .gas then
    let equipment ← r.gasEquipment
    let venting ← r.gasVenting
    let piping ← r.gasPiping
    if links.isEmpty && !equipment && !venting && !piping then return []
    return links ++ [(r.gasApproval, "gas approval"), (r.gasInstallation, "gas installation")]
  return links

def evaluate (k : Kind) (r : Record) : Option Finding := do
  if !(← r.regulated) then return .outside "The scope review excludes this subject from the mechanical provision."
  if k == .electrical || k == .plumbing || k == .gas then
    guard (r.inventoryConfirmed == some true)
    let ps ← r.ports
    if !(ps.all Port.compatible) then
      return .review "Resolve incompatible port types, flow directions or service classifications."
    if k == .electrical && ((r.hasWiring == some false && ps.any (·.service == "power")) ||
        (r.hasControls == some false && ps.any (·.service == "control"))) then
      return .review "Reconcile electrical scope with the power and control connections."
    if k == .gas && r.gasPiping == some false && ps.any (·.service == "fuelGas") then
      return .review "Reconcile the gas piping review with the connected fuel supply."
  let checks ← items k r
  if checks.isEmpty then return .outside "No applicable work was identified in the confirmed inventory."
  let governing ← r.governingEdition
  let reviewed ← r.reviewEdition
  if governing != edition k || reviewed != governing then
    return .review "Reconcile the governing specialty edition with the referenced review and supported edition."
  guard (r.reviewRef.any fun ref => !ref.trimAscii.isEmpty)
  assess "The applicable specialty review covers all listed items and records no deficiency." checks

theorem missing_scope (k : Kind) (r : Record) (h : r.regulated = none) :
    evaluate k r = none := by
  simp [evaluate, h]

theorem missing_inventory (k : Kind) (r : Record)
    (hk : k = .electrical ∨ k = .plumbing ∨ k = .gas)
    (scope : r.regulated = some true) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by
  rcases hk with rfl | rfl | rfl <;> simp [evaluate, scope, h, guard]

def issues (k : Kind) (r : Record) : List String :=
  ((items k r).getD []).filterMap (fun i => if i.1 == some false then some i.2 else none) |>.eraseDups

end Oregon.Building.Interfaces
