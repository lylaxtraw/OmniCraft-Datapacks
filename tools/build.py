"""Genera custom.zip a partir de src/. Uso: python3 tools/build.py"""
import hashlib
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "src"
OUT = ROOT / "custom.zip"
IGNORED = {".DS_Store", "Thumbs.db"}


def main():
    if not (SRC / "pack.mcmeta").is_file() or not (SRC / "data").is_dir():
        sys.exit("Falta src/pack.mcmeta o src/data/")
    files = sorted(
        (path.relative_to(SRC).as_posix(), path)
        for path in [SRC / "pack.mcmeta", *(SRC / "data").rglob("*")]
        if path.is_file() and path.name not in IGNORED
    )
    with zipfile.ZipFile(OUT, "w") as archive:
        for name, path in files:
            # Fecha fija: el mismo contenido produce el mismo ZIP.
            info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o644 << 16
            archive.writestr(info, path.read_bytes())
    digest = hashlib.sha256(OUT.read_bytes()).hexdigest()
    print(f"{OUT.name}: {len(files)} archivos, SHA-256 {digest}")


if __name__ == "__main__":
    main()
