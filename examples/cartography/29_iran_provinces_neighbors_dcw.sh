#!/usr/bin/env bash
# Example 29 (GMT-China CN-border + Neighboring Countries — Iran Clean-Room Adaptation):
# Iran's 31 Provinces (Natural Earth 10m CC0) & Neighboring Countries (DCW) in Lambert Conformal Conic
set -euo pipefail

GMT="${GMT_BIN:-gmt}"
PYTHON="${PYTHON_BIN:-python3}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
FA="${GMT_PERSIAN_TOOL:-${REPO}/scripts/gmt_persian.py}"
PROV="${REPO}/docs/assets/scripts/iran_provinces_ne10m.gmt"
OUT="${REPO}/docs/assets/figures"
mkdir -p "$OUT"
export GS_FONTPATH="${HOME}/.local/share/fonts/persian"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cd "$TMP"

# Extract selected highlighted provinces (Tehran, Fars, Khorasan Razavi, East Azerbaijan, Khuzestan, Isfahan)
"$PYTHON" - <<PY
src = open("${PROV}", encoding="utf-8").read().split("> ")
targets = {
    "Tehran": "tehran.gmt",
    "Fars": "fars.gmt",
    "Razavi Khorasan": "khorasan.gmt",
    "East Azarbaijan": "azarbaijan.gmt",
    "Khuzestan": "khuzestan.gmt",
    "Esfahan": "esfahan.gmt",
}
handles = {k: open(v, "w", encoding="utf-8") for k, v in targets.items()}
for blk in src[1:]:
    header = blk.splitlines()[0]
    for key, fh in handles.items():
        if f'"{key}"' in header or f"|{key}|" in header:
            fh.write("> " + blk)
for fh in handles.values():
    fh.close()
PY

cat > legend_prov.json <<'EOF'
[
  {"label": "مرز بین‌المللی ایران و کشورهای همسایه", "type": "line", "color": "#334155", "width": 1.4},
  {"label": "مرز ۳۱ استان ایران", "type": "dashed", "color": "#64748b", "width": 0.9},
  {"label": "استان‌های نمونه برجسته‌سازی‌شده", "type": "box", "color": "#fde68a", "stroke": "#b45309"},
  {"label": "پایتخت (تهران)", "type": "square", "color": "#dc2626", "stroke": "#111827"}
]
EOF

