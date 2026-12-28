# Scientific, Historical, Typography & License QA Summary

## 1. Scientific Validation QA (`SCIENTIFIC_VALIDATION_REPORT`)
- **GEM Active Faults (`fig02`, `fig04`)**: 726 segments extracted strictly from `gem_active_faults.geojson` (`CC-BY-SA-4.0`). Unknown `slip_type` (115 segments) plotted explicitly as unclassified gray dashed lines; missing `dip_dir` in the Middle East GEM sub-catalog kept empty (never fabricated). Hanging-wall orientation logic (`orient_line_for_left_hanging_wall`) unit-tested in `tests/test_gmt_farsi_integrity.py` and visually demonstrated in `fig03`.
- **USGS Seismicity & Moment Tensors (`fig05`, `fig08`, `fig09`)**: 9,270 M≥4 events deduplicated on `id`; `magType` preserved; fixed-depth teleseismic caveat explicitly noted on colorbar; Gutenberg–Richter MLE $b = 1.13$ ($M_c = 4.5, N = 4,363$). 121 real $M_w \ge 5.5$ focal mechanisms plotted via `gmt meca -Sa`. Sarpol-e Zahab 2017 cross-section (`fig09`) verified with `gmt project -Fpz -Q` showing the ~19 km mainshock and aftershocks.
- **UNR MIDAS GNSS, Strain-Rate & Euler Pole (`fig06`, `fig07`)**: 142 Eurasia-fixed continuous stations ($\ge 2.5$ yr span, median $\sigma_E = 0.289$, $\sigma_N = 0.316$ mm/yr); unreported `corr_EN` transparently documented as diagonal. Horizontal strain-rate tensor computed on proper spherical tangent-plane metric coordinates (never raw degrees), with sparse eastern Iran honestly masked ($W < 2.2$). Independent WLS Arabia–Eurasia Euler pole (`26.97°N, 9.33°E`, $\omega = 0.3445^\circ$/Myr) clearly labeled as an independent 3-station educational estimate.
- **Gravity & Geomorphology (`fig10`, `fig12`)**: Dual-axis Makran 60°E profile resolves the trench low (-65 mGal / -3,400 m) and accretionary high (+120 mGal), with gravity non-uniqueness explicitly warned. Alborz 15-arcsec slope computed on WGS84 ellipsoid via `grdgradient -D -S -fg` + `ATAND`.

## 2. Historical Validation QA (`HISTORICAL_VALIDATION_REPORT`)
- **Source**: Cliopatria v1.1 WGS84 (`Apache-2.0`, UC Merced / Seshat, 52,044 features, `-3400` to `1497` CE).
- **Rendered slices**: Achaemenid (`-500`), Parthian (`-91`), Sasanian (`546`), Great Seljuk (`1094`). All rendered with translucent fills and dashed borders representing approximate, fluid frontier zones rather than modern surveyed borders. Post-1497 dynasties (Safavid, Afsharid, Zand, Qajar) were NOT fabricated because Cliopatria v1.1 terminates at 1497 CE.

## 3. Persian Typography QA (`PERSIAN_TYPOGRAPHY_REPORT`)
- **Pipeline**: `scripts/gmt_persian.py` (Pango 1.52.1 + HarfBuzz 8.3 + Cairo 1.18.0 -> vector Bézier EPS via `PangoCairo.layout_path` -> `gmt image` with `GMT_SESSION_NAME` session attachment).
- **Verified**: Contextual Persian joining, RTL order, ZWNJ (`U+200C`, نیم‌فاصله), Persian digits (`۵۶۱۰ متر`), mixed Persian+English BiDi (`Mw 7.3`, `mm/yr`, `PyGMT v0.16`), halos, rotations, and RTL legend boxes. Outlined-vector vs searchable-text trade-off documented honestly in `docs/getting-started/persian-typography.md`.

## 4. License Compliance QA (`DATASET_LICENSE_REPORT`)
- Code: `MIT`; Docs: `CC-BY-4.0`; Fonts (`Vazirmatn`, `Estedad`): `OFL-1.1`; GEM: `CC-BY-SA-4.0`; Cliopatria: `Apache-2.0`; PB2002: `ODbL-1.0`; USGS: `Public Domain`.
- Upstream audit caught that `gmt-china/GMT_docs` is `CC-BY-NC-4.0` and `michaelgrund/GMT-plotting` lacks an explicit license file — zero verbatim code was copied from either; all GMT-Farsi examples are clean-room GMT 6 implementations on Iranian data.
