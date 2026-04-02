set -e

TARGET="x86_64-windows-gnu"
OUT_DIR="zig-out/bin"
EXE_NAME="snake_raylib_zig.exe"

zig build -Dtarget=$TARGET -Doptimize=ReleaseFast

$OUT_DIR/$EXE_NAME


