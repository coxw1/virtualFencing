#!/usr/bin/env bash
# Render printable Stereolithography (STL) files and the exploded preview.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl

openscad --hardwarnings -o stl/stud.stl stud.scad
openscad --hardwarnings -o stl/front_cap.stl front_cap.scad
openscad --hardwarnings -o stl/back_solar_cap.stl back_solar_cap.scad
openscad --hardwarnings -o stl/spanner_tool.stl spanner_tool.scad

# Optional cattle / CR2477 front cap.
openscad --hardwarnings -D 'USE_CR2477=true' -D 'ANIMAL_CLASS="cattle"' \
  -o stl/front_cap_cr2477.stl front_cap.scad

# Exploded assembly preview. A virtual framebuffer is used when no display is present.
RENDER=(openscad -o preview-exploded.png --imgsize=1600,1100 --viewall --autocenter
        --camera=0,0,0,62,0,28,260 -D 'VIEW="exploded"' assembly.scad)
if [[ -z "${DISPLAY:-}" ]] && command -v xvfb-run >/dev/null; then
  xvfb-run -a "${RENDER[@]}"
else
  "${RENDER[@]}"
fi

echo "Rendered STL files into stl/ and preview-exploded.png"
