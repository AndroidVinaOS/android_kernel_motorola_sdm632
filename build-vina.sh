#!/usr/bin/env bash

# VinaOS Kernel Build Script
# Target: Motorola Channel
# Architecture: ARM32 / Binder64

set -euo pipefail

cd "$(dirname "$0")"

export ARCH=arm
export CROSS_COMPILE="${CROSS_COMPILE:-$HOME/Projetos/channel/toolchains/gcc-arm-4.9/bin/arm-linux-androidkernel-}"

JOBS="${JOBS:-3}"
DTC_EXT="${DTC_EXT:-/usr/bin/dtc}"

mkdir -p out

ARGS=(
    O=out
    ARCH=arm
    CROSS_COMPILE="$CROSS_COMPILE"
    LOCALVERSION=
    CONFIG_BUILD_ARM64_DT_OVERLAY=y
    DTC_EXT="$DTC_EXT"
)

echo "Vina Kernel"

make "${ARGS[@]}" vina_channel_defconfig

make "${ARGS[@]}" -j"$JOBS" zImage dtbs \
    2>&1 | tee out/build.log

echo "=== Build completed ==="

cat out/include/config/kernel.release
