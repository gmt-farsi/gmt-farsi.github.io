"""
Unit and integration tests for gmt_persian.py covering:
  1. --farsi-digits token safety (M6.5, Sentinel-12, -15.4, 1970-2026, DOIs, scientific notation)
  2. >2 KB inline JSON in --spec (no ENAMETOOLONG crash) + stdin + file paths
  3. Cross-platform ancestor-PID GMT modern-mode session lookup (wrappers & subshells)
  4. 100% pure vector PostScript EPS output (zero Cairo 300-ppi '% Fallback Image' rasterization)
  5. Shebang, LGPL header, zero hardcoded local paths, and sync across docs/assets/scripts
"""

from __future__ import annotations

import json
import os
import shutil
import subprocess
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
SCRIPT = REPO / "scripts" / "gmt_persian.py"
DOCS_SCRIPT = REPO / "docs" / "assets" / "scripts" / "gmt_persian.py"
SYS_PY = "/usr/bin/python3" if Path("/usr/bin/python3").exists() else "python3"
GMT_BIN = os.environ.get("GMT_BIN", "/raid-manaslu/maref/Software/gmt/bin/gmt")


def _run_sys_py(code: str, env: dict[str, str] | None = None) -> str:
    merged_env = os.environ.copy()
    if env:
        merged_env.update(env)
    res = subprocess.run(
        [SYS_PY, "-c", code],
        capture_output=True,
        text=True,
        env=merged_env,
        check=True,
    )
    return res.stdout


def test_code_hygiene_shebang_license_and_sync():
    text = SCRIPT.read_text(encoding="utf-8")
    lines = text.splitlines()
    assert lines[0] == "#!/usr/bin/env python3", f"Unexpected shebang: {lines[0]!r}"
    assert "GNU Lesser General Public License" in text, "Missing LGPL header"
    assert "Copyright (c) 1991-2026 by the GMT Team" in text, "Missing GMT copyright header"
    assert "Mohammad Mohseni Aref" in text and "mohseni.aref@gmail.com" in text, "Missing author/contact header"
    assert "https://github.com/mohseniaref" in text, "Missing GitHub profile in header"
    assert "https://orcid.org/0000-0003-3735-178X" in text, "Missing ORCID in header"
    assert "/raid2-gpu2" not in text and "/raid-manaslu" not in text and "/home/student" not in text, (
        "Hardcoded user path found in gmt_persian.py"
    )
    assert DOCS_SCRIPT.exists(), "docs/assets/scripts/gmt_persian.py missing"
    assert DOCS_SCRIPT.read_text(encoding="utf-8") == text, "docs/assets/scripts/gmt_persian.py out of sync"


def test_farsi_digits_preserves_technical_tokens():
    code = f"""
import sys
sys.path.insert(0, {str(REPO / "scripts")!r})
import gmt_persian as gp

cases = [
    # Previously broken edge cases reported in PR review
    ("زمین‌لرزه M6.5 در زاگرس", "زمین‌لرزه M6.5 در زاگرس"),
    ("تصاویر Sentinel-12 و Sentinel-1A", "تصاویر Sentinel-12 و Sentinel-1A"),
    # Additional technical tokens that must remain untouched
    ("نسخه GMT6 و v6.8.0 با مدل CRUST1.0 و SRTM15+", "نسخه GMT6 و v6.8.0 با مدل CRUST1.0 و SRTM15+"),
    ("نرخ کرنش 1.5e-4 در عرض 35.5°N و کد #0f172a", "نرخ کرنش 1.5e-4 در عرض 35.5°N و کد #0f172a"),
    ("DOI: 10.1029/2024GL108440 و 10.1234/56789", "DOI: 10.1029/2024GL108440 و 10.1234/56789"),
    ("نیم‌فاصله U+200C در نقشه‌های 3D", "نیم‌فاصله U+200C در نقشه‌های 3D"),
    # Standalone numbers, negative decimals, ranges, and Persian-attached numbers MUST convert
    ("قله دماوند (5610 متر)", "قله دماوند (۵۶۱۰ متر)"),
    ("تغییر ارتفاع -15.4 میلی‌متر در بازه 1970-2026", "تغییر ارتفاع -۱۵٫۴ میلی‌متر در بازه ۱۹۷۰-۲۰۲۶"),
    ("طول 51.5° شرقی، پلاک12، بزرگا 7.3", "طول ۵۱٫۵° شرقی، پلاک۱۲، بزرگا ۷٫۳"),
]
for raw, expected in cases:
    got = gp.to_persian_digits(raw)
    assert got == expected, f"Input: {{raw!r}}\\nExpected: {{expected!r}}\\nGot:      {{got!r}}"
print("OK")
"""
    assert _run_sys_py(code).strip() == "OK"


