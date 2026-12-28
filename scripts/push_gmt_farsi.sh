#!/usr/bin/env bash
# Publish GMT-Farsi to GitHub (mohseniaref-InSAR/GMT-Farsi) AND/OR update
# the live GitHub Pages site at https://mohseniaref.github.io/gmt/ (gh-pages).
#
# Usage:
#   1) First create an empty repo "GMT-Farsi" under https://github.com/mohseniaref-InSAR
#      (or pass --update-gmt-pages to also deploy the MkDocs Material built site to mohseniaref/gmt gh-pages)
#   2) Run:
#      bash /raid2-gpu2/maref/Thesis_final_project/GMT-Farsi/scripts/push_gmt_farsi.sh
#      bash /raid2-gpu2/maref/Thesis_final_project/GMT-Farsi/scripts/push_gmt_farsi.sh --update-gmt-pages

set -euo pipefail

KEY="${HOME}/.ssh/id_ed25519_github"
REPO="/raid2-gpu2/maref/Thesis_final_project/GMT-Farsi"
GMT_REPO="/raid2-gpu2/maref/Software/gmt"

eval "$(ssh-agent -s)"
trap 'ssh-agent -k >/dev/null 2>&1 || true' EXIT
ssh-add "${KEY}"

if [ "${1:-}" = "--update-gmt-pages" ]; then
  echo "=== Deploying built MkDocs Material site/ to mohseniaref/gmt gh-pages ==="
  git -C "${GMT_REPO}" push -u origin gh-pages --force
  echo "Live in ~30-60s at: https://mohseniaref.github.io/gmt/"
elif [ "${1:-}" = "--update-pr-and-pages" ]; then
  echo "=== Pushing updated PR branch feat/persian-vector-text to mohseniaref/gmt ==="
  git -C "${GMT_REPO}" push origin feat/persian-vector-text
  echo "=== Deploying built MkDocs Material site/ to mohseniaref/gmt gh-pages ==="
  git -C "${GMT_REPO}" push -u origin gh-pages --force
  echo "PR branch updated and site live in ~30-60s at: https://mohseniaref.github.io/gmt/"
else
  echo "=== Pushing GMT-Farsi main branch to git@github.com:mohseniaref-InSAR/GMT-Farsi.git ==="
  git -C "${REPO}" push -u origin main
  echo ""
  echo "Next: Enable GitHub Actions Pages at https://github.com/mohseniaref-InSAR/GMT-Farsi/settings/pages"
  echo "  -> Source: GitHub Actions (workflow .github/workflows/docs.yml builds & deploys automatically)"
  echo "  -> Live URL: https://mohseniaref-insar.github.io/GMT-Farsi/"
fi
