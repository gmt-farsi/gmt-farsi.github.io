#!/usr/bin/env bash
# Automatically build, stage, and push:
#   1) Updated GMT PR branch (feat/persian-vector-text -> mohseniaref/gmt)
#   2) Live MkDocs Material website (gh-pages -> https://mohseniaref.github.io/gmt/)
#   3) Optional dedicated GMT-Farsi repo (--gmt-farsi-repo -> mohseniaref/GMT-Farsi)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="${GMT_FARSI_REPO:-$(cd "${SCRIPT_DIR}/.." && pwd)}"
GMT_REPO="${GMT_CORE_REPO:-$(cd "${REPO}/../../Software/gmt" 2>/dev/null && pwd || echo "${HOME}/src/gmt")}"
KEY="${SSH_KEY_PATH:-${HOME}/.ssh/id_ed25519_github}"
AGENT_ENV="${HOME}/.ssh/gmt_ssh_agent.env"

if command -v mkdocs >/dev/null 2>&1; then
  MKDOCS="mkdocs"
else
  MKDOCS="${MKDOCS_BIN:-${HOME}/.local/venvs/gmt-farsi-docs/bin/mkdocs}"
fi

ensure_ssh_agent() {
  if [ -n "${SSH_AUTH_SOCK:-}" ] && ssh-add -l >/dev/null 2>&1; then
    return 0
  fi
  if [ -f "${AGENT_ENV}" ]; then
    # shellcheck disable=SC1090
    source "${AGENT_ENV}" >/dev/null 2>&1 || true
    if [ -n "${SSH_AUTH_SOCK:-}" ] && ssh-add -l >/dev/null 2>&1; then
      return 0
    fi
  fi
  umask 077
  ssh-agent -s | grep -v '^echo ' > "${AGENT_ENV}"
  # shellcheck disable=SC1090
  source "${AGENT_ENV}" >/dev/null
  ssh-add "${KEY}"
}

rebuild_and_stage_pages() {
  echo "=== Building MkDocs Material site (--strict) ==="
  (cd "${REPO}" && NO_MKDOCS_2_WARNING=1 "${MKDOCS}" build --strict)

  WT="/tmp/gmt_gh_pages_stage_$$"
  trap 'git -C "${GMT_REPO}" worktree remove --force "${WT}" 2>/dev/null || rm -rf "${WT}"' RETURN
  git -C "${GMT_REPO}" worktree add "${WT}" gh-pages >/dev/null
  find "${WT}" -mindepth 1 -maxdepth 1 ! -name '.git' -exec rm -rf {} +
  cp -r "${REPO}/site/." "${WT}/"
  find "${WT}" -name '__pycache__' -o -name '*.pyc' | xargs -r rm -rf
  touch "${WT}/.nojekyll"
  git -C "${WT}" add -A
  if ! git -C "${WT}" diff --cached --quiet; then
    git -C "${WT}" commit -m "Auto-deploy updated GMT-Farsi site ($(date -u '+%Y-%m-%d %H:%M UTC'))"
  fi
}

ensure_ssh_agent

MODE="${1:---update-pr-and-pages}"

if [ "${MODE}" = "--gmt-farsi-repo" ]; then
  echo "=== Pushing GMT-Farsi main branch to git@github.com:mohseniaref/GMT-Farsi.git ==="
  git -C "${REPO}" push -u origin main
  echo "Live URL: https://mohseniaref.github.io/gmt/"
else
  rebuild_and_stage_pages
  echo "=== Syncing & pushing GMT PR branch (feat/persian-vector-text) -> auto-updates open GitHub PR ==="
  git -C "${GMT_REPO}" pull --rebase --autostash origin feat/persian-vector-text
  git -C "${GMT_REPO}" push origin feat/persian-vector-text
  echo "=== Pushing live website (gh-pages) -> https://mohseniaref.github.io/gmt/ ==="
  git -C "${GMT_REPO}" push -u origin gh-pages --force
  echo "=== Done! Both your open GMT PR and https://mohseniaref.github.io/gmt/ are updated. ==="
fi
