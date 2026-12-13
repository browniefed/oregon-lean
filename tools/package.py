"""Build a portable archive with the full Lean dependency and no machine-specific caches."""

from pathlib import Path

from bundle import bundle

files = [
    Path(s)
    for s in (
        "LICENSE",
        "LICENSING.md",
        "README.md",
        "TODO.md",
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
    "supplements/locus",
]:
    files.extend(
        p
        for p in Path(folder).rglob("*")
        if p.is_file()
        and not {"__pycache__", ".lake"}.intersection(p.parts)
        and not p.name.startswith(".")
    )
bundle("oregon-lean", "oregon-lean", {p.as_posix(): p for p in files})
