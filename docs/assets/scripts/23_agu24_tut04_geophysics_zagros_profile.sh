#!/usr/bin/env bash
# Example 23 (AGU24 Workshop Tutorial 4 — Iran Adaptation):
# Geophysics & Seismology: Contours, Focal Mechanisms (meca), and Projected Collision Cross-Section Across Zagros
set -euo pipefail

GMT="${GMT_BIN:-gmt}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
PROC="${GMT_FARSI_DATA_DIR:-${HOME}/GMT-Farsi-Data}/processed"
DATA="${GMT_FARSI_DATA_DIR:-${HOME}/GMT-Farsi-Data}"
FA="${GMT_PERSIAN_TOOL:-${REPO}/scripts/gmt_persian.py}"
OUT="${REPO}/docs/assets/figures"
mkdir -p "$OUT"
export GS_FONTPATH="${HOME}/.local/share/fonts/persian"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cd "$TMP"

"$GMT" grdcut @earth_relief_02m -R48.0/56.5/26.0/33.8 -Gzagros_dem.nc

# Extract USGS M>=4.5 seismicity in Central-Southern Zagros
awk -F',' 'NR>1 && $5>=4.5 && $3>=48.0 && $3<=56.5 && $2>=26.0 && $2<=33.8 {print $3, $2, $4, $5*0.042}' \
  "${DATA}/earthquakes/usgs_iran_m4_1970_2026.csv" > eq_zagros.xyzd

# Extract Aki-Richards focal mechanisms (cols 1..9 without text event_id)
awk '!/^#/ && $1>=48.0 && $1<=56.5 && $2>=26.0 && $2<=33.8 {print $1,$2,$3,$4,$5,$6,$7,$8,$9}' \
  "${PROC}/earthquakes/iran_meca_aki_m55.txt" > mt_zagros.dat

# Project topography and hypocenters along SW-NE collision transect (50.0E,27.5N -> 54.0E,32.5N)
"$GMT" project -C50.0/27.5 -E54.0/32.5 -G2 -Q > track_pts.xyp
"$GMT" grdtrack track_pts.xyp -Gzagros_dem.nc | awk '{print $3, $4/1000.0}' > topo_km.xz
awk '{print $1, $2, $3, $4}' eq_zagros.xyzd | "$GMT" project -C50.0/27.5 -E54.0/32.5 -W-60/60 -Lw -Q -Fpz > eq_prof.pd

"$GMT" begin "${OUT}/fig23_agu24_tut04_geophysics_zagros_profile" png E300
  "$GMT" set MAP_FRAME_TYPE plain FONT_ANNOT_PRIMARY 7.8p,Helvetica,#1e293b FORMAT_GEO_MAP dddF

  "$GMT" subplot begin 2x1 -Fs14.5c/8.2c,4.2c -M0.5c/1.1c
    "$GMT" subplot set 0
    "$GMT" makecpt -CgrayC -T-1500/4500/200 -Z
    "$GMT" grdimage zagros_dem.nc -R48.0/56.5/26.0/33.8 -JM14.5c -I+d+nt0.55 -Bxa2f1 -Bya2f1 -BWSne
    "$GMT" grdcontour zagros_dem.nc -C1000 -W0.35p,#64748b
    "$GMT" coast -Dh -S#dbeafe -W1/0.45p,#0369a1
    "$GMT" plot "${PROC}/faults/iran_gem_reverse_thrust_unoriented.gmt" -W1.0p,#b91c1c

    "$GMT" makecpt -Clajolla -T0/45/5 -Z -I -H > dep.cpt
    "$GMT" plot eq_zagros.xyzd -Sc -Cdep.cpt -W0.3p,#0f172a
    "$GMT" meca mt_zagros.dat -Sa0.38c -G#dc2626 -Ewhite -W0.45p,#0f172a

    printf "50.0 27.5\n54.0 32.5\n" | "$GMT" plot -W2.0p,#facc15
    printf "50.0 27.5\n54.0 32.5\n" | "$GMT" plot -W1.0p,#0f172a,--
    "$GMT" colorbar -Cdep.cpt -DJMR+w4.8c/0.28c+o0.50c/-0.35c+e -Bxa10f5

    "$FA" place "تراز ارتفاعی، سازوکار کانونی و نیمرخ لرزه‌خیزی کمربند برخوردی زاگرس" \
      --anchor TC --outside --justify BC --offset 0c/0.38c --font "Estedad Bold 11.2" --color "#0f172a" --gmt "$GMT"
    "$FA" place "$(printf 'عمق کانون\n(کیلومتر)')" --align center --paper-xy 15.28c/10.35c --justify BC \
      --font "Vazirmatn Bold 6.3" --color "#0f172a" --gmt "$GMT"
    "$FA" place "خلیج فارس (الف)" --lon 49.65 --lat 27.15 --font "Vazirmatn Bold 6.8" --color "#0c4a6e" --halo-color white --halo-width 1.6 --gmt "$GMT"
    "$FA" place "ایران مرکزی (ب)" --lon 54.35 --lat 32.85 --font "Vazirmatn Bold 6.8" --color "#7f1d1d" --halo-color white --halo-width 1.6 --gmt "$GMT"

    "$GMT" subplot set 1
    "$GMT" basemap -R0/680/-55/5 -JX14.5c/4.2c -Bxa100f50 -Bya15f5 -BWSne
    printf "0 0\n680 0\n" | "$GMT" plot -W0.5p,#64748b,--
    "$GMT" plot topo_km.xz -W1.4p,#15803d
    awk '{print $1, -$2, $2}' eq_prof.pd | "$GMT" plot -Sc0.16c -Cdep.cpt -W0.3p,#0f172a
    "$FA" place "نیمرخ عمقی کانون زمین‌لرزه‌ها (پهنای ±۶۰ کیلومتر) از خلیج فارس (الف) تا ایران مرکزی (ب)" \
      --anchor BL --justify BL --offset 0.20c/0.18c --font "Vazirmatn Bold 7.0" --color "#0f172a" --bg "#ffffff" --border "#94a3b8" --gmt "$GMT"
    "$FA" place "ارتفاع / عمق (کیلومتر)" --anchor TL --outside --justify BL --offset 0c/0.12c \
      --font "Vazirmatn Medium 7.2" --color "#334155" --gmt "$GMT"
    "$FA" place "فاصله در راستای نیمرخ برخوردی جنوب‌غرب به شمال‌شرق (کیلومتر)" --anchor BC --outside --justify TC --offset 0c/0.58c \
      --font "Vazirmatn Regular 8.2" --color "#0f172a" --gmt "$GMT"
  "$GMT" subplot end
"$GMT" end
echo "Generated ${OUT}/fig23_agu24_tut04_geophysics_zagros_profile.png"