"$GMT" begin "${OUT}/fig29_iran_provinces_neighbors_dcw" png E300
  "$GMT" set MAP_FRAME_TYPE fancy MAP_FRAME_WIDTH 0.10c FONT_ANNOT_PRIMARY 7.8p,Helvetica,#1e293b FORMAT_GEO_MAP dddF

  "$GMT" coast -R42.0/65.5/23.5/41.5 -JL53.5/32.5/27/38/15.5c -G#e2e8f0 -S#bae6fd -Dh \
    -EIR+g#fffbeb -I1/0.35p,#38bdf8 -N1/0.75p,#475569 -Bxa4f2 -Bya4f2 -BWSne

  # Highlight sample provinces cleanly
  "$GMT" plot fars.gmt -G#fde68a -W0.6p,#b45309
  "$GMT" plot khorasan.gmt -G#fed7aa -W0.6p,#c2410c
  "$GMT" plot azarbaijan.gmt -G#bbf7d0 -W0.6p,#15803d
  "$GMT" plot esfahan.gmt -G#ddd6fe -W0.6p,#6d28d9
  "$GMT" plot khuzestan.gmt -G#fecdd3 -W0.6p,#be123c
  "$GMT" plot tehran.gmt -G#fca5a5 -W0.7p,#991b1b

  # All 31 provincial borders of Iran + bold outer border of Iran
  "$GMT" plot "${PROV}" -W0.55p,#64748b,3p_1.8p
  "$GMT" coast -Dh -EIR+p1.25p,#1e293b -S#bae6fd -W1/0.45p,#0284c7
  echo "51.389 35.689" | "$GMT" plot -Ss0.24c -G#dc2626 -W0.65p,#111827
  "$GMT" basemap -Lg62.2/24.35+c32+w400k+f+l"km" --FONT_ANNOT_PRIMARY=6.6p,Helvetica,#1e293b --FONT_LABEL=6.6p,Helvetica,#1e293b

  "$FA" place "نقشه مرز ۳۱ استان ایران و کشورهای همسایه در تصویر مخروطی هم‌شکل لمبرت" \
    --anchor TC --outside --justify BC --offset 0c/0.45c --font "Estedad Bold 11.5" --color "#0f172a" --gmt "$GMT"

  # Highlighted province labels
  "$FA" place "تهران" --lon 51.45 --lat 35.25 --font "Vazirmatn Bold 6.5" --color "#7f1d1d" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "اصفهان" --lon 52.65 --lat 33.05 --font "Vazirmatn Bold 6.6" --color "#4c1d95" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "فارس" --lon 53.05 --lat 29.35 --font "Vazirmatn Bold 6.8" --color "#78350f" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "خراسان رضوی" --lon 59.15 --lat 35.45 --font "Vazirmatn Bold 6.4" --color "#7c2d12" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "آذربایجان شرقی" --lon 46.85 --lat 37.85 --font "Vazirmatn Bold 6.0" --color "#14532d" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "خوزستان" --lon 49.05 --lat 31.45 --font "Vazirmatn Bold 6.4" --color "#881337" --halo-color white --halo-width 1.5 --gmt "$GMT"
  "$FA" place "کرمان" --lon 57.3 --lat 29.9 --font "Vazirmatn Medium 6.2" --color "#334155" --halo-color white --halo-width 1.4 --gmt "$GMT"
  "$FA" place "سیستان و بلوچستان" --lon 59.95 --lat 28.15 --font "Vazirmatn Medium 5.8" --color "#334155" --halo-color white --halo-width 1.4 --gmt "$GMT"

  # Neighboring countries & seas
  "$FA" place "ترکیه" --lon 43.2 --lat 39.2 --font "Estedad Bold 6.8" --color "#475569" --halo-color white --halo-width 1.3 --gmt "$GMT"
  "$FA" place "عراق" --lon 44.6 --lat 33.4 --font "Estedad Bold 7.0" --color "#475569" --halo-color white --halo-width 1.3 --gmt "$GMT"
  "$FA" place "ترکمنستان" --lon 58.6 --lat 39.4 --font "Estedad Bold 6.8" --color "#475569" --halo-color white --halo-width 1.3 --gmt "$GMT"
  "$FA" place "افغانستان" --lon 63.3 --lat 33.6 --font "Estedad Bold 6.8" --color "#475569" --halo-color white --halo-width 1.3 --gmt "$GMT"
  "$FA" place "پاکستان" --lon 64.25 --lat 27.6 --font "Estedad Bold 6.8" --color "#475569" --halo-color white --halo-width 1.3 --gmt "$GMT"
  "$FA" place "عربستان" --lon 47.0 --lat 26.2 --font "Estedad Bold 6.8" --color "#475569" --halo-color white --halo-width 1.3 --gmt "$GMT"
  "$FA" place "دریای خزر" --lon 51.2 --lat 39.4 --font "Estedad Bold 7.5" --color "#0369a1" --halo-color "#e0f2fe" --halo-width 1.5 --gmt "$GMT"
  "$FA" place "خلیج فارس" --lon 51.8 --lat 26.7 --angle -26 --font "Estedad Bold 7.2" --color "#0369a1" --halo-color "#e0f2fe" --halo-width 1.5 --gmt "$GMT"
  "$FA" place "دریای عمان" --lon 57.6 --lat 24.45 --font "Estedad Bold 6.8" --color "#0369a1" --halo-color "#e0f2fe" --halo-width 1.5 --gmt "$GMT"

  "$FA" legend --spec legend_prov.json --title "راهنمای نقشه سیاسی و استانی" \
    --font "Vazirmatn Regular 5.6" --title-font "Estedad Bold 6.6" --pad 5.0 --row-gap 2.6 --swatch-w 15 \
    --bg "#ffffff" --border "#64748b" --place --anchor BC --outside --justify TC --offset 0c/0.55c --gmt "$GMT"
"$GMT" end
echo "Generated ${OUT}/fig29_iran_provinces_neighbors_dcw.png"
