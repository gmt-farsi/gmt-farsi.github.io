#!/usr/bin/env bash
# Example 27 (GMT-China Gallery ex012 + ex005 — Iran Clean-Room Adaptation):
# Dual Y-Axis 56-Year Magnitude-Time (M-T) Stem Diagram & Annual Seismicity Count of Iran (1970-2026, USGS)
set -euo pipefail

GMT="${GMT_BIN:-gmt}"
PYTHON="${PYTHON_BIN:-python3}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
DATA="${GMT_FARSI_DATA_DIR:-${HOME}/GMT-Farsi-Data}"
FA="${GMT_PERSIAN_TOOL:-${REPO}/scripts/gmt_persian.py}"
OUT="${REPO}/docs/assets/figures"
mkdir -p "$OUT"
export GS_FONTPATH="${HOME}/.local/share/fonts/persian"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cd "$TMP"

"$PYTHON" - <<'PY'
import csv, os
from collections import Counter

data_dir = os.path.expanduser(os.environ.get("GMT_FARSI_DATA_DIR", "~/GMT-Farsi-Data"))
csv_path = os.path.join(data_dir, "earthquakes", "usgs_iran_m4_1970_2026.csv")

yr_counts = Counter()
m5_stems = []
m6_pts = []

with open(csv_path, "r", encoding="utf-8") as f:
    for row in csv.DictReader(f):
        t = row["time"]
        try:
            yr = int(t[:4])
            mo = int(t[5:7])
            dy = int(t[8:10])
            mag = float(row["mag"])
        except (ValueError, KeyError):
            continue
        dec_yr = yr + (mo - 1) / 12.0 + (dy - 1) / 365.25
        yr_counts[yr] += 1
        if mag >= 5.2:
            m5_stems.append((dec_yr, mag))
        if mag >= 6.2:
            m6_pts.append((dec_yr, mag, 0.10 + (mag - 6.0) * 0.14))

with open("annual_counts.xy", "w") as f:
    for y in range(1970, 2027):
        f.write(f"{y + 0.5:.2f} {yr_counts[y]}\n")

with open("stems.gmt", "w") as f:
    for dy, m in m5_stems:
        f.write(f">\n{dy:.3f} 4.5\n{dy:.3f} {m:.2f}\n")

with open("major_m62.xys", "w") as f:
    for dy, m, sz in m6_pts:
        f.write(f"{dy:.3f} {m:.2f} {sz:.3f}\n")
PY

cat > legend_mt.json <<'EOF'
[
  {"label": "تعداد زمین‌لرزه‌های سالانه (بزرگای ۴ و بیشتر، محور راست)", "type": "box", "color": "#cbd5e1", "stroke": "#64748b"},
  {"label": "ساقه زمانی رویدادهای متوسط تا بزرگ (محور چپ)", "type": "line", "color": "#0284c7", "width": 1.2},
  {"label": "زمین‌لرزه‌های شاخص مخرب (بزرگای ۶٫۲ و بیشتر)", "type": "circle", "color": "#dc2626", "stroke": "#111827", "size": 3.5}
]
EOF

"$GMT" begin "${OUT}/fig27_iran_earthquake_mt_diagram" png E300
  "$GMT" set MAP_FRAME_TYPE plain MAP_FRAME_PEN 0.75p,#1e293b FONT_ANNOT_PRIMARY 7.8p,Helvetica,#1e293b

  # Right Y-axis: Annual count of M>=4.0 events (0..650)
  "$GMT" basemap -R1970/2027/0/650 -JX15.5c/7.2c -Bxa5f1 -Bya100f50 -BE
  "$GMT" plot annual_counts.xy -Sb0.18c -G#cbd5e1 -W0.3p,#64748b

  # Left Y-axis: Earthquake Magnitude M (4.5..8.45) + visible year labels (-BWSn)
  "$GMT" basemap -R1970/2027/4.5/8.45 -JX15.5c/7.2c -Bxa5f1 -Bya0.5f0.1 -BWSn
  "$GMT" plot stems.gmt -W0.55p,#0284c7
  "$GMT" plot major_m62.xys -Sc -G#dc2626@20 -W0.55p,#7f1d1d

  "$FA" place "نمودار دو‌محوره بزرگا–زمان و نرخ سالانه زمین‌لرزه‌های ایران (۱۹۷۰ تا ۲۰۲۶)" \
    --anchor TC --outside --justify BC --offset 0c/0.62c --font "Estedad Bold 11.2" --color "#0f172a" --gmt "$GMT"
  "$FA" place "بزرگای زمین‌لرزه" --anchor TL --outside --justify BL --offset 0c/0.14c \
    --font "Vazirmatn Bold 7.4" --color "#0369a1" --gmt "$GMT"
  "$FA" place "تعداد سالانه زمین‌لرزه" --anchor TR --outside --justify BR --offset 0c/0.14c \
    --font "Vazirmatn Bold 7.4" --color "#475569" --gmt "$GMT"
  "$FA" place "سال میلادی" --anchor BC --outside --justify TC --offset 0c/0.55c \
    --font "Vazirmatn Regular 8.5" --color "#0f172a" --gmt "$GMT"

  # Callouts for historic Iranian instrumental earthquakes (deconflicted & 100% visible)
  "$FA" place "طبس (۱۹۷۸، ۷٫۴)" --lon 1978.7 --lat 7.75 --font "Vazirmatn Bold 6.1" --color "#7f1d1d" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "منجیل–رودبار (۱۹۹۰، ۷٫۴)" --lon 1990.0 --lat 7.78 --font "Vazirmatn Bold 6.1" --color "#7f1d1d" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "قاین–زیرکوه (۱۹۹۷، ۷٫۲)" --lon 1997.4 --lat 7.48 --font "Vazirmatn Bold 5.9" --color "#7f1d1d" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "بم (۲۰۰۳، ۶٫۶)" --lon 2004.2 --lat 6.92 --font "Vazirmatn Bold 6.0" --color "#7f1d1d" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "سراوان (۲۰۱۳، ۷٫۷)" --lon 2012.2 --lat 8.05 --font "Vazirmatn Bold 6.2" --color "#7f1d1d" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "سرپل ذهاب (۲۰۱۷، ۷٫۳)" --lon 2019.2 --lat 7.58 --font "Vazirmatn Bold 6.1" --color "#7f1d1d" --halo-color white --halo-width 1.5 --gmt "$GMT"

  "$FA" legend --spec legend_mt.json --font "Vazirmatn Regular 5.6" --pad 5.0 --row-gap 2.5 --swatch-w 15 \
    --bg "#ffffff" --border "#64748b" --place --anchor BC --outside --justify TC --offset 0c/1.15c --gmt "$GMT"
"$GMT" end
echo "Generated ${OUT}/fig27_iran_earthquake_mt_diagram.png"
