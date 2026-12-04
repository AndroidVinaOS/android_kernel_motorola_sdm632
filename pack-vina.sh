
#!/usr/bin/env bash

# VinaOS Kernel Packaging Script
# Target: Motorola Channel

set -euo pipefail

cd "$(dirname "$0")"

ROOT="$PWD"
OUT="$ROOT/out"
FIRMWARE="$ROOT/../../../firmware"
STOCK="$FIRMWARE/stock/boot-analysis"

TEMPLATE="${1:-$FIRMWARE/vina-checkpoints/4.9.208/boot-vina-4.9.208.img}"
BOOT="${2:-$OUT/boot-vina-4.9.208-security.img}"

KERNEL="$OUT/arch/arm/boot/zImage"
DTB="$STOCK/dtb-stock.dtb"

echo "=== Vina Kernel Packaging ==="

for file in "$KERNEL" "$DTB" "$TEMPLATE"; do
    test -s "$file" || {
        echo "Missing file: $file"
        exit 1
    }
done

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# Append original Motorola DTB
cat "$KERNEL" "$DTB" > "$OUT/zImage-dtb"

# Preserve boot image parameters
unpack_bootimg \
    --boot_img "$TEMPLATE" \
    --out "$TMP/original" \
    --format mkbootimg > "$TMP/args"

python3 - "$TMP/args" "$OUT/zImage-dtb" "$TMP/boot.img" <<'PY'
import sys
import shlex
import subprocess
from pathlib import Path

args = shlex.split(Path(sys.argv[1]).read_text())
if args and args[0] == "mkbootimg":
    args.pop(0)

args[args.index("--kernel") + 1] = sys.argv[2]

if "--output" in args:
    args[args.index("--output") + 1] = sys.argv[3]
else:
    args.extend(["--output", sys.argv[3]])

subprocess.run(["mkbootimg", *args], check=True)
PY

# Validate generated boot image
unpack_bootimg \
    --boot_img "$TMP/boot.img" \
    --out "$TMP/validation"

cmp "$OUT/zImage-dtb" "$TMP/validation/kernel"
cmp "$TMP/original/ramdisk" "$TMP/validation/ramdisk"

mv "$TMP/boot.img" "$BOOT"

echo "=== Packaging completed ==="
ls -lh "$BOOT"
sha256sum "$BOOT"
