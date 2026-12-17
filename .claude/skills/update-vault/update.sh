#!/usr/bin/env bash
# Update the vault's own files (CLAUDE.md, built-in skills, Learn, Templates...) from GitHub
# without touching the user's game notes or anything they customized.
#
# Usage: bash .claude/skills/update-vault/update.sh check|apply|clean
#   check  download the latest vault into .vault-update/ and write a report; changes nothing else
#   apply  copy the ADD and UPDATE files from the last check, and record the new vault version
#   clean  delete .vault-update/
#
# Report statuses (.vault-update/report.tsv, "STATUS<TAB>path"):
#   ADD               new file upstream, missing here: apply copies it
#   UPDATE            vault file never edited here (matches an upstream version): apply replaces it
#   CUSTOMIZED        vault file edited here AND changed upstream: merge by hand, apply leaves it alone
#   TEMPLATE_CHANGED  a game note or .claude/settings.json changed upstream: the user's copy stays, offer to adopt the change
#   REMOVED_UPSTREAM  deleted upstream, still here: ask before deleting
#
# Everything runs inside main() so bash has read the whole script before apply overwrites it.

# Paths that belong to the user's game: never overwritten, only added when missing.
is_user_owned() {
  case "$1" in
    "My Game/"* | Ideas/* | References/images/* | .claude/settings.json | .claude/settings.local.json) return 0 ;;
    *) return 1 ;;
  esac
}

# Content fingerprint that ignores Windows vs Mac/Linux line endings.
fingerprint() { tr -d '\r' | cksum; }

has_history() { [ -d "$SRC/.git" ]; }

# Fingerprint of <path> at upstream commit <sha>; fails if the file didn't exist there.
upstream_fp_at() {
  git -C "$SRC" cat-file -e "$1:$2" 2>/dev/null || return 1
  git -C "$SRC" show "$1:$2" | fingerprint
}

# Prints the newest upstream commit whose <path> has fingerprint <fp>; fails if none.
matching_upstream_commit() {
  has_history || return 1
  local sha
  while IFS= read -r sha; do
    if [ "$(upstream_fp_at "$sha" "$1")" = "$2" ]; then
      echo "$sha"
      return 0
    fi
  done < <(git -C "$SRC" log --format=%H -- "$1")
  return 1
}

# The upstream commit this vault was last updated from (or a best guess from CLAUDE.md).
find_base() {
  has_history || return 1
  if [ -f "$VERSION_FILE" ]; then
    local sha
    sha="$(tr -d '[:space:]' < "$VERSION_FILE")"
    if git -C "$SRC" cat-file -e "$sha^{commit}" 2>/dev/null; then
      echo "$sha"
      return 0
    fi
  fi
  [ -f "$ROOT/CLAUDE.md" ] || return 1
  matching_upstream_commit "CLAUDE.md" "$(fingerprint < "$ROOT/CLAUDE.md")"
}

# Saves <path> as it was at upstream commit <sha> to .vault-update/base/<path>, for merging.
save_base() {
  local dest="$WORK/base/$2"
  mkdir -p "$(dirname "$dest")"
  git -C "$SRC" show "$1:$2" > "$dest" 2>/dev/null || rm -f "$dest"
}

fetch() {
  rm -rf "$WORK"
  mkdir -p "$WORK"
  if command -v git > /dev/null 2>&1 &&
    git -c core.autocrlf=false clone --quiet --branch "$BRANCH" "$REPO_URL" "$SRC"; then
    return 0
  fi
  echo "git clone failed; downloading a snapshot instead (no history, so edited files can't be told apart from old ones)." >&2
  rm -rf "$SRC"
  mkdir -p "$SRC"
  local slug="${REPO_URL#https://github.com/}"
  slug="${slug%.git}"
  curl -fsSL "https://codeload.github.com/$slug/tar.gz/refs/heads/$BRANCH" |
    tar -xzf - -C "$SRC" --strip-components=1
}

upstream_files() {
  (cd "$SRC" && find . -type f ! -path './.git/*' -print0) |
    while IFS= read -r -d '' f; do printf '%s\0' "${f#./}"; done
}

classify() {
  local path="$1" base="$2" local_fp up_fp base_fp
  if [ ! -e "$ROOT/$path" ]; then
    echo ADD
  elif is_user_owned "$path"; then
    if [ -n "$base" ] && base_fp="$(upstream_fp_at "$base" "$path")" &&
      [ "$base_fp" != "$(fingerprint < "$SRC/$path")" ]; then
      save_base "$base" "$path"
      echo TEMPLATE_CHANGED
    fi
  else
    local_fp="$(fingerprint < "$ROOT/$path")"
    up_fp="$(fingerprint < "$SRC/$path")"
    if [ "$local_fp" = "$up_fp" ]; then
      return 0
    elif [ -n "$base" ] && [ "$(upstream_fp_at "$base" "$path")" = "$up_fp" ]; then
      return 0 # edited here, unchanged upstream since the last update: keep theirs
    elif matching_upstream_commit "$path" "$local_fp" > /dev/null; then
      echo UPDATE
    else
      [ -n "$base" ] && save_base "$base" "$path"
      echo CUSTOMIZED
    fi
  fi
}

check() {
  fetch || {
    echo "ERROR: could not download the vault from $REPO_URL" >&2
    return 1
  }
  local head="" base="" path status
  if has_history; then
    head="$(git -C "$SRC" rev-parse HEAD)"
    base="$(find_base)" || base=""
  fi
  echo "$head" > "$WORK/head"
  : > "$REPORT"

  while IFS= read -r -d '' path; do
    status="$(classify "$path" "$base")"
    [ -n "$status" ] && printf '%s\t%s\n' "$status" "$path" >> "$REPORT"
  done < <(upstream_files)

  if [ -n "$base" ]; then
    while IFS= read -r -d '' path; do
      [ -e "$SRC/$path" ] || [ ! -e "$ROOT/$path" ] || is_user_owned "$path" ||
        printf 'REMOVED_UPSTREAM\t%s\n' "$path" >> "$REPORT"
    done < <(git -C "$SRC" ls-tree -r -z --name-only "$base")
  fi

  echo "Source:        $REPO_URL ($BRANCH)"
  echo "This vault:    ${base:-unknown version}"
  echo "Latest:        ${head:-snapshot (no history)}"
  if [ -n "$base" ] && [ "$base" != "$head" ]; then
    echo "What's new upstream:"
    git -C "$SRC" log --format='  - %s' "$base..$head"
  fi
  echo
  if [ ! -s "$REPORT" ]; then
    echo "Already up to date. Nothing to do."
    return 0
  fi
  local s
  for s in ADD UPDATE CUSTOMIZED TEMPLATE_CHANGED REMOVED_UPSTREAM; do
    grep -q "^$s	" "$REPORT" || continue
    echo "$s:"
    grep "^$s	" "$REPORT" | cut -f2- | sed 's/^/  /'
  done
  echo
  echo "Nothing has been changed yet. 'apply' copies only the ADD and UPDATE files."
}

apply() {
  [ -f "$REPORT" ] || {
    echo "Run 'update.sh check' first." >&2
    return 1
  }
  local status path n=0 head
  while IFS=$'\t' read -r status path; do
    case "$status" in
      ADD | UPDATE)
        mkdir -p "$(dirname "$ROOT/$path")"
        cp "$SRC/$path" "$ROOT/$path"
        echo "$status $path"
        n=$((n + 1))
        ;;
    esac
  done < "$REPORT"
  head="$(cat "$WORK/head" 2> /dev/null)"
  if [ -n "$head" ]; then
    mkdir -p "$(dirname "$VERSION_FILE")"
    echo "$head" > "$VERSION_FILE"
  fi
  echo "Copied $n file(s)."
  if grep -qvE '^(ADD|UPDATE)	' "$REPORT"; then
    echo "Still to handle by hand:"
    grep -vE '^(ADD|UPDATE)	' "$REPORT" | sed 's/^/  /'
  fi
}

main() {
  set -uo pipefail
  local mode="${1:-check}"
  REPO_URL="${VAULT_REPO_URL:-https://github.com/Jacoby-Y/cobys_vault.git}"
  BRANCH="${VAULT_BRANCH:-main}"
  ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
  WORK="$ROOT/.vault-update"
  SRC="$WORK/upstream"
  REPORT="$WORK/report.tsv"
  VERSION_FILE="$ROOT/.claude/vault-version"
  case "$mode" in
    check) check ;;
    apply) apply ;;
    clean) rm -rf "$WORK" && echo "Removed .vault-update/" ;;
    *)
      echo "Usage: update.sh check|apply|clean" >&2
      return 2
      ;;
  esac
}

main "$@"; exit $?
