#!/usr/bin/env bash
# Example 25 (AGU24 Workshop Tutorial 6 + GMT-China earth_day/earth_night):
# (1) Day-Night Solar Terminator Satellite Composite Centered on Iran (@earth_day_05m + @earth_night_05m)
# (2) 36-Frame Spinning Orthographic Earth GIF Highlighting Iran
set -euo pipefail

GMT="${GMT_BIN:-gmt}"
PYTHON="${PYTHON_BIN:-python3}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/../.." && pwd)}"
FA="${GMT_PERSIAN_TOOL:-${REPO}/scripts/gmt_persian.py}"
OUT_FIG="${REPO}/docs/assets/figures"
OUT_ANIM="${REPO}/docs/assets/animations"
mkdir -p "$OUT_FIG" "$OUT_ANIM"
export GS_FONTPATH="${HOME}/.local/share/fonts/persian"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cd "$TMP"

# 1) Static Figure 25: Day-Night Solar Terminator Satellite Image Centered on Iran (Sunset over Central Iran)
"$GMT" pssolar -Td+d2026-06-21T15:35:00 -M > terminator.xy
"$GMT" grdcut @earth_day_05m -R20/90/10/52 -Gday_sub.tif
"$GMT" grdcut @earth_night_05m -R20/90/10/52 -Gnight_sub.tif

"$GMT" begin "${OUT_FIG}/fig25_agu24_tut06_daynight_iran" png E300
  "$GMT" set MAP_FRAME_TYPE fancy MAP_FRAME_WIDTH 0.10c FONT_ANNOT_PRIMARY 7.8p,Helvetica,#1e293b FORMAT_GEO_MAP dddF

  "$GMT" grdimage day_sub.tif -R22/88/12/50 -JM15.5c -Bxa15f5 -Bya10f5 -BWSne
  # Clip to the night side of the solar terminator polygon and overlay NASA Black Marble city lights!
  "$GMT" clip terminator.xy -R22/88/12/50 -JM15.5c
    "$GMT" grdimage night_sub.tif
  "$GMT" clip -C

  "$GMT" plot terminator.xy -W1.3p,#facc15,--
  "$GMT" coast -Dl -N1/0.45p,#94a3b8@35 -EIR+p1.2p,#ef4444

  "$FA" place "تصویر ماهواره‌ای شب و روز زمین و مرز گرگ‌ومیش خورشیدی روی ایران" \
    --anchor TC --outside --justify BC --offset 0c/0.42c --font "Estedad Bold 11" --color "#0f172a" --gmt "$GMT"
  "$FA" place "نور شهرهای ایران در شب" --lon 58.6 --lat 33.8 --font "Vazirmatn Bold 7.0" --color "#fef08a" --halo-color "#0f172a" --halo-width 1.6 --gmt "$GMT"
  "$FA" place "روشنایی روز" --lon 35.0 --lat 33.0 --font "Vazirmatn Bold 7.5" --color "#0f172a" --halo-color white --halo-width 1.6 --gmt "$GMT"
  "$FA" place "خط گرگ‌ومیش غروب (۲۱ ژوئن، ۱۵:۳۵ جهانی)" --lon 49.0 --lat 20.5 \
    --font "Vazirmatn Medium 6.8" --color "#fef08a" --bg "#0f172a" --border "#facc15" --gmt "$GMT"
"$GMT" end
echo "Generated ${OUT_FIG}/fig25_agu24_tut06_daynight_iran.png"

# 2) Animation 02: 36-Frame Spinning Orthographic Globe Highlighting Iran
if [[ "${SKIP_ANIM:-0}" != "1" ]]; then
mkdir -p frames
"$GMT" makecpt -Coleron -T-6000/6000/500 -Z > globe.cpt
TITLE_INFO=$("$FA" render "پویانمایی چرخش کره زمین با برجسته‌سازی ایران" -o globe_title.eps --font "Vazirmatn Bold 8.5" --color "#0f172a")
TITLE_W=$(echo "$TITLE_INFO" | sed -n 's/.*width=\([0-9.]*\)cm.*/\1/p')
i=0
for lon in $(seq 0 10 350); do
  fnum=$(printf "%03d" "$i")
  (
    export GMT_SESSION_NAME="globe_${fnum}_$$"
    "$GMT" begin "frames/frame_${fnum}" png E120
      "$GMT" grdimage @earth_relief_10m -JG${lon}/28/8.8c -Rg -Cglobe.cpt -I+d -Bg30
      "$GMT" coast -Dc -EIR+g#dc2626@35+p1.1p,#fef08a -W1/0.3p,#0c4a6e
      "$GMT" image globe_title.eps -DJTC+w${TITLE_W}c+jBC+o0c/0.25c
    "$GMT" end
  ) &
  i=$((i + 1))
  if (( i % 6 == 0 )); then
    wait
  fi
done
wait

"$PYTHON" - <<PY
import glob
from PIL import Image

paths = sorted(glob.glob("frames/frame_*.png"))
imgs = [Image.open(p).convert("P", palette=Image.ADAPTIVE, colors=192) for p in paths]
out_gif = "${OUT_ANIM}/anim02_spinning_iran_globe.gif"
imgs[0].save(out_gif, save_all=True, append_images=imgs[1:], duration=110, loop=0, optimize=True)
print("Generated", out_gif, "frames=", len(imgs))
PY
fi
