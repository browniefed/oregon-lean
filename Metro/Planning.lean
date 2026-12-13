import Portland.Corpus.Model

namespace Metro
open Portland.Corpus

/-- A cross-reference for research. Verify the edition, boundary and authority separately. -/
structure PlanningLead where
  publisher : Jurisdiction
  key : String
  passage : String
  deriving Repr

/-- County publications mentioning these cities stay in the county collection.
These leads do not establish current delegation or municipal adoption. -/
def planningLeads : Jurisdiction → Array PlanningLead
  | .city "granite" =>
      #[⟨.county "grant", "UO 1794/8738", "City Ordinance no. 85-1"⟩]
  | .city "lonerock" =>
      #[⟨.county "gilliam", "Publication 2a73a6b0408d3168", "4.040  R-R RECREATION RESIDENTIAL ZONE"⟩]
  | _ => #[]

end Metro
