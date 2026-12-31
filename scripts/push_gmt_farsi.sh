#!/usr/bin/env bash
# Build, validate, and publish GMT-Farsi to:
#   1) https://gmt-farsi.github.io/ (repo: gmt-farsi/gmt-farsi.github.io — pushes both 'main' and 'gh-pages')
#   2) Optional: --update-pr-and-pages also syncs mohseniaref/gmt (feat/persian-vector-text & mirror gh-pages)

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

build_site() {
  echo "=== Building MkDocs Material site (--strict) ==="
  (cd "${REPO}" && NO_MKDOCS_2_WARNING=1 "${MKDOCS}" build --strict)
}

push_static_to_branch() {
  local target_repo="$1"
  local remote_name="$2"
  local branch_name="$3"
  local wt="/tmp/gmt_farsi_pages_$$"
  rm -rf "${wt}"
  mkdir -p "${wt}"
  cp -r "${REPO}/site/." "${wt}/"
  find "${wt}" -name '__pycache__' -o -name '*.pyc' | xargs -r rm -rf
  touch "${wt}/.nojekyll"
  (
    cd "${wt}"
    git init -q -b "${branch_name}"
    git config user.name "$(git -C "${REPO}" config user.name || echo 'Mohammad Mohseni Aref')"
    git config user.email "$(git -C "${REPO}" config user.email || echo 'mohseni.aref@gmail.com')"
    git add -A
    git commit -q -m "Deploy GMT-Farsi static site ($(date -u '+%Y-%m-%d %H:%M UTC'))"
    local remote_url
    remote_url="$(git -C "${target_repo}" remote get-url "${remote_name}")"
    git push -f "${remote_url}" "${branch_name}:${branch_name}"
  )
  rm -rf "${wt}"
}

ensure_ssh_agent
build_site

MODE="${1:---org-site}"

if [ "${MODE}" = "--org-site" ]; then
  echo "=== Pushing GMT-Farsi source (main) to git@github.com:gmt-farsi/gmt-farsi.github.io.git ==="
  git -C "${REPO}" push -u origin main
  echo "=== Pushing prebuilt static site (gh-pages) to git@github.com:gmt-farsi/gmt-farsi.github.io.git ==="
  push_static_to_branch "${REPO}" "origin" "gh-pages"
  echo "=== Done! Live at: https://gmt-farsi.github.io/ ==="
elif [ "${MODE}" = "--update-pr-and-pages" ]; then
  echo "=== Syncing & pushing GMT PR branch (feat/persian-vector-text) ==="
  git -C "${GMT_REPO}" pull --rebase --autostash origin feat/persian-vector-text
  git -C "${GMT_REPO}" push origin feat/persian-vector-text
  echo "=== Pushing mirror site to mohseniaref/gmt gh-pages ==="
  push_static_to_branch "${GMT_REPO}" "origin" "gh-pages"
fi
