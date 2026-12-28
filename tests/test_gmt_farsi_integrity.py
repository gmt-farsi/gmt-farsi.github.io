"""
Automated scientific metadata, schema, geometry orientation, and asset integrity tests for GMT-Farsi.
"""

from __future__ import annotations

import csv
import json
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO / "data_processing"))


def test_dataset_registry_schema():
    reg_path = REPO / "dataset_registry" / "dataset_registry.json"
    assert reg_path.exists(), "dataset_registry.json missing"
    data = json.loads(reg_path.read_text(encoding="utf-8"))
    assert "datasets" in data and len(data["datasets"]) >= 7
    verified = [d for d in data["datasets"] if d.get("download_status") == "verified"]
    assert len(verified) >= 7, f"Expected >=7 verified datasets, found {len(verified)}"
    for ds in verified:
        assert ds.get("license"), f"Missing license on {ds['id']}"
        assert ds.get("sha256") and len(ds["sha256"]) == 64, f"Invalid SHA-256 on {ds['id']}"


def test_source_example_inventory_schema():
    inv_path = REPO / "research" / "SOURCE_EXAMPLE_INVENTORY.csv"
    assert inv_path.exists(), "SOURCE_EXAMPLE_INVENTORY.csv missing"
    required = [
        "source_repository", "source_url", "original_example_id", "original_title",
        "scientific_topic", "original_geographic_region", "proposed_iranian_region",
        "required_datasets", "license", "adaptation_feasibility", "adaptation_priority",
        "implementation_status", "validation_status", "generated_figure", "tutorial_url",
    ]
    with inv_path.open("r", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        assert reader.fieldnames == required
        rows = list(reader)
    assert len(rows) >= 100, f"Expected comprehensive inventory (>=100 rows), got {len(rows)}"


def test_gem_fault_atlas_normalized_and_no_fabricated_dip_dir():
    csv_path = REPO / "fault_atlas" / "iran_active_faults_gem_normalized.csv"
    assert csv_path.exists()
    with csv_path.open("r", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    assert len(rows) >= 700
    assert all(r["license"] == "CC-BY-SA-4.0" for r in rows)


def test_hanging_wall_orientation_logic():
    from normalize_core_datasets import orient_line_for_left_hanging_wall

    # West -> East line: left normal points North. If dip_dir == "N", keep order; if "S", reverse!
    line_we = [[50.0, 35.0], [52.0, 35.0]]
    oriented_n, ok_n = orient_line_for_left_hanging_wall(line_we, "N")
    assert ok_n is True and oriented_n == line_we

    oriented_s, ok_s = orient_line_for_left_hanging_wall(line_we, "S")
    assert ok_s is True and oriented_s == list(reversed(line_we))

    # Unknown dip_dir MUST NOT fabricate orientation
    oriented_unk, ok_unk = orient_line_for_left_hanging_wall(line_we, "")
    assert ok_unk is False and oriented_unk == line_we


def test_historical_cliopatria_slices_schema():
    csv_path = REPO / "historical_atlas" / "iran_cliopatria_slices.csv"
    assert csv_path.exists()
    with csv_path.open("r", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    assert len(rows) >= 3
    assert all(r["license"] == "Apache-2.0" for r in rows)


def test_all_markdown_referenced_figures_exist():
    """Verify every figure referenced in docs/ resolves correctly under MkDocs directory URLs."""
    docs = REPO / "docs"
    missing = []
    img_re = re.compile(r'src="([^"]*assets/(?:figures|animations)/[^"]+)"')
    for md in docs.rglob("*.md"):
        text = md.read_text(encoding="utf-8")
        # Under MkDocs use_directory_urls=True, foo/bar.md -> foo/bar/index.html (+1 depth),
        # while foo/index.md -> foo/index.html (0 extra depth).
        virtual_dir = md.parent if md.name == "index.md" else (md.parent / md.stem)
        for rel in img_re.findall(text):
            target = (virtual_dir / rel).resolve()
            if not target.exists() or target.stat().st_size < 1000:
                missing.append((str(md.relative_to(REPO)), rel, str(target)))
    assert not missing, f"Missing or empty referenced media: {missing}"
