#!/usr/bin/env bash
# Example 31 (GMT-China ex030 3-D Finite-Fault Model — Iran Clean-Room Adaptation):
# 3-D Finite-Fault Slip Plane & Relocated Sequence Hypocenters for the 2017 Mw 7.3 Sarpol-e Zahab Earthquake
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

# Generate 3-D dipping fault sub-patches based on published Sarpol-e Zahab geometry
# (strike ~351 deg NNW-SSE, dip ~16 deg ENE, hypocenter depth ~19 km, peak slip ~5.6 m)
# plus real USGS 2017 sequence hypocenters in 3-D (lon, lat, -depth_km).
"$PYTHON" - <<'PY'
import csv, math, os

data_dir = os.path.expanduser(os.environ.get("GMT_FARSI_DATA_DIR", "~/GMT-Farsi-Data"))
seq_csv = os.path.join(data_dir, "earthquakes", "usgs_sarpol_2017_sequence.csv")

with open(seq_csv, encoding="utf-8") as f, open("aftershocks_3d.xyzs", "w") as out:
    for r in csv.DictReader(f):
        lon, lat, dep, mag = float(r["longitude"]), float(r["latitude"]), float(r["depth"]), float(r["mag"])
        if 45.2 <= lon <= 46.6 and 34.0 <= lat <= 35.3 and dep <= 28.0:
            out.write(f"{lon:.4f} {lat:.4f} {-dep:.2f} {0.035 * (mag ** 1.4):.3f}\n")

# Construct 10 along-strike x 6 down-dip 3-D quadrilaterals on the gently ENE-dipping basement thrust
lon0, lat0, top_dep = 45.72, 34.35, 9.0
strike_rad = math.radians(351.0)
dip_rad = math.radians(16.0)
nx, ny = 10, 6
dx_km, dy_km = 5.5, 5.0  # 55 km along-strike x 30 km down-dip

ux_e, ux_n = math.sin(strike_rad), math.cos(strike_rad)
# Down-dip horizontal projection points ENE (strike + 90 deg = 81 deg)
ud_e = math.sin(strike_rad + math.pi / 2.0) * math.cos(dip_rad)
ud_n = math.cos(strike_rad + math.pi / 2.0) * math.cos(dip_rad)
ud_z = -math.sin(dip_rad)

def to_llz(ix, iy):
    east_km = ix * dx_km + iy * dy_km * ud_e / math.cos(dip_rad) * math.cos(dip_rad)
    e_km = ix * dx_km * ux_e + iy * dy_km * ud_e
    n_km = ix * dx_km * ux_n + iy * dy_km * ud_n
    z_km = -top_dep + iy * dy_km * ud_z
    lon = lon0 + e_km / (111.32 * math.cos(math.radians(34.75)))
    lat = lat0 + n_km / 110.57
    return lon, lat, z_km

with open("fault_3d_patches.gmt", "w") as f:
    for i in range(nx):
        for j in range(ny):
            # Elliptical Gaussian slip patch centered near centroid (5.6 m peak coseismic slip)
            cx = (i + 0.5 - 5.2) / 2.6
            cy = (j + 0.5 - 3.0) / 1.8
            slip = 5.6 * math.exp(-0.5 * (cx * cx + cy * cy))
            f.write(f"> -Z{slip:.3f}\n")
            for di, dj in [(0, 0), (1, 0), (1, 1), (0, 1), (0, 0)]:
                lo, la, zk = to_llz(i + di, j + dj)
                f.write(f"{lo:.4f} {la:.4f} {zk:.3f}\n")
PY

"$GMT" begin "${OUT}/fig31_sarpol_3d_finite_fault_slip" png E300
  "$GMT" set MAP_FRAME_PEN 0.65p,#334155 FONT_ANNOT_PRIMARY 7.2p,Helvetica,#1e293b FORMAT_GEO_MAP ddd.xF

  "$GMT" basemap -R45.2/46.6/34.0/35.3/-26/3 -JM13.5c -JZ5.2c -p212/28 \
    -Bxa0.4f0.2 -Bya0.4f0.2 -Bza5f2.5 -BwSEnZ

  # Plot surface coastline/border reference plane at z = 0 km
  "$GMT" coast -R45.2/46.6/34.0/35.3 -JM13.5c -p212/28/0 -Dh -N1/0.8p,#475569,--

  # Plot 3-D finite-fault coseismic slip patches
  "$GMT" makecpt -Chot -T0/6/0.4 -Z -I
  "$GMT" plot3d fault_3d_patches.gmt -R45.2/46.6/34.0/35.3/-26/3 -JM13.5c -JZ5.2c -p212/28 -C -L -W0.45p,#334155

  # Plot real 2017 USGS sequence hypocenters in 3-D
  "$GMT" plot3d aftershocks_3d.xyzs -Sc -G#0284c7@35 -W0.35p,#0c4a6e -p212/28
  # Mainshock Mw 7.3 hypocenter star
  echo "45.959 34.911 -19.0" | "$GMT" plot3d -Sa0.45c -G#facc15 -W0.7p,#7f1d1d -p212/28

  "$GMT" colorbar -Dx3.1c/-1.05c+w9.5c/0.28c+h+e -Bxa1f0.5

  "$FA" place "مدل سه‌بعدی صفحه گسلش و لغزش هم‌لرزه‌ای زمین‌لرزه ۱۳۹۶ سرپل ذهاب" \
    --paper-xy 8.0c/12.8c --justify BC --font "Estedad Bold 10.8" --color "#0f172a" --gmt "$GMT"
  "$FA" place "صفحه راندگی کم‌شیب پی‌سنگی زاگرس (شیب ۱۶ درجه به شرق–شمال‌شرق) و پس‌لرزه‌های ثبت‌شده" \
    --paper-xy 8.0c/12.1c --justify BC --font "Vazirmatn Medium 7.6" --color "#475569" --gmt "$GMT"
  "$FA" place "مقدار لغزش هم‌لرزه‌ای روی صفحه گسل (متر)" \
    --paper-xy 7.85c/-2.10c --justify BC --font "Vazirmatn Regular 8.2" --color "#0f172a" --gmt "$GMT"
"$GMT" end
echo "Generated ${OUT}/fig31_sarpol_3d_finite_fault_slip.png"
