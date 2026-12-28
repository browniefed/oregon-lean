import Oregon.Building.StructLean
import Oregon.Building.Checks
import Oregon.Applications
import Oregon.Printed
import Oregon.Assessment
import Oregon.Authority
import Oregon.Rent
import Oregon.Review
import Oregon.Authorities
import Oregon.MiddleHousing
import Oregon.Zoning
import Portland.Corpus.PlanningModels
import Portland.Corpus.PlanningGoals
import Oregon.Supplement
import Portland.Corpus.SessionArchive
import Portland.Corpus.CourtRules
import Portland.Corpus.CourtArchive
import Oregon.Deposits
import Portland.Corpus.Constitution
import Portland.Corpus.AdmissionActs
import Portland.Corpus.CivilProcedure
import Portland.Corpus.Statutes
import Portland.Corpus.SessionLaws
import Portland.Corpus.AdministrativeRules
import Portland.Corpus.OctoberRules
import Portland.Corpus.ExecutiveOrders
import States.OR.Rules.Code.T90.N0

/-! State-only access. Each OAR lookup selects exactly one edition. -/
namespace Oregon
open Portland.Corpus

inductive RuleEdition where
  | january2026 | october2026
  deriving Repr, DecidableEq

def collection (edition : RuleEdition := .january2026) : Collection :=
  ⟨.oregon, #[constitution, admissionActs, civilProcedure, statutes, sessionLaws,
    sessionArchive, planningGoals, executiveOrders, courtRules, buildingStandards, match edition with
      | .january2026 => administrativeRules
      | .october2026 => octoberRules] ++ decisions.books⟩

def lookup (citation : String) (edition : RuleEdition := .january2026) :=
  (collection edition).lookup citation

/-- Model ordinances and agency guidance, queried separately from enacted texts. -/
def planningGuidance : Collection := ⟨.oregon, #[planningModels]⟩

/-- Additional Judicial Department documents. Includes prior rules, proposals and forms. -/
def courtDocuments : Collection := ⟨.oregon, #[courtArchive]⟩

/-- A structural fact about the pinned lean-us-law encoding, independent of effective dates. -/
theorem deposits_have_subdivision : States.OR.Code.T90.«s90.300».has "2/a" = true := by decide

end Oregon
