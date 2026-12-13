"""Build a portable archive with the full Lean dependency and no machine-specific caches."""

import re
import shutil
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from pdftext import digest

files = [
    Path(s)
    for s in (
        "README.md",
        "CHANGELOG.md",
        "API.md",
        "lean-toolchain",
        "lakefile.toml",
        "lake-manifest.json",
        ".gitignore",
    )
]
files.extend(Path(".").glob("*.lean"))
for folder in [
    ".github/workflows",
    "Portland",
    "Oregon",
    "Metro",
    "tools",
    "assets",
    "audit",
    "vendor",
]:
    files.extend(
        p
        for p in Path(folder).rglob("*")
        if p.is_file() and "__pycache__" not in p.parts and not p.name.startswith(".")
    )
Path("dist").mkdir(exist_ok=True)
version = re.search(r'(?m)^version = "([0-9.]+)"', Path("lakefile.toml").read_text())[1]
archive = Path(f"dist/oregon-lean-{version}.zip")
with ZipFile(archive, "w", compression=ZIP_DEFLATED, compresslevel=5) as out:
    for path in sorted(files):
        entry = ZipInfo("oregon-lean/" + path.as_posix())
        entry.compress_type = ZIP_DEFLATED
        entry.create_system = 3
        entry.external_attr = 0o100644 << 16
        with path.open("rb") as f, out.open(entry, "w") as destination:
            shutil.copyfileobj(f, destination, 1024 * 1024)
with ZipFile(archive) as result:
    if result.testzip() is not None:
        raise RuntimeError("Bad archive")
archive.with_suffix(".zip.sha256").write_text(digest(archive) + "  " + archive.name + "\n")
print(archive, len(files), "files")
