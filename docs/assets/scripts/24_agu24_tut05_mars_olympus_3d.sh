#!/usr/bin/env bash
# Example 24 (AGU24 Workshop Tutorial 5 — 3-D Planetary Topography):
# 3-D Perspective Visualization of Olympus Mons on Mars (@mars_relief_02m, MOLA)
# Compared directly in Persian scale annotation against Mount Damavand (5,610 m).
set -euo pipefail

GMT="${GMT_BIN:-gmt}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
FA="${GMT_PERSIAN_TOOL:-${REPO}/scripts/gmt_persian.py}"
OUT="${REPO}/docs/assets/figures"
mkdir -p "$OUT"
export GS_FONTPATH="${HOME}/.local/share/fonts/persian"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cd "$TMP"

"$GMT" grdcut @mars_relief_02m -R220/233/13/24.5 -Golympus_mars.nc

"$GMT" begin "${OUT}/fig24_agu24_tut05_mars_olympus_3d" png E300
  "$GMT" set MAP_FRAME_PEN 0.65p,#334155 FONT_ANNOT_PRIMARY 7.5p,Helvetica,#1e293b FORMAT_GEO_MAP dddF

  "$GMT" makecpt -Clajolla -T-4000/22000/500 -Z
  "$GMT" grdview olympus_mars.nc -R220/233/13/24.5/-4000/22500 -JM14.5c -JZ4.2c -p155/32 \
    -Qi300 -I+a315+nt0.85 -N-4000+g#e7e5e4 \
    -Bxa3f1 -Bya3f1 -Bza10000f5000 -BwSEnZ

  "$GMT" colorbar -Dx3.5c/-1.05c+w10.0c/0.28c+h+e -Bxa5000f2500

  "$FA" place "نمای سه‌بعدی سیاره‌ای آتشفشان المپوس در سیاره مریخ" \
    --paper-xy 8.5c/12.3c --justify BC --font "Estedad Bold 11.2" --color "#0f172a" --gmt "$GMT"
  "$FA" place "کالدرای قله المپوس (ارتفاع ۲۱٬۲۲۹ متر — حدود ۳٫۸ برابر قله دماوند!)" \
    --paper-xy 8.5c/11.55c --justify BC --font "Vazirmatn Medium 8.2" --color "#7c2d12" --gmt "$GMT"
  "$FA" place "ارتفاع نسبت به سطح مرجع مریخ (متر)" \
    --paper-xy 8.5c/-2.10c --justify BC --font "Vazirmatn Regular 8.2" --color "#1e293b" --gmt "$GMT"
"$GMT" end
echo "Generated ${OUT}/fig24_agu24_tut05_mars_olympus_3d.png"
