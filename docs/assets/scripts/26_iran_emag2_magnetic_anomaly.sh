#!/usr/bin/env bash
# Example 26 (GMT-China Gallery earth_mag + ex003 — Iran Clean-Room Adaptation):
# Crustal Magnetic Anomaly Map of Iran (EMAG2 @earth_mag_02m) Modulated by SRTM15+ Topographic Hillshade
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

"$GMT" grdcut @earth_wdmam_03m -R43.5/64.0/24.0/40.5 -Gmag_iran.nc
"$GMT" grdcut @earth_relief_03m -R43.5/64.0/24.0/40.5 -Grel_iran.nc
# Resample hillshade onto exact magnetic grid nodes
"$GMT" grdsample rel_iran.nc -Rmag_iran.nc -Grel_match.nc
"$GMT" grdgradient rel_match.nc -A315 -Nt0.55 -Ghill_match.nc

"$GMT" begin "${OUT}/fig26_iran_emag2_magnetic_anomaly" png E300
  "$GMT" set MAP_FRAME_TYPE fancy MAP_FRAME_WIDTH 0.10c FONT_ANNOT_PRIMARY 8p,Helvetica,#1e293b FORMAT_GEO_MAP dddF

  "$GMT" makecpt -Cpolar -T-180/180/10 -Z
  "$GMT" grdimage mag_iran.nc -Ihill_match.nc -R43.5/64.0/24.0/40.5 -JM15.5c -Bxa4f2 -Bya4f2 -BWSne
  "$GMT" coast -Dh -W1/0.55p,#0f172a -N1/0.65p,#1e293b,--
  "$GMT" colorbar -DJBC+w11.5c/0.32c+o0c/0.85c+h+e -Bxa60f20

  "$FA" place "آنومالی مغناطیسی پوسته ایران تلفیق‌شده با سایه‌روشن توپوگرافی" \
    --anchor TC --outside --justify BC --offset 0c/0.45c --font "Estedad Bold 11.8" --color "#0f172a" --gmt "$GMT"
  "$FA" place "شدت آنومالی مغناطیسی کل (نانوتسلا)" \
    --anchor BC --outside --justify TC --offset 0c/1.62c --font "Vazirmatn Regular 8.5" --color "#0f172a" --gmt "$GMT"

  "$FA" place "کمان ماگمایی ارومیه–دختر" --lon 52.3 --lat 32.8 --angle -38 \
    --font "Vazirmatn Bold 7.2" --color "#7f1d1d" --halo-color white --halo-width 1.8 --gmt "$GMT"
  "$FA" place "پی‌سنگ حوضه جنوبی خزر" --lon 51.3 --lat 38.4 \
    --font "Vazirmatn Bold 7.0" --color "#0c4a6e" --halo-color white --halo-width 1.8 --gmt "$GMT"
  "$FA" place "آمیزه‌های افیولیتی سبزوار" --lon 57.6 --lat 36.3 \
    --font "Vazirmatn Bold 6.8" --color "#7f1d1d" --halo-color white --halo-width 1.6 --gmt "$GMT"
  "$FA" place "زون جوش‌خورده سیستان" --lon 60.6 --lat 31.2 --angle -72 \
    --font "Vazirmatn Bold 6.8" --color "#7f1d1d" --halo-color white --halo-width 1.6 --gmt "$GMT"
  "$FA" place "کمربند چین‌خورده زاگرس (رسوبات ضخیم کم‌مغناطیس)" --lon 49.0 --lat 30.8 --angle -40 \
    --font "Vazirmatn Medium 6.6" --color "#1e293b" --halo-color white --halo-width 1.6 --gmt "$GMT"
"$GMT" end
echo "Generated ${OUT}/fig26_iran_emag2_magnetic_anomaly.png"
