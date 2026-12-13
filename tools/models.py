"""Reference models and guidance. Exclude from the enacted-code lookup."""

from fetch import CACHE, batch
from generate import BOOKS, SOURCES, generate, record
from pdftext import digest
from scans import pages

DOCS = {
    "Small cities": "Housing/Documents/2025_SmallCities_HousingModelCode.pdf",
    "Medium cities": "Housing/Documents/2025_MediumCities_HousingModelCode.pdf",
    "Large cities": "Housing/Documents/2025_LargeCities_HousingModelCode.pdf",
    "Housing implementation": "Housing/Documents/HousingModelCodes_Implementation_Guidance.pdf",
    "Housing summary": "Housing/Documents/HousingModelCodes_Summary.pdf",
    "Flood hazard": "NH/Documents/DLCD_Final_FEMA_Approved_OregonModelFloodHazardOrdinance_10232020.pdf",
    "Coastal erosion overlay": "Publications/Model_Coastal_Erosion_OverlayZone_2012.pdf",
    "Tsunami land use": "Publications/TsunamiLandUseGuide_2015.pdf",
    "Accessory dwellings": "Publications/ADU_Guidance_updatedSept2019.pdf",
    "Landslide hazards": "Publications/Landslide_Hazards_Land_Use_Guide_2019.pdf",
    "Transportation demand": "Publications/TDMPlans_for_Development_2013.pdf",
    "Prefabricated and modular housing": "Housing/Documents/Prefabricated_and_Modular_Housing_Model_Code_and_Audit_Workbook%20.pdf",
}


def documents():
    files = [
        ("cities/models/" + suffix.split("/")[-1], "https://www.oregon.gov/lcd/" + suffix)
        for suffix in DOCS.values()
    ]
    batch(files)
    for title, (filename, url) in zip(DOCS, files):
        p = CACHE / filename
        SOURCES[url] = digest(p)
        text = "\f".join(t for t, _ in pages(p))
        assert len(text) > 1000
        yield record("DLCD " + title, title, url, text, "planning_guidance")


if __name__ == "__main__":
    BOOKS["PlanningModels"] = documents
    generate("PlanningModels")
