#!/usr/bin/env bash
# Example 28 (GMT-China Directional Statistics — Iran Clean-Room Adaptation):
# Structural Strike Rose Diagrams (gmt rose) of Iranian Active Faults Across 3 Tectonic Provinces (GEM)
set -euo pipefail

GMT="${GMT_BIN:-gmt}"
PYTHON="${PYTHON_BIN:-python3}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
FA="${GMT_PERSIAN_TOOL:-${REPO}/scripts/gmt_persian.py}"
OUT="${REPO}/docs/assets/figures"
mkdir -p "$OUT"
export GS_FONTPATH="${HOME}/.local/share/fonts/persian"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cd "$TMP"

# Compute true geodesic segment length & azimuth (0..180 deg) from GEM Iran active faults
"$PYTHON" - <<'PY'
import json, math, os

data_dir = os.path.expanduser(os.environ.get("GMT_FARSI_DATA_DIR", "~/GMT-Farsi-Data"))
gj = json.load(open(os.path.join(data_dir, "gem_faults", "gem_active_faults.geojson"), encoding="utf-8"))

files = {
    "zagros": open("rose_zagros.dat", "w"),
    "alborz": open("rose_alborz.dat", "w"),
    "east": open("rose_east.dat", "w"),
}

for feat in gj["features"]:
    geom = feat.get("geometry") or {}
    gtype = geom.get("type")
    lines = [geom["coordinates"]] if gtype == "LineString" else (geom.get("coordinates", []) if gtype == "MultiLineString" else [])
    for seg in lines:
        for pt1, pt2 in zip(seg[:-1], seg[1:]):
            lon1, lat1, lon2, lat2 = pt1[0], pt1[1], pt2[0], pt2[1]
            mlon, mlat = 0.5 * (lon1 + lon2), 0.5 * (lat1 + lat2)
            dx = (lon2 - lon1) * math.cos(math.radians(mlat)) * 111.32
            dy = (lat2 - lat1) * 110.57
            dist = math.hypot(dx, dy)
            if dist < 0.2:
                continue
            az = math.degrees(math.atan2(dx, dy)) % 360.0
            # Zagros belt
            if 45.0 <= mlon <= 56.5 and 26.5 <= mlat <= 35.2 and (mlat < 35.5 - 0.55 * (mlon - 45.0)):
                files["zagros"].write(f"{dist:.3f} {az:.2f}\n")
            # Alborz & Kopet Dagh
            elif 48.5 <= mlon <= 60.5 and 35.2 <= mlat <= 39.8:
                files["alborz"].write(f"{dist:.3f} {az:.2f}\n")
            # East Iran & Lut Block boundaries
            elif 56.5 <= mlon <= 62.5 and 28.0 <= mlat < 35.2:
                files["east"].write(f"{dist:.3f} {az:.2f}\n")

for fh in files.values():
    fh.close()
PY

"$GMT" begin "${OUT}/fig28_iran_fault_azimuth_rose" png E300
  "$GMT" set FONT_ANNOT_PRIMARY 7p,Helvetica,#334155 MAP_GRID_PEN_PRIMARY 0.4p,#cbd5e1

  "$GMT" subplot begin 1x3 -Fs5.2c/5.2c -M0.95c/0.8c
    "$GMT" subplot set 0,0
    "$GMT" rose rose_zagros.dat -R0/1/0/360 -Sn2.15c -A15 -Zu -G#dc2626@25 -W0.7p,#991b1b -F \
      -Bx0.2g0.2 -By30g30 -LW,E,S,N
    "$FA" place "الف) کمربند برخوردی زاگرس" --anchor BC --outside --justify TC --offset 0c/0.45c \
      --font "Vazirmatn Bold 7.5" --color "#7f1d1d" --gmt "$GMT"
    "$FA" place "(روند غالب: شمال‌غرب–جنوب‌شرق)" --anchor BC --outside --justify TC --offset 0c/0.92c \
      --font "Vazirmatn Regular 6.3" --color "#475569" --gmt "$GMT"

    "$GMT" subplot set 0,1
    "$GMT" rose rose_alborz.dat -R0/1/0/360 -Sn2.15c -A15 -Zu -G#0284c7@25 -W0.7p,#075985 -F \
      -Bx0.2g0.2 -By30g30 -LW,E,S,N
    "$FA" place "ب) البرز و کپه‌داغ" --anchor BC --outside --justify TC --offset 0c/0.45c \
      --font "Vazirmatn Bold 7.5" --color "#075985" --gmt "$GMT"
    "$FA" place "(کمان شرقی–غربی پیرامون خزر)" --anchor BC --outside --justify TC --offset 0c/0.92c \
      --font "Vazirmatn Regular 6.3" --color "#475569" --gmt "$GMT"
    "$FA" place "نمودار گلسرخی امتداد گسل‌های فعال ایران به تفکیک ایالت‌های زمین‌ساختی" \
      --anchor TC --outside --justify BC --offset 0c/0.75c --font "Estedad Bold 10.8" --color "#0f172a" --gmt "$GMT"

    "$GMT" subplot set 0,2
    "$GMT" rose rose_east.dat -R0/1/0/360 -Sn2.15c -A15 -Zu -G#0f766e@25 -W0.7p,#115e59 -F \
      -Bx0.2g0.2 -By30g30 -LW,E,S,N
    "$FA" place "ج) شرق ایران و بلوک لوت" --anchor BC --outside --justify TC --offset 0c/0.45c \
      --font "Vazirmatn Bold 7.5" --color "#115e59" --gmt "$GMT"
    "$FA" place "(برش راست‌بر شمالی–جنوبی)" --anchor BC --outside --justify TC --offset 0c/0.92c \
      --font "Vazirmatn Regular 6.3" --color "#475569" --gmt "$GMT"
  "$GMT" subplot end
"$GMT" end
echo "Generated ${OUT}/fig28_iran_fault_azimuth_rose.png"
