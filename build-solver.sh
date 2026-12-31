#!/usr/bin/env bash
# build-solver.sh TARGET PREFIX [cmake options, e.g. a toolchain file]: BLASFEO for this processor and FATROP on it, installed in PREFIX.
# TARGET: X64_INTEL_HASWELL (AVX2 PC), ARMV8A_ARM_CORTEX_A72 (TDA4VM), GENERIC. Both must be built together: the matrix layout depends on it.
set -euo pipefail
[ $# -ge 2 ] || { sed -n 2,3p "$0"; exit 2; }
here=$(cd "$(dirname "$0")" && pwd); target=$1; mkdir -p "$2"; prefix=$(cd "$2" && pwd); shift 2; work=$(mktemp -d "$prefix/build.XXXX"); trap 'rm -rf "$work"' EXIT
for m in blasfeo fatrop; do mkdir "$work/$m-src"; git -C "$here/$m" archive HEAD | tar x -C "$work/$m-src"; done   # BLASFEO writes its target into its own source folder
common=(-DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$prefix" -DCMAKE_INSTALL_LIBDIR=lib -DBUILD_SHARED_LIBS=ON "$@")
cmake -S "$work/blasfeo-src" -B "$work/blasfeo" "${common[@]}" -DTARGET="$target" -DBLASFEO_EXAMPLES=OFF -DBLASFEO_TESTING=OFF -DBLASFEO_BENCHMARKS=OFF
cmake --build "$work/blasfeo" -j "${JOBS:-4}" --target install
cmake -S "$work/fatrop-src" -B "$work/fatrop" "${common[@]}" -DCMAKE_PREFIX_PATH="$prefix" -DBUILD_TESTS=OFF -DBUILD_EXAMPLES=OFF -DBUILD_WITH_C_INTERFACE=ON
cmake --build "$work/fatrop" -j "${JOBS:-4}" --target install
echo "$target blasfeo $(git -C "$here/blasfeo" rev-parse HEAD) fatrop $(git -C "$here/fatrop" rev-parse HEAD)" > "$prefix/PINNED"
