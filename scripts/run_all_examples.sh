#!/usr/bin/env bash
# Reproducibly regenerate all validated GMT-Farsi figures from real external datasets.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "${SCRIPT_DIR}/.." && pwd)"
export GMT_BIN="${GMT_BIN:-gmt}"
export GS_FONTPATH="${HOME}/.local/share/fonts/persian"
PY="${PYTHON_BIN:-python3}"

echo "=== Executing all validated GMT-Farsi example scripts ==="
bash "${REPO}/examples/faults/02_iran_active_faults_gem.sh"
bash "${REPO}/examples/faults/03_geological_fault_symbols.sh"
bash "${REPO}/examples/faults/04_zagros_3d_terrain_faults.sh"
bash "${REPO}/examples/earthquakes/05_iran_seismicity_usgs.sh"
bash "${REPO}/examples/gnss/06_iran_gnss_velocities_unr.sh"
bash "${REPO}/examples/strain/07_iran_strain_rate_tensor.sh"
bash "${REPO}/examples/earthquakes/08_iran_focal_mechanisms.sh"
bash "${REPO}/examples/earthquakes/09_sarpol_e_zahab_2017_case_study.sh"
bash "${REPO}/examples/gravity/10_iran_gravity_makran_profile.sh"
bash "${REPO}/examples/historical/11_iran_historical_atlas_cliopatria.sh"
bash "${REPO}/examples/geomorphology/12_alborz_slope_geomorphology.sh"
"$PY" "${REPO}/examples/cartography/13_pygmt_nw_iran.py"
echo "=== All GMT-Farsi examples completed successfully ==="
