set -e

TARGET="x86_64-windows-gnu"
OUT_DIR="zig-out/bin"
EXE_NAME="_64bit_computer.exe"

zig build -Dtarget=$TARGET -Doptimize=ReleaseFast

$OUT_DIR/$EXE_NAME


