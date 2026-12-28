# آموزش PyGMT با برچسب‌گذاری فارسی (آذربایجان و شمال‌غرب ایران)

**PyGMT** رابط رسمی پایتون برای کتابخانه `libgmt` است که امکان ترکیب مستقیم تحلیل‌های `NumPy`، `Pandas`، `Xarray` و `GeoPandas` را با کیفیت چاپ GMT فراهم می‌کند. در این مثال، نقشه توپوگرافی، گسل‌های فعال GEM و زمین‌لرزه‌های `M ≥ 4.5` شمال‌غرب ایران با **PyGMT v0.16.0 + GMT 6.8.0** و برچسب‌های فارسی تولید شده است.

<figure class="gmt-figure">
  <img src="../assets/figures/fig13_pygmt_nw_iran.png" alt="نقشه شمال‌غرب ایران تولیدشده با PyGMT و GMT 6.8">
  <figcaption><strong>شکل ۱۳:</strong> نقشه آذربایجان و شمال‌غرب ایران (گسل شمال تبریز، دریاچه ارومیه، خوی، اردبیل و زمین‌لرزه‌های USGS با بزرگای ۴٫۵ به بالا) تولیدشده تماماً در پایتون با PyGMT v0.16.0 و libgmt 6.8.0.</figcaption>
</figure>

## کد کامل پایتون (`examples/cartography/13_pygmt_nw_iran.py`)

```python
import subprocess, tempfile
from pathlib import Path
import pandas as pd
import pygmt

FA = Path("scripts/gmt_persian.py")
PROC = Path("/raid2-gpu2/maref/GMT-Farsi-Data/processed")

def make_eps(text, out_eps, font="Vazirmatn Bold 11", color="#0f172a", halo=None):
    cmd = ["/usr/bin/python3", str(FA), "render", text, "-o", str(out_eps), "--font", font, "--color", color]
    if halo:
        cmd += ["--halo-color", halo, "--halo-width", "2.4"]
    res = subprocess.run(cmd, check=True, capture_output=True, text=True)
    for tok in res.stdout.split():
        if tok.startswith("width="):
            return float(tok.split("=")[1].replace("cm", ""))
    return 4.0

region = [43.5, 49.5, 36.0, 40.0]
fig = pygmt.Figure()
pygmt.config(MAP_FRAME_TYPE="fancy", FONT_ANNOT_PRIMARY="8.5p,Helvetica,black", FORMAT_GEO_MAP="dddF")

fig.grdimage("@earth_relief_01m", region=region, projection="M15c", cmap="oleron", shading=True,
             frame=["WSne", "xa1f0.5", "ya1f0.5"])
fig.coast(resolution="h", water="204/232/248@35", shorelines="1/0.6p,#0369a1", borders="1/0.9p,#334155,--")
fig.plot(data=str(PROC / "faults/iran_gem_dextral.gmt"), pen="1.4p,#1d4ed8")
fig.plot(data=str(PROC / "faults/iran_gem_reverse_thrust_unoriented.gmt"), pen="1.3p,#b91c1c")

eq_df = pd.read_csv(PROC / "earthquakes/usgs_iran_m4_depth_mag.txt",
                    sep=r"\s+", comment="#", names=["lon","lat","depth","mag","magType","time","id"])
sub = eq_df[eq_df["lon"].between(43.5, 49.5) & eq_df["lat"].between(36.0, 40.0) & (eq_df["mag"] >= 4.5)]
fig.plot(x=sub["lon"], y=sub["lat"], style="c", size=0.08 * (1.45 ** (sub["mag"] - 4.5)),
         fill="#facc15", pen="0.4p,#0f172a")

with tempfile.TemporaryDirectory() as tmp:
    tdir = Path(tmp)
    w_t = make_eps("آذربایجان و شمال‌غرب ایران — تولید شده با PyGMT v0.16 + GMT 6.8", tdir / "title.eps", "Vazirmatn Bold 11.5")
    fig.image(imagefile=str(tdir / "title.eps"), position=f"JTC+jBC+w{w_t:.3f}c+o0c/0.35c")
    for lbl, lon, lat in [("تبریز", 46.29, 38.28), ("دریاچه ارومیه", 45.42, 37.68), ("گسل شمال تبریز", 46.85, 38.05)]:
        w = make_eps(lbl, tdir / f"{lon}.eps", "Vazirmatn Bold 8.5", "#0f172a", halo="white")
        fig.image(imagefile=str(tdir / f"{lon}.eps"), position=f"g{lon}/{lat}+jMC+w{w:.3f}c")

fig.colorbar(position="JBC+w11c/0.32c+o0c/0.75c+h+e", frame=["xa1000f500", "x+lElevation (m)"])
fig.savefig("fig13_pygmt_nw_iran.png", dpi=300)
```

<!-- GMT-FARSI-DOWNLOAD-BLOCK -->

---

## دانلود مستقیم اسکریپت و فایل خروجی

