import Portland.Corpus.FederalHousingRules
import Portland.Corpus.OregonReports
import Portland.Corpus.OregonAppeals
import Portland.Corpus.CourtIndex
import Portland.Corpus.LandAppeals
import Portland.Corpus.BuildingAppeals
import Portland.Corpus.BuildingStandards
import Portland.Corpus.MetroRegional
import Portland.Corpus.TriMetCode
import Portland.Corpus.CleanWater
import Portland.Corpus.FederalHousing

namespace Oregon
open Portland.Corpus

/-- Opinion texts and separately identified catalog entries. No inference of precedential weight. -/
def decisions : Collection := ⟨.oregon, #[oregonReports, oregonAppeals, courtIndex, landAppeals, buildingAppeals]⟩

def additionalAuthorities : Array Collection := #[
  ⟨.federal, #[federalHousing, federalHousingRules]⟩,
  ⟨.district "metro", #[metroRegional]⟩,
  ⟨.district "trimet", #[triMetCode]⟩,
  ⟨.district "clean-water-services", #[cleanWater]⟩
]

end Oregon
