# GMT-Farsi — جی‌ام‌تی فارسی

**Persian Scientific Cartography, Digital Geoscience Atlas of Iran and Western Asia (اطلس دیجیتال علوم زمین ایران), and Historical GIS Atlas (اطلس تاریخی ایران)**

> **Independent Community Project:** GMT-Farsi is an independent open-source scientific and educational initiative and is **not** affiliated with or endorsed by the official Generic Mapping Tools (GMT) core team.

---

## Highlights (Initial Verified Release)

- **GMT `6.8.0` + PyGMT `v0.16.0`** verified Modern Mode scientific workflows.
- **Zero-fabrication scientific standards**: Every figure is independently generated from downloaded open numerical datasets (GEM Active Faults, USGS ComCat, Global CMT/USGS Moment Tensors, UNR MIDAS Eurasia-fixed GNSS, SRTM15+, Sandwell/Smith Free-Air Gravity, Cliopatria Historical GIS), executed end-to-end, and visually inspected.
- **Publication-grade Persian/RTL vector typography**: Powered by `scripts/gmt_persian.py` (Pango + HarfBuzz + Cairo vector Bézier EPS outlines) with local open-source **Vazirmatn** and **Estedad** fonts.
- **34 visually inspected real figures (31 executable scripts) + 2 scientific/historical animation GIFs**, covering:
  - Complete step-by-step Iranian adaptation of the **AGU 2024 GMT/PyGMT Workshop** (`subplots`, `pandas` fault-length analysis in PyGMT, `xarray` EGM2008 geoid + hillshade modulation, Zagros `meca` + `project` seismic cross-section, 3D Mars Olympus Mons `@mars_relief` vs. Mount Damavand, and solar day/night satellite composite + 36-frame spinning orthographic Iran globe),
  - Clean-room Iranian adaptations inspired by the **GMT-China Gallery** (WDMAM v2.2 crustal magnetic anomaly, 56-year dual-axis earthquake M–T diagram, length-weighted GEM fault-azimuth `rose` diagrams, Iran's 31 Natural Earth 10m provinces + DCW neighbors, Persian Gulf & Makran `grdmath -fg LDIST` coastal buffers, and 3D `plot3d` finite-fault slip plane for the 2017 Sarpol-e Zahab earthquake),
  - Iranian topography, GEM active faults (726 normalized segments), FGDC/USGS geological fault symbology with vertex-order hanging-wall tests, and 3D Zagros terrain + draped faults (`grdview` + `grdtrack` + `plot3d`),
  - Instrumental seismicity (9,270 USGS M≥4 events, $b = 1.13$), 121 moment-tensor focal mechanisms ($M_w \ge 5.5$), and the multi-panel 2017 $M_w$ 7.3 Sarpol-e Zahab case study with cross-section,
  - Continuous Eurasia-fixed GNSS velocities (142 UNR MIDAS stations with 95% error ellipses), independently computed spherical-metric horizontal strain-rate tensor (masked where station density is insufficient), and independent WLS Arabia–Eurasia Euler pole estimation,
  - Free-air gravity & dual-axis Makran subduction profile (`60°E`), Central Alborz 15-arcsec geomorphological slope map, and PyGMT NW Iran map,
  - Four sourced Cliopatria v1.1 (`Apache-2.0`) historical GIS maps (Achaemenid 500 BCE, Parthian 91 BCE, Sasanian 546 CE, Great Seljuk 1094 CE) with explicit dashed approximate frontier zones and an interactive timeline slider.
- **MkDocs Material RTL Persian Website** with MathJax, client-side interactive GMT command & GNSS scale calculators, searchable dataset catalog, and GitHub Actions deployment workflow.

## Quick Start

```bash
make setup           # Verify GMT 6.8, Python, and MkDocs Material
make download-data   # Fetch open datasets into external GMT-Farsi-Data cache with SHA-256 checksums
make validate-data   # Normalize faults, earthquakes, GNSS, and compute strain-rate tensor
make test            # Run pytest scientific & metadata integrity tests
make docs            # Build MkDocs Material RTL site (--strict)
```

## Licensing Separation

- **Original code & scripts**: MIT License ([LICENSE](LICENSE))
- **Persian documentation (`docs/`)**: CC-BY-4.0
- **Fonts (`Vazirmatn`, `Estedad`)**: SIL Open Font License 1.1 (OFL-1.1)
- **External datasets**: Subject to each source's original license (`CC-BY-SA-4.0` for GEM, `Apache-2.0` for Cliopatria, `Public Domain` for USGS, citation-required open access for UNR MIDAS / Global CMT). Large external datasets are stored outside Git and retrieved via `data_acquisition/fetch_core_datasets.py`.

## Founder & Lead Developer

**Mohammad Mohseni Aref (محمد محسنی عارف)**  
Institute of Geosciences, University of Potsdam, Germany  
- Website: https://mohseniaref.github.io  
- GitHub: [@mohseniaref](https://github.com/mohseniaref) | [@gmt-farsi](https://github.com/gmt-farsi)  
- ORCID: [0000-0003-3735-178X](https://orcid.org/0000-0003-3735-178X)  

## GitHub Repository & Live Website

- Organization: `https://github.com/gmt-farsi`
- Repository: `https://github.com/gmt-farsi/gmt-farsi.github.io`
- Website: `https://gmt-farsi.github.io/`
