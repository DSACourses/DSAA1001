#!/usr/bin/env bash
set -euo pipefail

# Rebuild the MkDocs site and publish it to the gh-pages branch.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/../.." && pwd)"
DEPLOY_REMOTE="${DEPLOY_REMOTE:-dsaa-pages}"
DEPLOY_URL="${DEPLOY_URL:-https://DSACourses@github.com/DSACourses/dsaa1001.git}"
PROXY_URL="${PROXY_URL:-}"
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: deploy-web-manual.sh [--dry-run]

Builds the local MkDocs site and publishes it to the GitHub Pages branch.

Environment:
  DEPLOY_REMOTE  Git remote name (default: dsaa-pages)
  DEPLOY_URL     GitHub Pages repository URL
  PROXY_URL      Optional HTTP proxy, exported for Git/MkDocs
EOF
}

case "${1:-}" in
  "") ;;
  --dry-run) DRY_RUN=1 ;;
  --help|-h) usage; exit 0 ;;
  *) echo "Unknown argument: $1" >&2; usage >&2; exit 2 ;;
esac

if [[ -n "$PROXY_URL" ]]; then
  export HTTP_PROXY="$PROXY_URL"
  export HTTPS_PROXY="$PROXY_URL"
  export ALL_PROXY="$PROXY_URL"
fi

if ! command -v mkdocs >/dev/null 2>&1; then
  echo "mkdocs is required but was not found on PATH." >&2
  exit 1
fi

cd "$SCRIPT_DIR"
make web-build

if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "Would configure remote $DEPLOY_REMOTE: $DEPLOY_URL"
  echo "Would run: mkdocs gh-deploy --force --remote-name $DEPLOY_REMOTE"
  echo "Dry run complete; no Git configuration or GitHub push was attempted."
  exit 0
fi

if git -C "$PROJECT_ROOT" remote get-url "$DEPLOY_REMOTE" >/dev/null 2>&1; then
  git -C "$PROJECT_ROOT" remote set-url "$DEPLOY_REMOTE" "$DEPLOY_URL"
else
  git -C "$PROJECT_ROOT" remote add "$DEPLOY_REMOTE" "$DEPLOY_URL"
fi

mkdocs gh-deploy --force --remote-name "$DEPLOY_REMOTE"
echo "Published: https://dsaacourses.github.io/dsaa1001/"