def test_long_inline_json_spec_and_stdin(tmp_path: Path):
    # >2,500 UTF-8 bytes inline JSON (exceeds Linux 255-byte NAME_MAX by >10x)
    items = [
        {
            "label": f"گسل فعال شماره {i} در کمربند چین‌خورده و رانده زاگرس و البرز مرکزی",
            "type": "line",
            "color": "#dc2626",
            "width": 1.6,
        }
        for i in range(1, 25)
    ]
    inline_json = json.dumps(items, ensure_ascii=False)
    assert len(inline_json.encode("utf-8")) > 2500

    out_eps = tmp_path / "long_inline_legend.eps"
    res = subprocess.run(
        [SYS_PY, str(SCRIPT), "legend", "--spec", inline_json, "--title", "راهنمای جامع", "-o", str(out_eps)],
        capture_output=True,
        text=True,
        check=True,
    )
    assert out_eps.exists() and out_eps.stat().st_size > 1000
    assert "width=" in res.stdout

    # Also test reading spec from stdin ('--spec -')
    out_stdin = tmp_path / "stdin_legend.eps"
    subprocess.run(
        [SYS_PY, str(SCRIPT), "legend", "--spec", "-", "-o", str(out_stdin)],
        input=inline_json,
        capture_output=True,
        text=True,
        check=True,
    )
    assert out_stdin.exists() and out_stdin.stat().st_size > 1000


def test_pure_vector_eps_without_cairo_fallback_rasterization(tmp_path: Path):
    """
    Verify Cairo PSSurface output contains zero '% Fallback Image' rasterization
    both with default opaque colors and when 8-digit #RRGGBBAA colors are supplied.
    """
    code = f"""
import pathlib, sys
sys.path.insert(0, {str(REPO / "scripts")!r})
import gmt_persian as gp

d = pathlib.Path({str(tmp_path)!r})
gp.render_legend_eps(
    [
        {{"label": "پهنه هخامنشی", "type": "box", "color": "#b4530966", "stroke": "#7c2d12"}},
        {{"label": "گسل راندگی", "type": "dashed", "color": "#dc2626", "width": 1.5}},
    ],
    d / "leg.eps",
    title="راهنمای نقشه",
    bg="#fffffff0",
)
gp.render_text_eps(
    "رشته‌کوه زاگرس (Sentinel-1)",
    d / "txt.eps",
    bg="#ffffffd8",
    border="#334155",
    halo_color="#ffffffcc",
    halo_width=2.2,
    output_png=d / "txt.png",
)

for name in ("leg.eps", "txt.eps"):
    eps_txt = (d / name).read_text(encoding="latin-1")
    assert "% Fallback Image" not in eps_txt, f"Cairo rasterized fallback image found in {{name}}!"
    assert "\\ncairo_image" not in eps_txt, f"cairo_image operator invoked in {{name}}!"
    assert " c\\n" in eps_txt or "curveto" in eps_txt, f"No vector Bézier curves found in {{name}}!"

assert (d / "txt.png").exists() and (d / "txt.png").stat().st_size > 500
print("PURE_VECTOR_OK")
"""
    assert _run_sys_py(code).strip() == "PURE_VECTOR_OK"


def test_session_lookup_walks_ancestor_pids_and_wrappers(tmp_path: Path):
    # 1) Unit test: grandparent PID 8500 owns gmt_session.8500 while immediate parent is wrapper 9002
    sdir = tmp_path / "sessions"
    (sdir / "gmt_session.8500").mkdir(parents=True)
    code = f"""
import pathlib, sys
sys.path.insert(0, {str(REPO / "scripts")!r})
import gmt_persian as gp

sdir = pathlib.Path({str(sdir)!r})
resolved = gp.resolve_gmt_session_name(
    session_dirs=[sdir],
    ancestors=[9002, 8500, 1000],
)
assert resolved == "8500", f"Expected 8500, got {{resolved}}"
print("ANCESTOR_OK")
"""
    env_clean = {k: v for k, v in os.environ.items() if k != "GMT_SESSION_NAME"}
    res = subprocess.run([SYS_PY, "-c", code], capture_output=True, text=True, env=env_clean, check=True)
    assert res.stdout.strip() == "ANCESTOR_OK"

    # 2) Live GMT 6 integration test through an intermediate Python wrapper process (so ppid != GMT shell pid)
    if Path(GMT_BIN).exists() or shutil.which("gmt"):
        gmt = GMT_BIN if Path(GMT_BIN).exists() else "gmt"
        fig_prefix = tmp_path / "wrapped_session_test"
        shell_script = f"""
set -euo pipefail
unset GMT_SESSION_NAME
"{gmt}" begin "{fig_prefix}" png E100
  "{gmt}" basemap -R0/10/0/10 -JX6c/4c -Baf
  # Intermediate wrapper process sits between bash and gmt_persian.py!
  "{SYS_PY}" -c 'import subprocess, sys; subprocess.run(sys.argv[1:], check=True)' \\
    "{SYS_PY}" "{SCRIPT}" place "آزمون نشست GMT" --lon 5 --lat 5 --transparency 15 --gmt "{gmt}"
"{gmt}" end
:
"""
        subprocess.run(["bash", "-c", shell_script], cwd=tmp_path, check=True)
        out_png = Path(f"{fig_prefix}.png")
        assert out_png.exists() and out_png.stat().st_size > 2000
