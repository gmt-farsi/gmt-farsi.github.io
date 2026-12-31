#!/usr/bin/env python3
"""
Example 21 (AGU24 Workshop Tutorial 2 — Iran Adaptation):
Scientific Python Ecosystem (`pandas` + Spatial Line Geometry) with PyGMT.
Color-codes 726 real Iranian GEM active fault traces by geodesic trace length (km)
and pairs with a `pandas` earthquake magnitude-depth distribution.
"""
from __future__ import annotations

import json
import math
import os
import subprocess
import tempfile
from pathlib import Path

import numpy as np
import pandas as pd
import pygmt

REPO = Path(__file__).resolve().parents[2]
DATA_ROOT = Path(
    os.environ.get("GMT_FARSI_DATA_DIR")
    or os.environ.get("GMT_FARSI_DATA")
    or str(Path.home() / "GMT-Farsi-Data")
)
FA = REPO / "scripts" / "gmt_persian.py"
OUT = REPO / "docs" / "assets" / "figures" / "fig21_agu24_tut02_pandas_geopandas_iran.png"
SYS_PY = "/usr/bin/python3" if Path("/usr/bin/python3").exists() else "python3"


def haversine_km(coords: list[list[float]]) -> float:
    total = 0.0
    r_earth = 6371.0
    for (lon1, lat1), (lon2, lat2) in zip(coords[:-1], coords[1:]):
        p1, p2 = math.radians(lat1), math.radians(lat2)
        dp = math.radians(lat2 - lat1)
        dl = math.radians(lon2 - lon1)
        a = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
        total += 2 * r_earth * math.asin(min(1.0, math.sqrt(a)))
    return total


def render_fa_eps(text: str, eps_path: Path, font: str = "Vazirmatn Bold 10", color: str = "#0f172a", halo: str | None = None) -> float:
    cmd = [SYS_PY, str(FA), "render", text, "-o", str(eps_path), "--font", font, "--color", color]
    if halo:
        cmd += ["--halo-color", halo, "--halo-width", "1.8"]
    res = subprocess.run(cmd, check=True, capture_output=True, text=True)
    for tok in res.stdout.split():
        if tok.startswith("width="):
            return float(tok.split("=")[1].replace("cm", ""))
    return 4.0


