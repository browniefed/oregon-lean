"""Build a portable archive with the full Lean dependency and no machine-specific caches."""

from pathlib import Path

from bundle import bundle

ROOT_FILES = {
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
}
FOLDERS = (
    ".github/workflows",
    "Portland",
    "Oregon",
    "Metro",
    "tools",
    "assets",
    "audit",
    "vendor",
    "supplements/locus",
)


def release_path(path):
    if path.parent == Path(".") and (path.name in ROOT_FILES or path.suffix == ".lean"):
        return path.name
    if {"__pycache__", ".lake"}.intersection(path.parts) or path.name.startswith("."):
        return None
    if any(path.is_relative_to(folder) for folder in FOLDERS):
        return path.as_posix()
    return None


if __name__ == "__main__":
    bundle("oregon-lean", "oregon-lean", release_path)
