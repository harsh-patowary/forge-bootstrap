#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/common.sh"

mkdir -p "$DOCS_DIR/benchmarks"

GHOSTTY=$(hyperfine --warmup 5 'ghostty -e true' --runs 10 --export-json /tmp/ghostty.json >/dev/null 2>&1 || true)
GNOME=$(hyperfine --warmup 5 'gnome-terminal -- true' --runs 10 --export-json /tmp/gnome.json >/dev/null 2>&1 || true)

python3 <<'PY'
import json
from pathlib import Path

def mean(path):
    data = json.load(open(path))
    return data["results"][0]["mean"]

g = mean("/tmp/ghostty.json")
n = mean("/tmp/gnome.json")

out = Path.home() / "dev/Forge/forge-docs/benchmarks/terminal.md"

out.write_text(f"""# Terminal Benchmark

| Terminal | Mean Startup |
|----------|-------------:|
| Ghostty | {g:.3f} s |
| GNOME Terminal | {n:.3f} s |

Generated automatically.
""")
PY

echo "Benchmark complete."