def main() -> None:
    gem_path = DATA_ROOT / "gem_faults" / "gem_active_faults.geojson"
    eq_path = DATA_ROOT / "earthquakes" / "usgs_iran_m4_1970_2026.csv"

    gj = json.loads(gem_path.read_text(encoding="utf-8"))
    fault_records = []
    for feat in gj["features"]:
        geom = feat.get("geometry") or {}
        gtype = geom.get("type")
        lines = [geom["coordinates"]] if gtype == "LineString" else (geom.get("coordinates", []) if gtype == "MultiLineString" else [])
        for seg in lines:
            if len(seg) < 2:
                continue
            lons = [pt[0] for pt in seg]
            lats = [pt[1] for pt in seg]
            if max(lons) < 43.5 or min(lons) > 64.0 or max(lats) < 24.5 or min(lats) > 40.5:
                continue
            length_km = haversine_km(seg)
            fault_records.append({"length_km": length_km, "coords": seg})

    df_eq = pd.read_csv(eq_path)
    df_m55 = df_eq[df_eq["mag"] >= 5.5].copy()

    with tempfile.TemporaryDirectory(prefix="pygmt_tut02_") as tmp:
        tmp_dir = Path(tmp)
        gmt_fault_file = tmp_dir / "faults_by_len.gmt"
        with gmt_fault_file.open("w", encoding="utf-8") as f:
            for rec in fault_records:
                f.write(f"> -Z{rec['length_km']:.2f}\n")
                for lon, lat in rec["coords"]:
                    f.write(f"{lon:.4f} {lat:.4f}\n")

        fig = pygmt.Figure()
        pygmt.config(MAP_FRAME_TYPE="plain", FONT_ANNOT_PRIMARY="7.5p,Helvetica,#1e293b", FORMAT_GEO_MAP="dddF")

        # Panel A (Top): GeoDataFrame / Line geometry color-coded by fault length (km) + pandas M>=5.5 epicenters
        fig.basemap(region=[43.5, 64.0, 24.5, 40.5], projection="M14.5c", frame=["WSne", "xa4f2", "ya4f2"])
        fig.coast(land="#f8fafc", water="#dbeafe", shorelines="1/0.4p,#0284c7", borders="1/0.5p,#94a3b8,--", resolution="h")
        pygmt.makecpt(cmap="plasma", series=[0, 260, 20], continuous=True, reverse=True)
        fig.plot(data=str(gmt_fault_file), cmap=True, pen="1.35p+z")
        fig.plot(
            x=df_m55["longitude"],
            y=df_m55["latitude"],
            size=0.042 * (df_m55["mag"] ** 1.45),
            style="cc",
            fill="#14b8a6@40",
            pen="0.45p,#0f766e",
        )
        fig.colorbar(position="JMR+w4.8c/0.28c+o0.50c/0c+e", frame=["xa50f25"])

        for idx, (txt, kw) in enumerate([
            ("طبقه‌بندی طول گسل‌های فعال ایران و زمین‌لرزه‌های بزرگ", {"pos": "JTC+jBC+o0c/0.42c", "font": "Estedad Bold 11.2", "color": "#0f172a"}),
            ("طول گسل\n(کیلومتر)", {"pos": "x15.28c/9.75c+jBC", "font": "Vazirmatn Bold 6.2", "color": "#0f172a"}),
            ("گسل درونه", {"lon": 58.2, "lat": 35.65, "font": "Vazirmatn Bold 6.5", "color": "#1e293b", "halo": "white"}),
            ("گسل جوان اصلی زاگرس", {"lon": 48.2, "lat": 33.9, "font": "Vazirmatn Bold 6.5", "color": "#1e293b", "halo": "white"}),
            ("گسل شمال تبریز", {"lon": 46.4, "lat": 38.45, "font": "Vazirmatn Bold 6.5", "color": "#1e293b", "halo": "white"}),
            ("گسل نایبند", {"lon": 57.5, "lat": 31.8, "font": "Vazirmatn Bold 6.5", "color": "#1e293b", "halo": "white"}),
        ]):
            ep = tmp_dir / f"lbl_{idx}.eps"
            w = render_fa_eps(txt, ep, font=kw["font"], color=kw["color"], halo=kw.get("halo"))
            if "lon" in kw:
                fig.image(imagefile=str(ep), position=f"g{kw['lon']}/{kw['lat']}+jMC+w{w:.4f}c")
            else:
                fig.image(imagefile=str(ep), position=f"{kw['pos']}+w{w:.4f}c")

        # Panel B (Bottom, shifted down): Pandas Histogram of Iranian Fault Segment Lengths
        fig.shift_origin(yshift="-5.4c")
        lengths = np.array([r["length_km"] for r in fault_records])
        fig.histogram(
            data=lengths,
            region=[0, 280, 0, 240],
            projection="X14.5c/3.8c",
            frame=["WSne", "xa40f20", "ya60f20"],
            series=20,
            fill="#7c3aed@35",
            pen="0.6p,#4c1d95",
            histtype=0,
        )
        for idx, (txt, pos, fnt) in enumerate([
            ("توزیع آماری طول قطعات گسل‌های فعال ایران (تعداد در هر بازه ۲۰ کیلومتری)", "jTR+jTR+o0.25c/0.22c", "Vazirmatn Bold 7.3"),
            ("طول قطعه گسل (کیلومتر)", "JBC+jTC+o0c/0.58c", "Vazirmatn Regular 8.0"),
            ("فراوانی قطعات", "JTL+jBL+o0c/0.12c", "Vazirmatn Medium 7.2"),
        ]):
            ep = tmp_dir / f"hlbl_{idx}.eps"
            w = render_fa_eps(txt, ep, font=fnt, color="#0f172a")
            fig.image(imagefile=str(ep), position=f"{pos}+w{w:.4f}c")

        OUT.parent.mkdir(parents=True, exist_ok=True)
        fig.savefig(str(OUT), dpi=300)
        print(f"Generated {OUT}")


if __name__ == "__main__":
    main()
