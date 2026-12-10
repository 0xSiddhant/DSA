#!/bin/sh
# Run a single Swift file together with the shared root-level helpers (HelperFunction.swift, ...).
# Usage: ./run.sh Sorting/BubbleSort-Recursive.swift
set -e
[ -n "$1" ] || { echo "usage: $0 Folder/File.swift" >&2; exit 1; }
root=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for f in "$root"/*.swift; do
    case $(basename "$f") in Package.swift|DSA.swift) continue ;; esac
    cat "$f"; echo
done > "$tmp/main.swift"
cat "$1" >> "$tmp/main.swift"
swift "$tmp/main.swift"
