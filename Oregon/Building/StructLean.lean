import Lean
import BuildingCodes.LineageProofs
import BuildingCodes.Method
import BuildingCodes.Numbers
import BuildingCodes.Inheritance

/-! Stabileo research data. No lineage edge establishes Oregon adoption. -/
namespace Oregon.Building
open Lean

def structLeanRevision := "975242ef39826f2c2b6f12ece1e3bdd28d9379ad"

private def shortName [Repr α] (a : α) : String :=
  ((reprStr a).splitOn ".").getLast!

/-- Surface the graph directly from the imported data, including isolated nodes. -/
def lineage : Json :=
  Json.mkObj [
    ("upstream", toJson s!"https://github.com/lambdaclass/stabileo/tree/{structLeanRevision}/lean"),
    ("codes", toJson (Lineage.allCodes.map shortName)),
    ("edges", toJson (Lineage.edges.map fun (a, b, rel) =>
      Json.mkObj [("from", toJson (shortName a)), ("to", toJson (shortName b)),
        ("relation", toJson (shortName rel))])),
    ("warning", toJson "Structural research graph only. IDs belong to Stabileo. NEC here is Ecuador's construction code. No Oregon adoption is inferred.")]

end Oregon.Building