<div class="download-bar">
  <a class="dl-btn dl-btn-primary" href="../assets/scripts/13_pygmt_nw_iran.py" download="13_pygmt_nw_iran.py">⬇️ دانلود اسکریپت کامل (13_pygmt_nw_iran.py)</a>
  <a class="dl-btn" href="../assets/figures/fig13_pygmt_nw_iran.png" download="fig13_pygmt_nw_iran.png">🖼️ دانلود تصویر با کیفیت بالا (PNG)</a>
  <a class="dl-btn" href="../assets/scripts/gmt_persian.py" download="gmt_persian.py">✍️ دانلود ابزار فارسی (gmt_persian.py)</a>
</div>

??? example "مشاهده و کپی کد کامل اسکریپت قابل اجرا (`13_pygmt_nw_iran.py`)"
    ```python
    #!/usr/bin/env python3
    """
    Example 13: PyGMT + GMT 6.8.0 Persian-Labeled Regional Relief & Seismicity Map of NW Iran.
    Run with:
      GMT_LIBRARY_PATH=/raid-manaslu/maref/Software/gmt/lib \
      /raid-manaslu/maref/Software/anaconda3/envs/sp/bin/python \
      examples/cartography/13_pygmt_nw_iran.py
    """
    
    from __future__ import annotations
    
    import os
    import subprocess
    import tempfile
    from pathlib import Path
    
    import pandas as pd
    import pygmt
    
    REPO = Path("/raid2-gpu2/maref/Thesis_final_project/GMT-Farsi")
    PROC = Path(os.environ.get("GMT_FARSI_DATA", "/raid2-gpu2/maref/GMT-Farsi-Data")) / "processed"
    FA = REPO / "scripts" / "gmt_persian.py"
    OUT = REPO / "docs" / "assets" / "figures" / "fig13_pygmt_nw_iran.png"
    
    
    def make_eps(text: str, out_eps: Path, font: str = "Vazirmatn Bold 11", color: str = "#0f172a", halo: str | None = None) -> float:
        cmd = ["/usr/bin/python3", str(FA), "render", text, "-o", str(out_eps), "--font", font, "--color", color]
        if halo:
            cmd += ["--halo-color", halo, "--halo-width", "2.4"]
        res = subprocess.run(cmd, check=True, capture_output=True, text=True)
        for tok in res.stdout.split():
            if tok.startswith("width="):
                return float(tok.split("=")[1].replace("cm", ""))
        return 4.0
    
    
    def main() -> int:
        region = [43.5, 49.5, 36.0, 40.0]
        fig = pygmt.Figure()
        pygmt.config(MAP_FRAME_TYPE="fancy", FONT_ANNOT_PRIMARY="8.5p,Helvetica,black", FORMAT_GEO_MAP="dddF")
    
        fig.grdimage("@earth_relief_01m", region=region, projection="M15c", cmap="oleron", shading=True, frame=["WSne", "xa1f0.5", "ya1f0.5"])
        fig.coast(resolution="h", water="204/232/248@35", shorelines="1/0.6p,#0369a1", borders="1/0.9p,#334155,--")
        fig.plot(data=str(PROC / "faults" / "iran_gem_dextral.gmt"), pen="1.4p,#1d4ed8")
        fig.plot(data=str(PROC / "faults" / "iran_gem_reverse_thrust_unoriented.gmt"), pen="1.3p,#b91c1c")
    
        # Overlay USGS M >= 4.5 earthquakes inside NW Iran
        eq_df = pd.read_csv(
            PROC / "earthquakes" / "usgs_iran_m4_depth_mag.txt",
            sep=r"\s+", comment="#", names=["lon", "lat", "depth", "mag", "magType", "time", "id"],
        )
        sub = eq_df[(eq_df["lon"].between(43.5, 49.5)) & (eq_df["lat"].between(36.0, 40.0)) & (eq_df["mag"] >= 4.5)]
        fig.plot(x=sub["lon"], y=sub["lat"], style="c", size=0.08 * (1.45 ** (sub["mag"] - 4.5)), fill="#facc15", pen="0.4p,#0f172a")
    
        with tempfile.TemporaryDirectory() as tmp:
            tdir = Path(tmp)
            w_t = make_eps("آذربایجان و شمال‌غرب ایران — تولید شده با PyGMT v0.16 + GMT 6.8", tdir / "title.eps", "Vazirmatn Bold 11.5")
            fig.image(imagefile=str(tdir / "title.eps"), position=f"JTC+jBC+w{w_t:.3f}c+o0c/0.35c")
    
            for lbl, lon, lat in [("تبریز", 46.29, 38.28), ("دریاچه ارومیه", 45.42, 37.68), ("خوی", 44.95, 38.72), ("اردبیل", 48.29, 38.45), ("گسل شمال تبریز", 46.85, 38.05)]:
                w = make_eps(lbl, tdir / f"{lon}.eps", "Vazirmatn Bold 8.5", "#0f172a", halo="white")
                fig.image(imagefile=str(tdir / f"{lon}.eps"), position=f"g{lon}/{lat}+jMC+w{w:.3f}c")
    
        fig.colorbar(position="JBC+w11c/0.32c+o0c/0.75c+h+e", frame=["xa1000f500", "x+lElevation (m)"])
        OUT.parent.mkdir(parents=True, exist_ok=True)
        fig.savefig(str(OUT), dpi=300)
        print(f"Generated {OUT} (NW Iran M>=4.5 events plotted: {len(sub)})")
        return 0
    
    
    if __name__ == "__main__":
        raise SystemExit(main())
    ```
