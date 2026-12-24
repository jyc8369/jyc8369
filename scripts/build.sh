#!/bin/sh
# Regenerates every SVG under assets/profile. Run from anywhere; used by the workflow and for local runs.
set -eu
cd "$(dirname "$0")/.."

python3 scripts/generate_profile_icosahedron.py
mkdir -p assets/profile
mv dark.svg assets/profile/banner-dark.svg
mv light.svg assets/profile/banner-light.svg
python3 scripts/generate_profile_panels.py
python3 scripts/generate_about_panel.py
python3 scripts/enhance_profile_panels.py
python3 scripts/format_profile_svgs.py
