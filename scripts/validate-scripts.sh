#!/usr/bin/env bash
set -euo pipefail          # Exit on error (-e), unset var (-u), or failed pipe (-o pipefail)
shopt -s nullglob dotglob  # Expand unmatched globs to empty; include hidden files/dirs (e.g. .agents)

# Redirect Python .pyc files to a temp dir and clean it up on exit
TMP_PYCACHE="$(mktemp -d)"
trap 'rm -rf "$TMP_PYCACHE"' EXIT
export PYTHONPYCACHEPREFIX="$TMP_PYCACHE"

# Track failures so every file gets checked before exiting
failed=0

check_dir() {
    local dir="$1"
    local entry name

    for entry in "$dir"/*; do
        [[ -L "$entry" ]] && continue  # Skip symlinks to avoid loops or duplicate checks

        name="$(basename "$entry")"

        if [[ -d "$entry" ]]; then
            # Skip directories we never want to scan
            case "$name" in
                .git|__pycache__|node_modules|.venv|venv) continue ;;
            esac
            check_dir "$entry"         # Recurse into subdirectory
        elif [[ -f "$entry" ]]; then
            case "$name" in
                *.py)
                    echo "Checking Python: $entry"
                    # Compile-check syntax without executing the script
                    if ! python3 -m py_compile "$entry"; then
                        failed=1
                    fi
                    ;;
                *.sh)
                    echo "Checking Shell:  $entry"
                    # Parse-check Bash syntax without executing (-n = noexec)
                    if ! bash -n "$entry"; then
                        failed=1
                    fi
                    ;;
            esac
        fi
    done
}

check_dir "."

if (( failed != 0 )); then
    echo "Validation failed" >&2
    exit 1
fi

echo "All Python and Shell scripts passed syntax checks"
