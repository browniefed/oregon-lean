"""Bounded, cached downloads of publicly published legal documents."""

import json
import re
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from lxml import html

CACHE = Path(".sources")
CITY = "https://www.portland.gov"
LEG = "https://www.oregonlegislature.gov/bills_laws"
PIN = "07d1dc154aefdea4e156a0fdb794ed8ac71d43cc"
UPSTREAM = f"https://raw.githubusercontent.com/lexifina/lean-us-law/{PIN}"


def get(pair):
    name, url = pair
    dest = CACHE / name
    if dest.is_file() and dest.stat().st_size:
        return dest
    dest.parent.mkdir(parents=True, exist_ok=True)
    temp = dest.with_suffix(".part")
    for attempt in range(3):
        time.sleep(0.2 + attempt * 2)
        proc = subprocess.run(
            [
                "curl",
                "-fsSL",
                "--compressed",
                "--max-time",
                "900",
                "--connect-timeout",
                "15",
                "-o",
                str(temp),
                url,
            ],
            capture_output=True,
        )
        if not proc.returncode and dest.suffix == ".json" and temp.stat().st_size <= 100:
            try:
                json.loads(temp.read_text())
            except ValueError:
                continue
            temp.replace(dest)
            return dest
        if not proc.returncode and temp.stat().st_size > 100:
            temp.replace(dest)
            return dest
        if b"404" in proc.stderr:
            break
    print("Unavailable", name, url, proc.stderr.decode()[:100], flush=True)
    return None


def batch(items, workers=4):
    with ThreadPoolExecutor(workers) as pool:
        results = list(pool.map(get, items))
    if None in results:
        raise RuntimeError("Missing sources. Retry this group to resume.")
    return results


def links(path):
    return html.parse(str(path)).xpath("//main//a[@href]/@href")


def city():
    entries = []
    for book in ("code", "charter"):
        index = get((book + ".index", f"{CITY}/{book}"))
        for href in links(index):
            if re.fullmatch("/" + book + r"/[0-9]+", href):
                suffix = "/all" if book == "code" and href != "/code/33" else ""
                entries.append((href[1:], CITY + href + suffix))
    batch(entries)


def chapters():
    index = get(("OR.lean", UPSTREAM + "/States/OR.lean"))
    return sorted(re.findall(r"import States\.OR\.Code\.T(\w+)", index.read_text()))


def ors_url(ch):
    num, suffix = re.fullmatch(r"(\d+)([A-Z]*)", ch).groups()
    return f"{LEG}/ors/ors{int(num):03}{suffix.lower()}.html"


# Former-provision pages published in the ORS volume totals but absent from the seed.
FORMER = "27 385 397 580 582 584 598 626 727 769 781 782".split()


def state():
    batch(
        [
            ("ors", LEG + "/Pages/ORS.aspx"),
            ("orsconst", LEG + "/Pages/OrConst.aspx"),
            ("session", LEG + "/Pages/Oregon-Laws.aspx"),
        ]
    )
    batch([("ors_html/" + ch, ors_url(ch)) for ch in chapters()], 6)
    batch([("extra/" + ch, ors_url(ch)) for ch in FORMER] + [("orcp", LEG + "/Pages/orcp.aspx")])


SOS = "https://secure.sos.state.or.us/oard"


def rules():
    path = get(("compilation", SOS + "/displayCompilation.action?compRsn=143"))
    ids = re.findall(r"compDocRsn=(\d+)", path.read_text())
    if len(ids) != 181:
        raise ValueError("Check annual compilation index")
    batch(
        [("annual/" + i + ".pdf", SOS + "/viewCompDocument.action?compDocRsn=" + i) for i in ids], 3
    )


def additions():
    batch([("articles/" + str(i), f"{CITY}/charter/{i}/all-articles") for i in range(1, 16)])
    urls = sorted(set(u for u in links(CACHE / "code/33") if re.fullmatch("/code/33/[0-9]+s", u)))
    batch([("zoning_html/" + u.split("/")[-1], CITY + u) for u in urls])
    pdfs = sorted(
        set(
            url
            for path in (CACHE / "zoning_html").iterdir()
            for url in links(path)
            if ".pdf" in url.lower() and url.startswith("/")
        )
    )
    pdfs.append("/sites/default/files/code/10-legal-framewk.pdf")
    batch([("zoning_pdf/" + u.split("/")[-1], CITY + u) for u in pdfs])


def session():
    batch(
        [(f"laws/2026-{n}.pdf", f"{LEG}/lawsstatutes/2026orlaw{n:04}.pdf") for n in range(1, 143)]
    )


def supplements():
    batch(
        [
            (
                f"laws/2025S1-{bill}.pdf",
                f"https://olis.oregonlegislature.gov/liz/2025S1/Downloads/MeasureDocument/{bill}/Enrolled",
            )
            for bill in ["HB3991", "HB3992"]
        ]
    )
    root = get(("policies", CITY + "/policies"))
    batch(
        [
            ("policy/" + u.split("/")[-1], CITY + u)
            for u in links(root)
            if u.startswith("/policies/")
        ]
    )


if __name__ == "__main__":
    groups = {f.__name__: f for f in (city, additions, state, session, supplements, rules)}
    for part in sys.argv[1:] or groups:
        groups[part]()
