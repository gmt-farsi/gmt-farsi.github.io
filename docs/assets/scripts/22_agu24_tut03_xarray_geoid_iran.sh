#!/usr/bin/env bash
# Example 22 (AGU24 Workshop Tutorial 3 + GMT-China ex003 — Iran Adaptation):
# Xarray Gridded Data Processing & Topographic Hillshade Modulation of EGM2008 Geoid (@earth_geoid_02m)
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

"$GMT" grdcut @earth_geoid_02m -R43.5/64.5/23.0/40.5 -Ggeoid_iran.nc
"$GMT" grdcut @earth_relief_02m -R43.5/64.5/23.0/40.5 -Grelief_iran.nc
"$GMT" grdgradient relief_iran.nc -A315 -Nt0.65 -Ghillshade_iran.nc

# Xarray processing: extract NW-SE Geoid transect (45E,39N -> 62E,24N)
"$PYTHON" - <<'PY'
import numpy as np, xarray as xr
ds = xr.open_dataset("geoid_iran.nc")
vname = [v for v in ds.data_vars][0]
da = ds[vname]
lons = np.linspace(45.0, 62.0, 220)
lats = np.linspace(39.0, 24.0, 220)
vals = da.interp(lon=xr.DataArray(lons, dims="p"), lat=xr.DataArray(lats, dims="p")).to_numpy()
dist_km = np.linspace(0.0, 2285.0, len(lons))
with open("transect_map.xy", "w") as f:
    for lo, la in zip(lons, lats): f.write(f"{lo:.3f} {la:.3f}\n")
with open("transect_prof.xy", "w") as f:
    for d, z in zip(dist_km, vals): f.write(f"{d:.1f} {z:.2f}\n")
PY

"$GMT" begin "${OUT}/fig22_agu24_tut03_xarray_geoid_iran" png E300
  "$GMT" set MAP_FRAME_TYPE plain FONT_ANNOT_PRIMARY 7.8p,Helvetica,#1e293b FORMAT_GEO_MAP dddF

  "$GMT" subplot begin 2x1 -Fs15c/8.4c,3.8c -M0.5c/1.1c
    "$GMT" subplot set 0
    "$GMT" makecpt -Cvik -T-50/30/2 -Z
    # Modulate non-topographic EGM2008 geoid grid with SRTM15+ topographic hillshade!
    "$GMT" grdimage geoid_iran.nc -Ihillshade_iran.nc -R43.5/64.5/23.0/40.5 -JM15c -Bxa4f2 -Bya4f2 -BWSne
    "$GMT" grdcontour geoid_iran.nc -C10 -A20+f6.5p,Helvetica-Bold,#1e293b -W0.45p,#334155
    "$GMT" coast -Dh -W1/0.5p,#0f172a -N1/0.55p,#334155,--
    "$GMT" plot transect_map.xy -W1.6p,#facc15
    "$GMT" plot transect_map.xy -W0.9p,#7f1d1d,--
    "$GMT" colorbar -DJMR+w4.8c/0.28c+o0.50c/-0.35c+e -Bxa20f10

    "$FA" place "گودال و برآمدگی ژئوئید ایران تلفیق‌شده با سایه‌روشن توپوگرافی" \
      --anchor TC --outside --justify BC --offset 0c/0.38c --font "Estedad Bold 11.4" --color "#0f172a" --gmt "$GMT"
    "$FA" place "$(printf 'ژئوئید\n(متر)')" --align center --paper-xy 15.78c/10.05c --justify BC \
      --font "Vazirmatn Bold 6.4" --color "#0f172a" --gmt "$GMT"
    "$FA" place "فرونشست ژئوئید مکران و دریای عمان (−۴۸ متر)" --lon 59.3 --lat 24.1 \
      --font "Vazirmatn Bold 6.8" --color "#f8fafc" --halo-color "#0f172a" --halo-width 1.5 --gmt "$GMT"
    "$FA" place "برآمدگی ژئوئید قفقاز و شمال‌غرب (+۲۲ متر)" --lon 47.6 --lat 39.2 \
      --font "Vazirmatn Bold 6.8" --color "#7f1d1d" --halo-color white --halo-width 1.6 --gmt "$GMT"

    "$GMT" subplot set 1
    "$GMT" basemap -R0/2300/-52/26 -JX15c/3.8c -Bxa400f100 -Bya20f10 -BWSne
    printf "0 0\n2300 0\n" | "$GMT" plot -W0.5p,#64748b,--
    "$GMT" plot transect_prof.xy -W1.8p,#0f766e
    "$FA" place "نیمرخ تغییر ارتفاع ژئوئید از آذربایجان (شمال‌غرب) تا دریای عمان (جنوب‌شرق)" \
      --anchor TR --justify TR --offset 0.22c/0.18c --font "Vazirmatn Bold 7.3" --color "#0f172a" --bg "#ffffff" --border "#94a3b8" --gmt "$GMT"
    "$FA" place "ژئوئید (متر)" --anchor TL --outside --justify BL --offset 0c/0.12c \
      --font "Vazirmatn Medium 7.3" --color "#334155" --gmt "$GMT"
    "$FA" place "فاصله در راستای نیمرخ شمال‌غرب به جنوب‌شرق (کیلومتر)" --anchor BC --outside --justify TC --offset 0c/0.58c \
      --font "Vazirmatn Regular 8.2" --color "#0f172a" --gmt "$GMT"
  "$GMT" subplot end
"$GMT" end
echo "Generated ${OUT}/fig22_agu24_tut03_xarray_geoid_iran.png"
