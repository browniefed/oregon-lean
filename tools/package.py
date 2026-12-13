"""Build a portable archive with the full Lean dependency and no machine-specific caches."""

from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

files = [
    Path(s)
    for s in ("README.md", "lean-toolchain", "lakefile.toml", "lake-manifest.json", ".gitignore")
]
files.extend(Path(".").glob("*.lean"))
for folder in ["Portland", "Oregon", "Metro", "tools", "assets", "audit", "vendor"]:
    files.extend(
        p
        for p in Path(folder).rglob("*")
        if p.is_file() and "__pycache__" not in p.parts and not p.name.startswith(".")
    )
Path("dist").mkdir(exist_ok=True)
archive = Path("dist/oregon-lean.zip")
with ZipFile(archive, "w", compression=ZIP_DEFLATED, compresslevel=5) as out:
    for path in sorted(files):
        out.write(path, "oregon-lean/" + path.as_posix())
with ZipFile(archive) as result:
    if result.testzip() is not None:
        raise RuntimeError("Bad archive")
print(archive, len(files), "files")
