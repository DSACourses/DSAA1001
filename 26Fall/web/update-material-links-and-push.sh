#!/usr/bin/env bash
set -euo pipefail

# Update the source web pages and push the scoped source changes.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/../.." && pwd)"
WEB_DIR="$PROJECT_ROOT/26Fall/web"

INDEX_MD="$WEB_DIR/docs/index.md"
DETAILS_MD="$WEB_DIR/docs/details.md"
MAKEFILE="$WEB_DIR/Makefile"
WEEK0_TYP="$PROJECT_ROOT/26Fall/lectures/week0/week0-logistics-slides.typ"
WEEK0_PDF="$PROJECT_ROOT/26Fall/lectures/week0/week0-logistics-slides.pdf"
WEEK1_TYP="$PROJECT_ROOT/26Fall/lectures/week1/1.advanced-learning-sheet-revised.typ"
WEEK1_PDF="$PROJECT_ROOT/26Fall/lectures/week1/1.advanced-learning-sheet-revised.pdf"

SOURCE_REMOTE="${SOURCE_REMOTE:-origin}"
SOURCE_URL="${SOURCE_URL:-https://github.com/DSACourses/dsaa1001.git}"
SOURCE_BRANCH="${SOURCE_BRANCH:-}"
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: update-material-links-and-push.sh [--dry-run]

Updates the source Markdown links to Week 0 and revised Week 1 materials,
then commits and pushes the scoped source changes to the current branch.

Environment:
  SOURCE_REMOTE  Git remote to push (default: origin)
  SOURCE_URL     URL used when SOURCE_REMOTE is missing
  SOURCE_BRANCH  Branch to push (default: current branch)
EOF
}

case "${1:-}" in
  "") ;;
  --dry-run) DRY_RUN=1 ;;
  --help|-h) usage; exit 0 ;;
  *) echo "Unknown argument: $1" >&2; usage >&2; exit 2 ;;
esac

for required_file in "$INDEX_MD" "$DETAILS_MD" "$MAKEFILE" "$WEEK0_TYP" \
  "$WEEK0_PDF" "$WEEK1_TYP" "$WEEK1_PDF"; do
  if [[ ! -s "$required_file" ]]; then
    echo "Required file is missing or empty: $required_file" >&2
    exit 1
  fi
done

if [[ "$DRY_RUN" -eq 0 ]]; then
  if ! git -C "$PROJECT_ROOT" rev-parse --show-toplevel >/dev/null 2>&1; then
    echo "Not inside a Git repository: $PROJECT_ROOT" >&2
    exit 1
  fi
  if [[ -n "$(git -C "$PROJECT_ROOT" diff --cached --name-only)" ]]; then
    echo "Refusing to mix with already staged changes. Clear the index first." >&2
    exit 1
  fi
  if git -C "$PROJECT_ROOT" remote get-url "$SOURCE_REMOTE" >/dev/null 2>&1; then
    :
  else
    echo "Adding Git remote '$SOURCE_REMOTE' ($SOURCE_URL)."
    git -C "$PROJECT_ROOT" remote add "$SOURCE_REMOTE" "$SOURCE_URL"
  fi
fi

update_file() {
  local target="$1"
  local generated="$2"
  if cmp -s "$target" "$generated"; then
    rm -f "$generated"
    return
  fi
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "Would update $target"
    diff -u "$target" "$generated" || true
    rm -f "$generated"
  else
    mv "$generated" "$target"
    echo "Updated $target"
  fi
}

index_tmp="$(mktemp "${TMPDIR:-/tmp}/dsaa1001-index.XXXXXX")"
awk \
  -v week0="pdfs/week0-logistics-slides.pdf" \
  -v week1="pdfs/1.advanced-learning-sheet-revised.pdf" '
  function trim(value) {
    gsub(/^[[:space:]]+|[[:space:]]+$/, "", value)
    return value
  }
  {
    if ($0 ~ /^\| [0-9]+ \|/) {
      count = split($0, cell, "|")
      if (count >= 9) {
        day = trim(cell[3])
        lecture = trim(cell[4])
        if (lecture == "1") {
          cell[8] = " [Logistics slides](" week0 ")<br>[Learning Sheet 1](" week1 ") "
        } else if (lecture == "2") {
          cell[8] = " [Learning Sheet 1](" week1 ") "
        } else {
          cell[8] = " - "
        }
        print "|" cell[2] "|" cell[3] "|" cell[4] "|" cell[5] "|" cell[6] "|" cell[7] "|" cell[8] "|"
        next
      }
    }
    print
  }
' "$INDEX_MD" > "$index_tmp"
update_file "$INDEX_MD" "$index_tmp"

details_tmp="$(mktemp "${TMPDIR:-/tmp}/dsaa1001-details.XXXXXX")"
awk '
  /^## Learning Materials$/ {
    print
    print ""
    print "| Resource | Coverage | Download |"
    print "|---|---|---|"
    print "| Week 0 logistics slides | Module 1 schedule, assessment, and learning method | [PDF](pdfs/week0-logistics-slides.pdf) |"
    print "| Learning Sheet 1 | Probability foundations | [PDF](pdfs/1.advanced-learning-sheet-revised.pdf) |"
    skip_materials = 1
    next
  }
  skip_materials && /^## Learning Method$/ {
    skip_materials = 0
    print ""
    print
    next
  }
  !skip_materials { print }
' "$DETAILS_MD" > "$details_tmp"
update_file "$DETAILS_MD" "$details_tmp"

make_tmp="$(mktemp "${TMPDIR:-/tmp}/dsaa1001-makefile.XXXXXX")"
sed \
  -e 's#^WEEK1_PDF :=.*#WEEK1_PDF := $(ROOT)/lectures/week1/1.advanced-learning-sheet-revised.pdf#' \
  -e 's#^[[:space:]]*@cp -f \$(WEEK1_PDF).*#\t@cp -f $(WEEK1_PDF) $(PDF_DIR)/1.advanced-learning-sheet-revised.pdf#' \
  "$MAKEFILE" > "$make_tmp"
update_file "$MAKEFILE" "$make_tmp"

if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "Dry run complete; no Git changes were staged, committed, or pushed."
  exit 0
fi

if [[ -z "$SOURCE_BRANCH" ]]; then
  SOURCE_BRANCH="$(git -C "$PROJECT_ROOT" branch --show-current)"
fi
if [[ -z "$SOURCE_BRANCH" ]]; then
  echo "The repository is in detached HEAD state; set SOURCE_BRANCH explicitly." >&2
  exit 1
fi

cd "$PROJECT_ROOT"
git add -- \
  26Fall/README.md \
  26Fall/web/.gitignore \
  26Fall/web/Makefile \
  26Fall/web/mkdocs.yml \
  26Fall/web/docs \
  26Fall/web/update-material-links-and-push.sh \
  26Fall/web/deploy-web-manual.sh \
  "$WEEK0_TYP" \
  "$WEEK0_PDF" \
  "$WEEK1_TYP" \
  "$WEEK1_PDF"

if git diff --cached --quiet; then
  echo "No source changes to commit."
  exit 0
fi

git diff --cached --stat
git commit -m "docs(web): update Week 0 and Week 1 material links"
git push "$SOURCE_REMOTE" "$SOURCE_BRANCH"
echo "Pushed $SOURCE_BRANCH to $SOURCE_REMOTE."
