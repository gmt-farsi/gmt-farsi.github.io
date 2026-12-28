# GMT-Farsi Progress & Verified Counts Report

*Generated: 2026-12-28 | Environment: GMT `6.8.0_1279fa3_2026.12.27`, PyGMT `v0.16.0`, Python `3.11.6`, Ghostscript `10.02.1`, Cairo `1.18.0`, Pango `1.52.1`, MkDocs `1.6.1` + Material*

## Honest Verified Counts (No Placeholders Counted)

| Metric | Verified Count | Notes |
| :--- | :---: | :--- |
| Source examples audited (`research/SOURCE_EXAMPLE_INVENTORY.csv`) | **162** | GMT official (68), gmt-china (38), gmt-for-geodesy (30), michaelgrund (17), gmt-examples (9) |
| Real datasets downloaded & SHA-256 verified | **9** | GEM faults, PB2002, USGS M≥4 (9,270 eq), USGS Sarpol 2017 (202 eq), USGS/GCMT focal mechanisms (122), UNR MIDAS EU GNSS (142 stations) + LLH, GMT SRTM15+ relief (`15s`/`01m`/`02m`/`05m`), GMT IGPP Free-Air Gravity (`02m`), Cliopatria v1.1 WGS84 (52,044 features) |
| Datasets with verified licenses | **9 / 9** | `CC-BY-SA-4.0`, `ODbL-1.0`, `Public Domain`, `Apache-2.0`, Academic Open (citation required) |
| Executable GMT 6 / PyGMT scripts implemented & run | **13** | 12 Bash GMT 6.8 scripts + 1 PyGMT v0.16 script |
| Generated figures (PNG + Vector PDF) | **17** | 12 scientific geoscience figures + 4 historical GIS maps + 1 8-family Persian font specimen |
| Visually inspected figures | **17 / 17** | All 17 PNGs visually audited; layout/label/tick issues caught and fixed in `fig02`, `fig03`, `fig04`, `fig06`, `fig08`, `fig09`, `fig12` |
| Documented historical GIS animation | **1** | `docs/assets/animations/iran_historical_empires_cliopatria.gif` (4 documented Cliopatria slices) |
| Published MkDocs Material Persian pages | **25** | Full RTL navigation, MathJax, local WOFF2 Vazirmatn & Estedad fonts, interactive JS tools |
| Passing automated pytest checks | **6 / 6** | Registry, 162-row inventory schema, GEM normalization, hanging-wall orientation unit test, Cliopatria schema, zero broken media paths |
| Unresolved external blockers (honestly logged) | **4** | (1) Global CMT full archive `jan76_2020.ndk` returned 404/timeout (mitigated via USGS ComCat moment-tensor API); (2) Montpellier SWS portal timed out; (3) Cliopatria v1.1 ends at 1497 CE (post-1500 Safavid/Qajar needs secondary open GIS source); (4) `mohseniaref-InSAR/GMT-Farsi` repo does not yet exist on GitHub (404) & SSH key requires user passphrase |
