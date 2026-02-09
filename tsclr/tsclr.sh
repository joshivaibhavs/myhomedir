#!/bin/zsh

set -euo pipefail

# Script to clean up the .js and .d.ts files generated after a tsc

# 1. Check if tsconfig.json exists
if [[ ! -f tsconfig.json ]]; then
  echo "tsconfig.json not found. Exiting."
  exit 0
fi

# 2. Check if outDir is specified in tsconfig.json
# This is a lightweight check (no jq dependency)
OUTDIR=$(grep -E '"outDir"\s*:' tsconfig.json | sed -E 's/.*"outDir"\s*:\s*"([^"]+)".*/\1/' || true)

if [[ -n "${OUTDIR}" ]]; then
  if [[ -d "${OUTDIR}" ]]; then
    echo "outDir detected (${OUTDIR}). Removing it."
    rm -rf "${OUTDIR}"
  else
    echo "outDir detected (${OUTDIR}) but directory does not exist."
  fi
  exit 0
fi

echo "No outDir configured. Cleaning up emitted files in-place."

echo "Removing js files"
echo "================="

# 3. Find all .js files and remove only if a corresponding .ts file exists
find . -type f -name "*.js" ! -path "./node_modules/*" | while read -r jsfile; do
  tsfile="${jsfile%.js}.ts"
  if [[ -f "${tsfile}" ]]; then
    echo "Removing ${jsfile}"
    rm "${jsfile}"
  fi
done

echo "Removing d.ts files"
echo "==================="

# 4. Find all .d.ts files and remove only if a corresponding .ts file exists
find . -type f -name "*.d.ts" ! -path "./node_modules/*" | while read -r dtsfile; do
  tsfile="${dtsfile%.d.ts}.ts"
  if [[ -f "${tsfile}" ]]; then
    echo "Removing ${dtsfile}"
    rm "${dtsfile}"
  fi
done

echo "Cleanup complete."
