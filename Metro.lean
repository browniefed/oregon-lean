import Metro.Expansion
import Metro.PublisherReview
import Metro.Publications
import Metro.Lebanon
import Metro.FullerRoad
import Metro.Historical
import Portland.Title33.Uses
import Portland.Title33.Development
import Portland.Title33.Infill
import Metro.Search
import Metro.Planning
import Metro.Catalog
import Metro.Sections

namespace Metro
open Portland.Corpus

def lookup (place : Jurisdiction) (key : String) (edition : Oregon.RuleEdition := .january2026) :=
  lookupIn ((localities ++ Oregon.additionalAuthorities).push (Oregon.collection edition)) place key

end Metro
