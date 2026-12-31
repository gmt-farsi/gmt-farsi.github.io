#!/usr/bin/env bash
# Example 30 (GMT-China ex008 Buffer + ex016 Labeled Contours — Iran Clean-Room Adaptation):
# Persian Gulf, Strait of Hormuz & Makran Bathymetry + Offshore Distance Buffers from Iranian Coastline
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

"$GMT" grdcut @earth_relief_02m -R47.5/63.0/22.0/31.2 -Ggulf_makran.nc

# Extract strictly Iranian southern coastline & compute spherical offshore distance grid (km) via grdmath LDISTG
"$GMT" coast -R47.5/63.0/22.0/31.2 -Dh -M -W1 > coast_lines.gmt
python3 - <<'PY'
segs, cur = [], []
with open("coast_lines.gmt", encoding="utf-8") as f:
    for line in f:
        if line.startswith(">"):
            if len(cur) >= 2:
                segs.append(cur)
            cur = []
        else:
            parts = line.split()
            if len(parts) >= 2:
                lon, lat = float(parts[0]), float(parts[1])
                in_iran_gulf = (48.4 <= lon < 56.7 and lat >= 26.50)
                in_iran_makran = (56.7 <= lon <= 61.65 and lat >= 25.00)
                if in_iran_gulf or in_iran_makran:
                    cur.append((lon, lat))
                else:
                    if len(cur) >= 2:
                        segs.append(cur)
                    cur = []
if len(cur) >= 2:
    segs.append(cur)
with open("iran_south_coast.gmt", "w", encoding="utf-8") as out:
    for s in segs:
        out.write(">\n")
        for lo, la in s:
            out.write(f"{lo:.4f} {la:.4f}\n")
PY
"$GMT" grdmath -R47.5/63.0/22.0/31.2 -I03m -fg iran_south_coast.gmt LDIST = dist_iran_coast_km.nc
# Mask land so buffers only appear over marine domain
"$GMT" grdlandmask -R47.5/63.0/22.0/31.2 -I03m -Dh -N1/NaN -Gsea_mask.nc
"$GMT" grdmath dist_iran_coast_km.nc sea_mask.nc MUL = offshore_buffer_km.nc

"$GMT" begin "${OUT}/fig30_persian_gulf_makran_coast_buffer" png E300
  "$GMT" set MAP_FRAME_TYPE fancy MAP_FRAME_WIDTH 0.10c FONT_ANNOT_PRIMARY 7.8p,Helvetica,#1e293b FORMAT_GEO_MAP dddF

  "$GMT" makecpt -Cabyss -T-3600/0/150 -Z
  "$GMT" grdimage gulf_makran.nc -R47.5/63.0/22.0/31.2 -JM15.5c -I+d -Bxa3f1 -Bya2f1 -BWSne
  # Clip land with clean warm terrain color so marine bathymetry & buffer zones shine
  "$GMT" coast -Dh -G#e7e5e4 -W1/0.65p,#0f172a -N1/0.55p,#64748b,--

  # Labeled bathymetric contours (-1000, -2000, -3000 m) without English unit text inside artwork
  "$GMT" grdcontour gulf_makran.nc -L-3500/-50 -C500 -A1000+f6.2p,Helvetica-Bold,white -W0.45p,white@25

  # Offshore distance buffers (50, 100, 150 km from Iranian coast)
  echo "50 A" > buf.lev
  echo "100 A" >> buf.lev
  echo "150 A" >> buf.lev
  "$GMT" grdcontour offshore_buffer_km.nc -Cbuf.lev -A+f6.8p,Helvetica-Bold,#fde047 -W1.10p,#facc15,5p_2.5p

  "$GMT" colorbar -DJBC+w11.5c/0.30c+o0c/0.85c+h+e -Bxa500f250

  "$FA" place "ژرفاسنجی خلیج فارس و مکران همراه با حریم‌های فاصله‌ای ۵۰ تا ۱۵۰ کیلومتر از سواحل ایران" \
    --anchor TC --outside --justify BC --offset 0c/0.45c --font "Estedad Bold 11" --color "#0f172a" --gmt "$GMT"
  "$FA" place "ژرفای بستر دریا (متر)" \
    --anchor BC --outside --justify TC --offset 0c/1.60c --font "Vazirmatn Regular 8.5" --color "#0f172a" --gmt "$GMT"

  "$FA" place "فلات‌قاره کم‌عمق خلیج فارس (کمتر از ۱۰۰ متر)" --lon 51.65 --lat 27.05 --angle -25 \
    --font "Vazirmatn Bold 6.0" --color "#0f172a" --halo-color white --halo-width 1.6 --gmt "$GMT"
  "$FA" place "تنگه هرمز" --lon 56.35 --lat 26.75 \
    --font "Vazirmatn Bold 6.8" --color "#7f1d1d" --halo-color white --halo-width 1.6 --gmt "$GMT"
  "$FA" place "منشور برافزایشی و گودال فرورانش مکران (بیش از ۳٬۳۰۰ متر)" --lon 58.55 --lat 23.15 \
    --font "Vazirmatn Bold 6.8" --color "#fef08a" --halo-color "#0f172a" --halo-width 1.6 --gmt "$GMT"
  "$FA" place "سواحل مکران (چابهار)" --lon 60.6 --lat 25.65 \
    --font "Vazirmatn Bold 6.5" --color "#0f172a" --halo-color white --halo-width 1.5 --gmt "$GMT"
"$GMT" end
echo "Generated ${OUT}/fig30_persian_gulf_makran_coast_buffer.png"
