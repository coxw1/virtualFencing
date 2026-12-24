#!/usr/bin/env bash
# Render printable Standard Triangle Language (STL) files and preview images.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl

openscad --hardwarnings -o stl/back_solar_module.stl back_solar_module.scad
openscad --hardwarnings -o stl/male_back_donut.stl male_back_donut.scad
openscad --hardwarnings -o stl/female_front_donut.stl female_front_donut.scad
openscad --hardwarnings -o stl/front_battery_module.stl front_battery_module.scad
openscad --hardwarnings -o stl/spanner_tool.stl spanner_tool.scad
openscad --hardwarnings -D 'USE_CR2477=true' \
  -o stl/front_battery_module_cr2477.stl front_battery_module.scad
openscad --hardwarnings -D 'USE_CR2477=true' \
  -o stl/female_front_donut_cr2477.stl female_front_donut.scad
openscad --hardwarnings -D 'ANIMAL_CLASS="cattle"' -D 'USE_CR2477=true' \
  -o stl/male_back_donut_cattle.stl male_back_donut.scad
openscad --hardwarnings -D 'ANIMAL_CLASS="cattle"' -D 'USE_CR2477=true' \
  -o stl/female_front_donut_cattle.stl female_front_donut.scad
openscad --hardwarnings -D 'ANIMAL_CLASS="cattle"' -D 'USE_CR2477=true' \
  -o stl/back_solar_module_cattle.stl back_solar_module.scad
openscad --hardwarnings -D 'ANIMAL_CLASS="cattle"' -D 'USE_CR2477=true' \
  -o stl/front_battery_module_cattle.stl front_battery_module.scad

render_png() {
  local outfile="$1"
  shift
  if [[ -z "${DISPLAY:-}" ]] && command -v xvfb-run >/dev/null; then
    xvfb-run -a openscad -o "$outfile" "$@"
  else
    openscad -o "$outfile" "$@"
  fi
}

render_png preview-exploded.png --imgsize=1600,1100 --viewall --autocenter \
  --camera=0,0,0,72,0,18,320 -D 'VIEW="exploded"' assembly.scad
render_png preview-front.png --imgsize=1200,1000 --viewall --autocenter \
  --camera=0,0,0,200,0,18,150 -D 'VIEW="front"' assembly.scad
render_png preview-back.png --imgsize=1200,1000 --viewall --autocenter \
  --camera=0,0,0,20,0,18,150 -D 'VIEW="back"' assembly.scad

echo "Rendered STL files into stl/ and preview images"
