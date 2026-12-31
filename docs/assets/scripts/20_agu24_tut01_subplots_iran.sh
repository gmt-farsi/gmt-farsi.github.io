#!/usr/bin/env bash
# Example 20 (AGU24 Workshop Tutorial 1 — Iran Adaptation):
# First Figure, Layer Stacking, Custom CPTs, and 2x2 Multi-Panel Subplots of Iran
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

"$GMT" grdcut @earth_relief_02m -R43.5/64.0/24.0/40.5 -Giran_02m.nc
"$GMT" grdcut @earth_relief_01m -R53.0/58.5/25.2/28.2 -Ghormuz_01m.nc
"$GMT" grdcut @earth_relief_01m -R48.5/55.5/35.2/39.5 -Gcaspian_01m.nc

"$GMT" begin "${OUT}/fig20_agu24_tut01_subplots_iran" png E300
  "$GMT" set MAP_FRAME_TYPE fancy MAP_FRAME_WIDTH 0.08c FONT_ANNOT_PRIMARY 7p,Helvetica,#1e293b FORMAT_GEO_MAP dddF

  "$GMT" subplot begin 2x2 -Fs7.4c/5.3c -M0.65c/1.25c
    # Panel (0,0): Coastlines, Rivers, Lakes & National Highlight (Layer Stacking Basics)
    "$GMT" subplot set 0,0
    "$GMT" coast -R43.5/64.0/24.0/40.5 -JM7.4c -G#f1f5f9 -S#bae6fd -Dh \
      -EIR+g#fde68a+p0.9p,#b45309 -I1/0.45p,#0284c7 -N1/0.45p,#64748b,-- -Bxa5f2.5 -Bya4f2 -BWSne
    "$FA" place "الف) لایه‌بندی پایه: ساحل، رودخانه و مرز ایران" --anchor TC --outside --justify BC --offset 0c/0.14c \
      --font "Vazirmatn Bold 7.2" --color "#0f172a" --gmt "$GMT"
    "$FA" place "ایران" --lon 53.6 --lat 32.4 --font "Estedad Bold 8.5" --color "#78350f" --gmt "$GMT"
    "$FA" place "اصول لایه‌بندی، رنگ‌بندی و چیدمان چندپنلی نقشه‌های ایران" \
      --outside --anchor TR --justify BC --offset=0.32c/0.75c \
      --font "Estedad Bold 11.2" --color "#0f172a" --gmt "$GMT"

    # Panel (0,1): Global Relief Grid + Perceptual CPT + Hillshade
    "$GMT" subplot set 0,1
    "$GMT" makecpt -Coleron -T-3500/4500/250 -Z
    "$GMT" grdimage iran_02m.nc -R43.5/64.0/24.0/40.5 -JM7.4c -I+d -Bxa5f2.5 -Bya4f2 -BwSne
    "$GMT" coast -Dh -N1/0.5p,#334155,-- -W1/0.35p,#0369a1
    "$GMT" colorbar -DJBC+w5.8c/0.22c+o0c/0.42c+h -Bxa2000f1000 --FONT_ANNOT_PRIMARY=6p,Helvetica,#1e293b
    "$FA" place "ب) شبکه توپوگرافی و سایه‌روشن (متر)" --anchor TC --outside --justify BC --offset 0c/0.14c \
      --font "Vazirmatn Bold 7.3" --color "#0f172a" --gmt "$GMT"

    # Panel (1,0): Strait of Hormuz & Qeshm Regional Zoom (plain frame + terra CPT)
    "$GMT" subplot set 1,0
    "$GMT" set MAP_FRAME_TYPE plain
    "$GMT" makecpt -Cterra -T-1200/2200/100 -Z
    "$GMT" grdimage hormuz_01m.nc -R53.0/58.5/25.2/28.2 -JM7.4c -I+d -Bxa2f1 -Bya1f0.5 -BWSne
    "$GMT" coast -Df -W1/0.45p,#0c4a6e
    "$GMT" colorbar -DJBC+w5.8c/0.22c+o0c/0.42c+h -Bxa1000f500 --FONT_ANNOT_PRIMARY=6p,Helvetica,#1e293b
    "$FA" place "ج) بزرگ‌نمایی تنگه هرمز و جزیره قشم" --anchor TC --outside --justify BC --offset 0c/0.14c \
      --font "Vazirmatn Bold 7.3" --color "#0f172a" --gmt "$GMT"
    "$FA" place "قشم" --lon 55.9 --lat 26.82 --font "Vazirmatn Bold 6.4" --color "#7f1d1d" --halo-color white --halo-width 1.4 --gmt "$GMT"
    "$FA" place "تنگه هرمز" --lon 56.45 --lat 26.32 --font "Vazirmatn Bold 6.2" --color "#0c4a6e" --halo-color white --halo-width 1.4 --gmt "$GMT"

    # Panel (1,1): South Caspian & Central Alborz Regional Zoom (batlow CPT + Damavand)
    "$GMT" subplot set 1,1
    "$GMT" set MAP_FRAME_TYPE fancy
    "$GMT" makecpt -Cbatlow -T-900/4800/200 -Z
    "$GMT" grdimage caspian_01m.nc -R48.5/55.5/35.2/39.5 -JM7.4c -I+d -Bxa2f1 -Bya1f0.5 -BwSne
    "$GMT" coast -Dh -W1/0.45p,#e2e8f0
    echo "52.109 35.952" | "$GMT" plot -St0.26c -G#dc2626 -W0.6p,white
    "$GMT" colorbar -DJBC+w5.8c/0.22c+o0c/0.42c+h -Bxa2000f1000 --FONT_ANNOT_PRIMARY=6p,Helvetica,#1e293b
    "$FA" place "د) البرز مرکزی، دماوند و حوضه جنوبی خزر" --anchor TC --outside --justify BC --offset 0c/0.14c \
      --font "Vazirmatn Bold 7.3" --color "#0f172a" --gmt "$GMT"
    "$FA" place "دماوند" --lon 52.11 --lat 35.62 --font "Vazirmatn Bold 6.4" --color "#fef08a" --halo-color "#0f172a" --halo-width 1.4 --gmt "$GMT"
  "$GMT" subplot end
"$GMT" end
echo "Generated ${OUT}/fig20_agu24_tut01_subplots_iran.png"
